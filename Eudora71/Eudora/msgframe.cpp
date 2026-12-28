// MSGFRAME.CPP
//

#include "stdafx.h"
#include "eudora.h"

#include "msgframe.h"
#include "msgdoc.h"
#include "summary.h"
#include "guiutils.h"

#include "mainfrm.h"
#include "rs.h"
#include "newmbox.h"
#include "tocdoc.h"
#include "tocview.h"
#include "TridentView.h" // Crash-Fix (28.12.2026)

#include "compmsgd.h" //for SetQueueStatus
#include "QCCommandActions.h"
#include "QCMailboxDirector.h"

#include "QCOleDropSource.h"

extern QCMailboxDirector	g_theMailboxDirector;

#include "DebugNewHelpers.h"

/////////////////////////////////////////////////////////////////////////////
// CMessageFrame

IMPLEMENT_DYNAMIC(CMessageFrame, CMDIChild)

CMessageFrame* CMessageFrame::s_pE176Erster = NULL;

CMessageFrame::CMessageFrame()
	: m_pSumBackPtr(NULL)
{
#ifdef OLDSTUFF
	m_bWasIconic = FALSE;
#endif
	// BEFUND E-176: in die Kette der lebenden Rahmen
	m_pE176Naechster = s_pE176Erster;
	s_pE176Erster = this;
}

CMessageFrame::~CMessageFrame()
{
	// BEFUND E-176: aus der Kette der lebenden Rahmen
	for (CMessageFrame** pp = &s_pE176Erster; *pp; pp = &(*pp)->m_pE176Naechster)
	{
		if (*pp == this)
		{
			*pp = m_pE176Naechster;
			break;
		}
	}
}

// BEFUND E-176 (PRUEFER-67 K1): die Behebung von E-28 merkt sich die
// Zusammenfassung in m_pSumBackPtr. Wird die Zusammenfassung vor dem Rahmen
// geloescht - eine neue Nachricht, die ohne Speichern geschlossen wird
// (CCompMessageFrame::OnDestroy -> RemoveSum -> delete), oder eine Nachricht,
// die ein Filter verschiebt, waehrend sie offen ist -, las OnDestroy danach
// aus freigegebenem Speicher. Jetzt meldet ~CSummary sich hier ab.
void CMessageFrame::E176ZusammenfassungStirbt(CSummary* pSum)
{
	if (!pSum)
		return;
	for (CMessageFrame* p = s_pE176Erster; p; p = p->m_pE176Naechster)
	{
		if (p->m_pSumBackPtr == pSum)
			p->m_pSumBackPtr = NULL;
	}
}

void CMessageFrame::ActivateFrame(int nCmdShow /*= -1*/)
{
	// BEFUND E-22: GetActiveDocument() liefert NULL, solange der Rahmen
	// keine aktive Ansicht hat. Der Zugriff auf ->m_Sum ist dann ein Lesen
	// ueber einen Nullzeiger. CMessageFrame::OnDestroy (Zeile 133) prueft
	// an derselben Stelle bereits; ActivateFrame und OnNcLButtonDblClk
	// taten es nicht. ActivateFrame liegt unmittelbar auf dem Weg
	// CSummary::Display -> NewChildFrame -> InitialUpdateFrame.
	CMessageDoc* pDoc = (CMessageDoc*)GetActiveDocument();
	CSummary* Sum = pDoc ? pDoc->m_Sum : NULL;
	
	if (Sum)
	{
		Sum->m_FrameWnd = this;
		// BEFUND E-28: Rueckzeiger merken, damit OnDestroy ihn auch dann
		// loeschen kann, wenn GetActiveDocument() dort schon NULL liefert.
		m_pSumBackPtr = Sum;
		if(Sum->m_TheToc && Sum->m_TheToc->m_Type == MBT_OUT && Sum->IsQueued())
			SetQueueStatus();
	}
		
	CMDIChild::ActivateFrame(nCmdShow);

	WINDOWPLACEMENT wp;
	wp.length = sizeof(wp);
	if (!GetWindowPlacement(&wp))
	{
		GetWindowRect(&wp.rcNormalPosition);
		AfxGetMainWnd()->ScreenToClient(&wp.rcNormalPosition);
	}
	m_InitialSize = wp.rcNormalPosition;
}


QCProtocol * CMessageFrame::GetProtocol(QCPROTOCOLID in_protocolID)
{
	QCProtocol *		pProtocol = NULL;
	CView *				pView = reinterpret_cast<CView *>( m_wndSplitter.GetPane(0, 0) );
	
	if (pView)
		pProtocol = QCProtocol::QueryProtocol(in_protocolID, pView);

	return pProtocol;
}


BEGIN_MESSAGE_MAP(CMessageFrame, CMDIChild)
	//{{AFX_MSG_MAP(CMessageFrame)
	ON_WM_NCLBUTTONDBLCLK()
	ON_WM_DESTROY()
	ON_WM_SIZE()
	ON_WM_CREATE()
	ON_WM_CLOSE() // Crash-Fix (28.12.2026)
	//}}AFX_MSG_MAP
END_MESSAGE_MAP()


// Crash-Fix (28.12.2026), Crash 3: der DestroyWindow-Abbau toetet
// zuerst die KIND-Fenster - also das IE_Server-Fenster des Trident-
// Dokuments - und CTridentView::OnDestroy laeuft erst danach.
// mshtml.dll crasht da (AV READ NULL+0x11D). Deshalb: das OLE-
// Objekt VOR dem Fensterabbau kontrolliert deaktivieren. Ein Close
// wird in diesem Codebase nie abgebrochen (keine OnCloseFrame-
// Override), daher ist das fruehe Teardown sicher. Fuer Compose
// (CCompMessageFrame : CMessageFrame) ist das ein no-op: deren
// View ist kein Trident-View.
void CMessageFrame::OnClose()
{
	CWnd *pPane = m_wndSplitter.GetPane(0, 0);
	if (pPane != NULL && pPane->IsKindOf(RUNTIME_CLASS(CTridentView)))
	{
		char szM[128];
		_snprintf(szM, sizeof(szM),
			"E-301 trident: kontrollierter OLE-Abbau vor Kaskade "
			"(MessageFrame, View 0x%08X)",
			(unsigned long) (UINT_PTR) pPane);
		szM[sizeof(szM) - 1] = 0;
		PutDebugLog(DEBUG_MASK_MISC, szM);
		static_cast<CTridentView*>(pPane)->TridentClose();
	}
	CMDIChild::OnClose(); // Muster: CTocFrame::OnClose -> CMDIChildTarget::OnClose()
}


/////////////////////////////////////////////////////////////////////////////
// CMessageFrame message handlers

// Ctrl+double-clicking the title bar of a message opens up the mailbox that the message
// belongs to, and selects the summary of the message
//
void CMessageFrame::OnNcLButtonDblClk(UINT nHitTest, CPoint point)
{
	if (nHitTest == HTCAPTION && GetKeyState(VK_CONTROL) < 0)
	{
		// BEFUND E-22, wie in ActivateFrame.
		CMessageDoc* pMsgDoc = (CMessageDoc*)GetActiveDocument();
		CSummary* Sum = pMsgDoc ? pMsgDoc->m_Sum : NULL;
		
		if (Sum && Sum->m_TheToc)
		{
			CTocDoc* TocDoc = Sum->m_TheToc;
			CTocView* TocView = TocDoc->GetView();
			
			if (TocView)
				TocView->SelectAll(FALSE, TRUE);

			// Pass in true for the second parameter because this is the result of a
			// direct user action and we want the auto-mark-as-read behavior to apply.
			if (TocDoc->Display())
				Sum->Select(TRUE, true);
		}
	}
	else
		CMDIChild::OnNcLButtonDblClk(nHitTest, point);
}

void CMessageFrame::OnDestroy()
{
	// See if window position/size needs to be saved
	WINDOWPLACEMENT wp;
	CMessageDoc*	pDoc;

	wp.length = sizeof(wp);
	if (!GetWindowPlacement(&wp))
	{
		GetWindowRect(&wp.rcNormalPosition);
		GetParent()->ScreenToClient(&wp.rcNormalPosition);
	}

	pDoc = (CMessageDoc*)GetActiveDocument();
	CSummary* Sum = NULL;
	if(pDoc)
		Sum = pDoc->m_Sum;

	if(Sum)
	{
		if( Sum->m_TheToc && Sum->m_TheToc->m_Type == MBT_OUT && Sum->IsQueued())
			SetQueueStatus();

		// RR Dialog Override - jdboyd 8/23/99
		// Forget about the fact that we may have skipped the RR dialog.
		if (Sum->ReadReceipt())
			Sum->m_rrDialogOverride = false;
	}
		
	if (m_InitialSize != wp.rcNormalPosition)
	{
		/*pDoc = (CMessageDoc*)GetActiveDocument();

		if( pDoc )
		{
			CSummary* Sum = pDoc->m_Sum;
		*/	
			if(Sum != NULL)
			{
				Sum->SetSavedPos( CRect( wp.rcNormalPosition ) );
			}
		/*}*/
	}

	//
	// BEFUND E-28: Der Rueckzeiger CSummary::m_FrameWnd wird in
	// ActivateFrame BEDINGUNGSLOS gesetzt, hier aber bisher nur INNERHALB
	// von "if (m_InitialSize != wp.rcNormalPosition)" geloescht - also nur
	// dann, wenn der Benutzer das Fenster zwischendurch verschoben oder in
	// der Groesse geaendert hat. Wird ein Nachrichtenfenster geoeffnet und
	// unveraendert wieder geschlossen, bleibt m_FrameWnd auf dem gerade
	// zerstoerten Rahmen stehen.
	//
	// CSummary::Display (summary.cpp:796) prueft nur auf NULL und ruft dann
	// m_FrameWnd->ActivateFrame() auf - ein virtueller Aufruf ueber eine
	// freigegebene vtable. Sichtbar ist das als "Doppelklick oeffnet die
	// Nachricht nicht" (der Aufruf verpufft auf einem toten HWND) bzw. als
	// Sprung an eine Adresse ausserhalb jedes Moduls, sobald der Speicher
	// wiederverwendet wurde.
	//
	// Ausserdem wird der Zeiger jetzt ueber m_pSumBackPtr geloescht statt
	// ueber GetActiveDocument(): letzteres liefert NULL, sobald der Rahmen
	// beim Abbau keine aktive Ansicht mehr hat, und genau dann blieb der
	// Rueckzeiger ebenfalls stehen. Der Vergleich "== this" verhindert,
	// dass ein inzwischen anders belegter Rueckzeiger geloescht wird.
	//
	if (Sum != NULL && Sum->m_FrameWnd == this)
		Sum->m_FrameWnd = NULL;

	if (m_pSumBackPtr != NULL && m_pSumBackPtr != Sum &&
		m_pSumBackPtr->m_FrameWnd == this)
	{
		m_pSumBackPtr->m_FrameWnd = NULL;
	}

	m_pSumBackPtr = NULL;

	CMDIChild::OnDestroy();
}

#ifdef OLDSTUFF
LRESULT CMessageFrame::WindowProc(UINT message, WPARAM wParam, LPARAM lParam)
{
	switch ( message ) {
	case WM_MOVE:
		CReadMessageView* pView = (CReadMessageView*) GetActiveView();
		if ( pView ) {
			if ( pView->IsKindOf(RUNTIME_CLASS(CReadMessageView)) ) {
				if ( pView->m_fCreated && !(pView->m_fAttachmentsConverted) ) {
					pView->OnPostInitialUpdate(
							CReadMessageView::kDelayedUpdate, 0 );
				}
			}
		}
		break;
	}
	
	return (CMDIChild::WindowProc(message, wParam, lParam));
}
#endif



void CMessageFrame::OnSize(UINT nType, int cx, int cy)
{
	CMDIChild::OnSize(nType, cx, cy);
#ifdef OLDSTUFF
	// make sure the RichEditView re-flows the text
	if ( nType == SIZE_MINIMIZED )
		m_bWasIconic = TRUE;
	else if ( ( nType == SIZE_RESTORED || nType == SIZE_MAXIMIZED ) && m_bWasIconic )
	{
		m_bWasIconic = FALSE;

		// is it a ReadMessageView?
		CReadMessageView* pRMView = (CReadMessageView*)GetActiveView();
		if ( pRMView && pRMView->IsKindOf(RUNTIME_CLASS(CReadMessageView)) ) 
		{
			CMainFrame* p_mainframe = (CMainFrame *) AfxGetMainWnd();
			ASSERT(p_mainframe && p_mainframe->IsKindOf(RUNTIME_CLASS(CMainFrame)));
			if ( p_mainframe->m_bStartedIconic && pRMView->m_bFirstRestore )
			{
				pRMView->m_bFirstRestore = FALSE;

				pRMView->SetText();
				pRMView->IconizeAttachments( FALSE );
				pRMView->RedrawWindow();
			}
			else
			{
				CRect theRect;
				pRMView->GetClientRect( theRect );
				pRMView->PostMessage( WM_SIZE, SIZE_RESTORED, MAKELPARAM( theRect.Width(), theRect.Height() ) );
			}

			return;
		}

		// is it a CompMessageView?
		// CompMessageViews can return a HeaderView as the ActiveView(), so do the
		// round about thing...
		CCompMessageDoc* pCMDoc = (CCompMessageDoc*)GetActiveDocument();
		if ( pCMDoc && pCMDoc->IsKindOf(RUNTIME_CLASS(CCompMessageDoc)) ) 
		{
			POSITION viewpos = pCMDoc->GetFirstViewPosition();
			while (viewpos)
			{
				CCompMessageView* View = (CCompMessageView*)pCMDoc->GetNextView(viewpos);
				if ( View && View->IsKindOf(RUNTIME_CLASS(CCompMessageView)) ) 
				{
					// force the CompMessageView to re-flow the text
					CRect theRect;
					View->GetClientRect( theRect );
					View->PostMessage( WM_SIZE, SIZE_RESTORED, MAKELPARAM( theRect.Width(), theRect.Height() ) );
				}
			}
		}
	}
#endif
}


BOOL CMessageFrame::PreTranslateMessage(
MSG*	pMsg )
{
	UINT			uVirtKey;
	BOOL			bCtrlDown;
	BOOL			bAltArrows;

	if( pMsg->message == WM_SYSKEYDOWN )
	{
		uVirtKey = pMsg->wParam;

		if( ( uVirtKey == VK_LEFT ) || ( uVirtKey == VK_UP ) ||
			( uVirtKey == VK_RIGHT ) || ( uVirtKey == VK_DOWN ) )
		{
			bCtrlDown = (GetKeyState(VK_CONTROL) < 0);
			bAltArrows = GetIniShort(IDS_INI_ALT_ARROWS) != 0;
			
			if( bAltArrows && !bCtrlDown )
			{
				SendMessage(	WM_COMMAND, 
								( uVirtKey == VK_LEFT || uVirtKey == VK_UP)? ID_PREVIOUS_MESSAGE : ID_NEXT_MESSAGE );
				return TRUE;
			}
		}
	}

	return CMDIChild::PreTranslateMessage( pMsg );		
}



BOOL CMessageFrame::OnCmdMsg( 
UINT				nID, 
int					nCode, 
void*				pExtra, 
AFX_CMDHANDLERINFO* pHandlerInfo )
{
	return CMDIChild::OnCmdMsg( nID, nCode, pExtra, pHandlerInfo );
}


