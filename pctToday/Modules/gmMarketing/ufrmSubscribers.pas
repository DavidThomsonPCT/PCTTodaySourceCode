unit ufrmSubscribers;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxDBLookupComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxCalendar, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, Data.Win.ADODB;

type
  TfrmSubscribers = class(TForm)
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    PCTRefreshButton2: TPCTRefreshButton;
    PCTResetGrid2: TPCTResetGrid;
    ToolButton7: TToolButton;
    PCTPrint2: TPCTPrint;
    PCTPrintPreview2: TPCTPrintPreview;
    PCTPageSetup2: TPCTPageSetup;
    ToolButton9: TToolButton;
    PCTCollapseAll2: TPCTCollapseAll;
    PCTExpandAll2: TPCTExpandAll;
    ToolButton10: TToolButton;
    grdSubcribers: TcxGrid;
    tvSubscribers: TcxGridDBTableView;
    tvSubscribersID: TcxGridDBColumn;
    tvSubscribersContact_type: TcxGridDBColumn;
    tvSubscribersLead_Number: TcxGridDBColumn;
    tvSubscribersJob_Number: TcxGridDBColumn;
    tvSubscribersCompany_name: TcxGridDBColumn;
    tvSubscribersAcctStatus: TcxGridDBColumn;
    tvSubscribersStatusDetail: TcxGridDBColumn;
    tvSubscribersSales_Person: TcxGridDBColumn;
    tvSubscribersTitle: TcxGridDBColumn;
    tvSubscribersFirst_Name: TcxGridDBColumn;
    tvSubscribersLast_Name: TcxGridDBColumn;
    tvSubscribersStreet_Number: TcxGridDBColumn;
    tvSubscribersStreet_Name: TcxGridDBColumn;
    tvSubscribersAddress2: TcxGridDBColumn;
    tvSubscribersCity: TcxGridDBColumn;
    tvSubscribersState: TcxGridDBColumn;
    tvSubscribersZip: TcxGridDBColumn;
    tvSubscribersPhone: TcxGridDBColumn;
    tvSubscribersPhone_ext: TcxGridDBColumn;
    tvSubscribersCell: TcxGridDBColumn;
    tvSubscribersFax: TcxGridDBColumn;
    tvSubscribersEmail: TcxGridDBColumn;
    tvSubscribersLogin_Date: TcxGridDBColumn;
    tvSubscribersLogin_By: TcxGridDBColumn;
    tvSubscribersLast_Update_On: TcxGridDBColumn;
    tvSubscribersLast_Update_By: TcxGridDBColumn;
    tvSubscribersLinkID: TcxGridDBColumn;
    lvSubcribers: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    Grid1: TdxGridReportLink;
    tvSubscribersUnsubscribe_Primary: TcxGridDBColumn;
    tvSubscribersUnsubscribe_Alternate: TcxGridDBColumn;
    tvSubscribersLastSent: TcxGridDBColumn;
    tvSubscribersLastSentBy: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    qrySubscribers: TADODataSet;
    dsSubscribers: TDataSource;
    procedure tvSubscribersDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSubscribersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSubscribers: TfrmSubscribers;

implementation

uses udmMarketing, ufrmContactDEF;

{$R *.dfm}

procedure TfrmSubscribers.FormShow(Sender: TObject);
begin
  Toolbar1.Setfocus;

  qrySubscribers.Close;
  qrySubscribers.Open;
end;

procedure TfrmSubscribers.tvSubscribersDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sContractor, sContactID, sCaller : String;
begin
  iRecordID := tvSubscribers.Controller.SelectedRecords[0].RecordIndex;
  try
    if frmContactDEF = nil then
      Application.CreateForm(TfrmContactDEF, frmContactDEF);

    with frmContactDEF do
    begin
      sContractor     := VarToStr(tvSubscribers.DataController.GetValue(iRecordID, tvSubscribersCompany_name.Index));
      sContactID      := tvSubscribers.DataController.GetValue(iRecordID, tvSubscribersID.Index);
      sLinkID         := VarToStr(tvSubscribers.DataController.GetValue(iRecordID, tvSubscribersLinkID.Index));
      sCaller         := 'MARKETINGMGR';
      frmContactDEF.ShowModal;
    end;
  finally
    PCTRefreshButton2.Click;
    FreeAndNil(frmContactDEF);
  end;
end;

procedure TfrmSubscribers.tvSubscribersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ((ARecord.Values[tvSubscribersUnsubscribe_Primary.Index] <> NULL)) then AStyle := cxStyle2;
end;

end.
