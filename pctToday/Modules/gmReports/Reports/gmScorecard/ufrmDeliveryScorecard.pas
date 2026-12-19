unit ufrmDeliveryScorecard;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, upctsecureform, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxgridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  cxMemo, cxCurrencyEdit, cxContainer, cxLabel, cxPC, cxDateUtils, DateUtils, cxVariants,
  cxCalendar, cxCheckBox, cxMaskEdit, cxDropDownEdit,cxGridExportLink,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk, IniFiles,
  dxScrollbarAnnotations, dxPSLbxLnk, dxPSImgLnk, System.StrUtils,
  dxPScxExtDBEditorLnks, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, Data.Win.ADODB, dxUIAClasses, dxPScxEditorLnks;

type
  TfrmDeliveryScorecard = class(TPCTSecureForm)
    grdScoreCard: TcxGrid;
    tvDeliveryScorecard: TcxGridDBTableView;
    lvDelivery: TcxGridLevel;
    tvDeliveryScorecardJobID: TcxGridDBColumn;
    tvDeliveryScorecardType: TcxGridDBColumn;
    tvDeliveryScorecardJobNum: TcxGridDBColumn;
    tvDeliveryScorecardPart: TcxGridDBColumn;
    tvDeliveryScorecardSales_Class: TcxGridDBColumn;
    tvDeliveryScorecardJob_Name: TcxGridDBColumn;
    tvDeliveryScorecardSales_Initial: TcxGridDBColumn;
    tvDeliveryScorecardCommitted_Delivery_Date: TcxGridDBColumn;
    tvDeliveryScorecardCommitted_Delivery_Complete: TcxGridDBColumn;
    tvDeliveryScorecardSite_Ready_Date: TcxGridDBColumn;
    tvDeliveryScorecardLF_Size_Final: TcxGridDBColumn;
    tvDeliveryScorecardMfg_Start: TcxGridDBColumn;
    tvDeliveryScorecardComplete: TcxGridDBColumn;
    tvDeliveryScorecardCompletePercent: TcxGridDBColumn;
    tvDeliveryScorecardCheck_Sales: TcxGridDBColumn;
    tvDeliveryScorecardCheck_Mfg: TcxGridDBColumn;
    tvDeliveryScorecardCheck_OS: TcxGridDBColumn;
    tvDeliveryScorecardPercent_Sales: TcxGridDBColumn;
    tvDeliveryScorecardPercent_Mfg: TcxGridDBColumn;
    tvDeliveryScorecardPercent_OS: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdScoreCardPopupMenu1: TcxGridPopupMenu;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxStyle1: TcxStyle;
    cxTabControl1: TcxTabControl;
    tvDeliveryScorecardContractor: TcxGridDBColumn;
    tvDeliveryScorecardJob_Location: TcxGridDBColumn;
    tvDeliveryScorecardCommitted_CabInstall: TcxGridDBColumn;
    tvDeliveryScorecardInstallScorecardDate: TcxGridDBColumn;
    tvDeliveryScorecardScore_LoggedInBy: TcxGridDBColumn;
    tvDeliveryScorecardScore_LoggedInDate: TcxGridDBColumn;
    tvDeliveryScorecardMissing_Items: TcxGridDBColumn;
    tvDeliveryScorecardMissing_Comments: TcxGridDBColumn;
    tvDeliveryScorecardMissing_Reasons: TcxGridDBColumn;
    tvInstallScorecard: TcxGridDBTableView;
    tvInstallScorecardID: TcxGridDBColumn;
    tvInstallScorecardJobNum: TcxGridDBColumn;
    tvInstallScorecardPart: TcxGridDBColumn;
    tvInstallScorecardSales_Class: TcxGridDBColumn;
    tvInstallScorecardJob_Name: TcxGridDBColumn;
    tvInstallScorecardSales_Initial: TcxGridDBColumn;
    tvInstallScorecardCommitted_Delivery_Date: TcxGridDBColumn;
    tvInstallScorecardCommitted_CabInstall: TcxGridDBColumn;
    tvInstallScorecardInstallScorecardDate: TcxGridDBColumn;
    tvInstallScorecardLF_Size_Final: TcxGridDBColumn;
    tvInstallScorecardComplete: TcxGridDBColumn;
    tvInstallScorecardCompletePercent: TcxGridDBColumn;
    tvInstallScorecardInstallScoredBy: TcxGridDBColumn;
    tvInstallScorecardInstallScoredDate: TcxGridDBColumn;
    tvInstallScorecardCheck_Sales: TcxGridDBColumn;
    tvInstallScorecardCheck_Mfg: TcxGridDBColumn;
    tvInstallScorecardCheck_OS: TcxGridDBColumn;
    tvInstallScorecardPercent_Sales: TcxGridDBColumn;
    tvInstallScorecardPercent_Mfg: TcxGridDBColumn;
    tvInstallScorecardPercent_OS: TcxGridDBColumn;
    tvInstallScorecardMissing_Items: TcxGridDBColumn;
    tvInstallScorecardMissing_Comments: TcxGridDBColumn;
    tvInstallScorecardMissing_Reasons: TcxGridDBColumn;
    tvInstallScorecardSite_Ready_Date: TcxGridDBColumn;
    tvInstallScorecardMfg_Start: TcxGridDBColumn;
    tvInstallScorecardType: TcxGridDBColumn;
    tvPunchlistScorecard: TcxGridDBTableView;
    tvPunchlistScorecardID: TcxGridDBColumn;
    tvPunchlistScorecardJobNum: TcxGridDBColumn;
    tvPunchlistScorecardPart: TcxGridDBColumn;
    tvPunchlistScorecardSales_Class: TcxGridDBColumn;
    tvPunchlistScorecardContractor: TcxGridDBColumn;
    tvPunchlistScorecardJob_Name: TcxGridDBColumn;
    tvPunchlistScorecardJob_Location: TcxGridDBColumn;
    tvPunchlistScorecardSales_Initial: TcxGridDBColumn;
    tvPunchlistScorecardCommitted_Delivery_Date: TcxGridDBColumn;
    tvPunchlistScorecardClosed_by_Delivery: TcxGridDBColumn;
    tvPunchlistScorecardCommitted_CabInstall: TcxGridDBColumn;
    tvPunchlistScorecardInstallScorecardDate: TcxGridDBColumn;
    tvPunchlistScorecardLF_Size_Final: TcxGridDBColumn;
    tvPunchlistScorecardComplete: TcxGridDBColumn;
    tvPunchlistScorecardCompletePercent: TcxGridDBColumn;
    tvPunchlistScorecardPunchlistScoredBy: TcxGridDBColumn;
    tvPunchlistScorecardPunchlistScoredDate: TcxGridDBColumn;
    tvPunchlistScorecardCheck_Sales: TcxGridDBColumn;
    tvPunchlistScorecardCheck_Mfg: TcxGridDBColumn;
    tvPunchlistScorecardCheck_OS: TcxGridDBColumn;
    tvPunchlistScorecardPercent_Sales: TcxGridDBColumn;
    tvPunchlistScorecardPercent_Mfg: TcxGridDBColumn;
    tvPunchlistScorecardPercent_OS: TcxGridDBColumn;
    tvPunchlistScorecardMissing_Items: TcxGridDBColumn;
    tvPunchlistScorecardMissing_Comments: TcxGridDBColumn;
    tvPunchlistScorecardMissing_Reasons: TcxGridDBColumn;
    tvPunchlistScorecardType: TcxGridDBColumn;
    tvPunchlistScorecardPunch_Inst_CommitDate: TcxGridDBColumn;
    tvInstallScorecardInstallCrew: TcxGridDBColumn;
    tvDeliveryScorecardInstallCrew: TcxGridDBColumn;
    tvPunchlistScorecardInstallCrew: TcxGridDBColumn;
    tvInstallScorecardComplete_Punchlist: TcxGridDBColumn;
    tvInstallScorecardCompletePercent_Punchlist: TcxGridDBColumn;
    tvPunchlistScorecardPunch_Inst_CompleteDate: TcxGridDBColumn;
    tvPunchlistScorecardMissing_Items_Install: TcxGridDBColumn;
    tvPunchlistScorecardMissing_Comments_Install: TcxGridDBColumn;
    tvPunchlistScorecardMissing_Reasons_Install: TcxGridDBColumn;
    tvInstallScorecardPercent_Sales_Punchlist: TcxGridDBColumn;
    tvInstallScorecardPercent_Mfg_Punchlist: TcxGridDBColumn;
    tvInstallScorecardPercent_OS_Punchlist: TcxGridDBColumn;
    tvPunchlistScorecardPercent_Cust: TcxGridDBColumn;
    tvPunchlistScorecardCheck_Customer: TcxGridDBColumn;
    tvInstallScorecardConstruction_Type: TcxGridDBColumn;
    tvInstallScorecardErrorCount: TcxGridDBColumn;
    tvDeliveryScorecardErrorCount: TcxGridDBColumn;
    tvPunchlistScorecardErrorCount: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    tvPunchlistScorecardLast_WO_Completed: TcxGridDBColumn;
    tvPunchlistScorecardWO_Completed: TcxGridDBColumn;
    tvPunchlistScorecardLast_WO_Delivered: TcxGridDBColumn;
    tvPunchlistScorecardWO_Delivered: TcxGridDBColumn;
    tvPunchlistScorecardAddress: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton9: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnUpload: TToolButton;
    btnViewDocs: TToolButton;
    btnDateRange: TToolButton;
    btnExportToExcel: TToolButton;
    ToolButton6: TToolButton;
    lblDateRange: TcxLabel;
    ToolButton5: TToolButton;
    cbScorecard: TcxComboBox;
    tvInstallScorecardAllSubDept: TcxGridDBColumn;
    tvInstallScorecardTotalErrorCost: TcxGridDBColumn;
    tvPunchlistScorecardAllSubDept: TcxGridDBColumn;
    qryDelivery: TADODataSet;
    dsDelivery: TDataSource;
    qryInstall: TADODataSet;
    dsInstall: TDataSource;
    qryPunchlist: TADODataSet;
    dsPunchlist: TDataSource;
    tvInstallScorecardPercent_Vendor: TcxGridDBColumn;
    tvPunchlistScorecardPercent_Vendor: TcxGridDBColumn;
    tvInstallScorecardDeliveryComplete: TcxGridDBColumn;
    tvInstallScorecardDeliveryCompletePrecent: TcxGridDBColumn;
    tvInstallScorecardPunchlistScoredBy: TcxGridDBColumn;
    tvInstallScorecardPunchlistScoredDate: TcxGridDBColumn;
    tvPunchlistScorecardInstallScoredBy: TcxGridDBColumn;
    tvPunchlistScorecardInstallScoredDate: TcxGridDBColumn;
    qryPunchListwithAllSubDepts: TADODataSet;
    tvInstallScorecardYesCount: TcxGridDBColumn;
    tvInstallScorecardRecordCount: TcxGridDBColumn;
    tvPunchlistScorecardYesCount: TcxGridDBColumn;
    tvPunchlistScorecardRecordCount: TcxGridDBColumn;
    tvInstallScorecardSalesRepRegion: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvDeliveryScorecardDblClick(Sender: TObject);
    procedure tvDeliveryScorecardCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvDeliveryScorecardCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvDeliveryScorecardDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure tvDeliveryScorecardCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    function VarNullToString(varValue: Variant):String;
    procedure cbDepartmentPropertiesEditValueChanged(Sender: TObject);
    procedure tvInstallScorecardCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvInstallScorecardDblClick(Sender: TObject);
    procedure tvInstallScorecardCompletePercentStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPunchlistScorecardCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPunchlistScorecardDblClick(Sender: TObject);
    procedure btnUploadClick(Sender: TObject);
    procedure btnViewDocsClick(Sender: TObject);
    procedure tvInstallScorecardPercent_SalesGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvInstallScorecardPercent_SalesGetFilterDisplayText(
      Sender: TcxCustomGridTableItem; const AValue: Variant;
      var ADisplayText: string);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure PCTPrint1Click(Sender: TObject);
    procedure tvInstallScorecardDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure tvPunchlistScorecardDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
  private
    { Private declarations }
    FWorkOrderPrinter, FBarCodePrinter: String;
    function GetJobImagesFolder(const aJobNum: String): String;
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sCaller, sJobNum : String;
  end;

var
  frmDeliveryScorecard: TfrmDeliveryScorecard;

const
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses
  udmScorecard, uGasBinder, ufrmDateRange, uGridOperations,
  ufrmScoreCardWorkorderList, ufrmUploadDocs, ufrmDocumentViewer, ufrmAbout, uVersioning;

{$R *.dfm}

procedure TfrmDeliveryScorecard.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then begin //will set yearbeginning and yearending variables.
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;      
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

procedure TfrmDeliveryScorecard.cbDepartmentPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  Caption := (Sender AS TcxComboBox).Text;
  cxTabControl1Change(cxTabControl1);
end;

procedure TfrmDeliveryScorecard.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sField : String;
  fci : TcxFilterCriteriaItemList;
  StartTime: TDateTime;
begin
  inherited;
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');
  Screen.Cursor := crSQLWait;
  Toolbar1.SetFocus;

  {$region 'Delivery Scorecard'}
  if cbScorecard.Text = 'Delivery Scorecard' then
  begin
    lvDelivery.GridView := tvDeliveryScorecard;

    dxComponentPrinter1Link1.ReportTitle.Text := 'Delivery Scorecard Report';

    if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then
    begin
      btnDateRange.Enabled:= True;
      with tvDeliveryScorecard.DataController.Filter do
      begin
        Clear;
        Active := True;
      end;
      tvDeliveryScorecardCommitted_Delivery_Date.GroupIndex := 0;
      if cxTabControl1.TabIndex = 0 then tvDeliveryScorecardCommitted_Delivery_Date.Tag := 0
      else
      if cxTabControl1.TabIndex = 1 then tvDeliveryScorecardCommitted_Delivery_Date.Tag := 0
      else
      if cxTabControl1.TabIndex = 2 then tvDeliveryScorecardCommitted_Delivery_Date.Tag := cGroupByWeek
      else
      if cxTabControl1.TabIndex = 3 then tvDeliveryScorecardCommitted_Delivery_Date.Tag := cGroupByMonth
      else
      if cxTabControl1.TabIndex = 4 then tvDeliveryScorecardCommitted_Delivery_Date.Tag := cGroupByQuarter
      else
      if cxTabControl1.TabIndex = 5 then tvDeliveryScorecardCommitted_Delivery_Date.Tag := cGroupByYear
    end;

    // current week
    if (cxtabControl1.TabIndex = 0) then
    begin
      WeekBeginning := StrToDate(FormatDateTime('mm/dd/yyyy',StartOfTheWeek(Now)));
      WeekEnding    := StrToDate(FormatDateTime('mm/dd/yyyy',EndOfTheWeek(Now)));

      qryDelivery.Close;
      qryDelivery.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryDelivery.Parameters.ParamByName('EndDate').Value := WeekEnding;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      btnDateRange.Enabled:= False;
      SaveGridToRegistry(tvDeliveryScorecard);
      PCTExpandAll1.Click;
    end
    //  last week
    else
    if  (cxtabControl1.TabIndex = 1) then
    begin
      WeekBeginning := StrToDate(FormatDateTime('mm/dd/yyyy',StartOfTheWeek(Now-7)));
      WeekEnding    := StrToDate(FormatDateTime('mm/dd/yyyy',EndOfTheWeek(Now-7)));

      qryDelivery.Close;
      qryDelivery.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryDelivery.Parameters.ParamByName('EndDate').Value := WeekEnding;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      btnDateRange.Enabled:= False;
      SaveGridToRegistry(tvDeliveryScorecard);
      PCTExpandAll1.Click;
    end
    //other views
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      btnDateRange.Enabled:= False;
      tvDeliveryScorecardCommitted_Delivery_Date.GroupIndex := 0;
      tvDeliveryScorecardCommitted_Delivery_Date.Tag := 0;

      qryDelivery.Close;
      qryDelivery.Parameters.ParamByName('StartDate').Value := '01/01/2016';
      qryDelivery.Parameters.ParamByName('EndDate').Value := Date+2;

      with tvDeliveryScorecard.DataController.Filter do
      begin
        Clear;
        Root.AddItem(tvDeliveryScorecardCommitted_Delivery_Complete, foEqual, NULL, 'Blank');
        Active := True;
      end;
      SaveGridToRegistry(tvDeliveryScorecard);
      PCTExpandAll1.Click;
    end
    else
    begin
      qryDelivery.Close;
      qryDelivery.Parameters.ParamByName('StartDate').Value := YearBeginning;
      qryDelivery.Parameters.ParamByName('EndDate').Value := YearEnding;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      btnDateRange.Enabled:= True;
      SaveGridToRegistry(tvDeliveryScorecard);
      PCTCollapseAll1.Click;
    end;

    qryDelivery.Open;
  end;
  {$endregion}

  {$region 'Install scorecard'}
  if cbScorecard.Text = 'Install Scorecard' then
  begin
    lvDelivery.GridView := tvInstallScorecard;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Install Scorecard Report';

    if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then
    begin
      btnDateRange.Enabled:= True;
      with tvInstallScorecard.DataController.Filter do
      begin
        Clear;
        Active := True;
      end;
      tvInstallScorecardCommitted_Delivery_Date.GroupIndex := -1;
      tvInstallScorecardCommitted_CabInstall.GroupIndex := 0;
      if cxTabControl1.TabIndex = 0 then tvInstallScorecardCommitted_CabInstall.Tag := 0
      else
      if cxTabControl1.TabIndex = 1 then tvInstallScorecardCommitted_CabInstall.Tag := 0
      else
      if cxTabControl1.TabIndex = 2 then tvInstallScorecardCommitted_CabInstall.Tag := cGroupByWeek
      else
      if cxTabControl1.TabIndex = 3 then tvInstallScorecardCommitted_CabInstall.Tag := cGroupByMonth
      else
      if cxTabControl1.TabIndex = 4 then tvInstallScorecardCommitted_CabInstall.Tag := cGroupByQuarter
      else
      if cxTabControl1.TabIndex = 5 then tvInstallScorecardCommitted_CabInstall.Tag := cGroupByYear
    end;

    if (cxtabControl1.TabIndex = 0) then
    begin
      WeekBeginning := StrToDate(FormatDateTime('mm/dd/yyyy',StartOfTheWeek(Now)));
      WeekEnding    := StrToDate(FormatDateTime('mm/dd/yyyy',EndOfTheWeek(Now)));

      qryInstall.Close;
      qryInstall.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryInstall.Parameters.ParamByName('EndDate').Value := WeekEnding;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      btnDateRange.Enabled:= False;
      SaveGridToRegistry(tvInstallScorecard);
      PCTExpandAll1.Click;
    end
    else
    if  (cxtabControl1.TabIndex = 1) then
    begin
      WeekBeginning := StrToDate(FormatDateTime('mm/dd/yyyy',StartOfTheWeek(Now-7)));
      WeekEnding    := StrToDate(FormatDateTime('mm/dd/yyyy',EndOfTheWeek(Now-7)));

      qryInstall.Close;
      qryInstall.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryInstall.Parameters.ParamByName('EndDate').Value := WeekEnding;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      btnDateRange.Enabled:= False;
      SaveGridToRegistry(tvInstallScorecard);
      PCTExpandAll1.Click;
    end
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      btnDateRange.Enabled:= False;
      tvInstallScorecardCommitted_CabInstall.GroupIndex := 0;
      tvInstallScorecardCommitted_CabInstall.Tag := 0;

      qryInstall.Close;
      qryInstall.Parameters.ParamByName('StartDate').Value := '01/01/2019';
      qryInstall.Parameters.ParamByName('EndDate').Value := Date+2;

      with tvInstallScorecard.DataController.Filter do
      begin
        Root.Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvInstallScorecardInstallScorecardDate, foEqual, NULL, 'Blank');
        Root.AddItem(tvInstallScorecardComplete, foEqual, NULL, 'Blank');
        Active := True;
      end;
      SaveGridToRegistry(tvInstallScorecard);
      PCTExpandAll1.Click;
    end
    else
    begin
      qryInstall.Close;
      qryInstall.Parameters.ParamByName('StartDate').Value := YearBeginning;
      qryInstall.Parameters.ParamByName('EndDate').Value := YearEnding;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      btnDateRange.Enabled:= True;
      SaveGridToRegistry(tvInstallScorecard);
      PCTCollapseAll1.Click;
    end;
    qryInstall.Open;
  end;
  {$endregion}

  {$region'Punchlist Scorecard'}
  if cbScorecard.Text = 'Punchlist Scorecard' then
  begin
    lvDelivery.GridView := tvPunchlistScorecard;

    // Print Title
    dxComponentPrinter1Link1.ReportTitle.Text := 'Punchlist Scorecard Report';

    //DATE RANGE VIEWS
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      btnDateRange.Enabled:= True;
      with tvPunchlistScorecard.DataController.Filter do
      begin
        Clear;
        Active := True;
      end;
      tvPunchlistScorecardCommitted_Delivery_Date.GroupIndex := -1;
      tvPunchlistScorecardCommitted_CabInstall.GroupIndex := -1;
      tvPunchlistScorecardPunch_Inst_CommitDate.GroupIndex := 0;
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        tvPunchlistScorecardPunch_Inst_CommitDate.Tag := 0;
      end;
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        tvPunchlistScorecardPunch_Inst_CommitDate.Tag := 0;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvPunchlistScorecardPunch_Inst_CommitDate.Tag := cGroupByWeek;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        tvPunchlistScorecardPunch_Inst_CommitDate.Tag := cGroupByMonth;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvPunchlistScorecardPunch_Inst_CommitDate.Tag := cGroupByQuarter;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvPunchlistScorecardPunch_Inst_CommitDate.Tag := cGroupByYear;
      end;
    end;

    //QUERY
    if (cxtabControl1.TabIndex = 0) then
    begin

      WeekBeginning := StrToDate(FormatDateTime('mm/dd/yyyy',StartOfTheWeek(Now)));
      WeekEnding    := StrToDate(FormatDateTime('mm/dd/yyyy',EndOfTheWeek(Now)));

      qryPunchlist.Close;
      qryPunchlist.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryPunchlist.Parameters.ParamByName('EndDate').Value := WeekEnding;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      btnDateRange.Enabled:= False;
      SaveGridToRegistry(tvPunchlistScorecard);
      PCTExpandAll1.Click;
    end
    else
    if  (cxtabControl1.TabIndex = 1) then
    begin
      WeekBeginning := StrToDate(FormatDateTime('mm/dd/yyyy',StartOfTheWeek(Now-7)));
      WeekEnding    := StrToDate(FormatDateTime('mm/dd/yyyy',EndOfTheWeek(Now-7)));

      qryPunchlist.Close;
      qryPunchlist.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryPunchlist.Parameters.ParamByName('EndDate').Value := WeekEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      btnDateRange.Enabled:= False;
      SaveGridToRegistry(tvPunchlistScorecard);
      PCTExpandAll1.Click;
    end
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      btnDateRange.Enabled:= False;
      tvPunchlistScorecardPunch_Inst_CommitDate.Tag := 0;
      tvPunchlistScorecardCommitted_Delivery_Date.GroupIndex := -1;
      tvPunchlistScorecardCommitted_CabInstall.GroupIndex := -1;
      tvPunchlistScorecardPunch_Inst_CommitDate.GroupIndex := 0;
      qryPunchlist.Close;
      qryPunchlist.Parameters.ParamByName('StartDate').Value := '01/01/2016';
      qryPunchlist.Parameters.ParamByName('EndDate').Value := Date+2;

      with tvPunchlistScorecard.DataController.Filter do
      begin
        Root.Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvPunchlistScorecardPunch_Inst_CompleteDate, foEqual, NULL, 'Blank');
        fci := Root.AddItemList(fboOr);
        fci.AddItem(tvPunchlistScorecardComplete, foEqual, NULL, 'Blank');
        fci.AddItem(tvPunchlistScorecardComplete, foEqual, 'No', 'No');
        Active := True;
      end
    end
    else
    begin
      qryPunchlist.Close;
      qryPunchlist.Parameters.ParamByName('StartDate').Value := YearBeginning;
      qryPunchlist.Parameters.ParamByName('EndDate').Value := YearEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      btnDateRange.Enabled:= True;
      SaveGridToRegistry(tvPunchlistScorecard);
      PCTCollapseAll1.Click;
    end;
    qryPunchlist.Open;
  end;
  {$endregion}

  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(SecondsBetween(StartTime, Now)) + ' seconds');
  Screen.Cursor := crDefault;
end;

procedure TfrmDeliveryScorecard.FormCreate(Sender: TObject);
begin
  FormRev := '1.6m';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmDeliveryScorecard.FormShow(Sender: TObject);
var
  iniFile : TIniFile;
  iniFileName : String;
begin
  inherited;
  YearBeginning := StartOfTheyear(Now);
  YearEnding := EndOfTheYear(now);

  cbScorecard.ItemIndex := 0;
  SaveGridToRegistry(tvDeliveryScorecard);
  SaveGridToRegistry(tvInstallScorecard);
  SaveGridToRegistry(tvPunchlistScorecard);

  iniFileName := ExtractFilePath(Application.ExeName) + ExtractFileName(Application.ExeName);
  iniFileName := ChangeFileExt(iniFileName, '.ini');
  if FileExists(iniFileName) then
  begin
    iniFile := TiniFile.Create(iniFileName);
    FWorkOrderPrinter := iniFile.ReadString('Printers','WorkOrder','Error');
    FBarCodePrinter := iniFile.ReadString('Printers','BarCode','Error');
    iniFile.Free;
  end;
end;

procedure TfrmDeliveryScorecard.tvDeliveryScorecardCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sCommit, sToday, sComplete : String;
begin
  inherited;
  sCommit := VarNullToString(ARecord.Values[tvDeliveryScorecardCommitted_Delivery_Date.Index]);
  sComplete := VarNullToString(ARecord.Values[tvDeliveryScorecardComplete.Index]);
  sToday  := DateToStr(Now);
  if sComplete = '' then
  begin
    if sCommit < sToday then AStyle := dmScorecard.cxRed;
    if sCommit = sToday then AStyle := dmScorecard.cxGreen;
  end;
end;

function TfrmDeliveryScorecard.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmDeliveryScorecard.tvDeliveryScorecardCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDeliveryScorecard.tvDeliveryScorecardCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvDelivery.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvDelivery.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 3
    else
    if (Pos(TcxGridDBTableView(lvDelivery.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvDelivery.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(lvDelivery.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
         (TcxGridDBTableView(lvDelivery.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;
  end;    // for
end;

function TfrmDeliveryScorecard.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then iQtr := 1
  else
  if (i >= 4) and (i <= 6) then iQtr := 2
  else
  if (i >= 7) and (i <= 9) then iQtr := 3
  else
  if (i >= 10) and (i <= 12) then iQtr := 4;

  sQtr := IntToStr(iQtr);
  i := dxGetDateElement(ADate, deYear);
  sYr := IntToStr(i);
  Result := sQtr + ': ' +sYr;
end;

// return starting month of quarter
function TfrmDeliveryScorecard.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmDeliveryScorecard.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
      Filter := 'Excel Files (*.xls)|*.XLS';
      if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdScoreCard, False, True, True, 'xls');
  end;
end;

procedure TfrmDeliveryScorecard.btnUploadClick(Sender: TObject);
begin
  inherited;

  if Caption = 'Delivery Scorecard' then
  begin
    sJobNum := tvDeliveryScorecard.DataController.GetValue(tvDeliveryScorecard.Controller.SelectedRecords[0].RecordIndex, tvDeliveryScorecardJobNum.Index);
  end
  else
  if Caption = 'Install Scorecard' then
  begin
    sJobNum := tvInstallScorecard.DataController.GetValue(tvInstallScorecard.Controller.SelectedRecords[0].RecordIndex, tvInstallScorecardJobNum.Index);
  end
  else
  if Caption = 'Punchlist Scorecard' then
  begin
    sJobNum := tvPunchlistScorecard.DataController.GetValue(tvPunchlistScorecard.Controller.SelectedRecords[0].RecordIndex, tvPunchlistScorecardJobNum.Index);
  end;

  // allow upload
  frmUploadJobDocs := TfrmUploadJobDocs.Create(Self);
  with frmUploadJobDocs do
  begin
    Caption := 'Upload WorkOrder Pictures for Job #' + Self.sJobnum;
    frmUploadJobDocs.sJobnum := Self.sJobnum;
    frmUploadJobDocs.sCaller := 'WORKORDER';
    ShowModal;
  end;

  FreeAndNil(frmUploadJobDocs);
end;

procedure TfrmDeliveryScorecard.btnViewDocsClick(Sender: TObject);
var
  tmpJobNum, tmpPart: String;
  sDocsPath: String;
  frmDocumentViewer: TfrmDocumentViewer;
begin
  inherited;

  if Caption = 'Delivery Scorecard' then
  begin
    tmpJobNum := tvDeliveryScorecard.DataController.GetValue(tvDeliveryScorecard.Controller.SelectedRecords[0].RecordIndex, tvDeliveryScorecardJobNum.Index);
    tmpPart := tvDeliveryScorecard.DataController.GetValue(tvDeliveryScorecard.Controller.SelectedRecords[0].RecordIndex, tvDeliveryScorecardPart.Index);
  end
  else
  if Caption   = 'Install Scorecard' then
  begin
    tmpJobNum := tvInstallScorecard.DataController.GetValue(tvInstallScorecard.Controller.SelectedRecords[0].RecordIndex, tvInstallScorecardJobNum.Index);
    tmpPart := tvInstallScorecard.DataController.GetValue(tvInstallScorecard.Controller.SelectedRecords[0].RecordIndex, tvInstallScorecardPart.Index);
  end
  else
  if Caption = 'Punchlist Scorecard' then
  begin
    tmpJobNum := tvPunchlistScorecard.DataController.GetValue(tvPunchlistScorecard.Controller.SelectedRecords[0].RecordIndex, tvPunchlistScorecardJobNum.Index);
    tmpPart := tvPunchlistScorecard.DataController.GetValue(tvPunchlistScorecard.Controller.SelectedRecords[0].RecordIndex, tvPunchlistScorecardPart.Index);
  end;

//  if Length(tmpPart) > 0 then
//  begin
//    tmpJobNum := tmpJobNum +'-'+tmpPart;
//  end;

  sDocsPath := GetJobImagesFolder(tmpJobNum);

  frmDocumentViewer := TfrmDocumentViewer.Create(Self);
  try
    frmDocumentViewer.Jobnum := StrToIntDef(tmpJobNum,0);
    frmDocumentViewer.DefaultFolder := sDocsPath;
    frmDocumentViewer.ShowModal;
  finally
    frmDocumentViewer.Release;
  end;
end;

// return a dates starting quarter date
function TfrmDeliveryScorecard.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmDeliveryScorecard.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmDeliveryScorecard.tvDeliveryScorecardDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;

  //group by week
  if (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvDelivery.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvDelivery.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
    if (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvDelivery.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));
  end
  //group by year
  else
    if (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvDelivery.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvDelivery.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(AYear, AYear2); //AYear - AYear2;
  end
  // default compare
  else
  if VarType(V1) = varNull then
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

procedure TfrmDeliveryScorecard.tvDeliveryScorecardDblClick(Sender: TObject);
//var
//  frmScoreCardWorkorderList: TfrmScoreCardWorkorderList;
begin
  inherited;
  Screen.Cursor := crSQLWait;

//  frmScoreCardWorkorderList := TfrmScoreCardWorkorderList.Create(Self);
  try
  with frmScoreCardWorkorderList do
    begin
      frmScoreCardWorkorderList.sJobID := TcxGridDBTableView(lvDelivery.GridView).DataController.dataset.FieldValues['ID'];
      frmScoreCardWorkorderList.sJobNum := TcxGridDBTableView(lvDelivery.GridView).DataController.dataset.FieldValues['JobNum'];
      frmScoreCardWorkorderList.sPart := TcxGridDBTableView(lvDelivery.GridView).DataController.dataset.FieldValues['Part'];
      frmScoreCardWorkorderList.sCaller := 'Delivery';
      frmScoreCardWorkorderList.WorkOrderPrinter := Self.FWorkOrderPrinter;
      frmScoreCardWorkorderList.BarCodePrinter := Self.FBarCodePrinter;
      frmScoreCardWorkorderList.ShowModal;
    end;
  finally
  //  frmScoreCardWorkorderList.Release;
    PCTRefreshButton1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmDeliveryScorecard.tvInstallScorecardCompletePercentStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sCommit, sToday, sComplete : String;
begin
  inherited;
  sCommit := VarNullToString(ARecord.Values[tvInstallScorecardCommitted_CabInstall.Index]);
  sComplete := VarNullToString(ARecord.Values[tvInstallScorecardComplete.Index]);
  sToday  := DateToStr(Now);
  if sComplete = '' then
  begin
    if StrToDate(sCommit) < StrToDate(sToday) then AStyle := dmScorecard.cxRed;
    if sCommit = sToday then AStyle := dmScorecard.cxGreen;
  end;
end;

procedure TfrmDeliveryScorecard.tvInstallScorecardCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDeliveryScorecard.tvInstallScorecardDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  {$region 'Calc Footer Summaries'}
  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    colYes, colRecords, colComplete : TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvDelivery.GridView = tvInstallScorecard then
    begin
      colYes  := tvInstallScorecardYesCount;
      colRecords := tvInstallScorecardRecordCount;
      colComplete := tvInstallScorecardCompletePercent_Punchlist;
    end;

    ASummary := lvDelivery.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colYes)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colRecords)];

    if (not VarIsNull(V1)) AND (not VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2) * 100;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colComplete)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colComplete)] := strToFloat('0.0');
  end;
  {$endregion}

  {$region'Calc Group Summaries}
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvDelivery.GridView = tvInstallScorecard then Result := tvInstallScorecard.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colYes, colRecords, colComplete : TcxGridColumn;
    begin
      // year to date view
      if lvDelivery.GridView = tvInstallScorecard then
      begin
        colYes  := tvInstallScorecardYesCount;
        colRecords := tvInstallScorecardRecordCount;
        colComplete := tvInstallScorecardCompletePercent_Punchlist;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colYes)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colRecords)];
      AResult := 0;
      if (not VarIsNull(V1)) AND (not VarIsNull(V2)) then
      begin
        if (V2 > 0) then AResult := (V1 / V2) * 100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colComplete)] := AResult;
      end;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
  {$endregion}

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmDeliveryScorecard.tvInstallScorecardDblClick(Sender: TObject);
//var
//  frmScoreCardWorkorderList: TfrmScoreCardWorkorderList;
begin
  inherited;
//  frmScoreCardWorkorderList := TfrmScoreCardWorkorderList.Create(Self);
  try
    Screen.Cursor := crSQLWait;
    frmScoreCardWorkorderList.sJobID := TcxGridDBTableView(lvDelivery.GridView).DataController.dataset.FieldValues['ID'];
    frmScoreCardWorkorderList.sJobNum := TcxGridDBTableView(lvDelivery.GridView).DataController.dataset.FieldValues['JobNum'];
    frmScoreCardWorkorderList.sPart := TcxGridDBTableView(lvDelivery.GridView).DataController.dataset.FieldValues['Part'];
    frmScoreCardWorkorderList.sCaller := 'Install';
    frmScoreCardWorkorderList.ShowModal;
  finally
  //  frmScoreCardWorkorderList.Release;
    PCTRefreshButton1.Click;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmDeliveryScorecard.tvInstallScorecardPercent_SalesGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0.00' then AText := 'No';
  if AText = '1.00' then AText := 'Yes';
end;

procedure TfrmDeliveryScorecard.tvInstallScorecardPercent_SalesGetFilterDisplayText(
  Sender: TcxCustomGridTableItem; const AValue: Variant;
  var ADisplayText: string);
begin
  inherited;
  if ADisplayText = '0.00' then ADisplayText := 'No';
  if ADisplayText = '1.00' then ADisplayText := 'Yes';
end;

procedure TfrmDeliveryScorecard.tvInstallScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems13GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmDeliveryScorecard.tvPunchlistScorecardCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sCommit, sToday, sComplete : String;
begin
  inherited;
  sCommit := VarNullToString(ARecord.Values[tvPunchlistScorecardPunch_Inst_CommitDate.Index]);
  sComplete := VarNullToString(ARecord.Values[tvPunchlistScorecardComplete.Index]);
  sToday  := DateToStr(Now);
  if sComplete = '' then begin
    if StrToDate(sCommit) < StrToDate(sToday) then AStyle := dmScorecard.cxRed;
    if sCommit = sToday then AStyle := dmScorecard.cxGreen;
  end;
end;

procedure TfrmDeliveryScorecard.tvPunchlistScorecardDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  {$region 'Calc Footer Summaries'}
  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    colYes, colRecords, colComplete : TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvDelivery.GridView = tvPunchlistScorecard then
    begin
      colYes  := tvPunchlistScorecardYesCount;
      colRecords := tvPunchlistScorecardRecordCount;
      colComplete := tvPunchlistScorecardCompletePercent;
    end;

    ASummary := lvDelivery.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colYes)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colRecords)];

    if (not VarIsNull(V1)) AND (not VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colComplete)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colComplete)] := strToFloat('0.0');
  end;
  {$endregion}

  {$region'Calc Group Summaries}
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvDelivery.GridView = tvPunchlistScorecard then Result := tvPunchlistScorecard.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colYes, colRecords, colComplete : TcxGridColumn;
    begin
      // year to date view
      if lvDelivery.GridView = tvInstallScorecard then
      begin
        colYes  := tvPunchlistScorecardYesCount;
        colRecords := tvPunchlistScorecardRecordCount;
        colComplete := tvPunchlistScorecardCompletePercent;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colYes)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colRecords)];
      AResult := 0;
      if (not VarIsNull(V1)) AND (not VarIsNull(V2)) then
      begin
        if (V2 > 0) then AResult := (V1 / V2);
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colComplete)] := AResult;
      end;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
  {$endregion}

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmDeliveryScorecard.tvPunchlistScorecardDblClick(Sender: TObject);
//var
//  frmScoreCardWorkorderList : TfrmScoreCardWorkorderList;
begin
  inherited;
//  frmScoreCardWorkorderList := TfrmScoreCardWorkorderList.Create(Self);
  try
  Screen.Cursor := crSQLWait;
    frmScoreCardWorkorderList.sJobID    := TcxGridDBTableView(lvDelivery.GridView).DataController.dataset.FieldValues['ID'];
    frmScoreCardWorkorderList.sJobNum   := TcxGridDBTableView(lvDelivery.GridView).DataController.dataset.FieldValues['JobNum'];
    frmScoreCardWorkorderList.sPart     := TcxGridDBTableView(lvDelivery.GridView).DataController.dataset.FieldValues['Part'];
    frmScoreCardWorkorderList.sCaller   := 'Punchlist';
    frmScoreCardWorkorderList.ShowModal;
  finally
//    frmScoreCardWorkorderList.Release;
    PCTRefreshButton1.Click;
  end;
  Screen.Cursor := crDefault;
end;

function TfrmDeliveryScorecard.GetJobImagesFolder(const aJobNum: String): String;
var
  stTopFolder, sServerArray_A, sServerArray_B: String;
  intJobnum: Integer;
begin
  if Length(aJobNum) = 0 then
  begin
    Result := '';
    Abort;
  end;

  if Pos('-', aJobNum) = 0 then
    intJobNum:= StrToInt(aJobNum)
  else
    intJobNum:= StrToInt(LeftStr(aJobNum, (Pos('-', aJobNum)-1)));

  dmScorecard.qryJobDocs.Close;
  dmScorecard.qryJobDocs.Open;
  if dmScorecard.qryJobDocs.RecordCount = 1 then
  begin
    sServerArray_A := dmScorecard.qryJobDocs.FieldByName('JobDocsServer1').AsString;
    sServerArray_B := dmScorecard.qryJobDocs.FieldByName('JobDocsServer2').AsString;
  end;
  dmScorecard.qryJobDocs.Close;

  stTopFolder := sServerArray_A;
  stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
  stTopFolder := stTopFolder + '\' + aJobNum;
  // if destination folder does not exist in old array, then reset to new array
  if not DirectoryExists(stTopFolder) then
  begin
    stTopFolder := sServerArray_B;
    stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
    stTopFolder := stTopFolder + '\' + aJobNum;
    if DirectoryExists(stTopFolder) then
      Result := stTopFolder
    else
    begin
      Result := '';
    end;
  end
  else
    Result := stTopFolder;
end;

procedure TfrmDeliveryScorecard.PCTPrint1Click(Sender: TObject);
begin
  inherited;
  if cbScorecard.Text = 'Punchlist Scorecard' then dxComponentPrinter1Link1.PrinterPage.Orientation := poLandscape;
end;

end.
