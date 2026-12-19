//Title: Main Grid
unit ufrmPDSCustomers;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, cxPC, cxControls, ComCtrls, ImgList, ToolWin,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, DB, uAssocExec,
  dxPScxCommon, ADODB, DateUtils, StrUtils, StdCtrls, cxGraphics,
  cxCustomData, cxVariants, cxCalendar, ExtCtrls, Menus, JvMenus,
  cxGridCustomPopupMenu, cxGridPopupMenu, JvComponent, JvComputerInfoEx,
  uPCTSecureForm, cxStyles, cxFilter, cxData, ShellAPI,
  cxDataStorage, cxEdit, cxDBData, cxTextEdit, cxCurrencyEdit, cxDropDownEdit,
  cxCheckBox, cxDBLookupComboBox, cxHyperLinkEdit, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, PCTRefreshButton, PCTResetGrid, cxCalc, dxSkinsCore,
  dxSkinscxPCPainter, JvComponentBase, JvSystemPopup, cxGridExportLink,
  cxFilterControlDialog, cxDateUtils, cxGridBandedTableView, ActnList, ExtActns,
  JvCreateProcess, uGridOperations, cxMemo, cxContainer,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  System.Actions, dxPScxDBEditorLnks, dxPSTextLnk, dxPScxExtDBEditorLnks,
  cxImageList, dxScrollbarAnnotations, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon;

type
  TfrmPDSCustomers = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnPrintGrid: TToolButton;
    btnPrintPreview: TToolButton;
    btnConfigureReport: TToolButton;
    btnPageSetup: TToolButton;
    Separator2: TToolButton;
    btnCollapseGrid: TToolButton;
    btnExpandGrid: TToolButton;
    Separator3: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    tvPDSCustomers: TcxGridDBTableView;
    lvPDSCustomers: TcxGridLevel;
    grdPDS: TcxGrid;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvPDSCustomersName: TcxGridDBColumn;
    tvPDSCustomersOwner: TcxGridDBColumn;
    tvPDSCustomersOffice_Location: TcxGridDBColumn;
    tvPDSCustomersSales_Person: TcxGridDBColumn;
    tvPDSCustomersNext_Follow_Up: TcxGridDBColumn;
    tvPDSCustomersRanking: TcxGridDBColumn;
    tvPDSCustomersLast_Years_Volume: TcxGridDBColumn;
    tvPDSCustomersStatus: TcxGridDBColumn;
    lblLoadingGrid: TLabel;
    tvPDSCustomers2017_Finalized_Sales: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvPDSCustomersLoggedInBy: TcxGridDBColumn;
    tvPDSCustomersLogInDate: TcxGridDBColumn;
    tvPDSCustomersLastChangedBy: TcxGridDBColumn;
    tvPDSCustomersLastChangeDate: TcxGridDBColumn;
    imgApplication: TImage;
    tvPDSCustomersNotesToAdmin: TcxGridDBColumn;
    tvPDSCustomersLicenseNumber: TcxGridDBColumn;
    tvPDSCustomersLead_Provider: TcxGridDBColumn;
    tvPDSCustomersLead_Category: TcxGridDBColumn;
    tvPDSCustomersLead_Source: TcxGridDBColumn;
    tvPDSCustomersBilling_Terms: TcxGridDBColumn;
    tvPDSCustomersStatusDetail: TcxGridDBColumn;
    JvSystemPopup1: TJvSystemPopup;
    popSystem: TJvPopupMenu;
    About1: TMenuItem;
    tvPDSCustomersID: TcxGridDBColumn;
    tvPDSCustomersCustomer_Type: TcxGridDBColumn;
    tvPDSCustomersJob_Site_Signs_Approved: TcxGridDBColumn;
    tvPDSCustomersLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomersLast_24_mo_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomersActive_Bid_Amount: TcxGridDBColumn;
    tvPDSCustomersActive_Sales_Amount: TcxGridDBColumn;
    tvPDSCustomersLead_Type: TcxGridDBColumn;
    tvPDSCustomersFirstFinalizedSalesDate: TcxGridDBColumn;
    tvPDSCustomersTotalBidAmount: TcxGridDBColumn;
    tvPDSCustomersTotalSalesAmount: TcxGridDBColumn;
    tvPDSCustomersProject_Coord: TcxGridDBColumn;
    tvPDSCustomersTotal_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomersStatus_Note: TcxGridDBColumn;
    tvPDSCustomersArea_Region: TcxGridDBColumn;
    tvPDSCustomersStage_Last_Change_DT: TcxGridDBColumn;
    tvPDSCustomersLastAssignedDate: TcxGridDBColumn;
    tvPDSCustomersPriority: TcxGridDBColumn;
    tvPDSCustomersPermit_Count: TcxGridDBColumn;
    tvPDSCustomersPermit_Sum: TcxGridDBColumn;
    JvCreateProcess: TJvCreateProcess;
    tvPDSCustomersStreet_Number: TcxGridDBColumn;
    tvPDSCustomersStreet_Name: TcxGridDBColumn;
    tvPDSCustomersAddress2: TcxGridDBColumn;
    tvPDSCustomersState: TcxGridDBColumn;
    tvPDSCustomersZip: TcxGridDBColumn;
    tvPDSCustomersPhone: TcxGridDBColumn;
    tvPDSCustomersCurrent_Years_Volume: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    Yellow: TcxStyle;
    Red: TcxStyle;
    tvPDSCustomers2016_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2015_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2014_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2013_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2012_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2011_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2010_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2009_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2008_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2007_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomersRegion: TcxGridDBColumn;
    tvPDSCustomers2019_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2018_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2020_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomersBusinessProfile: TcxGridDBColumn;
    tvPDSCustomers2021_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomers2022_Finalized_Sales: TcxGridDBColumn;
    Orange: TcxStyle;
    tvPDSCustomersSales_Person_Last_Assigned: TcxGridDBColumn;
    tvPDSCustomers2023_Finalized_Sales: TcxGridDBColumn;
    popChangeSortingFormat: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    tvPDSCustomersLast_Posted_Status: TcxGridDBColumn;
    tvPDSCustomersLast_Posted_Stage: TcxGridDBColumn;
    tvPDSCustomersLast_Edit_Date: TcxGridDBColumn;
    tvPDSCustomers2024_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomersDBColumn2017_Finalized_Sales: TcxGridDBColumn;
    tvPDSCustomersTotal_Lost_Bid: TcxGridDBColumn;
    tvPDSCustomersLast_Status_Comment: TcxGridDBColumn;
    tvPDSCustomersLast_Status_Date: TcxGridDBColumn;
    tvPDSCustomersPrimary_Const_Type: TcxGridDBColumn;
    tvPDSCustomersAreas: TcxGridDBColumn;
    tvPDSCustomersProjectValues: TcxGridDBColumn;
    tvPDSCustomersProjectsPerYear: TcxGridDBColumn;
    tvPDSCustomersUsesDesigner: TcxGridDBColumn;
    tvPDSCustomersCompanyFit: TcxGridDBColumn;
    tvPDSCustomersBuyingProfile_Comments: TcxGridDBColumn;
    tvPDSCustomersPrimaryContactID: TcxGridDBColumn;
    tvPDSCustomersSubmit_Proposal_To: TcxGridDBColumn;
    tvPDSCustomersPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvPDSCustomersYearsInBusiness: TcxGridDBColumn;
    tvPDSCustomersShowroomVisit: TcxGridDBColumn;
    tvPDSCustomersAvgCabCost: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    imgLstSortGlyphs: TcxImageList;
    tvPDSCustomersUsesCabs: TcxGridDBColumn;
    tvPDSCustomersUsesSelections: TcxGridDBColumn;
    tvPDSCustomersUsesCounters: TcxGridDBColumn;
    tvPDSCustomersUsesFlooring: TcxGridDBColumn;
    tvPDSCustomersUsesAppliances: TcxGridDBColumn;
    tvPDSCustomersUsesWindowCovers: TcxGridDBColumn;
    tvPDSCustomersServiceComments: TcxGridDBColumn;
    tvPDSCustomersPermitRanking1: TcxGridDBColumn;
    tvPDSCustomersPermitRanking2: TcxGridDBColumn;
    tvPDSCustomersPermitRanking3: TcxGridDBColumn;
    tvPDSCustomersPermitRanking4: TcxGridDBColumn;
    tvPDSCustomersPermitRankingTotal: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvPDSCustomersPDSTargetCustomer: TcxGridDBColumn;
    tvPDSCustomersPrivateTourDate: TcxGridDBColumn;
    tvPDSCustomersLastFollowupComment: TcxGridDBColumn;
    qryPDSCustomers: TADODataSet;
    dsPDSCustomers: TDataSource;
    tvPDSCustomersPDSSalesRep: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    tvPDSCustomersBusinessFolderLink: TcxGridDBColumn;
    procedure btnPrintPreviewClick(Sender: TObject);
    procedure btnCollapseGridClick(Sender: TObject);
    procedure btnExpandGridClick(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure btnPrintGridClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure tvPDSCustomersDblClick(Sender: TObject);
    procedure ExpandAll1Click(Sender: TObject);
    procedure CollapseAll1Click(Sender: TObject);
    procedure cxGrid1DBTableViewContractorsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure FormShow(Sender: TObject);
    procedure Print1Click(Sender: TObject);
    procedure PrintPreview1Click(Sender: TObject);
    procedure PageSetup1Click(Sender: TObject);
    procedure CollapseAll2Click(Sender: TObject);
    procedure ExpandAll2Click(Sender: TObject);
    procedure tvPDSCustomersCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure cxGrid1DBTableViewContractorsLastAssignedDateGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    function GetAddressURL(ACellViewInfo: TcxGridTableDataCellViewInfo): String;
    procedure btnExportClick(Sender: TObject);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure tvPDSCustomersMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure tvPDSCustomersCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure cxGrid1DBTableViewContractorsNext_Follow_UpStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure PCTResetGrid1Click(Sender: TObject);
    procedure tvPDSCustomersPermitRanking1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvPDSCustomersActive_Bid_AmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvPDSCustomersCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);

  private
    { Private declarations }
    HitColumn: Integer;
    dtStartDate, dtStartWeek, dtEndWeek: TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;

  public
    { Public declarations }
    function VarNullToString(varValue: Variant):String;
  end;

var
  frmPDSCustomers: TfrmPDSCustomers;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

implementation

uses ugasBinder, udmPDSCustomers, ufrmLeadsDataEntry;

{$R *.dfm}

//{$DEFINE DEBUG}

procedure TfrmPDSCustomers.FormCreate(Sender: TObject);
begin
  FormRev := '1.e';
  inherited;
  WindowState := wsMaximized;
end;

procedure TfrmPDSCustomers.FormShow(Sender: TObject);
var
  I : Integer;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  try
    qryPDSCustomers.Close;
    qryPDSCustomers.Open;

    tvPDSCustomers.DataController.Filter.BeginUpdate;
    try
      tvPDSCustomers.DataController.Filter.Root.Clear;
      tvPDSCustomers.DataController.Filter.Root.AddItem
            (tvPDSCustomersPDSSalesRep, foNotEqual, NULL, '');
    finally
      tvPDSCustomers.DataController.Filter.Active := True;
      tvPDSCustomers.DataController.Filter.EndUpdate;
    end;

    // set the start date for finalized sales records
    dtStartDate := Date;
    dtStartWeek := StartOfTheWeek(Date);
    dtEndWeek   := dtStartWeek + 7;

    while DayOfTheWeek(dtStartDate) <> daySunday do
      dtStartDate := dtStartDate -1;

    //show visible fields
    if cxTabControl1.TabIndex = 0 then
    begin
      for I := 0 to tvPDSCustomers.ColumnCount - 1 do
      begin
        tvPDSCustomers.Columns[I].Visible := False;
      end;
      tvPDSCustomersName.Visible := True;
      tvPDSCustomersSales_Person.Visible := True;
      tvPDSCustomersPDSSalesRep.Visible := True;
      tvPDSCustomersNext_Follow_Up.Visible := True;
      tvPDSCustomersPermitRankingTotal.Visible := True;
      tvPDSCustomersPDSTargetCustomer.Visible := True;
      tvPDSCustomersPrivateTourDate.Visible := True;

      tvPDSCustomersPermitRanking1.Visible := True;
      tvPDSCustomersPermitRanking2.Visible := True;
      tvPDSCustomersPermitRanking3.Visible := True;
      tvPDSCustomersPermitRanking4.Visible := True;
      tvPDSCustomersPermitRankingTotal.Visible := True;

      tvPDSCustomersActive_Bid_Amount.Visible := True;
      tvPDSCustomersActive_Sales_Amount.Visible := True;
      tvPDSCustomersLast_24_mo_Finalized_Sales.Visible := True;
      tvPDSCustomersLastFollowupComment.Visible := True;
      tvPDSCustomersBusinessFolderLink.Visible := True;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPDSCustomers.btnPrintPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(true, nil);
end;

procedure TfrmPDSCustomers.btnCollapseGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(lvPDSCustomers.GridView).ViewData.Collapse(true);
end;

procedure TfrmPDSCustomers.btnExpandGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(lvPDSCustomers.GridView).ViewData.Expand(true);
end;

procedure TfrmPDSCustomers.btnConfigureReportClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.DesignReport(nil);
end;

procedure TfrmPDSCustomers.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmPDSCustomers.btnPrintGridClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True,nil,nil);
end;

procedure TfrmPDSCustomers.PCTResetGrid1Click(Sender: TObject);
var i : integer;
begin
  inherited;
  if cxtabcontrol1.Tabindex = 0 then
  begin

    for I := 0 to (grdPDS.ActiveView as TcxGridDBTableView).ColumnCount - 1 do
    begin
       if (grdPDS.ActiveView as TcxGridDBTableView).Columns[i].HeaderGlyph <> Nil then
       begin
         (grdPDS.ActiveView as TcxGridDBTableView).Columns[i].HeaderGlyph := Nil;
         (grdPDS.ActiveView as TcxGridDBTableView).Columns[i].tag := 0;
       end;
       Next;
    end;
  end;
end;

procedure TfrmPDSCustomers.tvPDSCustomersActive_Bid_AmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '$0' then AText := '';
end;

procedure TfrmPDSCustomers.cxGrid1DBTableViewContractorsLastAssignedDateGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
var SelectedID: String;
begin
  inherited;
end;

procedure TfrmPDSCustomers.tvPDSCustomersMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight) then begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        popChangeSortingFormat.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmPDSCustomers.cxGrid1DBTableViewContractorsNext_Follow_UpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[tvPDSCustomersNext_Follow_Up.Index] < Date then AStyle := dmPDSCustomers.cxStyle2;
  if ARecord.Values[tvPDSCustomersNext_Follow_Up.Index] = Date then AStyle := dmPDSCustomers.cxStyle3;
end;

procedure TfrmPDSCustomers.tvPDSCustomersPermitRanking1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0' then AText := '';
end;

function TfrmPDSCustomers.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmPDSCustomers.ExpandAll1Click(Sender: TObject);
begin
  inherited;
  btnExpandGrid.Click;
end;

procedure TfrmPDSCustomers.CollapseAll1Click(Sender: TObject);
begin
  inherited;
  btnCollapseGrid.Click;
end;

function TfrmPDSCustomers.GetAddressURL(ACellViewInfo: TcxGridTableDataCellViewInfo): String;
var
  I: Integer;
  sStAddress, sCity, sStreetNum, sStreetName : String;
  iRecordID: Integer;
  iJob_LocationIndex, iStreet_NumIndex, iStreet_NameIndex : Integer;
begin

  sStreetName := ACellViewInfo.DisplayValue;
  if sStreetName = '' then
    exit;  //no address for the map

  iJob_LocationIndex:= -1;
  for I := 0 to TcxGridDBTableView(ACellViewInfo.GridView).ColumnCount - 1 do begin    // Iterate
    if UpperCase(TcxGridDBTableView(ACellViewInfo.GridView).Columns[I].DataBinding.FieldName) = 'JOB_LOCATION' then begin
      iJob_LocationIndex:= I;
      break;
    end;
  end;    // for
  if iJob_LocationIndex = -1 then begin
    Result:= '';
    exit;
  end;

  iStreet_NumIndex:= -1;
  for I := 0 to TcxGridDBTableView(ACellViewInfo.GridView).ColumnCount - 1 do begin    // Iterate
    if UpperCase(TcxGridDBTableView(ACellViewInfo.GridView).Columns[I].DataBinding.FieldName) = 'STREET_NUM' then begin
      iStreet_NumIndex:= I;
      break;
    end;
  end;    // for
  if iStreet_NumIndex = -1 then begin
    Result:= '';
    exit;
  end;

  iStreet_NameIndex:= -1;
  for I := 0 to TcxGridDBTableView(ACellViewInfo.GridView).ColumnCount - 1 do begin    // Iterate
    if UpperCase(TcxGridDBTableView(ACellViewInfo.GridView).Columns[I].DataBinding.FieldName) = 'STREET_NAME' then begin
      iStreet_NameIndex:= I;
      break;
    end;
  end;    // for
  if iStreet_NameIndex = -1 then begin
    Result:= '';
    exit;
  end;

  //get address info, the create a google map URL for it.

  iRecordID:= ACellViewInfo.GridView.DataController.FocusedRecordIndex;
  sCity:= ACellViewInfo.GridView.DataController.GetDisplayText(iRecordID, iJob_LocationIndex);
  sStreetNum := ACellViewInfo.GridView.DataController.GetDisplayText(iRecordID, iStreet_NumIndex);
  sStreetName := ACellViewInfo.GridView.DataController.GetDisplayText(iRecordID, iStreet_NameIndex);

  sStreetNum := Trim(sStreetNum);
  sStreetName := Trim(sStreetName);
  sCity:= Trim(sCity);
  sStreetNum:= StringReplace(sStreetNum,' ','+',[rfReplaceAll]);
  sStreetNum:= StringReplace(sStreetNum,' ','+',[rfReplaceAll]);
  sStreetNum:= StringReplace(sStreetNum,' ','+',[rfReplaceAll]);
  sStreetName:= StringReplace(sStreetName,' ','+',[rfReplaceAll]);
  sStreetName:= StringReplace(sStreetName,'  ','+',[rfReplaceAll]);
  sStreetName:= StringReplace(sStreetName,'   ','+',[rfReplaceAll]);
  sCity:= StringReplace(sCity,' ','+',[rfReplaceAll]);
  sCity:= StringReplace(sCity,'  ','+',[rfReplaceAll]);
  sCity:= StringReplace(sCity,'   ','+',[rfReplaceAll]);
  sStAddress:= sStreetNum + ' ' + sStreetName + ',';
  sCity:= '+' + sCity + ',';
  Result:= 'http://maps.google.com/maps?oi=map&q=' + sStAddress + sCity + '+CA'
end;

procedure TfrmPDSCustomers.cxGrid1DBTableViewContractorsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(lvPDSCustomers.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPDSCustomers.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPDSCustomers.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvPDSCustomers.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPDSCustomers.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPDSCustomers.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvPDSCustomers.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPDSCustomers.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPDSCustomers.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    T := EndDateOfQuarter(V1, True);
    V := EndDateOfQuarter(V2, True);
    if T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end
  //group by year
  else if (TcxGridDBTableView(lvPDSCustomers.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPDSCustomers.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPDSCustomers.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  else if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := 1
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmPDSCustomers.tvPDSCustomersDblClick(Sender: TObject);
var
  RecordID, iContractorID: Integer;
  FContractor : string;
  FSelectedContractor: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvPDSCustomers.Controller.SelectedRecordCount < 1 then exit;

  RecordID := tvPDSCustomers.Controller.SelectedRecords[0].RecordIndex;
  FSelectedContractor := tvPDSCustomers.DataController.GetValue(RecordID, tvPDSCustomersName.Index);
  iContractorID := tvPDSCustomers.DataController.GetValue(RecordID, tvPDSCustomersID.Index);
  FContractor := tvPDSCustomers.DataController.GetValue(RecordID, tvPDSCustomersName.Index);
  try
    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);
      frmLeadsDataEntry.SelectedContractor := FSelectedContractor;
      frmLeadsDataEntry.iContractorID := iContractorID;
      frmLeadsDataEntry.sContractor := FContractor;
//      frmLeadsDataEntry.PCTorPDS := 'PDS';
      frmLeadsDataEntry.ShowModal;
  finally
    FreeAndNil(frmLeadsDataEntry);
  end;
    PCTRefreshButton1.Click;
    Screen.Cursor := crArrow;
end;

procedure TfrmPDSCustomers.Print1Click(Sender: TObject);
begin
  inherited;
  btnPrintGrid.Click;
end;

procedure TfrmPDSCustomers.PrintPreview1Click(Sender: TObject);
begin
  inherited;
  btnPrintPreview.Click;
end;

procedure TfrmPDSCustomers.PageSetup1Click(Sender: TObject);
begin
  inherited;
  btnPageSetup.Click;
end;

procedure TfrmPDSCustomers.CollapseAll2Click(Sender: TObject);
begin
  inherited;
  btnCollapseGrid.Click;
end;

procedure TfrmPDSCustomers.ExpandAll2Click(Sender: TObject);
begin
  inherited;
  btnExpandGrid.Click;
end;

procedure TfrmPDSCustomers.btnExportClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;

  if SaveDialog1.Execute then
    ExportGridToExcel(SaveDialog1.FileName, grdPDS, False, True, True, 'xls');

  Screen.Cursor := crDefault;
end;

procedure TfrmPDSCustomers.tvPDSCustomersCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  sFolderName : String;
begin
  inherited;
  if ACellViewInfo.Item.Name <> 'tvPDSCustomersBusinessFolderLink' then exit;

  iRecordID := tvPDSCustomers.Controller.SelectedRecords[0].RecordIndex;
  sFolderName := tvPDSCustomers.DataController.GetValue(iRecordID, tvPDSCustomersBusinessFolderLink.Index);
  if DirectoryExists(sFolderName) then
  begin
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
  end;
end;

procedure TfrmPDSCustomers.tvPDSCustomersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPDSCustomers.tvPDSCustomersCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvPDSCustomers.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 1
      if (TcxGridDBTableView(lvPDSCustomers.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end //else
    end
    // by month tag = 2
    else if (TcxGridDBTableView(lvPDSCustomers.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end //else

    end
    // by quarter Tag=4
    else if (TcxGridDBTableView(lvPDSCustomers.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))

    end
    // by year Tag=3
    else if (TcxGridDBTableView(lvPDSCustomers.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;    // for
end;

procedure TfrmPDSCustomers.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvPDSCustomers.GridView);
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
end;

procedure TfrmPDSCustomers.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvPDSCustomers.GridView);
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
end;

procedure TfrmPDSCustomers.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvPDSCustomers.GridView);
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
end;

procedure TfrmPDSCustomers.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  AViewInfo: TcxGridTableCellViewInfo;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvPDSCustomers.GridView);
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
end;

procedure TfrmPDSCustomers.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvPDSCustomers.GridView);
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
end;

function TfrmPDSCustomers.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

function TfrmPDSCustomers.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
begin
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

function TfrmPDSCustomers.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmPDSCustomers.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

end.
