unit ufrmSearchResults;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxCurrencyEdit, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxHyperLinkEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmSearchResults = class(TPCTSecureForm)
    cxGrid1: TcxGrid;
    gvSearchResults: TcxGridDBTableView;
    gvSearchResultsCAID: TcxGridDBColumn;
    gvSearchResultsJobNum: TcxGridDBColumn;
    gvSearchResultsPart: TcxGridDBColumn;
    gvSearchResultsContractor: TcxGridDBColumn;
    gvSearchResultsJob_Name: TcxGridDBColumn;
    gvSearchResultsJob_Location: TcxGridDBColumn;
    gvSearchResultsSales_Initial: TcxGridDBColumn;
    gvSearchResultsCAMainCat: TcxGridDBColumn;
    gvSearchResultsCASubCat: TcxGridDBColumn;
    gvSearchResultsDescription: TcxGridDBColumn;
    gvSearchResultsPrice: TcxGridDBColumn;
    gvSearchResultsPriceNotes: TcxGridDBColumn;
    gvSearchResultsComments: TcxGridDBColumn;
    gvSearchResultsLoggedInBy: TcxGridDBColumn;
    gvSearchResultsLoggedInDate: TcxGridDBColumn;
    gvSearchResultspcJobID: TcxGridDBColumn;
    gvSearchResultsbidsubmitted: TcxGridDBColumn;
    gvSearchResultsbidamount: TcxGridDBColumn;
    gvSearchResultsLFbid: TcxGridDBColumn;
    gvSearchResultsbidresultdate: TcxGridDBColumn;
    gvSearchResultsApproved_Sales: TcxGridDBColumn;
    gvSearchResultsSales_Amount: TcxGridDBColumn;
    gvSearchResultsLF_SIZE: TcxGridDBColumn;
    gvSearchResultsLost_Sales_Date: TcxGridDBColumn;
    gvSearchResultsGreen_Folder_Completed: TcxGridDBColumn;
    gvSearchResultsTarget_Finalized_DT: TcxGridDBColumn;
    gvSearchResultsFinalized_Sales: TcxGridDBColumn;
    gvSearchResultsFinalized_Sales_Amount: TcxGridDBColumn;
    gvSearchResultsLF_Size_Final: TcxGridDBColumn;
    gvSearchResultsPlanned_Shipped_Date: TcxGridDBColumn;
    gvSearchResultsPlanned_Install_Date: TcxGridDBColumn;
    gvSearchResultsShipped: TcxGridDBColumn;
    Level1: TcxGridLevel;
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
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnAddNew: TToolButton;
    ToolButton6: TToolButton;
    gvSearchResultsStatusDate: TcxGridDBColumn;
    gvSearchResultsStatusReason: TcxGridDBColumn;
    gvSearchResultsRoomName: TcxGridDBColumn;
    gvSearchResultsRoomNum: TcxGridDBColumn;
    gvSearchResultsCustomAppLink: TcxGridDBColumn;
    gvSearchResultsReceivedDate: TcxGridDBColumn;
    procedure gvSearchResultsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure gvSearchResultsDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);
    procedure gvSearchResultsCustomAppLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvSearchResultsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sBidDate, sBidAmount, sBidLF, sSalesDate, sSalesAmount, sSalesLF, sFinalizedDate, sFinalizedAmount, sFinalLF, sContractor, sSalesRep, sJobName, sJobLocation : String;
    sJobNum, sPart, sCAID, spcJobID, sJobno, sJobNumber, sCaller : String;
  end;

var
  frmSearchResults: TfrmSearchResults;

implementation

uses
  udmCustomApps, ufrmCustomAppsMain, pctUserClass, ufrmCustomAppsDataEntryForm;

{$R *.dfm}

procedure TfrmSearchResults.btnAddNewClick(Sender: TObject);
var iRecordID : integer;
    iRecID : Integer;
    sSQL : String;
    vSearchValue : Variant;
begin
  inherited;
  if sCaller = 'Custom App' then begin
  try
    if frmCustomAppsDataEntryForm = nil then
      Application.CreateForm(TfrmCustomAppsDataEntryForm, frmCustomAppsDataEntryForm);

    with frmCustomAppsDataEntryForm do begin
    iRecordID   := 0;
    sCAID       := '0';
    frmCustomAppsDataEntryForm.sAction  := 'INSERT';
    frmCustomAppsDataEntryForm.spcJobID := frmSearchResults.spcJobID;
    frmCustomAppsDataEntryForm.sCaller  := frmSearchResults.sCaller;
    frmCustomAppsDataEntryForm.ShowModal;
    end;
  finally
    PCTRefreshButton1.Click;
//    PCTResetGrid1.Click;
    FreeAndNil(frmCustomAppsDataEntryForm);
  end;
  end
  else begin
  try
    if frmCustomAppsDataEntryForm = nil then
      Application.CreateForm(TfrmCustomAppsDataEntryForm, frmCustomAppsDataEntryForm);
    with frmCustomAppsDataEntryForm do begin
      iRecordID       := 0;
      with dmCustomApps.qrySearch2 do begin
        sql.clear;
        sSQL := 'select ctjobid, jobnum, part, contractor, sales_initial, job_name, job_location, ';
        sSQL := sSQL + 'bidsubmitted, bidamount, lfbid, approved_sales, sales_amount, lf_size, finalized_sales, finalized_sales_amount, lf_size_final ';
        sSQL := sSQL +  'from DataEntryView where jobnum =''' + dmCustomApps.vSearchValue + '''' ;
        sql.Add(sSQL);
        Open;
        spcJobID          := FieldValues['ctjobid'];
        sJobno            := dmCustomApps.vSearchValue;
        Close;
      end;
      sCAID             := '0';
      sAction           := 'INSERT';
      btnPost.Enabled   := False;
      btnCancel.Enabled := False;
      btnPrint.Enabled  := False;
      edJobnum.Enabled  := True;
      cbPart.Enabled    := True;
      edJobNum.Properties.ReadOnly  := False;
      cbPart.Properties.ReadOnly    := False;
      cbMainCategory.Enabled        := False;
      cbSubCategory.Enabled         := False;
      memComments.Enabled           := False;
      pnlPricing.Visible            := False;
      pnlDetails.Visible            := False;
      pnlStatus.Visible             := False;
    frmCustomAppsDataEntryForm.ShowModal;
  end;
  finally
    PCTRefreshButton1.Click;
    FreeAndNil(frmCustomAppsDataEntryForm);
  end;
  end;
end;

procedure TfrmSearchResults.FormCreate(Sender: TObject);
begin
  FormRev := '1.1b';
  inherited;
end;

procedure TfrmSearchResults.FormShow(Sender: TObject);
begin
  inherited;

  with dmCustomApps.qrySearchTable do begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM CustomAppsView WHERE JobNum = ''' + sJobNum + '''' );
    Open;
    end;
end;

procedure TfrmSearchResults.gvSearchResultsCustomAppLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmSearchResults.gvSearchResultsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSearchResults.gvSearchResultsDblClick(Sender: TObject);
var  iRecordID, iJobID : Integer;
     sJobNum, sPart, sCAID, sJobID, sAction, sMainCat, sSubCat : String;
begin
  inherited;

//  if not ((pctuser.UserID = 'DonA') or (pctuser.UserID = 'Adam')or (pctuser.SecLvl = 111)) then exit;
  if sCaller = 'Custom App' then begin
      try
    if frmCustomAppsDataEntryForm = nil then
      Application.CreateForm(TfrmCustomAppsDataEntryForm, frmCustomAppsDataEntryForm);

    with frmCustomAppsDataEntryForm do begin
    iRecordID     := gvSearchResults.Controller.SelectedRecords[0].RecordIndex;
    spcJobID      := gvSearchResults.DataController.GetValue(iRecordID, gvSearchResultspcJobID.Index);
    sPart         := gvSearchResults.DataController.GetValue(iRecordID, gvSearchResultsPart.Index);
//    sJobID      := gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppspcJobID.Index);
    sCAID         := gvSearchResults.DataController.GetValue(iRecordID, gvSearchResultsCAID.Index);
    sAction       := 'EDIT';
    sCaller       := frmSearchResults.sCaller;
    sMainCategory := gvSearchResults.DataController.GetValue(iRecordID, gvSearchResultsCAMainCat.Index);
    frmCustomAppsDataEntryForm.ShowModal;
    end;
  finally
    PCTRefreshButton1.Click;
//    PCTResetGrid1.Click;
    FreeAndNil(frmCustomAppsDataEntryForm);
  end;
  end

 else begin

  try
    if frmCustomAppsDataEntryForm = nil then
      Application.CreateForm(TfrmCustomAppsDataEntryForm, frmCustomAppsDataEntryForm);

    with frmCustomAppsDataEntryForm do begin
    iRecordID   := gvSearchResults.Controller.SelectedRecords[0].RecordIndex;
    sJobNum     := gvSearchResults.DataController.GetValue(iRecordID, gvSearchResultsJobNum.Index);
    sPart       := gvSearchResults.DataController.GetValue(iRecordID, gvSearchResultsPart.Index);
    sJobID      := gvSearchResults.DataController.GetValue(iRecordID, gvSearchResultspcJobID.Index);
    sCAID       := gvSearchResults.DataController.GetValue(iRecordID, gvSearchResultsCAID.Index);
    sAction     := 'EDIT';
    sMainCategory := gvSearchResults.DataController.GetValue(iRecordID, gvSearchResultsCAMainCat.Index);
    frmCustomAppsDataEntryForm.ShowModal;
    end;
  finally
    PCTRefreshButton1.Click;
//    PCTResetGrid1.Click;
    FreeAndNil(frmCustomAppsDataEntryForm);
  end;
 end;
end;

procedure TfrmSearchResults.gvSearchResultsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = gvSearchResultsCustomAppLink then AAllow := True else AAllow := False;
  
end;

end.
