unit ufrmSearchResultsForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxCurrencyEdit, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxMemo, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxContainer, StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, dxPSContainerLnk,
  cxHyperLinkEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxPScxExtDBEditorLnks,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, ShelLAPI, dxUIAClasses;

type
  TfrmSearchResultsForm = class(TPCTSecureForm)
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
    JvCaptionPanel1: TJvCaptionPanel;
    grdCustomApps: TcxGrid;
    gvCustomApps: TcxGridDBTableView;
    gvCustomAppsCAID: TcxGridDBColumn;
    gvCustomAppsJobNum: TcxGridDBColumn;
    gvCustomAppsPart: TcxGridDBColumn;
    gvCustomAppsLoggedInBy: TcxGridDBColumn;
    gvCustomAppsLoggedInDate: TcxGridDBColumn;
    gvCustomAppsContractor: TcxGridDBColumn;
    gvCustomAppsJob_Name: TcxGridDBColumn;
    gvCustomAppsJob_Location: TcxGridDBColumn;
    gvCustomAppsSales_Initial: TcxGridDBColumn;
    gvCustomAppsCAMainCat: TcxGridDBColumn;
    gvCustomAppsCASubCat: TcxGridDBColumn;
    gvCustomAppsComments: TcxGridDBColumn;
    gvCustomAppsDescription: TcxGridDBColumn;
    gvCustomAppsPrice: TcxGridDBColumn;
    gvCustomAppsPriceNotes: TcxGridDBColumn;
    gvCustomAppspcJobID: TcxGridDBColumn;
    gvCustomAppsbidsubmitted: TcxGridDBColumn;
    gvCustomAppsbidamount: TcxGridDBColumn;
    gvCustomAppsLFbid: TcxGridDBColumn;
    gvCustomAppsbidresultdate: TcxGridDBColumn;
    gvCustomAppsApproved_Sales: TcxGridDBColumn;
    gvCustomAppsSales_Amount: TcxGridDBColumn;
    gvCustomAppsLF_SIZE: TcxGridDBColumn;
    gvCustomAppsLost_Sales_Date: TcxGridDBColumn;
    gvCustomAppsGreen_Folder_Completed: TcxGridDBColumn;
    gvCustomAppsTarget_Finalized_DT: TcxGridDBColumn;
    gvCustomAppsFinalized_Sales: TcxGridDBColumn;
    gvCustomAppsFinalized_Sales_Amount: TcxGridDBColumn;
    gvCustomAppsLF_Size_Final: TcxGridDBColumn;
    gvCustomAppsPlanned_Shipped_Date: TcxGridDBColumn;
    gvCustomAppsPlanned_Install_Date: TcxGridDBColumn;
    gvCustomAppsShipped: TcxGridDBColumn;
    gvCustomAppsStatusDate: TcxGridDBColumn;
    gvCustomAppsStatusReason: TcxGridDBColumn;
    gvCustomAppsStage: TcxGridDBColumn;
    lvCustomApps: TcxGridLevel;
    pblJobInfo: TJvCaptionPanel;
    gbJobInfo: TGroupBox;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblJobOwner: TLabel;
    lblBuyer: TLabel;
    lblSalesRep: TLabel;
    lblUnits: TLabel;
    lblMarket: TLabel;
    lblcontractor: TLabel;
    lbljobname: TLabel;
    edOwner: TcxDBTextEdit;
    edBuyer: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    edUnits: TcxDBTextEdit;
    cbMarkets: TcxDBComboBox;
    edcontractor: TcxDBTextEdit;
    edJobNum: TcxDBTextEdit;
    cbPart: TcxDBTextEdit;
    edjobname: TcxDBTextEdit;
    gbjobsiteinfo: TGroupBox;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblsuitepobox: TLabel;
    lblstreetname: TLabel;
    lblstreetnum: TLabel;
    lblSiteComments: TLabel;
    edStreetNum: TcxDBTextEdit;
    edCity: TcxDBTextEdit;
    edState: TcxDBTextEdit;
    edZip: TcxDBTextEdit;
    edSuitePOBox: TcxDBTextEdit;
    edStreetName: TcxDBTextEdit;
    memSiteComments: TcxDBMemo;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    btnAddNew: TToolButton;
    gvCustomAppsRoomName: TcxGridDBColumn;
    gvCustomAppsRoomNum: TcxGridDBColumn;
    gvCustomAppsCustomAppLink: TcxGridDBColumn;
    gvCustomAppsReturnedToSales: TcxGridDBColumn;
    gvCustomAppsReturnedReason: TcxGridDBColumn;
    gvCustomAppsReceivedFromSales: TcxGridDBColumn;
    procedure gvCustomAppsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure gvCustomAppsDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure btnAddNewClick(Sender: TObject);
    procedure gvCustomAppsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    sJobNum, sPart, sCAID, sAction, sJobNumFull, sCaller: String;
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmSearchResultsForm: TfrmSearchResultsForm;

implementation

uses
  udmCustomAppsForm, pctUserClass, ufrmCustomAppsDataEntryForm; //ufrmSearchTable,

{$R *.dfm}

procedure TfrmSearchResultsForm.btnAddNewClick(Sender: TObject);
begin
  inherited;

//  if not ((pctuser.UserID = 'DonA') or (pctuser.UserID = 'Adam')or (pctuser.SecLvl = 111)) then exit;
  try
    if frmCustomAppsDataEntryForm = nil then
      Application.CreateForm(TfrmCustomAppsDataEntryForm, frmCustomAppsDataEntryForm);

    with frmCustomAppsDataEntryForm do
    begin
      sCAID             := '0';
      frmCustomAppsDataEntryForm.sAction  := 'INSERT';
      frmCustomAppsDataEntryForm.spcJobID := IntToStr(FJobID); // frmSearchResultsForm.sJobID;
      frmCustomAppsDataEntryForm.sCaller  := ''; //frmSearchResultsForm.sCaller;
      frmCustomAppsDataEntryForm.ShowModal;
    end;
  finally
    PCTRefreshButton1.Click;
//    PCTResetGrid1.Click;
    FreeAndNil(frmCustomAppsDataEntryForm);
  end;
end;

procedure TfrmSearchResultsForm.FormCreate(Sender: TObject);
begin
  FormRev := '0.1n';
  inherited;
end;

procedure TfrmSearchResultsForm.FormShow(Sender: TObject);
begin
  inherited;
//    // Uncomment for test record
//  if sAction <> 'VIEW' then sJobID := '364227';

//  if sJobID = '' then sJobID := '0';

  with dmCustomAppsForm.qryGrid do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM CustomAppsView WHERE pcJobID = ' + IntToStr(FJobID));
    Open;
  end;

  with dmCustomAppsForm.qryJobInfo do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM DataEntryView WHERE ctJobID = ' + IntToStr(FJobID));
    Open;
    sJobNum := VarNullToString(FieldValues['JobNum']);
    sPart   := VarNullToString(FieldValues['Part']);
  end;

 if sPart <> '' then
      sJobNumFull := sJobNum + '-' + sPart
    else
      sJobNumFull:= sJobNum;

  Caption := 'Custom Apps for Job # ''' + sJobNumFull + ''' ';
  PCTExpandAll1.Click;
end;

function TfrmSearchResultsForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmSearchResultsForm.gvCustomAppsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSearchResultsForm.gvCustomAppsDblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;

  try
    if frmCustomAppsDataEntryForm = nil then
      Application.CreateForm(TfrmCustomAppsDataEntryForm, frmCustomAppsDataEntryForm);

    iRecordID   := gvCustomApps.Controller.SelectedRecords[0].RecordIndex;
    frmCustomAppsDataEntryForm.spcJobID := VarToStr(gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppspcJobID.Index));
    frmCustomAppsDataEntryForm.sPart := VarToStr(gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppsPart.Index));
    frmCustomAppsDataEntryForm.sCAID := VarToStr(gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppsCAID.Index));
    frmCustomAppsDataEntryForm.sAction := 'EDIT';
    frmCustomAppsDataEntryForm.sMainCategory := VarToStr(gvCustomApps.DataController.GetValue(iRecordID, gvCustomAppsCAMainCat.Index));
    frmCustomAppsDataEntryForm.sCaller  := sCaller;
    frmCustomAppsDataEntryForm.ShowModal;
  finally
    PCTRefreshButton1.Click;
    FreeAndNil(frmCustomAppsDataEntryForm);
  end;
end;

procedure TfrmSearchResultsForm.gvCustomAppsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvCustomAppsCustomAppLink then AAllow := True;
end;

procedure TfrmSearchResultsForm.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

end.

