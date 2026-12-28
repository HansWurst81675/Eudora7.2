// MSGFRAME.H
//

#ifndef _MSGFRAME_H_
#define _MSGFRAME_H_

#include "MDIchild.h"
#include "MsgSplitter.h"
#include "QCProtocol.h"


/////////////////////////////////////////////////////////////////////////////
// CMessageFrame frame

class CSummary;

class CMessageFrame : public CMDIChild
{
	DECLARE_DYNAMIC(CMessageFrame)

protected:
	CMsgSplitterWnd m_wndSplitter;

	// BEFUND E-28: eigene Kopie des Rueckzeigers, den ActivateFrame in
	// CSummary::m_FrameWnd eintraegt. OnDestroy braucht ihn, weil
	// GetActiveDocument() beim Fensterabbau bereits NULL liefern kann und
	// die Zusammenfassung dann nicht mehr zu finden waere.
	CSummary*		m_pSumBackPtr;

	// BEFUND E-176: alle lebenden Rahmen in einer Kette, damit ~CSummary
	// jeden Rueckzeiger auf sich selbst loeschen kann - auch wenn
	// CSummary::m_FrameWnd schon auf einen anderen Rahmen oder NULL zeigt.
	static CMessageFrame*	s_pE176Erster;
	CMessageFrame*			m_pE176Naechster;

	CMessageFrame();			// protected constructor used by dynamic creation

// Attributes
public:

	// HATE THIS!!!
	CRect			m_InitialSize;

// Operations
public:
	
	virtual void ActivateFrame(int nCmdShow = -1);

	virtual void EnableTooltips(BOOL bEnable) = 0;

	QCProtocol * GetProtocol(QCPROTOCOLID in_protocolID);

	// BEFUND E-176: aus ~CSummary gerufen. Loescht in jedem Rahmen einen
	// Rueckzeiger, der auf die sterbende Zusammenfassung zeigt.
	static void E176ZusammenfassungStirbt(CSummary* pSum);
	
// Implementation
protected:
	virtual ~CMessageFrame();

	// Generated message map functions
	//{{AFX_MSG(CMessageFrame)
	afx_msg void OnNcLButtonDblClk(UINT nHitTest, CPoint point);
	afx_msg void OnDestroy();
	afx_msg void OnSize(UINT nType, int cx, int cy);
	afx_msg void OnClose(); // Crash-Fix (28.12.2026): Trident-OLE-Abbau vor Kaskade (void wie uebrige OnClose im Codebase)
	//}}AFX_MSG

	virtual BOOL OnCreateClient(
	LPCREATESTRUCT	lpcs, 
	CCreateContext* pContext) = 0;
	
	virtual BOOL OnCmdMsg( 
	UINT				nID, 
	int					nCode, 
	void*				pExtra, 
	AFX_CMDHANDLERINFO* pHandlerInfo );

	virtual BOOL PreTranslateMessage(
	MSG*	pMsg );
	
	DECLARE_MESSAGE_MAP()
};

#endif		// _MSGFRAME_H_
