unit ufrmConstructionHoldJobs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxTextEdit,
  cxDBLookupComboBox, cxCurrencyEdit, cxImageComboBox, cxCalendar,
  cxDropDownEdit, cxMemo, cxHyperLinkEdit, System.StrUtils, PCTExpandAll,
  Vcl.ComCtrls, PCTCollapseAll, Vcl.ToolWin, Vcl.ExtCtrls;

type
  TfrmConstructionHoldJobs = class(TForm)
    qryHold: TFDQuery;
    dsHold: TDataSource;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvID: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvJob_Name: TcxGridDBColumn;
    tvOwner: TcxGridDBColumn;
    tvSales_Initial: TcxGridDBColumn;
    tvFinal_Field_Measure: TcxGridDBColumn;
    tvCommitted_Delivery_Date: TcxGridDBColumn;
    tvSite_Ready_Date: TcxGridDBColumn;
    tvShipped: TcxGridDBColumn;
    tvpd_Release: TcxGridDBColumn;
    tvRoleJobSuper: TcxGridDBColumn;
    tvpd_Plan: TcxGridDBColumn;
    tvpd_ApprovedSiteIssues: TcxGridDBColumn;
    tvpd_Comments: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    tvGreen_Folder_Completed: TcxGridDBColumn;
    tvFinalized_Sales: TcxGridDBColumn;
    tvFinalized_Sales_Amount: TcxGridDBColumn;
    tvLF_Size_Final: TcxGridDBColumn;
    tvPlanned_Install_Date: TcxGridDBColumn;
    tvMfg_Start: TcxGridDBColumn;
    tvScheduled_For_Measure: TcxGridDBColumn;
    tvLot_Num: TcxGridDBColumn;
    tvpd_DaysStartCommit: TcxGridDBColumn;
    tvpd_JobContact: TcxGridDBColumn;
    tvpd_pctPM: TcxGridDBColumn;
    tvpd_BuildSequence: TcxGridDBColumn;
    tvpd_SelectionsNeeded: TcxGridDBColumn;
    tvpd_ProposalSent: TcxGridDBColumn;
    tvpd_SelectionsStage: TcxGridDBColumn;
    tvpd_CustomerApproval: TcxGridDBColumn;
    tvpd_BuyerNotification: TcxGridDBColumn;
    tvpd_SelectionsAuth: TcxGridDBColumn;
    tvpd_DrawingsAuth: TcxGridDBColumn;
    tvpd_SelectorRev: TcxGridDBColumn;
    tvpd_PricingRev: TcxGridDBColumn;
    tvpd_DrawingsRev: TcxGridDBColumn;
    tvLinkToMeasure: TcxGridDBColumn;
    tvCommitted_Delivery_Qualifier: TcxGridDBColumn;
    tvPreSched_Notes: TcxGridDBColumn;
    tvRequest_New_CDD: TcxGridDBColumn;
    tvDaysBetween_CommitSite: TcxGridDBColumn;
    tvLot_Status: TcxGridDBColumn;
    tvCabinet_Delivery: TcxGridDBColumn;
    tvpd_POApproval: TcxGridDBColumn;
    tvpd_ApprovedSelSent: TcxGridDBColumn;
    tvRevisedCom_Delivery_Qualifier: TcxGridDBColumn;
    tvVersion: TcxGridDBColumn;
    tvBaseContractAmount: TcxGridDBColumn;
    tvHasStructuralOptions: TcxGridDBColumn;
    tvStructuralOptions: TcxGridDBColumn;
    tvpd_WeeksTillComm: TcxGridDBColumn;
    tvLastLoggedInBy: TcxGridDBColumn;
    tvpd_Scheduling_Comments: TcxGridDBColumn;
    tvServices: TcxGridDBColumn;
    tvElevation: TcxGridDBColumn;
    tvJobName: TcxGridDBColumn;
    tvStreet_Num: TcxGridDBColumn;
    tvStreetName: TcxGridDBColumn;
    tvSuitePOBox: TcxGridDBColumn;
    tvCity: TcxGridDBColumn;
    tvState: TcxGridDBColumn;
    tvZip: TcxGridDBColumn;
    tvJobFolderLink: TcxGridDBColumn;
    tvNextFollowUp: TcxGridDBColumn;
    tvApplianceStage: TcxGridDBColumn;
    tvCounterTopStage: TcxGridDBColumn;
    tvTileStage: TcxGridDBColumn;
    tvWoodStage: TcxGridDBColumn;
    tvCarpetStage: TcxGridDBColumn;
    tvWindowStage: TcxGridDBColumn;
    tvApplianceLotStatus: TcxGridDBColumn;
    tvCounterTopLotStatus: TcxGridDBColumn;
    tvTileLotStatus: TcxGridDBColumn;
    tvWoodLotStatus: TcxGridDBColumn;
    tvCarpetLotStatus: TcxGridDBColumn;
    tvWindowLotStatus: TcxGridDBColumn;
    tvLastComment: TcxGridDBColumn;
    tvApprovedSales: TcxGridDBColumn;
    tvContractorID: TcxGridDBColumn;
    tvpd_ConstructionReleaseBy: TcxGridDBColumn;
    tvpd_ConstructionReleaseDate: TcxGridDBColumn;
    tvFieldMeasureWeeks: TcxGridDBColumn;
    tvSelectionCutOffWeeks: TcxGridDBColumn;
    tvCalcScheduledFieldMeasure: TcxGridDBColumn;
    tvCalcScheduledSelectionCutOff: TcxGridDBColumn;
    tvpd_BuilderApproval: TcxGridDBColumn;
    tvProjectName: TcxGridDBColumn;
    tvWeekFromSelectionCutOff: TcxGridDBColumn;
    tvpd_ConstructionStatus: TcxGridDBColumn;
    tvLayout: TcxGridDBColumn;
    tvGarageLocation: TcxGridDBColumn;
    tvCabOptionsVersion: TcxGridDBColumn;
    tvAppSinkCTVersion: TcxGridDBColumn;
    tvTheRealSelectionStatus: TcxGridDBColumn;
    tvIgnoreSelectionHold: TcxGridDBColumn;
    tvDeliveryStage: TcxGridDBColumn;
    tvBuildingNumber: TcxGridDBColumn;
    tvWeeksFromPOCompleteCommittedDelivery: TcxGridDBColumn;
    tvWeeksFromGFCCommittedDelivery: TcxGridDBColumn;
    tvDaysBetweenSiteReadyCommitted: TcxGridDBColumn;
    tvPlanName: TcxGridDBColumn;
    tvUnitName: TcxGridDBColumn;
    tvStorageToCommit: TcxGridDBColumn;
    tvPlan: TcxGridDBColumn;
    tvWeeksFromCommitted: TcxGridDBColumn;
    tvWeeksFromSiteReady: TcxGridDBColumn;
    tvDaysBetweenCalcScheduledFieldMeasure: TcxGridDBColumn;
    tvLogInDate: TcxGridDBColumn;
    tvPCONumber: TcxGridDBColumn;
    tvMarketingName: TcxGridDBColumn;
    tvPCOCompleteDate: TcxGridDBColumn;
    tvLateChangeStatus: TcxGridDBColumn;
    tvSelectionsComplete: TcxGridDBColumn;
    tvSelectionsReceived: TcxGridDBColumn;
    tvFieldMeasureBooks: TcxGridDBColumn;
    tvApprovedDrawings: TcxGridDBColumn;
    tvSelector: TcxGridDBColumn;
    tvBillingSheet: TcxGridDBColumn;
    tvMasterCabinetFile: TcxGridDBColumn;
    tvMasterContract: TcxGridDBColumn;
    tvAppliancePlumbingCounters: TcxGridDBColumn;
    tvDeliveryDayOfWeek: TcxGridDBColumn;
    tvVersionOld: TcxGridDBColumn;
    tvFinalVersionDate: TcxGridDBColumn;
    tvBuilderContractAmount: TcxGridDBColumn;
    tvContractAddendumID: TcxGridDBColumn;
    tvPlanOverallStatus: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styGreen: TcxStyle;
    styRed: TcxStyle;
    styYellow: TcxStyle;
    styPurple: TcxStyle;
    styOrange: TcxStyle;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure tvCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPCONumberStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvTheRealSelectionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvpd_POApprovalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvHasStructuralOptionsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvLateChangeStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFinal_Field_MeasureStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWeekFromSelectionCutOffStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFinalized_SalesStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvpd_BuilderApprovalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvRevisedCom_Delivery_QualifierStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDaysBetweenSiteReadyCommittedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvRequest_New_CDDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConstructionHoldJobs: TfrmConstructionHoldJobs;

implementation

{$R *.dfm}

uses udmSalesDashBoard;

procedure TfrmConstructionHoldJobs.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmConstructionHoldJobs.FormShow(Sender: TObject);
begin
  qryHold.Close;
  qryHold.Open();
end;

procedure TfrmConstructionHoldJobs.tvCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ARecord.Values[tvMfg_Start.Index] > ARecord.Values[AItem.Index] then AStyle := styRed;
end;

procedure TfrmConstructionHoldJobs.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmConstructionHoldJobs.tvDaysBetweenSiteReadyCommittedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  iDays: integer;
begin
  inherited;
  iDays := StrToIntDef(VarToStr(ARecord.Values[Aitem.Index]),0);
  if iDays < 0 then AStyle := styRed;
end;

procedure TfrmConstructionHoldJobs.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmConstructionHoldJobs.tvFinalized_SalesStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ScheduledSelection: String;
  FinalSales: String;
  dtToday, dtScheduledFieldMeasure: String;
begin
  inherited;
  FinalSales := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcScheduledSelectionCutOff');
  ScheduledSelection := VarToStr(ARecord.Values[Column.Index]);

  if Length(FinalSales) > 0 then exit;
  if Length(ScheduledSelection) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtScheduledFieldMeasure := FormatDateTime('yyyymmdd',StrToDate(ScheduledSelection));
  if dtScheduledFieldMeasure < dtToday then aStyle := styRed;
end;

procedure TfrmConstructionHoldJobs.tvFinal_Field_MeasureStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ScheduledFieldMeasure: String;
  FinalFieldMeasure: String;
  dtToday, dtScheduledFieldMeasure: String;
begin
  inherited;
  FinalFieldMeasure := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcScheduledFieldMeasure');
  ScheduledFieldMeasure := VarToStr(ARecord.Values[Column.Index]);

  if Length(FinalFieldMeasure) > 0 then exit;
  if Length(ScheduledFieldMeasure) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtScheduledFieldMeasure := FormatDateTime('yyyymmdd',StrToDate(ScheduledFieldMeasure));
  if dtScheduledFieldMeasure < dtToday then aStyle := styRed;
end;

procedure TfrmConstructionHoldJobs.tvHasStructuralOptionsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOptions: String;
begin
  inherited;
  sOptions := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(sOptions, 'True')) then aStyle := styGreen;
  if (ContainsText(sOptions, 'False')) then aStyle := styRed;
end;

procedure TfrmConstructionHoldJobs.tvLateChangeStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(cellValue) = 0 then exit;
  if not(ContainsText(cellValue,'Complete')) then aStyle := styRed;
end;

procedure TfrmConstructionHoldJobs.tvPCONumberStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
  Column: TcxCustomGridTableItem;
  Completed: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(cellValue) = 0 then exit;

  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('PlanOverallStatus');
  Completed := VarToStr(ARecord.Values[Column.Index]);

  if ContainsText(Completed,'Approved') then
    AStyle := styGreen
  else
    AStyle := styRed;
end;

procedure TfrmConstructionHoldJobs.tvpd_BuilderApprovalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ScheduledSelection: String;
  FinalSales: String;
  dtToday, dtScheduledFieldMeasure: String;
begin
  inherited;
  FinalSales := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcScheduledSelectionCutOff');
  ScheduledSelection := VarToStr(ARecord.Values[Column.Index]);

  if Length(FinalSales) > 0 then exit;
  if Length(ScheduledSelection) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtScheduledFieldMeasure := FormatDateTime('yyyymmdd',StrToDate(ScheduledSelection));
  if dtScheduledFieldMeasure < dtToday then aStyle := styRed;
end;

procedure TfrmConstructionHoldJobs.tvpd_POApprovalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ScheduledSelection: String;
  POPosted: String;
  dtToday, dtScheduledFieldMeasure: String;
begin
  inherited;
  POPosted := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcScheduledSelectionCutOff');
  ScheduledSelection := VarToStr(ARecord.Values[Column.Index]);

  if Length(POPosted) > 0 then exit;
  if Length(ScheduledSelection) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtScheduledFieldMeasure := FormatDateTime('yyyymmdd',StrToDate(ScheduledSelection));
  if dtScheduledFieldMeasure < dtToday then aStyle := styRed;
end;

procedure TfrmConstructionHoldJobs.tvRequest_New_CDDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sNew, sCurr : String;
begin
  inherited;
  sNew  := VarToStr(ARecord.Values[tvRequest_New_CDD.Index]);
  sCurr := VarToStr(ARecord.Values[tvSite_Ready_Date.Index]);

  if sNew = '' then begin
    Exit;
  end
  else
  if (sNew <> sCurr) AND (sNew <> '1/1/1900') then AStyle := styPurple;
end;

procedure TfrmConstructionHoldJobs.tvRevisedCom_Delivery_QualifierStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sNew, sCurr : String;
begin
  inherited;
  sNew  := VarToStr(ARecord.Values[tvRevisedCom_Delivery_Qualifier.Index]);
  sCurr := VarToStr(ARecord.Values[tvCommitted_Delivery_Qualifier.Index]);

  if sNew = '' then begin
    Exit;
  end
  else
  if (sNew <> sCurr) then AStyle := styPurple;
end;

procedure TfrmConstructionHoldJobs.tvSite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sSite : String;
  dComm, dSite: TDateTime;
begin
  inherited;
  sComm     := VarToStr(ARecord.Values[tvCommitted_Delivery_Date.Index]);
  sSite     := VarToStr(ARecord.Values[tvSite_Ready_Date.Index]);
  if ((sComm <> '') AND (sSite <> '')) then
  begin
    dComm  := StrToDate(sComm);
    dSite  := StrToDate(sSite);
    if dSite > dComm then AStyle := styRed;
  end;
end;

procedure TfrmConstructionHoldJobs.tvTheRealSelectionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Hold: String;
begin
  inherited;
  Hold := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(Hold, 'Hold')) then aStyle := styRed;
  if (ContainsText(Hold, 'Complete')) then aStyle := styGreen;
  if (ContainsText(Hold, 'Ignore')) then aStyle := styYellow;
end;

procedure TfrmConstructionHoldJobs.tvWeekFromSelectionCutOffStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Weeks: String;
begin
  inherited;
  Weeks := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(Weeks,'999') then
    AStyle := styGreen
  else
  begin
    if (ContainsText(Weeks,'-')) or (Weeks = '0') then
      AStyle := styRed
    else
    if (Weeks = '1') then
      AStyle := styOrange
    else
    if (Weeks = '2') or (Weeks = '3') then
      AStyle := styYellow;
  end;
end;

end.
