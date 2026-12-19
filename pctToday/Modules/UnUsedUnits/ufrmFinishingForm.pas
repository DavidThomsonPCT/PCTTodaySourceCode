unit ufrmFinishingForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxClasses, cxGridLevel, cxGrid, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxTextEdit,
  cxCalendar, cxCurrencyEdit, DateUtils, uGridOperations, uGASBinder,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  dxPScxGrid6Lnk, dxSkinscxPCPainter, cxMemo, cxContainer, cxLabel;

type
  TfrmFinishingForm = class(TPCTSecureForm)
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
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvFinishForm: TcxGridDBBandedTableView;
    gvFinishFormJobNum: TcxGridDBBandedColumn;
    gvFinishFormPart: TcxGridDBBandedColumn;
    gvFinishFormJob_Name: TcxGridDBBandedColumn;
    gvFinishFormMfg_Start: TcxGridDBBandedColumn;
    gvFinishFormJobID: TcxGridDBBandedColumn;
    gvFinishFormDoors_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormOrders: TcxGridDBBandedColumn;
    gvFinishFormWood: TcxGridDBBandedColumn;
    gvFinishFormFinish_Type: TcxGridDBBandedColumn;
    gvFinishFormFinish_Color: TcxGridDBBandedColumn;
    gvFinishFormID: TcxGridDBBandedColumn;
    gvFinishFormJobSchedule: TcxGridDBBandedColumn;
    gvFinishFormHoursPerJob: TcxGridDBBandedColumn;
    gvFinishFormPullOuts_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormDDP_PercentComplete: TcxGridDBBandedColumn;
    gvFinishFormDDP_CartQty: TcxGridDBBandedColumn;
    gvFinishFormDDP_Hours_Total: TcxGridDBBandedColumn;
    gvFinishFormFinish_Total_PercentComplete: TcxGridDBBandedColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    gvFinishFormDDP_Remaining: TcxGridDBBandedColumn;
    gvFinishFormDDP_Cleaning_Remaining: TcxGridDBBandedColumn;
    gvFinishFormDDP_Cleaning_PercentComplete: TcxGridDBBandedColumn;
    gvFinishFormDDP_Cleaning_Hours_Total: TcxGridDBBandedColumn;
    gvFinishFormComments: TcxGridDBBandedColumn;
    lblDate: TcxLabel;
    btnCloseForm: TToolButton;
    gvFinishFormCabinets_Masking_Remaining: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Masking_PercentComplete: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Cleaning_Remaining: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Cleaning_Completed: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Cleaning_PercentComplete: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Remaining: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Completed: TcxGridDBBandedColumn;
    gvFinishFormMoldings_PercentComplete: TcxGridDBBandedColumn;
    gvFinishFormMoldings_CartQty: TcxGridDBBandedColumn;
    gvFinishFormMoldings_CartLaps: TcxGridDBBandedColumn;
    gvFinishFormDDP_CartLaps: TcxGridDBBandedColumn;
    gvFinishFormDDPMCartQty: TcxGridDBBandedColumn;
    gvFinishFormDDPMCartLaps: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Cleaning_Hours_Total: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Hours_Total: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Masking_Hours_Total: TcxGridDBBandedColumn;
    gvFinishFormDDP_Glazing_Remaining: TcxGridDBBandedColumn;
    gvFinishFormDDP_Glazing_PercentComplete: TcxGridDBBandedColumn;
    gvFinishFormDDP_Glazing_Hours_Total: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Glazing_Remaining: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Glazing_PercentComplete: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Glazing_Hours_Total: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Towline_Remaining: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Towline_Completed: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Towline_PercentComplete: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Towline_Hours_Total: TcxGridDBBandedColumn;
    gvFinishFormCabinets_CartQty: TcxGridDBBandedColumn;
    gvFinishFormCabinets_CartLaps: TcxGridDBBandedColumn;
    gvFinishFormCabinets_QA_Remaining: TcxGridDBBandedColumn;
    gvFinishFormCabinets_QA_Completed: TcxGridDBBandedColumn;
    gvFinishFormCabinets_QA_PercentComplete: TcxGridDBBandedColumn;
    gvFinishFormCabinets_QA_Hours_Total: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Glazing_Remaining: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Glazing_Completed: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Glazing_PercentComplete: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Glazing_Hours_Total: TcxGridDBBandedColumn;
    gvFinishFormTowlineSUM: TcxGridDBBandedColumn;
    gvFinishFormGlazingSUM: TcxGridDBBandedColumn;
    gvFinishFormQASUM: TcxGridDBBandedColumn;
    gvFinishFormTowlineRemaining: TcxGridDBBandedColumn;
    gvFinishFormGlazingRemaining: TcxGridDBBandedColumn;
    gvFinishFormQARemaining: TcxGridDBBandedColumn;
    gvFinishFormComments_Towline: TcxGridDBBandedColumn;
    gvFinishFormComments_QA: TcxGridDBBandedColumn;
    gvFinishFormPlanned_Shipped_Date: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Masking_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Masking_Hours_Complete: TcxGridDBBandedColumn;
    gvFinishFormDDP_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishFormDDP_Hours_Complete: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Hours_Complete: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Towline_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Towline_Hours_Complete: TcxGridDBBandedColumn;
    gvFinishFormDDP_Glazing_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishFormDDP_Glazing_Hours_Complete: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Glazing_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Glazing_Hours_Complete: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Glazing_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Glazing_Hours_Complete: TcxGridDBBandedColumn;
    gvFinishFormDDP_Cleaning_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishFormDDP_Cleaning_Hours_Complete: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Cleaning_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Cleaning_Hours_Complete: TcxGridDBBandedColumn;
    gvFinishFormCabinets_QA_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishFormCabinets_QA_Hours_Complete: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Masking_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormDDP_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormMoldings_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormDDP_Glazing_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Glazing_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Glazing_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormDDP_Cleaning_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormMoldings_Cleaning_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormCabinets_QA_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormCabinets_Towline_TotalQty: TcxGridDBBandedColumn;
    gvFinishFormWeekDays: TcxGridDBBandedColumn;
    gvFinishFormNum_of_Cabs: TcxGridDBBandedColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvFinishFormFinish_Total_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvFinishFormEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFinishFormEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvFinishFormDDP_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvFinishFormDDP_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormDDP_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormDDP_Cleaning_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormDDP_Cleaning_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormDDP_Cleaning_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure btnCloseFormClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvFinishFormCabinets_Masking_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishFormCabinets_Masking_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormCabinets_Masking_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormMoldings_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishFormMoldings_Cleaning_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishFormMoldings_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormMoldings_Cleaning_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormMoldings_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormMoldings_Cleaning_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormMoldings_Glazing_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishFormDDP_Glazing_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishFormDDP_Glazing_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormMoldings_Glazing_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormDDP_Glazing_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormMoldings_Glazing_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure dxComponentPrinter1StartGenerateReport(Sender: TObject;
      AReportLink: TBasedxReportLink);
    procedure dxComponentPrinter1EndGenerateReport(Sender: TObject;
      AReportLink: TBasedxReportLink);
    procedure gvFinishFormCabinets_Towline_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishFormCabinets_Towline_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormCabinets_Towline_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormCabinets_Towline_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFinishFormCabinets_Glazing_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishFormCabinets_Glazing_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormCabinets_Glazing_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormCabinets_QA_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishFormCabinets_QA_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormCabinets_QA_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishFormCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvFinishFormOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
    sColumn, sTask, sDepartment, sStart, sEnd, sToday, sTomorrow, sHours, sLate, sTomHours, sDept, sFinishSender : String;
    bTomorrow : Boolean;
  end;

var
  frmFinishingForm: TfrmFinishingForm;

implementation
uses udmMfgQuantities, ufrmMfgQuantities, udmManufQuantities;

{$R *.dfm}

procedure TfrmFinishingForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
var sSql : String;
begin
    Toolbar1.SetFocus;

   sSql := 'UPDATE MfgQuantities_FinishView SET Total_PercentComplete = (FLOOR((((Total_Hours_Total) - (Total_Hours_Remaining))/(Total_Hours_Total))*100))/100 ';
   sSql := sSql + 'WHERE Total_Hours_Total > 0 ';

//    sSql := 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR((COALESCE(Finish_DDP_Towline_Completed,0) + COALESCE(Finish_DDP_Cleaning_Completed,0) ';
//    sSql := sSql + '+ COALESCE(Finish_Cabinets_Masking_Completed,0) + COALESCE(Finish_Moldings_Completed,0) + COALESCE(Finish_Moldings_Cleaning_Completed,0)) / ';
//    sSql := sSql + '(COALESCE(Finish_DDP_Towline_TotalQty,0) + COALESCE(Finish_DDP_Cleaning_TotalQty,0) + COALESCE(Finish_Cabinets_Masking_TotalQty,0) + ';
//    sSql := sSql + 'COALESCE(Finish_Moldings_TotalQty,0) + COALESCE(Finish_Moldings_Cleaning_TotalQty,0))*100)/100) WHERE Finish_DDP_Towline_TotalQty > 0 ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;

end;

procedure TfrmFinishingForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.1i';
  inherited;
  WindowState := wsMaximized;
end;

procedure TfrmFinishingForm.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_ESCAPE then self.Close;
end;

procedure TfrmFinishingForm.FormShow(Sender: TObject);
var I : integer; fci: TcxFilterCriteriaItemList;
begin
  inherited;
  Toolbar1.SetFocus;

  for I := 11 to gvFinishForm.ColumnCount - 1 do
    gvFinishForm.Columns[I].Visible := False;
  for I := 2 to gvFinishForm.Bands.Count - 1 do
    gvFinishForm.Bands.Items[I].Visible := False;

  gvFinishFormPlanned_Shipped_Date.Visible := True;
  gvFinishFormOrders.Visible := True;

  //Set top header
    dxComponentPrinter1Link1.PrinterPage.PageHeader.CenterTitle.Text := sDept;

 if sFinishSender = 'Finish Old' then begin

  if sColumn = 'Towline' then begin
   gvFinishForm.Bands.Items[2].Visible := True;
   gvFinishForm.Bands.Items[3].Visible := True;
   gvFinishFormMoldings_TotalQty.Visible := True;
   gvFinishFormMoldings_PercentComplete.Visible := True;
   gvFinishFormDDP_TotalQty.Visible := True;
   gvFinishFormDDP_PercentComplete.Visible := True;
//   gvFinishFormDDP_CartQty.Visible := True;
//   gvFinishFormDDPMCartQty.Visible := True;
//   gvFinishFormDDPMCartLaps.Visible := True;
   gvFinishFormDDP_Hours_Total.Visible := True;
   gvFinishFormMoldings_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[9].Visible := True;
   gvFinishFormCabinets_Towline_TotalQty.Visible := True;
   gvFinishFormCabinets_Towline_PercentComplete.Visible := True;
   gvFinishFormCabinets_Towline_Hours_Total.Visible := True;
//   gvFinishFormCabinets_CartQty.Visible := True;
//   gvFinishFormCabinets_CartLaps.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments_Towline.Visible := True;
   dxComponentPrinter1Link1.PrinterPage.Orientation := poLandscape;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs - Towline' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs - Towline' + ' - ' + 'Today''s Schedule: ' + sToday;
  end;


  if sColumn = 'Glazing' then begin
   gvFinishForm.Bands.Items[6].Visible := True;
   gvFinishForm.Bands.Items[7].Visible := True;
   gvFinishFormDDP_Glazing_TotalQty.Visible := True;
   gvFinishFormDDP_Glazing_PercentComplete.Visible := True;
   gvFinishFormDDP_Glazing_Hours_Total.Visible := True;
   gvFinishFormMoldings_Glazing_TotalQty.Visible := True;
   gvFinishFormMoldings_Glazing_PercentComplete.Visible := True;
   gvFinishFormMoldings_Glazing_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[10].Visible := True;
   gvFinishFormCabinets_Glazing_TotalQty.Visible := True;
   gvFinishFormCabinets_Glazing_PercentComplete.Visible := True;
   gvFinishFormCabinets_Glazing_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments.Visible        := True;
   dxComponentPrinter1Link1.PrinterPage.Orientation := poLandscape;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs Glazing' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs - Glazing' + ' - ' + 'Today''s Schedule: ' + sToday;
   end;


  if sColumn = 'QA' then begin
   gvFinishForm.Bands.Items[4].Visible := True;
   gvFinishForm.Bands.Items[5].Visible := True;
   gvFinishFormMoldings_Cleaning_TotalQty.Visible := True;
   gvFinishFormMoldings_Cleaning_PercentComplete.Visible := True;
   gvFinishFormDDP_Cleaning_TotalQty.Visible := True;
   gvFinishFormDDP_Cleaning_PercentComplete.Visible := True;
   gvFinishFormDDP_Cleaning_Hours_Total.Visible := True;
   gvFinishFormMoldings_Cleaning_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[11].Visible := True;
   gvFinishFormCabinets_QA_TotalQty.Visible := True;
   gvFinishFormCabinets_QA_PercentComplete.Visible := True;
   gvFinishFormCabinets_QA_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments_QA.Visible := True;
   dxComponentPrinter1Link1.PrinterPage.Orientation := poLandscape;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Finishing: Doors, Drawers, Pull-Outs - QA' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Finishing: Doors, Drawers, Pull-Outs - QA' + ' - ' + 'Today''s Schedule: ' + sToday;

  end;

    if sColumn = 'Masking' then begin
   gvFinishForm.Bands.Items[8].Visible := True;
   gvFinishFormCabinets_Masking_TotalQty.Visible := True;
   gvFinishFormCabinets_Masking_PercentComplete.Visible := True;
   gvFinishFormCabinets_Masking_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments_Towline.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Cabinet - Masking' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Cabinet - Masking' + ' - ' + 'Today''s Schedule: ' + sToday;

   end;


 end;


 if sFinishSender = 'DDPM' then begin

  if sColumn = 'Towline' then begin
   gvFinishForm.Bands.Items[2].Visible := True;
   gvFinishForm.Bands.Items[3].Visible := True;
   gvFinishFormMoldings_TotalQty.Visible := True;
   gvFinishFormMoldings_PercentComplete.Visible := True;
   gvFinishFormDDP_TotalQty.Visible := True;
   gvFinishFormDDP_PercentComplete.Visible := True;
//   gvFinishFormDDP_CartQty.Visible := True;
//   gvFinishFormDDPMCartQty.Visible := True;
//   gvFinishFormDDPMCartLaps.Visible := True;
   gvFinishFormDDP_Hours_Total.Visible := True;
   gvFinishFormMoldings_Hours_Total.Visible := True;

//   gvFinishForm.Bands.Items[9].Visible := True;
//   gvFinishFormCabinets_Towline_TotalQty.Visible := True;
//   gvFinishFormCabinets_Towline_PercentComplete.Visible := True;
//   gvFinishFormCabinets_Towline_Hours_Total.Visible := True;
//   gvFinishFormCabinets_CartQty.Visible := True;
//   gvFinishFormCabinets_CartLaps.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments_Towline.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs - Towline' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs - Towline' + ' - ' + 'Today''s Schedule: ' + sToday;
  end;


  if sColumn = 'Glazing' then begin
   gvFinishForm.Bands.Items[6].Visible := True;
   gvFinishForm.Bands.Items[7].Visible := True;
   gvFinishFormDDP_Glazing_TotalQty.Visible := True;
   gvFinishFormDDP_Glazing_PercentComplete.Visible := True;
   gvFinishFormDDP_Glazing_Hours_Total.Visible := True;
   gvFinishFormMoldings_Glazing_TotalQty.Visible := True;
   gvFinishFormMoldings_Glazing_PercentComplete.Visible := True;
   gvFinishFormMoldings_Glazing_Hours_Total.Visible := True;

//   gvFinishForm.Bands.Items[10].Visible := True;
//   gvFinishFormCabinets_Glazing_TotalQty.Visible := True;
//   gvFinishFormCabinets_Glazing_PercentComplete.Visible := True;
//   gvFinishFormCabinets_Glazing_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments.Visible        := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs Glazing' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs - Glazing' + ' - ' + 'Today''s Schedule: ' + sToday;
   end;


  if sColumn = 'QA' then begin
   gvFinishForm.Bands.Items[4].Visible := True;
   gvFinishForm.Bands.Items[5].Visible := True;
   gvFinishFormMoldings_Cleaning_TotalQty.Visible := True;
   gvFinishFormMoldings_Cleaning_PercentComplete.Visible := True;
   gvFinishFormDDP_Cleaning_TotalQty.Visible := True;
   gvFinishFormDDP_Cleaning_PercentComplete.Visible := True;
   gvFinishFormDDP_Cleaning_Hours_Total.Visible := True;
   gvFinishFormMoldings_Cleaning_Hours_Total.Visible := True;

//   gvFinishForm.Bands.Items[11].Visible := True;
//   gvFinishFormCabinets_QA_TotalQty.Visible := True;
//   gvFinishFormCabinets_QA_PercentComplete.Visible := True;
//   gvFinishFormCabinets_QA_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments_QA.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Finishing: Doors, Drawers, Pull-Outs - QA' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Finishing: Doors, Drawers, Pull-Outs - QA' + ' - ' + 'Today''s Schedule: ' + sToday;

  end;
 end;

  if sFinishSender = 'Cabinets' then begin

  if sColumn = 'Towline' then begin
//   gvFinishForm.Bands.Items[2].Visible := True;
//   gvFinishForm.Bands.Items[3].Visible := True;

   gvFinishForm.Bands.Items[9].Visible := True;
   gvFinishFormCabinets_Towline_TotalQty.Visible := True;
   gvFinishFormCabinets_Towline_PercentComplete.Visible := True;
   gvFinishFormCabinets_Towline_Hours_Total.Visible := True;
//   gvFinishFormCabinets_CartQty.Visible := True;
//   gvFinishFormCabinets_CartLaps.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments_Towline.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs - Towline' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs - Towline' + ' - ' + 'Today''s Schedule: ' + sToday;
  end;


  if sColumn = 'Glazing' then begin
//   gvFinishForm.Bands.Items[6].Visible := True;
//   gvFinishForm.Bands.Items[7].Visible := True;
//   gvFinishFormDDP_Glazing_TotalQty.Visible := True;
//   gvFinishFormDDP_Glazing_PercentComplete.Visible := True;
//   gvFinishFormDDP_Glazing_Hours_Total.Visible := True;
//   gvFinishFormMoldings_Glazing_TotalQty.Visible := True;
//   gvFinishFormMoldings_Glazing_PercentComplete.Visible := True;
//   gvFinishFormMoldings_Glazing_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[10].Visible := True;
   gvFinishFormCabinets_Glazing_TotalQty.Visible := True;
   gvFinishFormCabinets_Glazing_PercentComplete.Visible := True;
   gvFinishFormCabinets_Glazing_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments.Visible        := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs Glazing' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Doors, Drawers, Pull-Outs - Glazing' + ' - ' + 'Today''s Schedule: ' + sToday;
   end;


  if sColumn = 'QA' then begin
//   gvFinishForm.Bands.Items[4].Visible := True;
//   gvFinishForm.Bands.Items[5].Visible := True;
//   gvFinishFormMoldings_Cleaning_TotalQty.Visible := True;
//   gvFinishFormMoldings_Cleaning_PercentComplete.Visible := True;
//   gvFinishFormDDP_Cleaning_TotalQty.Visible := True;
//   gvFinishFormDDP_Cleaning_PercentComplete.Visible := True;
//   gvFinishFormDDP_Cleaning_Hours_Total.Visible := True;
//   gvFinishFormMoldings_Cleaning_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[11].Visible := True;
   gvFinishFormCabinets_QA_TotalQty.Visible := True;
   gvFinishFormCabinets_QA_PercentComplete.Visible := True;
   gvFinishFormCabinets_QA_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments_QA.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Finishing: Doors, Drawers, Pull-Outs - QA' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Finishing: Doors, Drawers, Pull-Outs - QA' + ' - ' + 'Today''s Schedule: ' + sToday;

  end;



    if sColumn = 'Masking' then begin
   gvFinishForm.Bands.Items[8].Visible := True;
   gvFinishFormCabinets_Masking_TotalQty.Visible := True;
   gvFinishFormCabinets_Masking_PercentComplete.Visible := True;
   gvFinishFormCabinets_Masking_Hours_Total.Visible := True;

   gvFinishForm.Bands.Items[12].Visible := True;
   gvFinishFormComments_Towline.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := 'Cabinet - Masking' + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := 'Cabinet - Masking' + ' - ' + 'Today''s Schedule: ' + sToday;

   end;
  end;


  if sColumn = 'Glazing' then begin
      with dmMfgQuantities.qryFinishForm do begin
      Close;
      sql.Clear;
      Sql.Add('SELECT *,  ');
      Sql.Add(' (COALESCE(DDP_CartQty,0) + COALESCE(Moldings_CartQty,0)) AS DDPM_CartQty, ');
      Sql.Add('(COALESCE(DDP_CartLaps,0) + COALESCE(Moldings_CartLaps,0)) AS DDPM_CartLaps, ');
      Sql.Add('(COALESCE(DDP_TotalQty,0) + COALESCE(Moldings_TotalQty,0) + COALESCE(Cabinets_Towline_TotalQty,0)) AS TowlineSUM, ');
      Sql.Add('(COALESCE(DDP_Glazing_TotalQty,0) + COALESCE(Moldings_Glazing_TotalQty,0) + COALESCE(Cabinets_Glazing_TotalQty,0)) AS GlazingSUM, ');
      Sql.Add('(COALESCE(DDP_Cleaning_TotalQty,0) + COALESCE(Moldings_Cleaning_TotalQty,0) + COALESCE(Cabinets_QA_TotalQty,0)) AS QASUM, ');
      Sql.Add('(COALESCE(DDP_Remaining,0) + COALESCE(Cabinets_Towline_Remaining,0) + COALESCE(Moldings_Remaining,0)) AS TowlineRemainingSUM, ');
      Sql.Add('(COALESCE(DDP_Glazing_Remaining,0) + COALESCE(Moldings_Glazing_Remaining,0) + COALESCE(Cabinets_Glazing_Remaining,0)) AS GlazingRemainingSUM, ');
      Sql.Add('(COALESCE(DDP_Cleaning_Remaining,0) + COALESCE(Cabinets_QA_Remaining,0) + COALESCE(Moldings_Cleaning_Remaining,0)) AS QARemainingSUM ');
      Sql.Add(' FROM MfgQuantities_FinishView WHERE Mfg_Start >= ''11/1/2011'' ');
      Sql.Add(' AND ((Finish_Type  LIKE ''Stain/Glaze'') OR (Finish_Type  LIKE ''Special Stain'') OR (Finish_Type  LIKE ''Paint/Glaze'') OR ');
      Sql.Add('(Finish_Type  LIKE ''Special Paint'')) ORDER BY Mfg_Start, Orders, Finish_Type, Finish_Color ');
      Open;
      end;
  end
  else begin
      with dmMfgQuantities.qryFinishForm do begin
      Close;
      sql.Clear;
      Sql.Add('SELECT *, ');
      Sql.Add('(COALESCE(DDP_CartQty,0) + COALESCE(Moldings_CartQty,0)) AS DDPM_CartQty, ');
      Sql.Add('(COALESCE(DDP_TotalQty,0) + COALESCE(Moldings_TotalQty,0) + COALESCE(Cabinets_Towline_TotalQty,0)) AS TowlineSUM, ');
      Sql.Add('(COALESCE(DDP_Glazing_TotalQty,0) + COALESCE(Moldings_Glazing_TotalQty,0) + COALESCE(Cabinets_Glazing_TotalQty,0)) AS GlazingSUM, ');
      Sql.Add('(COALESCE(DDP_Cleaning_TotalQty,0) + COALESCE(Moldings_Cleaning_TotalQty,0) + COALESCE(Cabinets_QA_TotalQty,0)) AS QASUM, ');
      Sql.Add('(COALESCE(DDP_Remaining,0) + COALESCE(Cabinets_Towline_Remaining,0) + COALESCE(Moldings_Remaining,0)) AS TowlineRemainingSUM, ');
      Sql.Add('(COALESCE(DDP_Glazing_Remaining,0) + COALESCE(Moldings_Glazing_Remaining,0) + COALESCE(Cabinets_Glazing_Remaining,0)) AS GlazingRemainingSUM, ');
      Sql.Add('(COALESCE(DDP_Cleaning_Remaining,0) + COALESCE(Cabinets_QA_Remaining,0) + COALESCE(Moldings_Cleaning_Remaining,0)) AS QARemainingSUM, ');
      Sql.Add('(COALESCE(DDP_CartLaps,0) + COALESCE(Moldings_CartLaps,0)) AS DDPM_CartLaps FROM MfgQuantities_FinishView WHERE Mfg_Start >= ''11/1/2011'' ');
      Sql.Add('AND Finish_Type NOT LIKE ''Unfinished'' ORDER BY Mfg_Start, Orders, Finish_Type, Finish_Color ');
      Open;
      end;
  end;

  //APPLY FILTERS

  if sColumn = 'Towline' then begin

  with gvFinishForm.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;

    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormJobSchedule,foGreaterEqual, '0', 'Department Start Range');
//    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
    fci.AddItem(gvFinishFormTowlineSUM, foGreater, '0', '0');
    fci.AddItem(gvFinishFormTowlineRemaining, foGreater, '0', '0');
//    fci.AddItem(gvFinishFormMoldings_TotalQty, foGreater, '0', '0');

//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormDDP_PercentComplete, foNotEqual, '1', '100%');
////    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormDDP_TotalQty, foGreater, '0', '0');
////
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormMoldings_PercentComplete, foNotEqual, '1', '100%');
////    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormMoldings_TotalQty, foGreater, '0', '0');
//
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormCabinets_Towline_PercentComplete, foNotEqual, '1', '100%');
////    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormCabinets_Towline_TotalQty, foGreater, '0', '0');

    Active := True;
    end;
  end;

  if sColumn = 'QA' then begin

  with gvFinishForm.DataController.Filter do begin
    //Clear;
//    Root.BoolOperatorKind := fboOR;
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormJobSchedule,foGreaterEqual, '-4', 'Department Start Range');
//    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormDDP_Cleaning_TotalQty, foGreater, '0', '0');
//    fci.AddItem(gvFinishFormMoldings_Cleaning_TotalQty, foGreater, '0', '0');
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormDDP_Cleaning_PercentComplete, foLess, '1', '100%');
//    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormDDP_Cleaning_TotalQty, foGreater, '0', '0');
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormMoldings_Cleaning_PercentComplete, foNotEqual, '1', '100%');
//    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormMoldings_Cleaning_TotalQty, foGreater, '0', '0');
//    Active := True;

    Clear;
    Root.BoolOperatorKind := fboAND;

    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormJobSchedule,foGreaterEqual, '-4', 'Department Start Range');
//    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormDDP_TotalQty, foGreater, '0', '0');
//    fci.AddItem(gvFinishFormMoldings_TotalQty, foGreater, '0', '0');
    fci.AddItem(gvFinishFormQASUM, foGreater, '0', '0');
    fci.AddItem(gvFinishFormQARemaining, foGreater, '0', '0');
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormDDP_Cleaning_PercentComplete, foNotEqual, '1', '100%');
////    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormDDP_Cleaning_TotalQty, foGreater, '0', '0');
////
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormMoldings_Cleaning_PercentComplete, foNotEqual, '1', '100%');
////    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormMoldings_Cleaning_TotalQty, foGreater, '0', '0');
//
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormCabinets_QA_PercentComplete, foNotEqual, '1', '100%');
////    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormCabinets_QA_TotalQty, foGreater, '0', '0');

    Active := True;

   end;
  end;

  if sColumn = 'Glazing' then begin

  with gvFinishForm.DataController.Filter do begin
//    Clear;
//    Root.BoolOperatorKind := fboOR;
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormJobSchedule,foGreaterEqual, '-4', 'Department Start Range');
//    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormDDP_Glazing_TotalQty, foGreater, '0', '0');
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormDDP_Glazing_PercentComplete, foLess, '1', '100%');
//    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormDDP_Glazing_TotalQty, foGreater, '0', '0');
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormMoldings_Glazing_PercentComplete, foNotEqual, '1', '100%');
//    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormMoldings_Glazing_TotalQty, foGreater, '0', '0');
//    Active := True;

    Clear;
    Root.BoolOperatorKind := fboAND;

    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormJobSchedule,foGreaterEqual, '-4', 'Department Start Range');
//    fci.AddItem(gvFinishFormDDP_Glazing_TotalQty, foGreater, '0', '0');
    fci.AddItem(gvFinishFormGlazingSUM, foGreater, '0', '0');
    fci.AddItem(gvFinishFormGlazingRemaining, foGreater, '0', '0');

//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormJobSchedule,foGreaterEqual, '-4', 'Department Start Range');
//    fci.AddItem(gvFinishFormMoldings_Glazing_TotalQty, foGreater, '0', '0');
////    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
////    fci.AddItem(gvFinishFormDDP_TotalQty, foGreater, '0', '0');
////    fci.AddItem(gvFinishFormMoldings_TotalQty, foGreater, '0', '0');
//
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormDDP_Glazing_PercentComplete, foNotEqual, '1', '100%');
////    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormDDP_Glazing_TotalQty, foGreater, '0', '0');
////
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFinishFormMoldings_Glazing_PercentComplete, foNotEqual, '1', '100%');
////    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
//    fci.AddItem(gvFinishFormMoldings_Glazing_TotalQty, foGreater, '0', '0');

    Active := True;

   end;
  end;

  if sColumn = 'Masking' then begin

  with gvFinishForm.DataController.Filter do begin
    Clear;
    fci := Root.AddItemList(fboAND);
    fci.AddItem(gvFinishFormCabinets_Masking_TotalQty, foGreater, '0', '0');
    fci := Root.AddItemList(fboAND);
    fci.AddItem(gvFinishFormCabinets_Masking_PercentComplete, foNotEqual, '1', '100%');
    fci.AddItem(gvFinishFormCabinets_Masking_TotalQty, foGreater, '0', '0');
    Active := True;
   end;
  end;

  if sColumn = 'Cabinets Glazing' then begin

  with gvFinishForm.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    fci := Root.AddItemList(fboAND);
    fci.AddItem(gvFinishFormJobSchedule,foGreaterEqual, '-4', 'Department Start Range');
    fci.AddItem(gvFinishFormCabinets_Glazing_TotalQty, foGreater, '0', '0');
    fci := Root.AddItemList(fboAND);
    fci.AddItem(gvFinishFormCabinets_Glazing_PercentComplete, foNotEqual, '1', '100%');
    fci.AddItem(gvFinishFormCabinets_Glazing_TotalQty, foGreater, '0', '0');
    Active := True;
   end;
  end;

  if sColumn = 'Cabinet QA' then begin

  with gvFinishForm.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    fci := Root.AddItemList(fboAND);
    fci.AddItem(gvFinishFormJobSchedule,foGreaterEqual, '-4', 'Department Start Range');
    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
    fci.AddItem(gvFinishFormCabinets_QA_TotalQty, foGreater, '0', '0');
    fci := Root.AddItemList(fboAND);
    fci.AddItem(gvFinishFormCabinets_QA_PercentComplete, foLess, '1', '100%');
    fci.AddItem(gvFinishFormHoursPerJob, foGreater, '0', 'Not Blank');
    fci.AddItem(gvFinishFormCabinets_QA_TotalQty, foGreater, '0', '0');
    Active := True;
   end;
  end;


  sDepartment := 'Finishing';
  SaveGridToRegistry(gvFinishForm);
  PCTExpandAll1.Click;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_Glazing_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sFinishID, sCompletedQtySum, sCompletedHrsSum, sTotal, sPercent, sTotalHours, sRemainingHours, sBaseline : String;
begin
  inherited;
  //Set variables
  sJobID      := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormJobID.Index);
  sFinishID   := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Glazing_PercentComplete']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;


  //CALCULATE CUTTING COMPLETE
  gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Glazing_PercentComplete'] := DisplayValue;
  gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Glazing_Completed'] := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Glazing_TotalQty'];
  gvFinishForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Glazing_Completed'];

 //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Cabinets_Glazing_Baseline_UnitsPerHour FROM Manuf_LaborRates_Finish WHERE Finish_Type LIKE '''+gvFinishForm.DataController.DataSet.FieldValues['Finish_Type']+''' ');
    Open;
    sBaseline := frmMfgQuantities.VarNullToString(FieldValues['Cabinets_Glazing_Baseline_UnitsPerHour']);
  end;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := 'Finish';
     FieldValues['Task']           := 'Cabinet Glazing';
     FieldValues['OldValue']       := sOldValue * (gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Glazing_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Glazing_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['Description']    := gvFinishForm.DataController.DataSet.FieldValues['Finish_Type'];
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['ProdBaseline']   := sBaseline;
     Post;
     end;


   //Update MfgDeptTasks Finish Percent Complete
     with dmMfgQuantities.qrySearch do begin
       Close;
       sql.Clear;
       sql.Add('SELECT Finish_Total_Hours, Finish_Total_HoursRemaining ');
       sql.Add('FROM Mfg_Finishing_Totals_View WHERE JobID = '''+sJobID+''' ');
       Open;

       sTotalHours := FieldValues['Finish_Total_Hours'];
       sRemainingHours := FieldValues['Finish_Total_HoursRemaining'];

       sSql := sSql + 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR(((('+sTotalHours+') - ('+sRemainingHours+'))/('+sTotalHours+'))*100))/100  WHERE JobID = '''+sJobID+''' ';
       dmMfgQuantities.ADOCommand1.CommandText := sSql;
       dmMfgQuantities.ADOCommand1.Execute;
     end;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_Glazing_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
   if (ARecord.Values[gvFinishFormCabinets_Glazing_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_Glazing_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetGlazingStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetGlazingEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetGlazingLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sCabinetGlazingStart;
    sEnd       := frmMfgQuantities.sCabinetGlazingEnd;
    sLate      := frmMfgQuantities.sCabinetGlazingLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishFormCabinets_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishFormCabinets_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_Masking_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sFinishID, sCompletedQtySum, sCompletedHrsSum, sTotal, sPercent, sTotalHours, sRemainingHours, sBaseline : String;
begin
  inherited;
  //Set variables
//  sLaborRate  := gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Masking_LaborRate'];
  sJobID      := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormJobID.Index);
  sFinishID   := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Masking_PercentComplete']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;


  //CALCULATE CUTTING COMPLETE
  gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Masking_PercentComplete'] := DisplayValue;
  gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Masking_Completed'] := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Masking_TotalQty'];
  gvFinishForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Masking_Completed'];

 //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Cabinets_Masking_Baseline_UnitsPerHour FROM Manuf_LaborRates_Finish WHERE Finish_Type LIKE '''+gvFinishForm.DataController.DataSet.FieldValues['Finish_Type']+''' ');
    Open;
    sBaseline := frmMfgQuantities.VarNullToZero(FieldValues['Cabinets_Masking_Baseline_UnitsPerHour']);
  end;
       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := 'Finish';
     FieldValues['Task']           := 'Cabinet Masking';
     FieldValues['OldValue']       := sOldValue * (gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Masking_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Masking_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['Description']    := gvFinishForm.DataController.DataSet.FieldValues['Finish_Type'];
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := sLaborRate;
     FieldValues['ProdBaseline']   := sBaseline;
     Post;
     end;


  //Update MfgDeptTasks Finish Percent Complete
     with dmMfgQuantities.qrySearch do begin
       Close;
       sql.Clear;
       sql.Add('SELECT Finish_Total_Hours, Finish_Total_HoursRemaining ');
       sql.Add('FROM Mfg_Finishing_Totals_View WHERE JobID = '''+sJobID+''' ');
       Open;

       sTotalHours := FieldValues['Finish_Total_Hours'];
       sRemainingHours := FieldValues['Finish_Total_HoursRemaining'];

       sSql := sSql + 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR(((('+sTotalHours+') - ('+sRemainingHours+'))/('+sTotalHours+'))*100))/100  WHERE JobID = '''+sJobID+''' ';
       dmMfgQuantities.ADOCommand1.CommandText := sSql;
       dmMfgQuantities.ADOCommand1.Execute;
     end;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_Masking_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvFinishFormCabinets_Masking_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_Masking_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetMaskStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetMaskEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetMaskLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sCabinetMaskStart;
    sEnd       := frmMfgQuantities.sCabinetMaskEnd;
    sLate      := frmMfgQuantities.sCabinetMaskLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishFormCabinets_Masking_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishFormCabinets_Masking_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_QA_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sFinishID, sCompletedQtySum, sCompletedHrsSum, sTotal, sPercent, sTotalHours, sRemainingHours, sBaseline : String;
begin
  inherited;
  //Set variables
//  sLaborRate  := gvFinishForm.DataController.DataSet.FieldValues['Cabinets_QA_LaborRate'];
  sJobID      := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormJobID.Index);
  sFinishID   := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishForm.DataController.DataSet.FieldValues['Cabinets_QA_PercentComplete']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;


  //CALCULATE CUTTING COMPLETE
  gvFinishForm.DataController.DataSet.FieldValues['Cabinets_QA_PercentComplete'] := DisplayValue;
  gvFinishForm.DataController.DataSet.FieldValues['Cabinets_QA_Completed'] := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Cabinets_QA_TotalQty'];
  gvFinishForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishForm.DataController.DataSet.FieldValues['Cabinets_QA_Completed'];

   //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Cabinets_QA_Baseline_UnitsPerHour FROM Manuf_LaborRates_Finish WHERE Finish_Type LIKE '''+gvFinishForm.DataController.DataSet.FieldValues['Finish_Type']+''' ');
    Open;
    sBaseline := frmMfgQuantities.VarNullToString(FieldValues['Cabinets_QA_Baseline_UnitsPerHour']);
  end;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := 'Finish';
     FieldValues['Task']           := 'Cabinet QA';
     FieldValues['OldValue']       := sOldValue * (gvFinishForm.DataController.DataSet.FieldValues['Cabinets_QA_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Cabinets_QA_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['Description']    := gvFinishForm.DataController.DataSet.FieldValues['Finish_Type'];
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := sLaborRate;
     FieldValues['ProdBaseline']   := sBaseline;
     Post;
     end;


   //Update MfgDeptTasks Finish Percent Complete
     with dmMfgQuantities.qrySearch do begin
       Close;
       sql.Clear;
       sql.Add('SELECT Finish_Total_Hours, Finish_Total_HoursRemaining ');
       sql.Add('FROM Mfg_Finishing_Totals_View WHERE JobID = '''+sJobID+''' ');
       Open;

       sTotalHours := FieldValues['Finish_Total_Hours'];
       sRemainingHours := FieldValues['Finish_Total_HoursRemaining'];

       sSql := sSql + 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR(((('+sTotalHours+') - ('+sRemainingHours+'))/('+sTotalHours+'))*100))/100  WHERE JobID = '''+sJobID+''' ';
       dmMfgQuantities.ADOCommand1.CommandText := sSql;
       dmMfgQuantities.ADOCommand1.Execute;
     end;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_QA_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
   if (ARecord.Values[gvFinishFormCabinets_QA_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_QA_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetQAStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetQAEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetQALate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sCabinetQAStart;
    sEnd       := frmMfgQuantities.sCabinetQAEnd;
    sLate      := frmMfgQuantities.sCabinetQALate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishFormCabinets_QA_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishFormCabinets_QA_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_Towline_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sFinishID, sCompletedQtySum, sCompletedHrsSum, sTotal, sPercent, sTotalHours, sRemainingHours, sBaseline : String;
begin
  inherited;
  //Set variables
//  sLaborRate  := gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Towline_LaborRate'];
  sJobID      := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormJobID.Index);
  sFinishID   := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Towline_PercentComplete']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;


  //CALCULATE CUTTING COMPLETE
  gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Towline_PercentComplete'] := DisplayValue;
  gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Towline_Completed'] := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Towline_TotalQty'];
  gvFinishForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Towline_Completed'];

 //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Cabinets_Towline_Baseline_UnitsPerHour FROM Manuf_LaborRates_Finish WHERE Finish_Type LIKE '''+gvFinishForm.DataController.DataSet.FieldValues['Finish_Type']+''' ');
    Open;
    sBaseline := frmMfgQuantities.VarNullToString(FieldValues['Cabinets_Towline_Baseline_UnitsPerHour']);
  end;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := 'Finish';
     FieldValues['Task']           := 'Cabinet Towline';
     FieldValues['OldValue']       := sOldValue * (gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Towline_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Cabinets_Towline_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['Description']    := gvFinishForm.DataController.DataSet.FieldValues['Finish_Type'];
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := sLaborRate;
     FieldValues['ProdBaseline']   := sBaseline;
     Post;
     end;


   //Update MfgDeptTasks Finish Percent Complete
     with dmMfgQuantities.qrySearch do begin
       Close;
       sql.Clear;
       sql.Add('SELECT Finish_Total_Hours, Finish_Total_HoursRemaining ');
       sql.Add('FROM Mfg_Finishing_Totals_View WHERE JobID = '''+sJobID+''' ');
       Open;

       sTotalHours := FieldValues['Finish_Total_Hours'];
       sRemainingHours := FieldValues['Finish_Total_HoursRemaining'];

       sSql := sSql + 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR(((('+sTotalHours+') - ('+sRemainingHours+'))/('+sTotalHours+'))*100))/100  WHERE JobID = '''+sJobID+''' ';
       dmMfgQuantities.ADOCommand1.CommandText := sSql;
       dmMfgQuantities.ADOCommand1.Execute;
     end;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_Towline_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
 if (ARecord.Values[gvFinishFormCabinets_Towline_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_Towline_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
//  if AText <> '' then AText := AText + {+#13+#10+} ' Lf';
end;

procedure TfrmFinishingForm.gvFinishFormCabinets_Towline_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetTowlineStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetTowlineEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetTowlineLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sCabinetTowlineStart;
    sEnd       := frmMfgQuantities.sCabinetTowlineEnd;
    sLate      := frmMfgQuantities.sCabinetTowlineLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishFormCabinets_Towline_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishFormCabinets_Towline_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishingForm.gvFinishFormCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmFinishingForm.gvFinishFormDDP_Cleaning_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sFinishID, sJobID, sCompletedQtySum, sCompletedHrsSum, sDDPTotal, sDDPPercent, sTotalHours, sRemainingHours, sBaseline : String;
begin
  inherited;
  //Set variables
//  sLaborRate  := gvFinishForm.DataController.DataSet.FieldValues['DDP_Cleaning_LaborRate'];
  sJobID      := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormJobID.Index);
  sFinishID   := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishForm.DataController.DataSet.FieldValues['DDP_Cleaning_PercentComplete']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;


  //CALCULATE CUTTING COMPLETE
  gvFinishForm.DataController.DataSet.FieldValues['DDP_Cleaning_PercentComplete'] := DisplayValue;
  gvFinishForm.DataController.DataSet.FieldValues['DDP_Cleaning_Completed'] := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['DDP_Cleaning_TotalQty'];
  gvFinishForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishForm.DataController.DataSet.FieldValues['DDP_Cleaning_Completed'];


 //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DDP_QA_Baseline_UnitsPerHour FROM Manuf_LaborRates_Finish WHERE Finish_Type LIKE '''+gvFinishForm.DataController.DataSet.FieldValues['Finish_Type']+''' ');
    Open;
    sBaseline := frmMfgQuantities.VarNullToString(FieldValues['DDP_QA_Baseline_UnitsPerHour']);
  end;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := 'Finish';
     FieldValues['Task']           := 'DDP QA';
     FieldValues['OldValue']       := sOldValue * (gvFinishForm.DataController.DataSet.FieldValues['DDP_Cleaning_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['DDP_Cleaning_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['Description']    := gvFinishForm.DataController.DataSet.FieldValues['Finish_Type'];
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['ProdBaseline']   := sBaseline;
     Post;
     end;


   //Update MfgDeptTasks Finish Percent Complete
     with dmMfgQuantities.qrySearch do begin
       Close;
       sql.Clear;
       sql.Add('SELECT Finish_Total_Hours, Finish_Total_HoursRemaining ');
       sql.Add('FROM Mfg_Finishing_Totals_View WHERE JobID = '''+sJobID+''' ');
       Open;

       sTotalHours := FieldValues['Finish_Total_Hours'];
       sRemainingHours := FieldValues['Finish_Total_HoursRemaining'];

       sSql := sSql + 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR(((('+sTotalHours+') - ('+sRemainingHours+'))/('+sTotalHours+'))*100))/100  WHERE JobID = '''+sJobID+''' ';
       dmMfgQuantities.ADOCommand1.CommandText := sSql;
       dmMfgQuantities.ADOCommand1.Execute;
     end;
end;

procedure TfrmFinishingForm.gvFinishFormDDP_Cleaning_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
//NEED DATA ENTRY
  if (ARecord.Values[gvFinishFormDDP_Cleaning_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishingForm.gvFinishFormDDP_Cleaning_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
   sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sDDPCleanStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sDDPCleanEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sDDPCleanLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sDDPCleanStart;
    sEnd       := frmMfgQuantities.sDDPCleanEnd;
    sLate      := frmMfgQuantities.sDDPCleanLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishFormDDP_Cleaning_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishFormDDP_Cleaning_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishingForm.gvFinishFormDDP_Glazing_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sFinishID, sJobID, sCompletedQtySum, sCompletedHrsSum, sDDPTotal, sDDPPercent, sTotalHours, sRemainingHours, sBaseline : String;
begin
  inherited;
  //Set variables
//  sLaborRate  := gvFinishForm.DataController.DataSet.FieldValues['DDP_Glazing_LaborRate'];
  sJobID      := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormJobID.Index);
  sFinishID   := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishForm.DataController.DataSet.FieldValues['DDP_Glazing_PercentComplete']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;


  //CALCULATE CUTTING COMPLETE
  gvFinishForm.DataController.DataSet.FieldValues['DDP_Glazing_PercentComplete'] := DisplayValue;
  gvFinishForm.DataController.DataSet.FieldValues['DDP_Glazing_Completed'] := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['DDP_Glazing_TotalQty'];
  gvFinishForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishForm.DataController.DataSet.FieldValues['DDP_Glazing_Completed'];

 //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DDP_Glazing_Baseline_UnitsPerHour FROM Manuf_LaborRates_Finish WHERE Finish_Type LIKE '''+gvFinishForm.DataController.DataSet.FieldValues['Finish_Type']+''' ');
    Open;
    sBaseline := frmMfgQuantities.VarNullToString(FieldValues['DDP_Glazing_Baseline_UnitsPerHour']);
  end;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := 'Finish';
     FieldValues['Task']           := 'DDP Glazing';
     FieldValues['OldValue']       := sOldValue * (gvFinishForm.DataController.DataSet.FieldValues['DDP_Glazing_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['DDP_Glazing_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['Description']    := gvFinishForm.DataController.DataSet.FieldValues['Finish_Type'];
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := sLaborRate;
     FieldValues['ProdBaseline']   := sBaseline;
     Post;
     end;


   //Update MfgDeptTasks Finish Percent Complete
     with dmMfgQuantities.qrySearch do begin
       Close;
       sql.Clear;
       sql.Add('SELECT Finish_Total_Hours, Finish_Total_HoursRemaining ');
       sql.Add('FROM Mfg_Finishing_Totals_View WHERE JobID = '''+sJobID+''' ');
       Open;

       sTotalHours := FieldValues['Finish_Total_Hours'];
       sRemainingHours := FieldValues['Finish_Total_HoursRemaining'];

       sSql := sSql + 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR(((('+sTotalHours+') - ('+sRemainingHours+'))/('+sTotalHours+'))*100))/100  WHERE JobID = '''+sJobID+''' ';
       dmMfgQuantities.ADOCommand1.CommandText := sSql;
       dmMfgQuantities.ADOCommand1.Execute;
     end;
end;

procedure TfrmFinishingForm.gvFinishFormDDP_Glazing_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvFinishFormDDP_Glazing_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishingForm.gvFinishFormDDP_Glazing_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sDDPGlazingStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sDDPGlazingEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sDDPGlazingLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sDDPGlazingStart;
    sEnd       := frmMfgQuantities.sDDPGlazingEnd;
    sLate      := frmMfgQuantities.sDDPGlazingLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishFormDDP_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishFormDDP_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishingForm.gvFinishFormDDP_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sFinishID, sCompletedQtySum, sCompletedHrsSum, sDDPTotal, sDDPPercent, sTotalHours, sRemainingHours, sTaskID, sBaseline : String;
begin
  inherited;
  //Set variables
//  sLaborRate  := gvFinishForm.DataController.DataSet.FieldValues['DDP_LaborRate'];
  sJobID      := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormJobID.Index);
  sFinishID   := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishForm.DataController.DataSet.FieldValues['DDP_PercentComplete']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;


  //CALCULATE CUTTING COMPLETE
  gvFinishForm.DataController.DataSet.FieldValues['DDP_PercentComplete'] := DisplayValue;
  gvFinishForm.DataController.DataSet.FieldValues['DDP_Completed'] := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['DDP_TotalQty'];
  gvFinishForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishForm.DataController.DataSet.FieldValues['DDP_Completed'];


//  sSql := ' UPDATE Mfg_Finishing_Quantities SET DDP_Hours_Complete = ' + (FloatToStr(StrToFloat(sCompleteQty) * StrToFloat(sLaborRate))) + ' WHERE ID = '''+sFinishID+''' ';
//     dmMfgQuantities.ADOCommand1.CommandText := sSql;
//     dmMfgQuantities.ADOCommand1.Execute;


 //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DDP_Towline_Baseline_UnitsPerHour FROM Manuf_LaborRates_Finish WHERE Finish_Type LIKE '''+gvFinishForm.DataController.DataSet.FieldValues['Finish_Type']+''' ');
    Open;
    sBaseline := frmMfgQuantities.VarNullToString(FieldValues['DDP_Towline_Baseline_UnitsPerHour']);
  end;


       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := 'Finish';
     FieldValues['Task']           := 'DDP';
     FieldValues['OldValue']       := sOldValue * (gvFinishForm.DataController.DataSet.FieldValues['DDP_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['DDP_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['Description']    := gvFinishForm.DataController.DataSet.FieldValues['Finish_Type'];
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := sLaborRate;
     FieldValues['ProdBaseline']   := sBaseline;
     Post;
     end;

     //Update MfgDeptTasks Finish Percent Complete
     with dmMfgQuantities.qrySearch do begin
       Close;
       sql.Clear;
       sql.Add('SELECT Finish_Total_Hours, Finish_Total_HoursRemaining ');
       sql.Add('FROM Mfg_Finishing_Totals_View WHERE JobID = '''+sJobID+''' ');
       Open;

       sTotalHours := FieldValues['Finish_Total_Hours'];
       sRemainingHours := FieldValues['Finish_Total_HoursRemaining'];

       sSql := sSql + 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR(((('+sTotalHours+') - ('+sRemainingHours+'))/('+sTotalHours+'))*100))/100  WHERE JobID = '''+sJobID+''' ';
       dmMfgQuantities.ADOCommand1.CommandText := sSql;
       dmMfgQuantities.ADOCommand1.Execute;
     end;

end;

procedure TfrmFinishingForm.gvFinishFormDDP_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //NEED DATA ENTRY
  if (ARecord.Values[gvFinishFormDDP_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishingForm.gvFinishFormDDP_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sDDPTowlineStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sDDPTowlineEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sDDPTowlineLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sDDPTowlineStart;
    sEnd       := frmMfgQuantities.sDDPTowlineEnd;
    sLate      := frmMfgQuantities.sDDPTowlineLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishFormDDP_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishFormDDP_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishingForm.gvFinishFormEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;
begin
  inherited;
  //Find the index of selected record
   I := gvFinishForm.Controller.SelectedRecords[0].RecordIndex;
   AAllow := False;
  //Allow editing on allowed fields ONLY when the total qty for that dept is not blank
  if (AItem = gvFinishFormDDP_PercentComplete) and (gvFinishForm.DataController.GetValue(I, gvFinishFormDDP_TotalQty.Index) <> NULL) and
     (gvFinishForm.DataController.GetValue(I, gvFinishFormDDP_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishFormDDP_Cleaning_PercentComplete) and (gvFinishForm.DataController.GetValue(I, gvFinishFormDDP_Cleaning_TotalQty.Index) <> NULL) and
     (gvFinishForm.DataController.GetValue(I, gvFinishFormDDP_Cleaning_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishFormCabinets_Masking_PercentComplete) and (gvFinishForm.DataController.GetValue(I, gvFinishFormCabinets_Masking_TotalQty.Index) <> NULL) and
     (gvFinishForm.DataController.GetValue(I, gvFinishFormCabinets_Masking_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishFormMoldings_PercentComplete) and (gvFinishForm.DataController.GetValue(I, gvFinishFormMoldings_TotalQty.Index) <> NULL) and
     (gvFinishForm.DataController.GetValue(I, gvFinishFormMoldings_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishFormMoldings_Cleaning_PercentComplete) and (gvFinishForm.DataController.GetValue(I, gvFinishFormMoldings_Cleaning_TotalQty.Index) <> NULL) and
     (gvFinishForm.DataController.GetValue(I, gvFinishFormMoldings_Cleaning_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishFormDDP_Glazing_PercentComplete) and (gvFinishForm.DataController.GetValue(I, gvFinishFormDDP_Glazing_TotalQty.Index) <> NULL) and
     (gvFinishForm.DataController.GetValue(I, gvFinishFormDDP_Glazing_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishFormMoldings_Glazing_PercentComplete) and (gvFinishForm.DataController.GetValue(I, gvFinishFormMoldings_Glazing_TotalQty.Index) <> NULL) and
     (gvFinishForm.DataController.GetValue(I, gvFinishFormMoldings_Glazing_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishFormCabinets_Towline_PercentComplete) and (gvFinishForm.DataController.GetValue(I, gvFinishFormCabinets_Towline_TotalQty.Index) <> NULL) and
     (gvFinishForm.DataController.GetValue(I, gvFinishFormCabinets_Towline_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishFormCabinets_Glazing_PercentComplete) and (gvFinishForm.DataController.GetValue(I, gvFinishFormCabinets_Glazing_TotalQty.Index) <> NULL) and
     (gvFinishForm.DataController.GetValue(I, gvFinishFormCabinets_Glazing_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishFormCabinets_QA_PercentComplete) and (gvFinishForm.DataController.GetValue(I, gvFinishFormCabinets_QA_TotalQty.Index) <> NULL) and
     (gvFinishForm.DataController.GetValue(I, gvFinishFormCabinets_QA_TotalQty.Index) <> 0) then AAllow := True;
  //Allow editing on comments fields where quantities have been entered
  if (AItem = gvFinishFormComments) then AAllow := True;
  if (AItem = gvFinishFormComments_Towline)  then AAllow := True;
  if (AItem = gvFinishFormComments_QA) then AAllow := True;

end;

procedure TfrmFinishingForm.gvFinishFormEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_DOWN) then begin
          key := VK_Return;
          gvFinishForm.DataController.GoToNext;
     end;
     if (Key = VK_UP) then begin
          key := VK_Return;
          gvFinishForm.DataController.GoToPrev;
     end;
end;

procedure TfrmFinishingForm.gvFinishFormFinish_Total_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmFinishingForm.gvFinishFormMoldings_Cleaning_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sFinishID, sCompletedQtySum, sCompletedHrsSum, sSumTotal, sSumPercent, sTotalHours, sRemainingHours, sBaseline : String;
begin
  inherited;
  //Set variables
//  sLaborRate  := gvFinishForm.DataController.DataSet.FieldValues['Moldings_Cleaning_LaborRate'];
  sJobID      := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormJobID.Index);
  sFinishID   := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishForm.DataController.DataSet.FieldValues['Moldings_Cleaning_PercentComplete']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;


  //CALCULATE CUTTING COMPLETE
  gvFinishForm.DataController.DataSet.FieldValues['Moldings_Cleaning_PercentComplete'] := DisplayValue;
  gvFinishForm.DataController.DataSet.FieldValues['Moldings_Cleaning_Completed'] := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Moldings_TotalQty'];
  gvFinishForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishForm.DataController.DataSet.FieldValues['Moldings_Cleaning_Completed'];

 //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Moldings_QA_Baseline_UnitsPerHour FROM Manuf_LaborRates_Finish WHERE Finish_Type LIKE '''+gvFinishForm.DataController.DataSet.FieldValues['Finish_Type']+''' ');
    Open;
    sBaseline := frmMfgQuantities.VarNullToString(FieldValues['Moldings_QA_Baseline_UnitsPerHour']);
  end;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := 'Finish';
     FieldValues['Task']           := 'Moldings QA';
     FieldValues['OldValue']       := sOldValue * (gvFinishForm.DataController.DataSet.FieldValues['Moldings_Cleaning_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Moldings_Cleaning_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['Description']    := gvFinishForm.DataController.DataSet.FieldValues['Finish_Type'];
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := sLaborRate;
     FieldValues['ProdBaseline']   := sBaseline;
     Post;
     end;


   //Update MfgDeptTasks Finish Percent Complete
     with dmMfgQuantities.qrySearch do begin
       Close;
       sql.Clear;
       sql.Add('SELECT Finish_Total_Hours, Finish_Total_HoursRemaining ');
       sql.Add('FROM Mfg_Finishing_Totals_View WHERE JobID = '''+sJobID+''' ');
       Open;

       sTotalHours := FieldValues['Finish_Total_Hours'];
       sRemainingHours := FieldValues['Finish_Total_HoursRemaining'];

       sSql := sSql + 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR(((('+sTotalHours+') - ('+sRemainingHours+'))/('+sTotalHours+'))*100))/100  WHERE JobID = '''+sJobID+''' ';
       dmMfgQuantities.ADOCommand1.CommandText := sSql;
       dmMfgQuantities.ADOCommand1.Execute;
     end;
end;

procedure TfrmFinishingForm.gvFinishFormMoldings_Cleaning_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvFinishFormMoldings_Cleaning_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishingForm.gvFinishFormMoldings_Cleaning_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
   sToday       := DateToStr(Now);
                                   
  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sFinishMoldingsQAStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sFinishMoldingsQAEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sFinishMoldingsQALate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sFinishMoldingsQAStart;
    sEnd       := frmMfgQuantities.sFinishMoldingsQAEnd;
    sLate      := frmMfgQuantities.sFinishMoldingsQALate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishFormMoldings_Cleaning_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishFormMoldings_Cleaning_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishingForm.gvFinishFormMoldings_Glazing_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sFinishID, sCompletedQtySum, sCompletedHrsSum, sSumTotal, sSumPercent, sTotalHours, sRemainingHours, sBaseline : String;
begin
  inherited;
  //Set variables
//  sLaborRate  := gvFinishForm.DataController.DataSet.FieldValues['Moldings_Glazing_LaborRate'];
  sJobID      := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormJobID.Index);
  sFinishID   := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishForm.DataController.DataSet.FieldValues['Moldings_Glazing_PercentComplete']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;


  //CALCULATE CUTTING COMPLETE
  gvFinishForm.DataController.DataSet.FieldValues['Moldings_Glazing_PercentComplete'] := DisplayValue;
  gvFinishForm.DataController.DataSet.FieldValues['Moldings_Glazing_Completed'] := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Moldings_Glazing_TotalQty'];
  gvFinishForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishForm.DataController.DataSet.FieldValues['Moldings_Glazing_Completed'];

 //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Moldings_Glazing_Baseline_UnitsPerHour FROM Manuf_LaborRates_Finish WHERE Finish_Type LIKE '''+gvFinishForm.DataController.DataSet.FieldValues['Finish_Type']+''' ');
    Open;
    sBaseline := frmMfgQuantities.VarNullToString(FieldValues['Moldings_Glazing_Baseline_UnitsPerHour']);
  end;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := 'Finish';
     FieldValues['Task']           := 'Moldings Glazing';
     FieldValues['OldValue']       := sOldValue * (gvFinishForm.DataController.DataSet.FieldValues['Moldings_Glazing_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Moldings_Glazing_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['Description']    := gvFinishForm.DataController.DataSet.FieldValues['Finish_Type'];
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := sLaborRate;
     FieldValues['ProdBaseline']   := sBaseline;
     Post;
     end;


   //Update MfgDeptTasks Finish Percent Complete
     with dmMfgQuantities.qrySearch do begin
       Close;
       sql.Clear;
       sql.Add('SELECT Finish_Total_Hours, Finish_Total_HoursRemaining ');
       sql.Add('FROM Mfg_Finishing_Totals_View WHERE JobID = '''+sJobID+''' ');
       Open;

       sTotalHours := FieldValues['Finish_Total_Hours'];
       sRemainingHours := FieldValues['Finish_Total_HoursRemaining'];

       sSql := sSql + 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR(((('+sTotalHours+') - ('+sRemainingHours+'))/('+sTotalHours+'))*100))/100  WHERE JobID = '''+sJobID+''' ';
       dmMfgQuantities.ADOCommand1.CommandText := sSql;
       dmMfgQuantities.ADOCommand1.Execute;
     end;
end;

procedure TfrmFinishingForm.gvFinishFormMoldings_Glazing_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvFinishFormMoldings_Glazing_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishingForm.gvFinishFormMoldings_Glazing_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sMoldingsGlazingStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sMoldingsGlazingEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sMoldingsGlazingLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sMoldingsGlazingStart;
    sEnd       := frmMfgQuantities.sMoldingsGlazingEnd;
    sLate      := frmMfgQuantities.sMoldingsGlazingLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishFormMoldings_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishFormMoldings_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishingForm.gvFinishFormMoldings_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sFinishID, sCompletedQtySum, sCompletedHrsSum, sSumTotal, sSumPercent, sTotalHours, sRemainingHours, sBaseline : String;
begin
  inherited;
  //Set variables
//  sLaborRate  := gvFinishForm.DataController.DataSet.FieldValues['Moldings_LaborRate'];
  sJobID      := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormJobID.Index);
  sFinishID   := gvFinishForm.DataController.GetValue(gvFinishForm.Controller.SelectedRecords[0].RecordIndex, gvFinishFormID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishForm.DataController.DataSet.FieldValues['Moldings_PercentComplete']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;


  //CALCULATE CUTTING COMPLETE
  gvFinishForm.DataController.DataSet.FieldValues['Moldings_PercentComplete'] := DisplayValue;
  gvFinishForm.DataController.DataSet.FieldValues['Moldings_Completed'] := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Moldings_TotalQty'];
  gvFinishForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishForm.DataController.DataSet.FieldValues['Moldings_Completed'];


 //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Moldings_Towline_Baseline_UnitsPerHour FROM Manuf_LaborRates_Finish WHERE Finish_Type LIKE '''+gvFinishForm.DataController.DataSet.FieldValues['Finish_Type']+''' ');
    Open;
    sBaseline := frmMfgQuantities.VarNullToString(FieldValues['Moldings_Towline_Baseline_UnitsPerHour']);
  end;
  
       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := 'Finish';
     FieldValues['Task']           := 'Moldings';
     FieldValues['OldValue']       := sOldValue * (gvFinishForm.DataController.DataSet.FieldValues['Moldings_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishForm.DataController.DataSet.FieldValues['Moldings_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['Description']    := gvFinishForm.DataController.DataSet.FieldValues['Finish_Type'];
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := sLaborRate;
     FieldValues['ProdBaseline']   := sBaseline;
     Post;
     end;


   //Update MfgDeptTasks Finish Percent Complete
     with dmMfgQuantities.qrySearch do begin
       Close;
       sql.Clear;
       sql.Add('SELECT Finish_Total_Hours, Finish_Total_HoursRemaining ');
       sql.Add('FROM Mfg_Finishing_Totals_View WHERE JobID = '''+sJobID+''' ');
       Open;

       sTotalHours := FieldValues['Finish_Total_Hours'];
       sRemainingHours := FieldValues['Finish_Total_HoursRemaining'];

       sSql := sSql + 'UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = (FLOOR(((('+sTotalHours+') - ('+sRemainingHours+'))/('+sTotalHours+'))*100))/100  WHERE JobID = '''+sJobID+''' ';
       dmMfgQuantities.ADOCommand1.CommandText := sSql;
       dmMfgQuantities.ADOCommand1.Execute;
     end;
end;

procedure TfrmFinishingForm.gvFinishFormMoldings_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvFinishFormMoldings_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishingForm.gvFinishFormMoldings_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);
                                   
  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sFinishMoldingsStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sFinishMoldingsEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sFinishMoldingsLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sFinishMoldingsStart;
    sEnd       := frmMfgQuantities.sFinishMoldingsEnd;
    sLate      := frmMfgQuantities.sFinishMoldingsLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishFormMoldings_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishFormMoldings_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishingForm.gvFinishFormOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvFinishFormWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvFinishFormWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvFinishFormWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvFinishFormWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvFinishFormWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvFinishFormWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmFinishingForm.btnCloseFormClick(Sender: TObject);
begin
  inherited;
  frmFinishingForm.Close;
end;

procedure TfrmFinishingForm.dxComponentPrinter1EndGenerateReport(
  Sender: TObject; AReportLink: TBasedxReportLink);
begin
  inherited;
  gvFinishForm.OptionsView.DataRowHeight := 0;
end;

procedure TfrmFinishingForm.dxComponentPrinter1StartGenerateReport(
  Sender: TObject; AReportLink: TBasedxReportLink);
begin
  inherited;
  gvFinishForm.OptionsView.DataRowHeight := 35;
end;

procedure TfrmFinishingForm.Format2DigitYear(Sender: TcxCustomGridTableItem;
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


end.
