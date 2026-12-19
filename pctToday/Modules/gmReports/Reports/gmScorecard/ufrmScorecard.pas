unit ufrmScorecard;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, dxPScxCommon, ImgList, DB, ADODB,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, DateUtils, cxCustomData,
  cxVariants, cxCalendar, cxGraphics, cxContainer,
  cxEdit, cxLabel, dxPScxGrid6Lnk, cxStyles,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter, cxFilter, cxData,
  cxDataStorage, cxDBData, cxCurrencyEdit, cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, ugasBinder, upctSecureForm, cxTextEdit, cxGridExportLink,
  cxDateUtils, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinSilver, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinXmas2008Blue, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ExtCtrls, JvExControls, JvGradient, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSpringTime, PCTCollapseAll, PCTExpandAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, cxMemo, cxDBLookupComboBox,
  cxCheckBox, cxLookAndFeelPainters, cxGroupBox, cxRadioGroup, cxLookAndFeels,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSLbxLnk;

type
  TfrmScorecard = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    ToolButton9: TToolButton;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    btnExport: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxTabControl1: TcxTabControl;
    cxGrid: TcxGrid;
    gvYearToDate: TcxGridDBTableView;
    Level1: TcxGridLevel;
    gvYearToDatectJobID: TcxGridDBColumn;
    gvYearToDateJobNum: TcxGridDBColumn;
    gvYearToDatePart: TcxGridDBColumn;
    gvYearToDateSales_Class: TcxGridDBColumn;
    gvYearToDatebidtype: TcxGridDBColumn;
    gvYearToDateContractor: TcxGridDBColumn;
    gvYearToDateBuyer: TcxGridDBColumn;
    gvYearToDateOwner: TcxGridDBColumn;
    gvYearToDateJob_Name: TcxGridDBColumn;
    gvYearToDateJob_Location: TcxGridDBColumn;
    gvYearToDateSales_Initial: TcxGridDBColumn;
    gvYearToDateteam: TcxGridDBColumn;
    gvYearToDateFinalized_Sales: TcxGridDBColumn;
    gvYearToDateFinalized_Sales_Amount: TcxGridDBColumn;
    gvYearToDatesite_ready_date: TcxGridDBColumn;
    gvYearToDatecommitted_delivery_date: TcxGridDBColumn;
    gvYearToDateorders: TcxGridDBColumn;
    gvYearToDateshipped: TcxGridDBColumn;
    gvYearToDateplanned_install_date: TcxGridDBColumn;
    gvYearToDateplanned_shipped_date: TcxGridDBColumn;
    gvYearToDateclosed_by_payment: TcxGridDBColumn;
    gvYearToDateFinal_Invoice: TcxGridDBColumn;
    gvYearToDateLF_SIZE_Final: TcxGridDBColumn;
    gvYearToDateNumber_Of_Units: TcxGridDBColumn;
    About1: TMenuItem;
    gvYearToDateinstalled: TcxGridDBColumn;
    gvYearToDateDepartment: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    PCTExpandAll1: TPCTExpandAll;
    PCTCollapseAll1: TPCTCollapseAll;
    gvYearToDateMiles_From_Shop: TcxGridDBColumn;
    gvYearToDateMfg_Start: TcxGridDBColumn;
    gvYearToDateClosed_By_Mfg: TcxGridDBColumn;
    gvYearToDateShipped_Complete: TcxGridDBColumn;
    gvYearToDateMissing_Items: TcxGridDBColumn;
    gvYearToDateMissing_Comments: TcxGridDBColumn;
    gvYearToDateMissing_LoggedInBy: TcxGridDBColumn;
    gvYearToDateMissing_LoggedInDate: TcxGridDBColumn;
    gvYearToDateDays_StartClosed: TcxGridDBColumn;
    gvYearToDateDays_ClosedShipped: TcxGridDBColumn;
    gvYearToDateWeekdays: TcxGridDBColumn;
    gvYearToDatePercent_Complete_Of_Job: TcxGridDBColumn;
    gvYearToDatepd_DaysStartCommit: TcxGridDBColumn;
    cxStyle1: TcxStyle;
    gvYearToDateDaysBetween_ShippedDelivery: TcxGridDBColumn;
    gvYearToDateDelivery_Complete: TcxGridDBColumn;
    gvYearToDatePercent_Complete_Delivery: TcxGridDBColumn;
    gvYearToDateDelivery_Missing_LoggedInBy: TcxGridDBColumn;
    gvYearToDateDelivery_Missing_LoggedInDate: TcxGridDBColumn;
    gvYearToDateClosed_By_Delivery: TcxGridDBColumn;
    gvYearToDateCommitted_CabInstall: TcxGridDBColumn;
    gvYearToDateInstallScorecardDate: TcxGridDBColumn;
    gvYearToDateCabInstall_Complete: TcxGridDBColumn;
    gvYearToDatePercent_Complete_CabInstall: TcxGridDBColumn;
    gvYearToDateCabInstall_Missing_LoggedInBy: TcxGridDBColumn;
    gvYearToDateCabInstall_Missing_LoggedInDate: TcxGridDBColumn;
    gvYearToDateDaysBetween_CommCabInstall: TcxGridDBColumn;
    gvYearToDateCabInstall_Missing_Items: TcxGridDBColumn;
    gvYearToDateCabInstall_Missing_Comments: TcxGridDBColumn;
    gvYearToDatePunch_Inst_CommitDate: TcxGridDBColumn;
    gvYearToDatePunch_Inst_Complete: TcxGridDBColumn;
    gvYearToDatePercent_Complete_InstPL: TcxGridDBColumn;
    gvYearToDatePunch_Inst_CompleteDate: TcxGridDBColumn;
    gvYearToDatePunch_Inst_MissingItems: TcxGridDBColumn;
    gvYearToDatePunch_Inst_MissingComments: TcxGridDBColumn;
    gvYearToDatePunch_Inst_LoggedInBy: TcxGridDBColumn;
    gvYearToDatePunch_Inst_LoggedInDate: TcxGridDBColumn;
    gvYearToDateCabInstall_Missing_Reasons: TcxGridDBColumn;
    gvYearToDatePunch_Inst_MissingReasons: TcxGridDBColumn;
    gvYearToDatePunchMfg_SalesPer: TcxGridDBColumn;
    gvYearToDatePunchMfg_SalesCom: TcxGridDBColumn;
    gvYearToDatePunchMfg_MfgPer: TcxGridDBColumn;
    gvYearToDatePunchMfg_MfgCom: TcxGridDBColumn;
    gvYearToDatePunchMfg_OSPer: TcxGridDBColumn;
    gvYearToDatePunchMfg_OSCom: TcxGridDBColumn;
    gvYearToDatePunchMfg_SalesCheck: TcxGridDBColumn;
    gvYearToDatePunchMfg_OSCheck: TcxGridDBColumn;
    gvYearToDatePunchMfg_MfgCheck: TcxGridDBColumn;
    gvYearToDateMissing_SubDept: TcxGridDBColumn;
    gvYearToDateMissing_SubDept_Mfg: TcxGridDBColumn;
    gvYearToDateMissing_SubDept_OS: TcxGridDBColumn;
    gvYearToDateMissing_MainDept: TcxGridDBColumn;
    gvYearToDateConstruction_Type: TcxGridDBColumn;
    gvYearToDatePunch_Main_Dept: TcxGridDBColumn;
    ToolButton8: TToolButton;
    gvYearToDateInstallCrew: TcxGridDBColumn;
  procedure FormCreate(Sender: TObject);
  procedure FormShow(Sender: TObject);
  procedure cxTabControl1Change(Sender: TObject);
  procedure btnDateRangeClick(Sender: TObject);
  procedure btnExportClick(Sender: TObject);
  procedure grdFinalizedSalesReportYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
  procedure gvYearToDateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
  procedure grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AText: String);
  procedure gvYearToDateCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
  procedure FormClose(Sender: TObject; var Action: TCloseAction);
  procedure About1Click(Sender: TObject);
  procedure CalculateDaysBetween;
  procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);

    procedure gvYearToDatePercent_Complete_Of_JobGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure gvYearToDateDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    function VarNullToString(varValue: Variant):String;
    procedure gvYearToDateTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure gvWOscorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure gvWOscorecardDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvWOscorecardCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure gvYearToDateDblClick(Sender: TObject);
    procedure gbDeptClick(Sender: TObject);
    procedure gvYearToDatePunchMfg_SalesComStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvYearToDatePunchMfg_MfgComStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvYearToDatePunchMfg_OSComStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvYearToDateCabInstall_Missing_LoggedInDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure btnUpdateClick(Sender: TObject);
    procedure btnDoorsClick(Sender: TObject);
  private
    { Private declarations }
    procedure mitmAboutClick(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;

  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sCaller : String;
  end;

var
  frmScorecard: TfrmScorecard;
const
  // grouping constants
  cGroupByWeek    = 2;   
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;


implementation
uses StrUtils, ufrmDateRange, uSaveGrid, uGridOperations, // ufrmJobCosting,
     udmScorecard, ufrmAbout, uVersioning ;

{$R *.dfm}

procedure TfrmScorecard.FormCreate(Sender: TObject);
begin
  FormRev := '0.1a';
  inherited;
end;


procedure TfrmScorecard.FormShow(Sender: TObject);
var I: Integer;
begin
  inherited;


//  if sCaller = 'DELIVERY'         then Caption := 'Shipped Report';
//  if sCaller = 'SCORECARD'        then Caption := 'Delivery Completion Scorecard';
//  if sCaller = 'INSTALLSCORECARD' then Caption := 'Install Completion Scorecard';
//  if sCaller = 'INSTALLPUNCH'     then Caption := 'Install Punch List Scorecard';
//  if sCaller = 'MFGPUNCH'         then begin
//    Caption         := 'Mfg Punch List Scorecard';
//    cxGrid1.Visible := True;
//  end;

  CalculateDaysBetween;
  SaveGridToRegistry(gvYearToDate);
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

procedure TfrmScorecard.gbDeptClick(Sender: TObject);
begin
  inherited;
//    if gbDept.ItemIndex = 0 then begin
//      gvYearToDateSales_Class.Visible := False;
//      gvYearToDateContractor.Visible := False;
//      gvYearToDateBuyer.Visible := False;
//      gvYearToDateOwner.Visible := False;
//      gvYearToDateSales_Initial.Visible := False;
//      gvYearToDateFinalized_Sales.Visible := False;
//      gvYearToDateFinalized_Sales_Amount.Visible := False;
//      gvYearToDatesite_ready_date.Visible := False;
//      gvYearToDatecommitted_delivery_date.Visible := False;
//      gvYearToDateplanned_install_date.Visible := False;
//      gvYearToDateorders.Visible := False;
//      gvYearToDateshipped.Visible := False;
//      gvYearToDateclosed_by_payment.Visible := False;
//      gvYearToDateFinal_Invoice.Visible := False;
//      gvYearToDateJob_Location.Visible := False;
//      gvYearToDatePunch_Inst_CommitDate.Visible := False;
//      gvYearToDatePunch_Inst_Complete.Visible := True;
//      gvYearToDatePercent_Complete_InstPL.Visible := False;
//      gvYearToDatePunch_Inst_CompleteDate.Visible := False;
//      gvYearToDatePunch_Inst_MissingItems.Visible := False;
//      gvYearToDatePunch_Inst_MissingComments.Visible := False;
//      gvYearToDatePunch_Inst_LoggedInBy.Visible := False;
//      gvYearToDatePunch_Inst_LoggedInDate.Visible := False;
//      gvYearToDateCabInstall_Missing_Reasons.Visible := True;
//      gvYearToDatePunch_Inst_MissingReasons.Visible := False;
//      gvYearToDatePunchMfg_SalesCom.Visible := True;
//      gvYearToDatePunchMfg_MfgCom.Visible := True;
//      gvYearToDatePunchMfg_OSCom.Visible := True;
//      gvYearToDateMissing_SubDept.Visible := True;
//      gvYearToDateMissing_SubDept_Mfg.Visible := True;
//      gvYearToDateMissing_SubDept_OS.Visible := True;
//      //SHOW
//      gvYearToDateMiles_From_Shop.Visible := True;
//      gvYearToDateShipped_Complete.Visible := False;
//      gvYearToDateDelivery_Complete.Visible := False;
//      gvYearToDateCabInstall_Missing_Items.Visible := True;
//      gvYearToDateCabInstall_Missing_Comments.Visible := True;
//      gvYearToDateCommitted_CabInstall.Visible := True;
//      gvYearToDateInstallScorecardDate.Visible := True;
//      gvYearToDateCabInstall_Complete.Visible := True;
//      gvYearToDateDaysBetween_CommCabInstall.Visible := True;
//
////      gvYearToDateMissing_SubDept.Visible := True;
////      gvYearToDateMissing_SubDept_Mfg.Visible := True;
////      gvYearToDateMissing_SubDept_OS.Visible := True;
//      gvYearToDatePunchMfg_SalesCheck.Visible := False;
//      gvYearToDatePunchMfg_MfgCheck.Visible := False;
//      gvYearToDatePunchMfg_OSCheck.Visible := False;
////      gvYearToDateMissing_Category.Visible := False;
////      gvYearToDateMissing_RootCause.Visible := False;
////      gvYearToDateMissing_Counter.Visible := False;
////      gvYearToDateMissing_Category_Mfg.Visible := False;
////      gvYearToDateMissing_RootCause_Mfg.Visible := False;
////      gvYearToDateMissing_Counter_Mfg.Visible := False;
////      gvYearToDateMissing_Category_OS.Visible := False;
////      gvYearToDateMissing_RootCause_OS.Visible := False;
////      gvYearToDateMissing_Counter_OS.Visible := False;
//        with gvYearToDate.DataController.Filter do begin
//          Clear;
//          Root.AddItem(gvYearToDateWeekdays, foNotLike, 'Sunday', 'Sunday');
//          Root.AddItem(gvYearToDatebidtype, foNotLike, 'Samples', 'Samples');
//          Root.AddItem(gvYearToDateCabInstall_Complete, foNotLike, '', 'Blank');
//          Active := True;
//        end;
//    end;
//
//    //SALES
//    if gbDept.ItemIndex = 1 then begin
//      gvYearToDateSales_Class.Visible := False;
//      gvYearToDateContractor.Visible := False;
//      gvYearToDateBuyer.Visible := False;
//      gvYearToDateOwner.Visible := False;
//      gvYearToDateSales_Initial.Visible := False;
//      gvYearToDateFinalized_Sales.Visible := False;
//      gvYearToDateFinalized_Sales_Amount.Visible := False;
//      gvYearToDatesite_ready_date.Visible := False;
//      gvYearToDatecommitted_delivery_date.Visible := False;
//      gvYearToDateplanned_install_date.Visible := False;
//      gvYearToDateorders.Visible := False;
//      gvYearToDateshipped.Visible := False;
//      gvYearToDateclosed_by_payment.Visible := False;
//      gvYearToDateFinal_Invoice.Visible := False;
//      gvYearToDateJob_Location.Visible := False;
//      gvYearToDatePunch_Inst_CommitDate.Visible := False;
//      gvYearToDatePunch_Inst_Complete.Visible := True;
//      gvYearToDatePercent_Complete_InstPL.Visible := False;   
//      gvYearToDatePunch_Inst_CompleteDate.Visible := False;
//      gvYearToDatePunch_Inst_MissingItems.Visible := False;
//      gvYearToDatePunch_Inst_MissingComments.Visible := False;
//      gvYearToDatePunch_Inst_LoggedInBy.Visible := False;
//      gvYearToDatePunch_Inst_LoggedInDate.Visible := False;
//      gvYearToDateCabInstall_Missing_Reasons.Visible := True;
//      gvYearToDatePunch_Inst_MissingReasons.Visible := False;
//      gvYearToDateMiles_From_Shop.Visible := True;
//      gvYearToDateShipped_Complete.Visible := False;
//      gvYearToDateDelivery_Complete.Visible := False;
//      gvYearToDateCabInstall_Missing_Items.Visible := True;
//      gvYearToDateCabInstall_Missing_Comments.Visible := True;
//      gvYearToDateCommitted_CabInstall.Visible := True;
//      gvYearToDateInstallScorecardDate.Visible := True;
//      gvYearToDateCabInstall_Complete.Visible := True;
//      gvYearToDateDaysBetween_CommCabInstall.Visible := True;
//
//      gvYearToDatePunchMfg_SalesCom.Visible := True;
//      gvYearToDatePunchMfg_MfgCom.Visible := False;
//      gvYearToDatePunchMfg_OSCom.Visible := False;
//      gvYearToDateMissing_SubDept.Visible := True;
//      gvYearToDateMissing_SubDept_Mfg.Visible := False;
//      gvYearToDateMissing_SubDept_OS.Visible := False;
//
//      gvYearToDatePunchMfg_SalesCheck.Visible := False;
//      gvYearToDatePunchMfg_MfgCheck.Visible := False;
//      gvYearToDatePunchMfg_OSCheck.Visible := False;
////      gvYearToDateMissing_Category.Visible := True;
////      gvYearToDateMissing_RootCause.Visible := True;
////      gvYearToDateMissing_Counter.Visible := True;
////      gvYearToDateMissing_Category_Mfg.Visible := False;
////      gvYearToDateMissing_RootCause_Mfg.Visible := False;
////      gvYearToDateMissing_Counter_Mfg.Visible := False;
////      gvYearToDateMissing_Category_OS.Visible := False;
////      gvYearToDateMissing_RootCause_OS.Visible := False;
////      gvYearToDateMissing_Counter_OS.Visible := False;
//        with gvYearToDate.DataController.Filter do begin
//          Clear;
//          Root.AddItem(gvYearToDateWeekdays, foNotLike, 'Sunday', 'Sunday');
//          Root.AddItem(gvYearToDatebidtype, foNotLike, 'Samples', 'Samples');
//          Root.AddItem(gvYearToDateCabInstall_Complete, foNotLike, '', 'Blank');
//          Root.AddItem(gvYearToDatePunchMfg_SalesCom, foNotEqual, NULL, 'Blank');
//          Active := True;
//        end;
//    end;
//
//    //MFG
//    if gbDept.ItemIndex = 2 then begin
//      gvYearToDateSales_Class.Visible := False;
//      gvYearToDateContractor.Visible := False;
//      gvYearToDateBuyer.Visible := False;
//      gvYearToDateOwner.Visible := False;
//      gvYearToDateSales_Initial.Visible := False;
//      gvYearToDateFinalized_Sales.Visible := False;
//      gvYearToDateFinalized_Sales_Amount.Visible := False;
//      gvYearToDatesite_ready_date.Visible := False;
//      gvYearToDatecommitted_delivery_date.Visible := False;
//      gvYearToDateplanned_install_date.Visible := False;
//      gvYearToDateorders.Visible := False;
//      gvYearToDateshipped.Visible := False;
//      gvYearToDateclosed_by_payment.Visible := False;
//      gvYearToDateFinal_Invoice.Visible := False;
//      gvYearToDateJob_Location.Visible := False;
//      gvYearToDatePunch_Inst_CommitDate.Visible := False;
//      gvYearToDatePunch_Inst_Complete.Visible := True;
//      gvYearToDatePercent_Complete_InstPL.Visible := False;   
//      gvYearToDatePunch_Inst_CompleteDate.Visible := False;
//      gvYearToDatePunch_Inst_MissingItems.Visible := False;
//      gvYearToDatePunch_Inst_MissingComments.Visible := False;
//      gvYearToDatePunch_Inst_LoggedInBy.Visible := False;
//      gvYearToDatePunch_Inst_LoggedInDate.Visible := False;
//      gvYearToDateCabInstall_Missing_Reasons.Visible := True;
//      gvYearToDatePunch_Inst_MissingReasons.Visible := False;
//      gvYearToDateMiles_From_Shop.Visible := True;
//      gvYearToDateShipped_Complete.Visible := False;
//      gvYearToDateDelivery_Complete.Visible := False;
//      gvYearToDateCabInstall_Missing_Items.Visible := True;
//      gvYearToDateCabInstall_Missing_Comments.Visible := True;
//      gvYearToDateCommitted_CabInstall.Visible := True;
//      gvYearToDateInstallScorecardDate.Visible := True;
//      gvYearToDateCabInstall_Complete.Visible := True;
//      gvYearToDateDaysBetween_CommCabInstall.Visible := True;
//
//      gvYearToDatePunchMfg_SalesCom.Visible := False;
//      gvYearToDatePunchMfg_MfgCom.Visible := True;
//      gvYearToDatePunchMfg_OSCom.Visible := False;
//      gvYearToDateMissing_SubDept.Visible := False;
//      gvYearToDateMissing_SubDept_Mfg.Visible := True;
//      gvYearToDateMissing_SubDept_OS.Visible := False;
//      gvYearToDatePunchMfg_SalesCheck.Visible := False;
//      gvYearToDatePunchMfg_MfgCheck.Visible := False;
//      gvYearToDatePunchMfg_OSCheck.Visible := False;
////      gvYearToDateMissing_Category.Visible := False;
////      gvYearToDateMissing_RootCause.Visible := False;
////      gvYearToDateMissing_Counter.Visible := False;
////      gvYearToDateMissing_Category_Mfg.Visible := True;
////      gvYearToDateMissing_RootCause_Mfg.Visible := True;
////      gvYearToDateMissing_Counter_Mfg.Visible := True;
////      gvYearToDateMissing_Category_OS.Visible := False;
////      gvYearToDateMissing_RootCause_OS.Visible := False;
////      gvYearToDateMissing_Counter_OS.Visible := False;
//        with gvYearToDate.DataController.Filter do begin
//          Clear;
//          Root.AddItem(gvYearToDateWeekdays, foNotLike, 'Sunday', 'Sunday');
//          Root.AddItem(gvYearToDatebidtype, foNotLike, 'Samples', 'Samples');
//          Root.AddItem(gvYearToDateCabInstall_Complete, foNotLike, '', 'Blank');
//          Root.AddItem(gvYearToDatePunchMfg_MfgCom, foNotEqual, NULL, 'Blank');
//          Active := True;
//        end;
//
//    end;
//
//    //OS
//    if gbDept.ItemIndex = 3 then begin
//      gvYearToDateSales_Class.Visible := False;
//      gvYearToDateContractor.Visible := False;
//      gvYearToDateBuyer.Visible := False;
//      gvYearToDateOwner.Visible := False;
//      gvYearToDateSales_Initial.Visible := False;
//      gvYearToDateFinalized_Sales.Visible := False;
//      gvYearToDateFinalized_Sales_Amount.Visible := False;
//      gvYearToDatesite_ready_date.Visible := False;
//      gvYearToDatecommitted_delivery_date.Visible := False;
//      gvYearToDateplanned_install_date.Visible := False;
//      gvYearToDateorders.Visible := False;
//      gvYearToDateshipped.Visible := False;
//      gvYearToDateclosed_by_payment.Visible := False;
//      gvYearToDateFinal_Invoice.Visible := False;
//      gvYearToDateJob_Location.Visible := False;
//      gvYearToDatePunch_Inst_CommitDate.Visible := False;
//      gvYearToDatePunch_Inst_Complete.Visible := True;
//      gvYearToDatePercent_Complete_InstPL.Visible := False;
//      gvYearToDatePunch_Inst_CompleteDate.Visible := False;
//      gvYearToDatePunch_Inst_MissingItems.Visible := False;
//      gvYearToDatePunch_Inst_MissingComments.Visible := False;
//      gvYearToDatePunch_Inst_LoggedInBy.Visible := False;
//      gvYearToDatePunch_Inst_LoggedInDate.Visible := False;
//      gvYearToDateCabInstall_Missing_Reasons.Visible := True;
//      gvYearToDatePunch_Inst_MissingReasons.Visible := False;
//      gvYearToDateMiles_From_Shop.Visible := True;
//      gvYearToDateShipped_Complete.Visible := False;
//      gvYearToDateDelivery_Complete.Visible := False;
//      gvYearToDateCabInstall_Missing_Items.Visible := True;
//      gvYearToDateCabInstall_Missing_Comments.Visible := True;
//      gvYearToDateCommitted_CabInstall.Visible := True;
//      gvYearToDateInstallScorecardDate.Visible := True;
//      gvYearToDateCabInstall_Complete.Visible := True;
//      gvYearToDateDaysBetween_CommCabInstall.Visible := True;
//
//      gvYearToDatePunchMfg_SalesCom.Visible := False;
//      gvYearToDatePunchMfg_MfgCom.Visible := False;
//      gvYearToDatePunchMfg_OSCom.Visible := True;
//      gvYearToDateMissing_SubDept.Visible := False;
//      gvYearToDateMissing_SubDept_Mfg.Visible := False;
//      gvYearToDateMissing_SubDept_OS.Visible := True;
//      gvYearToDatePunchMfg_SalesCheck.Visible := False;
//      gvYearToDatePunchMfg_MfgCheck.Visible := False;
//      gvYearToDatePunchMfg_OSCheck.Visible := False;
////      gvYearToDateMissing_Category.Visible := False;
////      gvYearToDateMissing_RootCause.Visible := False;
////      gvYearToDateMissing_Counter.Visible := False;
////      gvYearToDateMissing_Category_Mfg.Visible := False;
////      gvYearToDateMissing_RootCause_Mfg.Visible := False;
////      gvYearToDateMissing_Counter_Mfg.Visible := False;
////      gvYearToDateMissing_Category_OS.Visible := True;
////      gvYearToDateMissing_RootCause_OS.Visible := True;
////      gvYearToDateMissing_Counter_OS.Visible := True;
//        with gvYearToDate.DataController.Filter do begin
//          Clear;
//          Root.AddItem(gvYearToDateWeekdays, foNotLike, 'Sunday', 'Sunday');
//          Root.AddItem(gvYearToDatebidtype, foNotLike, 'Samples', 'Samples');
//          Root.AddItem(gvYearToDateCabInstall_Complete, foNotLike, '', 'Blank');
//          Root.AddItem(gvYearToDatePunchMfg_OSCom, foNotEqual, NULL, 'Blank');
//          Active := True;
//        end;
//    end;

end;

procedure TfrmScorecard.CalculateDaysBetween;
var sSql1 : String;
begin

  //Calculate days between Delivery Start and Delivery Complete  NEGATIVE
  sSql1 := ' UPDATE PCJobData SET DaysBetween_ShippedDelivery = -(SELECT (COUNT(ID) - 1) AS DaysBetween_ShippedDelivery From Calendar WHERE (OfficeWorkdays = ''Workday'')';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Shipped AND PCJobData.Closed_By_Delivery ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Closed_By_Delivery > Shipped ' ;
  dmScorecard.ADOCommand1.CommandText:= sSql1;
  dmScorecard.ADOCommand1.Execute;
  //Calculate days between Delivery Start and Delivery Complete
  sSql1 := ' UPDATE PCJobData SET DaysBetween_ShippedDelivery = (SELECT (COUNT(ID) - 1) AS DaysBetween_ShippedDelivery From Calendar WHERE (OfficeWorkdays = ''Workday'')';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Closed_By_Delivery AND PCJobData.Shipped ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Closed_By_Delivery < Shipped ' ;
  dmScorecard.ADOCommand1.CommandText:= sSql1;
  dmScorecard.ADOCommand1.Execute;
  //CALCULATE SAME DAY DELIVERY
  sSql1 := ' UPDATE PCJobData SET DaysBetween_ShippedDelivery = 0';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Closed_By_Delivery = Shipped ' ;
  dmScorecard.ADOCommand1.CommandText:= sSql1;
  dmScorecard.ADOCommand1.Execute;

  //Calculate days between Committed Install and Install Complete - LATE
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommCabInstall = (SELECT (COUNT(ID) - 1) AS DaysBetween_CommCabInstall From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Committed_CabInstall AND PCJobData.InstallScorecardDate ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND InstallScorecardDate > Committed_CabInstall ' ;
  dmScorecard.ADOCommand1.CommandText:= sSql1;
  dmScorecard.ADOCommand1.Execute;
  //Calculate days between Committed Install and Install Complete - EARLY
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommCabInstall = -(SELECT (COUNT(ID) - 1) AS DaysBetween_CommCabInstall From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.InstallScorecardDate AND PCJobData.Committed_CabInstall ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND InstallScorecardDate < Committed_CabInstall ' ;
  dmScorecard.ADOCommand1.CommandText:= sSql1;
  dmScorecard.ADOCommand1.Execute;
  //Calculate days between Committed Install and Install Complete - SAME DAY
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommCabInstall = 0';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND InstallScorecardDate = Committed_CabInstall ' ;
  dmScorecard.ADOCommand1.CommandText:= sSql1;
  dmScorecard.ADOCommand1.Execute;
  //Calculate days between Committed Install and Install Complete - NULL
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommCabInstall = NULL';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND DaysBetween_CommCabInstall IS NOT NULL AND InstallScorecardDate IS NULL ' ;
  dmScorecard.ADOCommand1.CommandText:= sSql1;
  dmScorecard.ADOCommand1.Execute;
    
//  //Calculate days between Committed Install and Install Punch List Complete
//  sSql1 := ' UPDATE PCJobData SET DaysBetween_Inst_CommPL = (SELECT (COUNT(ID) - 1) AS DaysBetween_Inst_CommPL From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure'')) ';
//  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Committed_CabInstall AND PCJobData.Punch_Inst_CompleteDate ))';
//  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Punch_Inst_CompleteDate is not NULL ' ;
//  dmScorecard.ADOCommand1.CommandText:= sSql1;
//  dmScorecard.ADOCommand1.Execute;

end;


procedure TfrmScorecard.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(frmScorecard);
end;


procedure TfrmScorecard.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sField : String;
  var fci : TcxFilterCriteriaItemList;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    screen.Cursor:= crSQLWait;
    Level1.GridView := gvYearToDate;

  //PRINT TITLE
//    if sCaller = 'DELIVERY'         then dxComponentPrinter1Link1.ReportTitle.Text := 'Shipped Report';
//    if sCaller = 'SCORECARD'        then dxComponentPrinter1Link1.ReportTitle.Text := 'Delivery Completion Scorecard';
//    if sCaller = 'INSTALLSCORECARD' then dxComponentPrinter1Link1.ReportTitle.Text := 'Install Completion Scorecard';
//    if sCaller = 'INSTALLPUNCH'     then dxComponentPrinter1Link1.ReportTitle.Text := 'Install Punch List Scorecard';
//    if sCaller = 'MFGPUNCH'         then dxComponentPrinter1Link1.ReportTitle.Text := 'Mfg Punch List Scorecard';
    dxComponentPrinter1Link1.ReportTitle.Text := 'Delivery Scorecard';
    //VISIBLE FIELDS------------------------------------------------------------------------

    if (sCaller = 'SCORECARD') then begin
      //HIDE
      gvYearToDateSales_Class.Visible := False;
      gvYearToDateContractor.Visible := False;
      gvYearToDateBuyer.Visible := False;
      gvYearToDateOwner.Visible := False;
      gvYearToDateSales_Initial.Visible := False;
      gvYearToDateFinalized_Sales.Visible := False;
      gvYearToDateFinalized_Sales_Amount.Visible := False;
      gvYearToDatesite_ready_date.Visible := False;
      gvYearToDatecommitted_delivery_date.Visible := False;
      gvYearToDateplanned_install_date.Visible := False;
      gvYearToDateorders.Visible := False;
      gvYearToDateclosed_by_payment.Visible := False;
      gvYearToDateFinal_Invoice.Visible := False;
      gvYearToDateJob_Location.Visible := False;
      gvYearToDatePunch_Inst_CommitDate.Visible := False;
      gvYearToDatePunch_Inst_Complete.Visible := False;
      gvYearToDatePercent_Complete_InstPL.Visible := False;
      gvYearToDatePunch_Inst_CompleteDate.Visible := False;
      gvYearToDatePunch_Inst_MissingItems.Visible := False;
      gvYearToDatePunch_Inst_MissingComments.Visible := False;
      gvYearToDatePunch_Inst_LoggedInBy.Visible := False;
      gvYearToDatePunch_Inst_LoggedInDate.Visible := False;
      gvYearToDatePunchMfg_SalesCom.Visible := True;
      gvYearToDatePunchMfg_MfgCom.Visible := True;
      gvYearToDatePunchMfg_OSCom.Visible := True;
      //SHOW
      gvYearToDateMiles_From_Shop.Visible := True;
//      gvYearToDateMfg_Start.Visible := True;
//      gvYearToDateDays_StartClosed.Visible := True;
//      gvYearToDateClosed_By_Mfg.Visible := True;
//      gvYearToDateDays_ClosedShipped.Visible := True;
      gvYearToDateShipped_Complete.Visible := True;
      gvYearToDateMissing_Items.Visible := True;
      gvYearToDateMissing_Comments.Visible := True;
      gvYearToDateDaysBetween_ShippedDelivery.Visible := True;
      gvYearToDateDelivery_Complete.Visible := True;
//      gvYearToDateDelivery_Missing_Items.Visible := True;
//      gvYearToDateDelivery_Missing_Comments.Visible := True;
      gvYearToDateDelivery_Complete.Visible := True;
      gvYearToDateClosed_By_Delivery.Visible := True;
//      gvYearToDateCommitted_CabInstall.Visible := True;
//      gvYearToDateInstallScorecardDate.Visible := True;
//      gvYearToDateCabInstall_Complete.Visible := True;
//      gvYearToDateCabInstall_Missing_Items.Visible := True;
//      gvYearToDateCabInstall_Missing_Comments.Visible := True;
//      gvYearToDateDaysBetween_CommCabInstall.Visible := True;
      gvYearToDateCabInstall_Missing_Reasons.Visible := False;
      gvYearToDatePunch_Inst_MissingReasons.Visible := False;
//      gvYearToDateMissing_SubDept.Visible := False;
      gvYearToDatePunchMfg_SalesCheck.Visible := False;
      gvYearToDatePunchMfg_MfgCheck.Visible := False;
      gvYearToDatePunchMfg_OSCheck.Visible := False;
      gvYearToDateMissing_SubDept.Visible := False;
      gvYearToDateMissing_SubDept_Mfg.Visible := False;
      gvYearToDateMissing_SubDept_OS.Visible := False;
      gvYearToDateSales_Initial.Visible := False;
      end;

    if (sCaller = 'INSTALLSCORECARD') then begin
      //HIDE
      gvYearToDateSales_Class.Visible := False;
      gvYearToDateContractor.Visible := False;
      gvYearToDateBuyer.Visible := False;
      gvYearToDateOwner.Visible := False;
      gvYearToDateSales_Initial.Visible := False;
      gvYearToDateFinalized_Sales.Visible := False;
      gvYearToDateFinalized_Sales_Amount.Visible := False;
      gvYearToDatesite_ready_date.Visible := False;
      gvYearToDatecommitted_delivery_date.Visible := False;
      gvYearToDateplanned_install_date.Visible := False;
      gvYearToDateorders.Visible := False;
      gvYearToDateshipped.Visible := False;
      gvYearToDateclosed_by_payment.Visible := False;
      gvYearToDateFinal_Invoice.Visible := False;
      gvYearToDateJob_Location.Visible := False;
      gvYearToDatePunch_Inst_CommitDate.Visible := False;
      gvYearToDatePunch_Inst_Complete.Visible := True;
      gvYearToDatePercent_Complete_InstPL.Visible := False;
      gvYearToDatePunch_Inst_CompleteDate.Visible := False;
      gvYearToDatePunch_Inst_MissingItems.Visible := False;
      gvYearToDatePunch_Inst_MissingComments.Visible := False;
      gvYearToDatePunch_Inst_LoggedInBy.Visible := False;
      gvYearToDatePunch_Inst_LoggedInDate.Visible := False;
      gvYearToDateCabInstall_Missing_Reasons.Visible := True;
      gvYearToDatePunch_Inst_MissingReasons.Visible := False;
      gvYearToDatePunchMfg_SalesCom.Visible := True;
      gvYearToDatePunchMfg_MfgCom.Visible := True;
      gvYearToDatePunchMfg_OSCom.Visible := True;
      //SHOW
      gvYearToDateMiles_From_Shop.Visible := True;
//      gvYearToDateMfg_Start.Visible := True;
//      gvYearToDateDays_StartClosed.Visible := True;
//      gvYearToDateClosed_By_Mfg.Visible := True;
//      gvYearToDateDays_ClosedShipped.Visible := True;
      gvYearToDateShipped_Complete.Visible := False;
      gvYearToDateDelivery_Complete.Visible := False;
//      gvYearToDateMissing_Items.Visible := True;
//      gvYearToDateMissing_Comments.Visible := True;
//      gvYearToDateDaysBetween_ShippedDelivery.Visible := True;
//      gvYearToDateDelivery_Complete.Visible := True;
      gvYearToDateCabInstall_Missing_Items.Visible := True;
      gvYearToDateCabInstall_Missing_Comments.Visible := True;
//      gvYearToDateClosed_By_Delivery.Visible := True;
      gvYearToDateCommitted_CabInstall.Visible := True;
      gvYearToDateInstallScorecardDate.Visible := True;
      gvYearToDateCabInstall_Complete.Visible := True;
      gvYearToDateDaysBetween_CommCabInstall.Visible := True;
      //gvYearToDateMissing_MainDept.Visible := True;
//      gvYearToDateMissing_SubDept.Visible := True;
//      gvYearToDateMissing_SubDept_Mfg.Visible := True;
//      gvYearToDateMissing_SubDept_OS.Visible := True;
      gvYearToDatePunchMfg_SalesCheck.Visible := False;
      gvYearToDatePunchMfg_MfgCheck.Visible := False;
      gvYearToDatePunchMfg_OSCheck.Visible := False;
//      gvYearToDateMissing_Category.Visible := False;
//      gvYearToDateMissing_RootCause.Visible := False;
//      gvYearToDateMissing_Counter.Visible := False;
//      gvYearToDateMissing_Category_Mfg.Visible := False;
//      gvYearToDateMissing_RootCause_Mfg.Visible := False;
//      gvYearToDateMissing_Counter_Mfg.Visible := False;
//      gvYearToDateMissing_Category_OS.Visible := False;
//      gvYearToDateMissing_RootCause_OS.Visible := False;
//      gvYearToDateMissing_Counter_OS.Visible := False;
      gvYearToDateMissing_SubDept.Visible := True;
      gvYearToDateMissing_SubDept_Mfg.Visible := True;
      gvYearToDateMissing_SubDept_OS.Visible := True;
      gvYearToDateSales_Initial.Visible := True;

    end;

    if (sCaller = 'INSTALLPUNCH') then begin
      //HIDE
      gvYearToDateSales_Class.Visible := False;
      gvYearToDateContractor.Visible := False;
      gvYearToDateBuyer.Visible := False;
      gvYearToDateOwner.Visible := False;
      gvYearToDateFinalized_Sales.Visible := False;
      gvYearToDateFinalized_Sales_Amount.Visible := False;
      gvYearToDatesite_ready_date.Visible := False;
      gvYearToDatecommitted_delivery_date.Visible := False;
      gvYearToDateplanned_install_date.Visible := False;
      gvYearToDateorders.Visible := False;
      gvYearToDateshipped.Visible := False;
      gvYearToDateclosed_by_payment.Visible := False;
      gvYearToDateFinal_Invoice.Visible := False;
      gvYearToDateJob_Location.Visible := False;
      gvYearToDateShipped_Complete.Visible := False;
      gvYearToDateDelivery_Complete.Visible := False;
      gvYearToDatePunch_Inst_CommitDate.Visible := False;
      gvYearToDatePercent_Complete_InstPL.Visible := False;
      gvYearToDatePunchMfg_SalesCom.Visible := False;
      gvYearToDatePunchMfg_MfgCom.Visible := False;
      gvYearToDatePunchMfg_OSCom.Visible := False;
      //SHOW
      gvYearToDateMiles_From_Shop.Visible := True;
//      gvYearToDateMfg_Start.Visible := True;
//      gvYearToDateDays_StartClosed.Visible := True;
//      gvYearToDateClosed_By_Mfg.Visible := True;
//      gvYearToDateDays_ClosedShipped.Visible := True;
//      gvYearToDateMissing_Items.Visible := True;
//      gvYearToDateMissing_Comments.Visible := True;
//      gvYearToDateDaysBetween_ShippedDelivery.Visible := True;
//      gvYearToDateDelivery_Complete.Visible := True;
      gvYearToDateCabInstall_Missing_Items.Visible := True;
      gvYearToDateCabInstall_Missing_Comments.Visible := True;
//      gvYearToDateClosed_By_Delivery.Visible := True;
//      gvYearToDateCommitted_CabInstall.Visible := True;
//      gvYearToDateInstallScorecardDate.Visible := True;
      gvYearToDateCabInstall_Complete.Visible := True;
//      gvYearToDateDaysBetween_CommCabInstall.Visible := True;

      gvYearToDatePunch_Inst_Complete.Visible := True;
      gvYearToDatePercent_Complete_InstPL.Visible := True;
      gvYearToDatePunch_Inst_CompleteDate.Visible := False;
      gvYearToDatePunch_Inst_MissingItems.Visible := True;
      gvYearToDatePunch_Inst_MissingComments.Visible := True;
      gvYearToDatePunch_Inst_LoggedInBy.Visible := False;
      gvYearToDatePunch_Inst_LoggedInDate.Visible := False;
      gvYearToDateCabInstall_Missing_Reasons.Visible := False;
      gvYearToDatePunch_Inst_MissingReasons.Visible := False;

      gvYearToDateMissing_SubDept.Visible := True;
      gvYearToDateMissing_SubDept_Mfg.Visible := True;
      gvYearToDateMissing_SubDept_OS.Visible := True;
      gvYearToDateSales_Initial.Visible := True;
    end;

  //GROUPS------------------------------------------------------------------------
  if (sCaller = 'SCORECARD') then begin
    // Date Range / Market views
    if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then begin  //Finalized by Year
      btnDateRange.Enabled:= True;
      gvYearToDateBidType.GroupIndex := -1;
      gvYearToDateshipped.GroupIndex := 0;
      gvYearToDateCommitted_CabInstall.GroupIndex := -1;
      gvYearToDatePunch_Inst_CommitDate.GroupIndex:= -1;
      // current week
      if cxTabControl1.TabIndex = 0 then
        gvYearToDateshipped.Tag := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        gvYearToDateshipped.Tag := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then
        gvYearToDateshipped.Tag := cGroupByWeek
      // group by month
      else if cxTabControl1.TabIndex = 3 then
        gvYearToDateshipped.Tag := cGroupByMonth
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then
        gvYearToDateshipped.Tag := cGroupByQuarter
      // group by year
      else if cxTabControl1.TabIndex = 5 then
        gvYearToDateshipped.Tag := cGroupByYear
      end;
    end;
  if (sCaller = 'INSTALLSCORECARD') then begin
    // Date Range / Market views
    if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then begin  //Finalized by Year
      btnDateRange.Enabled:= True;
      gvYearToDateBidType.GroupIndex := -1;
      gvYearToDateshipped.GroupIndex := -1;
      gvYearToDateCommitted_CabInstall.GroupIndex := 0;
      gvYearToDatePunch_Inst_CommitDate.GroupIndex:= -1;
      // current week
      if cxTabControl1.TabIndex = 0 then
        gvYearToDateCommitted_CabInstall.Tag := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        gvYearToDateCommitted_CabInstall.Tag := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then
        gvYearToDateCommitted_CabInstall.Tag := cGroupByWeek
      // group by month
      else if cxTabControl1.TabIndex = 3 then
        gvYearToDateCommitted_CabInstall.Tag := cGroupByMonth
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then
        gvYearToDateCommitted_CabInstall.Tag := cGroupByQuarter
      // group by year
      else if cxTabControl1.TabIndex = 5 then
        gvYearToDateCommitted_CabInstall.Tag := cGroupByYear
      end;
    end;
   if (sCaller = 'INSTALLPUNCH') then begin
    // Date Range / Market views
    if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then begin  //Finalized by Year
      btnDateRange.Enabled:= True;
      gvYearToDateBidType.GroupIndex := -1;
      gvYearToDateshipped.GroupIndex := -1;
      gvYearToDateCommitted_CabInstall.GroupIndex := -1;
      gvYearToDatePunch_Inst_CommitDate.GroupIndex:= 0;
      // current week
      if cxTabControl1.TabIndex = 0 then
        gvYearToDatePunch_Inst_CommitDate.Tag := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        gvYearToDatePunch_Inst_CommitDate.Tag := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then
        gvYearToDatePunch_Inst_CommitDate.Tag := cGroupByWeek
      // group by month
      else if cxTabControl1.TabIndex = 3 then
        gvYearToDatePunch_Inst_CommitDate.Tag := cGroupByMonth
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then
        gvYearToDatePunch_Inst_CommitDate.Tag := cGroupByQuarter
      // group by year
      else if cxTabControl1.TabIndex = 5 then
        gvYearToDatePunch_Inst_CommitDate.Tag := cGroupByYear
      end;
    end;
//  if (sCaller = 'MFGPUNCH') then begin
//    // Date Range / Market views
//    if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then begin  //Finalized by Year
//      btnDateRange.Enabled:= True;
//      gvWOscorecard_Commitdate.GroupIndex := 0;
//      // current week
//      if cxTabControl1.TabIndex = 0 then
//        gvWOscorecard_Commitdate.Tag := 0;
//      // last week
//      if cxTabControl1.TabIndex = 1 then
//        gvWOscorecard_Commitdate.Tag := 0;
//      // group by week
//      if cxTabControl1.TabIndex = 2 then
//        gvWOscorecard_Commitdate.Tag := cGroupByWeek
//      // group by month
//      else if cxTabControl1.TabIndex = 3 then
//        gvWOscorecard_Commitdate.Tag := cGroupByMonth
//      // group by quarter
//      else if cxTabControl1.TabIndex = 4 then
//        gvWOscorecard_Commitdate.Tag := cGroupByQuarter
//      // group by year
//      else if cxTabControl1.TabIndex = 5 then
//        gvWOscorecard_Commitdate.Tag := cGroupByYear
//      end;
//    end;

    //QUERY------------------------------------------------------------------------
    if ((sCaller = 'DELIVERY') OR (sCaller = 'SCORECARD'))  then begin
    // Date Range / Market views
    if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then begin  //Finalized by Year
      gvYearToDateBidType.GroupIndex := -1;
      gvYearToDateshipped.GroupIndex := 0;
      gvYearToDateCommitted_CabInstall.GroupIndex := -1;
      gvYearToDatePunch_Inst_CommitDate.GroupIndex:= -1;
      // current week
      if cxTabControl1.TabIndex = 0 then
        gvYearToDateshipped.Tag := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        gvYearToDateshipped.Tag := 0;
      // group by week
      if cxTabControl1.TabIndex = 2 then
        gvYearToDateshipped.Tag := cGroupByWeek
      // group by month
      else if cxTabControl1.TabIndex = 3 then
        gvYearToDateshipped.Tag := cGroupByMonth
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then
        gvYearToDateshipped.Tag := cGroupByQuarter
      // group by year
      else if cxTabControl1.TabIndex = 5 then
        gvYearToDateshipped.Tag := cGroupByYear
      end;
    with dmScorecard.qryReport do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM DataEntryView  ';
        // current week
        if (cxtabControl1.TabIndex = 0) then begin
          WeekBeginning := DateOf(Now);
          WeekEnding    := (DateOf(Now));
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + 'WHERE (shipped > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (shipped <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          btnDateRange.Enabled:= False;
          PCTExpandAll1.Click;
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then begin
          WeekBeginning := DateOf(Now - 7);
          WeekEnding    := DateOf(Now - 7);
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + 'WHERE (shipped > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (shipped <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          btnDateRange.Enabled:= False;
          PCTExpandAll1.Click;
        end
        //other views
        else begin

          sSql := sSql + 'WHERE (shipped >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (shipped <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          btnDateRange.Enabled:= True;
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY shipped';
        Sql.Add(sSql);
        Open;
      end;
    end
    else if sCaller = 'INSTALLSCORECARD' then begin
      with dmScorecard.qryReport do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM InstView  ';
        // current week
        if (cxtabControl1.TabIndex = 0) then begin
          WeekBeginning := DateOf(Now);
          WeekEnding    := (DateOf(Now));
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + 'WHERE (Committed_CabInstall > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Committed_CabInstall <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          PCTExpandAll1.Click;
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then begin
          WeekBeginning := DateOf(Now - 7);
          WeekEnding    := DateOf(Now - 7);
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + 'WHERE (Committed_CabInstall > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Committed_CabInstall <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          PCTExpandAll1.Click;
        end
        //other views
        else begin
          WeekEnding    := DateOf(Now);
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          sSql := sSql + 'WHERE (Committed_CabInstall >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Committed_CabInstall <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY Committed_CabInstall';
        Sql.Add(sSql);
        Open;
     end;
    end else if sCaller = 'INSTALLPUNCH' then begin
      with dmScorecard.qryReport do begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM InstView  ';
        // current week
        if (cxtabControl1.TabIndex = 0) then begin
          WeekBeginning := DateOf(Now);
          WeekEnding    := (DateOf(Now));
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + 'WHERE (Punch_Inst_CommitDate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Punch_Inst_CommitDate <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          PCTExpandAll1.Click;
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then begin
          WeekBeginning := DateOf(Now - 7);
          WeekEnding    := DateOf(Now - 7);
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + 'WHERE (Punch_Inst_CommitDate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Punch_Inst_CommitDate <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          PCTExpandAll1.Click;
        end
        //other views
        else begin
          WeekEnding    := DateOf(Now);
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          sSql := sSql + 'WHERE (Punch_Inst_CommitDate >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Punch_Inst_CommitDate <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY Punch_Inst_CommitDate';
        Sql.Add(sSql);
        Open;
     end;
    //end else if sCaller = 'MFGPUNCH' then begin
//      with dmScorecard.qryWO do begin
//        Close;
//        SQL.Clear;
//        sSQL := 'SELECT * FROM PunchList_Report  ';
//        // current week
//        if (cxtabControl1.TabIndex = 0) then begin
//          WeekBeginning := DateOf(Now);
//          WeekEnding    := (DateOf(Now));
//          j := 0;
//          i := 0;
//          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
//          WeekEnding := WeekEnding + i;
//          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
//          WeekBeginning := WeekBeginning - j;
//          sSql := sSql + 'WHERE (CommitDate > ''' + DateToStr(WeekBeginning) + ''') ';
//          sSql := sSql + '   AND (CommitDate <= ''' + DateToStr(WeekEnding)    + ''') ';
//          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
//          PCTExpandAll1.Click;
//        end
//        //  last week
//        else if  (cxtabControl1.TabIndex = 1) then begin
//          WeekBeginning := DateOf(Now - 7);
//          WeekEnding    := DateOf(Now - 7);
//          j := 0;
//          i := 0;
//          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
//          WeekEnding := WeekEnding + i;
//          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
//          WeekBeginning := WeekBeginning - j;
//          sSql := sSql + 'WHERE (CommitDate > ''' + DateToStr(WeekBeginning) + ''') ';
//          sSql := sSql + '   AND (CommitDate <= ''' + DateToStr(WeekEnding)    + ''') ';
//          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
//          PCTExpandAll1.Click;
//        end
//        //other views
//        else begin
//          WeekEnding    := DateOf(Now);
//          i := 0;
//          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
//          WeekEnding := WeekEnding + i;
//          sSql := sSql + 'WHERE (CommitDate >= ''' + DateToStr(YearBeginning) + ''') ';
//          sSql := sSql + '   AND (CommitDate <= ''' + DateToStr(WeekEnding)    + ''') ';
//          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
//          PCTCollapseAll1.Click;
//        end;    // with
//        sSql := sSql + 'ORDER BY CommitDate';
//        Sql.Add(sSql);
//        Open;
//     end;
end;

    //FILTERS------------------------------------------------------------------------
      if ((sCaller = 'SCORECARD') OR (sCaller = 'INSTALLSCORECARD') OR (sCaller = 'INSTALLPUNCH')) then
        with gvYearToDate.DataController.Filter do begin
          Clear;
          Root.AddItem(gvYearToDateWeekdays, foNotLike, 'Sunday', 'Sunday');
          Root.AddItem(gvYearToDatebidtype, foNotLike, 'Samples', 'Samples');
          if sCaller = 'INSTALLSCORECARD' then Root.AddItem(gvYearToDateCabInstall_Complete, foNotLike, '', 'Blank');    // I'm not sure why, but this was commented out. - Erik L 6/6/2016
//          if sCaller = 'INSTALLPUNCH'     then Root.AddItem(gvYearToDatePunch_Inst_Complete, foNotLike, '', 'Blank');
          Active := True;
        end;

        btnUpdate.Click;

  if sCaller = 'INSTALLSCORECARD' then gbDeptClick(Self);
  finally
  	// free resources
    screen.Cursor:= crArrow;
    SaveGridToRegistry(gvYearToDate);
  end;  // try/finally
  AppLog.Msg := 'EXIT frmCutReport.cxTabControl1Change()';
end;

procedure TfrmScorecard.Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var DateVal: TDateTime;
    sDate: ShortString;
begin
  inherited;
  if Pos(':',AText) > 0 then begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText <> '' then begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then begin
      sDate[1] := #0;//sDate[3];
      sDate[2] := #0;//sDate[4];
     // sDate[3] := #0;
//      sDate[4] := #0;
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;


procedure TfrmScorecard.mitmAboutClick(Sender: TObject);
begin
  inherited;
  // show about box
  frmAbout := TfrmAbout.Create(Self);
  with frmAbout do begin
    lblApplicationName.Caption := 'gmCutReport.exe';
    lblVersion.Caption := ExtractExeVersion;
    with memAppDescription.Lines do begin
      Clear;
      Add('The purpose of this report is to view lineal foot and dollar amounts ' +
          'for specific date ranges based on Ship Date, to measure ship date ' +
          'against install and cut dates.');
    end;
    ShowModal;
  end;
  FreeAndNil(frmAbout);
end;


procedure TfrmScorecard.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, cxGrid, False, True, True, 'xls');
  end;
end;

procedure TfrmScorecard.btnUpdateClick(Sender: TObject);
begin
  inherited;
  screen.Cursor:= crSQLWait;

  dmScorecard.ADOCommand1.CommandText := 'UPDATE Update_SubDept SET Missing_SubDept = Description WHERE MainDept = ''1'' ';
  dmScorecard.ADOCommand1.Execute;

  dmScorecard.ADOCommand1.CommandText := 'UPDATE Update_SubDept SET Missing_SubDept_Mfg = Description WHERE MainDept = ''2'' ';
  dmScorecard.ADOCommand1.Execute;

  dmScorecard.ADOCommand1.CommandText := 'UPDATE Update_SubDept SET Missing_SubDept_OS = Description WHERE MainDept = ''3'' ';
  dmScorecard.ADOCommand1.Execute;

  PCTRefreshButton1.Click;
  screen.Cursor:= crArrow;
end;

procedure TfrmScorecard.About1Click(Sender: TObject);
begin
  inherited;
  // show about box
  frmAbout := TfrmAbout.Create(Self);
  with frmAbout do begin
    lblApplicationName.Caption := 'gmShippedReport.exe';
    lblVersion.Caption := ExtractExeVersion;
    with memAppDescription.Lines do begin
      Clear;
      Add('The purpose of this report is to view lineal foot and dollar amounts ' +
          'for specific date ranges based on Ship Date, to measure ship date ' +
          'against install and cut dates.');
    end;
    ShowModal;
  end;
  FreeAndNil(frmAbout);
end;



// custom compare for  mo/ qtr/ yr
procedure TfrmScorecard.grdFinalizedSalesReportYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group by week
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
  (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));

  end
  //group by year
  else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(AYear, AYear2); //AYear - AYear2;
  end
  // default compare
  else if VarType(V1) = varNull then begin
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



// show custom group text
procedure TfrmScorecard.gvYearToDateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Level1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end      
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;          
  end;    // for
end;



procedure TfrmScorecard.gvYearToDateDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
var ColComplete, ColPercent : TcxGridColumn;
begin
//  procedure CalcFooterSummary;
//  var V1, AResult : Variant;
//    ColComplete, ColPercent: TcxGridColumn;
//    ASummary: TcxDataSummary;
//  begin
//    ColComplete := gvYearToDateShipped_Complete;
//    ColPercent  := gvYearToDatePercent_Complete_Of_Job;
//
//    ASummary := Level1.GridView.DataController.Summary;
//
//    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColPercent)];
//
//    //Shipped Complete Percentage
//    if (NOT VarIsNull(V1)) then begin
//      AResult := 0;
//      AResult := Round((V1) * 100)/100;
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColComplete)] := strToFloat(AResult);
//    end
//    else
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColComplete)] := strToFloat('0');
//      end;
//
//  // calc group summaries
//  procedure CalcGropSummaries;
//    // get group
//    function Groups: TcxDataControllerGroups;
//    begin
//      Result := gvYearToDate.DataController.Groups
//      end;
//    // calc an individual group
//    procedure CalcGroupSummary(ADataGroupIndex: Integer);
//    var
//      V1, AResult: Variant;
//      ASummaryItems: TcxDataSummaryItems;
//      ColCabCost, ColCompCost : TcxGridColumn;
//    begin
//
//      ColComplete := gvYearToDateShipped_Complete;
//      ColPercent  := gvYearToDatePercent_Complete_Of_Job;
//
//      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
//
//      //Shipped Complete Percent
//      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColPercent)];
//      if (NOT VarIsNull(V1)) then begin
//        AResult := 0;
//        AResult := Round((V1) * 100)/100;
//      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColComplete)] := strToFloat(AResult);
//    end
//    else
//      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColComplete)] := strToFloat('0');
//      end;
//
//    // calc all groups
//    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
//    var
//      I: Integer;
//    begin
//      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
//        Exit;
//      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
//        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
//        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
//      end;
//    end;
//
//  begin
//    CalcGroupSummariesByDataGroupIndex(-1);
//  end;
//
//// perform the summary calculations.
//begin
//  CalcFooterSummary;
//  CalcGropSummaries;
end;


procedure TfrmScorecard.gvYearToDateDblClick(Sender: TObject);
begin
  inherited;

  if not Assigned(frmDataEntry) then
      frmDataEntry := TfrmDataEntry.Create(Self);

  with frmDataEntry do begin
    sJobnum := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Jobnum'];
    sPart   := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Part'];
  //  sInstall  := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['planned_install_date'];
    sJobID  := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['ctJobID'];
    sClass  := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Sales_Class'];
    sDelivery := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['Committed_Delivery_Date'];
    sInstall  := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['planned_install_date'];
    ShowModal;
  end;
  FreeandNil(frmDataEntry);
  PCTRefreshButton1.Click;
end;

function TfrmScorecard.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmScorecard.gvYearToDatePercent_Complete_Of_JobGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
//  if (AText <> NULL) AND (AText <> '') then  begin
//    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
//    AText := AText + '%';
//  end;
end;

procedure TfrmScorecard.gvYearToDatePunchMfg_MfgComStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (VarNullToString(ARecord.Values[gvYearToDatePunchMfg_MfgCom.Index]) = 'Yes') then AStyle := dmScorecard.cxGreen;
end;

procedure TfrmScorecard.gvYearToDatePunchMfg_OSComStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (VarNullToString(ARecord.Values[gvYearToDatePunchMfg_OSCom.Index]) = 'Yes') then AStyle := dmScorecard.cxGreen;
end;

procedure TfrmScorecard.gvYearToDatePunchMfg_SalesComStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;

end;

procedure TfrmScorecard.gvYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmScorecard.gvYearToDateTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

// format percent of total finalized amount
procedure TfrmScorecard.grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: String);
begin
  inherited;
  AText:= StringReplace(AText, '$', '', [rfReplaceAll]);
  if AText <> '' then
    AText:= LeftStr(AText, Pos('.', AText) + 4) + '%';
end;


// implement a date range
procedure TfrmScorecard.btnDateRangeClick(Sender: TObject);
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

procedure TfrmScorecard.btnDoorsClick(Sender: TObject);
begin
  inherited;
//  if not Assigned(frmDoorOrders) then
//      frmDoorOrders := TfrmDoorOrders.Create(Self);
//
//  with frmDoorOrders do begin
//    sJobID  := TcxGridDBTableView(level1.GridView).DataController.dataset.FieldValues['ctJobID'];
//    ShowModal;
//  end;
//  FreeandNil(frmDoorOrders);
end;

// display filtered columns in sky blue
procedure TfrmScorecard.gvWOscorecardCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
//  inherited;
//  for I := 0 to TcxGridDBTableView(Level2.GridView).ItemCount - 1 do begin   // Iterate
//    // by week tag = 2
//    if (Pos(TcxGridDBTableView(Level2.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
//        (TcxGridDBTableView(Level2.GridView).Items[I].Tag = cGroupByWeek) then begin
//      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
//        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
//      end else
//        AViewInfo.Text := 'Week ending: (BLANK) ';
//    end 
//    // by month tag = 3
//    else if (Pos(TcxGridDBTableView(Level2.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
//        (TcxGridDBTableView(Level2.GridView).Items[I].Tag = cGroupByMonth) then begin
//      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
//        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
//      end else
//        AViewInfo.Text := 'Month ending: (BLANK) ';
//    end
//    // by quarter Tag=4
//    else if (Pos(TcxGridDBTableView(Level2.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
//      (TcxGridDBTableView(Level2.GridView).Items[I].Tag = cGroupByQuarter) then begin
//      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
//        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
//      else
//        AViewInfo.Text := 'Qtr: (BLANK) ';
//    end
//    // by year Tag=5
//    else if (Pos(TcxGridDBTableView(Level2.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
//       (TcxGridDBTableView(Level2.GridView).Items[I].Tag = cGroupByYear) then begin
//      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
//        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
//        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
//      end      
//      else
//        AViewInfo.Text := 'YearQtr: (BLANK) ';
//    end;          
//  end;    // for
end;

procedure TfrmScorecard.gvWOscorecardDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

//  //group by week
//  if (TcxGridDBTableView(Level2.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
//  (TcxGridDBTableView(Level2.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
//    (TcxGridDBTableView(Level2.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
//    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
//  end
//  //group by month
//  else if (TcxGridDBTableView(Level2.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
//    (TcxGridDBTableView(Level2.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
//    (TcxGridDBTableView(Level2.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
//    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
//  end
//  // group records by quarter
//  else if (TcxGridDBTableView(Level2.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
//    (TcxGridDBTableView(Level2.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
//    (TcxGridDBTableView(Level2.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
//    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));
//
//  end
//  //group by year
//  else if (TcxGridDBTableView(Level2.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
//    (TcxGridDBTableView(Level2.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
//    (TcxGridDBTableView(Level2.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
//    DecodeDate(V1, AYear, AMonth1, ADay);
//    DecodeDate(V2, AYear2, AMonth2, ADay);
//    Compare := VarCompare(AYear, AYear2); //AYear - AYear2;
//  end
//  // default compare
//  else if VarType(V1) = varNull then begin
//    if VarType(V2) = varNull then
//      Compare := 0
//    else
//      Compare := 1
//  end
//  else
//    if VarType(V2) = varNull then
//      Compare := -1
//    else
//      Compare := VarCompare(V1, V2);
end;

procedure TfrmScorecard.gvWOscorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmScorecard.gvYearToDateCabInstall_Missing_LoggedInDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
var sPlanned, sScored : String;  dPlanned, dScored : TDateTime;
begin
  inherited;
  sPlanned := VarNullToString(ARecord.Values[gvYearToDateCommitted_CabInstall.Index]);
  sScored  := VarNullToString(ARecord.Values[gvYearToDateCabInstall_Missing_LoggedInDate.Index]);
  if (sScored <> '') then begin
  dPlanned  := StrToDate(sPlanned);
  dScored   := StrToDate(sScored);
  if DaysBetween(dPlanned, dScored) > 2 then AStyle := dmScorecard.cxRed;
 end;
end;

procedure TfrmScorecard.gvYearToDateCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


// return the quarter a date is in
function TfrmScorecard.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
    i, iQtr: integer;
begin
//   i := GetDateElement(Adate, deMonth) div 4 + 1;
  i := GetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := GetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;


// return starting month of quarter
function TfrmScorecard.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
begin
  iMonth := GetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
//  Result := GetDateElement(ADate, deMonth) div 4 * 3 + 1;
end;


// return a dates starting quarter date
function TfrmScorecard.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(GetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;



// return a dates ending quarter date
function TfrmScorecard.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := GetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;


end.
