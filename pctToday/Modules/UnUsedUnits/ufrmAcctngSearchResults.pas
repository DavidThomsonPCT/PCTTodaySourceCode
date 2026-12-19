unit ufrmAcctngSearchResults;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxCurrencyEdit, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations;

type
  TfrmAcctngSearchResults = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    grdResults: TcxGrid;
    tvResults: TcxGridDBTableView;
    tvResultsJobID: TcxGridDBColumn;
    tvResultsJobNum: TcxGridDBColumn;
    tvResultsPart: TcxGridDBColumn;
    tvResultsSales_Class: TcxGridDBColumn;
    tvResultsContractor: TcxGridDBColumn;
    tvResultsBuyer: TcxGridDBColumn;
    tvResultsJob_Name: TcxGridDBColumn;
    tvResultsJob_Location: TcxGridDBColumn;
    tvResultsSales_Initial: TcxGridDBColumn;
    tvResultsBidSubmitted: TcxGridDBColumn;
    tvResultsBidAmount: TcxGridDBColumn;
    tvResultsLFBid: TcxGridDBColumn;
    tvResultsApproved_Sales: TcxGridDBColumn;
    tvResultsSales_Amount: TcxGridDBColumn;
    tvResultsLF_Size: TcxGridDBColumn;
    tvResultsFinalized_Sales: TcxGridDBColumn;
    tvResultsFinalized_Sales_Amount: TcxGridDBColumn;
    tvResultsLF_Size_Final: TcxGridDBColumn;
    tvResultsFinish_Type: TcxGridDBColumn;
    tvResultsInstall: TcxGridDBColumn;
    tvResultsPercent_Complete_Of_Job: TcxGridDBColumn;
    tvResultsCommitted_Delivery_Date: TcxGridDBColumn;
    tvResultsPlanned_Shipped_Date: TcxGridDBColumn;
    tvResultsPlanned_Install_Date: TcxGridDBColumn;
    tvResultsShipped: TcxGridDBColumn;
    tvResultsDeposit_Received: TcxGridDBColumn;
    tvResultsPreBill_Sent: TcxGridDBColumn;
    tvResultsFinal_Invoice: TcxGridDBColumn;
    tvResultsClosed_By_Payment: TcxGridDBColumn;
    tvResultsExpr3: TcxGridDBColumn;
    tvResultsProjectSuper: TcxGridDBColumn;
    tvResultsOfficePhone: TcxGridDBColumn;
    tvResultsCellPhone: TcxGridDBColumn;
    tvResultsAcctng_Next_Followup: TcxGridDBColumn;
    lvResults: TcxGridLevel;
    tvResultsPreLien_Sent: TcxGridDBColumn;
    tvResultsIn_Collections: TcxGridDBColumn;
    procedure gvSearchResultsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvResultsDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAcctngSearchResults: TfrmAcctngSearchResults;
  sJobNum, sPart, sCAID,    // key fields
  sContractor, sSalesRep, sJobLocation, sJobName, // display on screen
  spcJobID: ShortString;             // calling form
  sJobno: String;

implementation
uses udmAccounting, ufrmSearchAccounting, ufrmAccounting, ufrmAccountingDataEntry, pctUserClass;

{$R *.dfm}

procedure TfrmAcctngSearchResults.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmAcctngSearchResults.FormShow(Sender: TObject);
begin
  inherited;

  sJobno := dmAccounting.vSearchValue;

  with dmAccounting.qrySearchTable do begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM DataEntryView WHERE JobNum = ''' + sJobno + '''' );
    Open;
    end;
end;

procedure TfrmAcctngSearchResults.gvSearchResultsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAcctngSearchResults.tvResultsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sJobID: String;
  frmAccountingDataEntry: TfrmAccountingDataEntry;
begin
  inherited;

  if not ((pctuser.GroupID = 34) or (pctuser.SecLvl = 111)) then exit;

  iRecordID := tvResults.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvResults.DataController.GetValue(iRecordID, tvResultsctJobID.Index);

  frmAccountingDataEntry := TfrmAccountingDataEntry.Create(self);
  try
    frmAccountingDataEntry.JobID := StrToIntDef(sJobID,-1);
    frmAccountingDataEntry.ShowModal;
  finally
    frmAccountingDataEntry.Release;
    Screen.Cursor := crDefault;
  end;

  PCTRefreshButton1.Click;
end;

end.
