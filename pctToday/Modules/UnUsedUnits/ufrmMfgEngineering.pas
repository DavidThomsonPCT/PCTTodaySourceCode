unit ufrmMfgEngineering;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxCurrencyEdit, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxControls,
  cxGridCustomView, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, cxClasses,
  cxGridLevel, cxGrid, ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, dxPScxGrid6Lnk,
  cxGridCustomPopupMenu, cxGridPopupMenu, uGridOperations, DateUtils,
  dxSkinscxPCPainter, cxContainer, cxLabel, cxMemo;

type
  TfrmMfgEngineering = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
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
    gvMfgEngineeringForm: TcxGridDBBandedTableView;
    gvMfgEngineeringFormJobNum: TcxGridDBBandedColumn;
    gvMfgEngineeringFormPart: TcxGridDBBandedColumn;
    gvMfgEngineeringFormContractor: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJob_Name: TcxGridDBBandedColumn;
    gvMfgEngineeringFormOrders: TcxGridDBBandedColumn;
    gvMfgEngineeringFormHoursPerJob: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobSchedule: TcxGridDBBandedColumn;
    gvMfgEngineeringFormMfg_Stage: TcxGridDBBandedColumn;
    gvMfgEngineeringFormMfg_Start: TcxGridDBBandedColumn;
    gvMfgEngineeringFormDoorOrder_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringFormDoorOrder_Remaining: TcxGridDBBandedColumn;
    gvMfgEngineeringFormDoorOrder_Completed: TcxGridDBBandedColumn;
    gvMfgEngineeringFormDoorOrder_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringFormDoorOrder_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobPrep_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobPrep_Remaining: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobPrep_Completed: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobPrep_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobPrep_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobEng_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobEng_Remaining: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobEng_Completed: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobEng_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobEng_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringFormCheckOptimization_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringFormCheckOptimization_Remaining: TcxGridDBBandedColumn;
    gvMfgEngineeringFormCheckOptimization_Completed: TcxGridDBBandedColumn;
    gvMfgEngineeringFormCheckOptimization_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringFormCheckOptimization_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobReview_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobReview_Remaining: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobReview_Completed: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobReview_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringFormJobReview_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringFormTotal_PercentComplete: TcxGridDBBandedColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    lblDate: TcxLabel;
    btnCloseForm: TToolButton;
    gvMfgEngineeringFormComments: TcxGridDBBandedColumn;
    gvMfgEngineeringFormDoors_Needed: TcxGridDBBandedColumn;
    gvMfgEngineeringFormDoors_Due: TcxGridDBBandedColumn;
    gvMfgEngineeringFormDoor_Vendor: TcxGridDBBandedColumn;
    gvMfgEngineeringFormWood_Type_Final: TcxGridDBBandedColumn;
    gvMfgEngineeringFormFinish_Type: TcxGridDBBandedColumn;
    gvMfgEngineeringFormPlanned_Shipped_Date: TcxGridDBBandedColumn;
    gvMfgEngineeringFormWeekDays: TcxGridDBBandedColumn;
    procedure gvMfgEngineeringFormDoorOrder_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvMfgEngineeringFormEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMfgEngineeringFormEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure UpdateDeptPercentComplete;
    procedure gvMfgEngineeringFormDoorOrder_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgEngineeringFormJobPrep_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgEngineeringFormJobEng_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgEngineeringFormCheckOptimization_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgEngineeringFormJobReview_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMfgEngineeringFormDoorOrder_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvMfgEngineeringFormJobPrep_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvMfgEngineeringFormJobEng_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvMfgEngineeringFormCheckOptimization_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvMfgEngineeringFormJobReview_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure btnCloseFormClick(Sender: TObject);
    procedure gvMfgEngineeringFormCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvMfgEngineeringFormDoorOrder_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvMfgEngineeringFormJobPrep_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvMfgEngineeringFormJobEng_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvMfgEngineeringFormCheckOptimization_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvMfgEngineeringFormJobReview_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvMfgEngineeringFormOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
    sColumn, sTask, sDepartment, sStart, sEnd, sToday, sTomorrow, sHours, sLate, sTomHours, sDept, sTaskID : String;
    bTomorrow : Boolean;
  end;

var
  frmMfgEngineering: TfrmMfgEngineering;

implementation
uses udmMfgQuantities, ufrmMfgQuantities, uGasBinder, udmManufQuantities;

{$R *.dfm}

procedure TfrmMfgEngineering.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Toolbar1.SetFocus;
  UpdateDeptPercentComplete;
end;

procedure TfrmMfgEngineering.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
  WindowState := wsMaximized;
end;

procedure TfrmMfgEngineering.FormShow(Sender: TObject);
var I : integer; fci: TcxFilterCriteriaItemList;
begin
  inherited;
  Toolbar1.SetFocus;

  for I := 13 to gvMfgEngineeringForm.ColumnCount - 1 do
    gvMfgEngineeringForm.Columns[I].Visible := False;
  for I := 1 to gvMfgEngineeringForm.Bands.Count - 1 do
    gvMfgEngineeringForm.Bands.Items[I].Visible := False;

  //Set top header
  dxComponentPrinter1Link1.PrinterPage.PageHeader.CenterTitle.Text := sDept;

  if sColumn = 'Door Ordering' then begin
   gvMfgEngineeringForm.Bands.Items[1].Visible := True;
   gvMfgEngineeringForm.Bands.Items[6].Visible := True;
   gvMfgEngineeringFormDoorOrder_TotalQty.Visible := True;
   gvMfgEngineeringFormDoorOrder_PercentComplete.Visible := True;
   gvMfgEngineeringFormDoorOrder_Hours_Total.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Today''s Schedule: ' + sToday;
  end;

  if sColumn = 'Job Prep' then begin
   gvMfgEngineeringForm.Bands.Items[2].Visible := True;
   gvMfgEngineeringForm.Bands.Items[6].Visible := True;
   gvMfgEngineeringFormJobPrep_TotalQty.Visible := True;
   gvMfgEngineeringFormJobPrep_PercentComplete.Visible := True;
   gvMfgEngineeringFormJobPrep_Hours_Total.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Today''s Schedule: ' + sToday;
  end;

  if sColumn = 'Job Engineering' then begin
   gvMfgEngineeringForm.Bands.Items[3].Visible := True;
   gvMfgEngineeringForm.Bands.Items[6].Visible := True;
   gvMfgEngineeringFormJobEng_TotalQty.Visible := True;
   gvMfgEngineeringFormJobEng_PercentComplete.Visible := True;
   gvMfgEngineeringFormJobEng_Hours_Total.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Today''s Schedule: ' + sToday;
  end;

  if sColumn = 'Check Optimization' then begin
   gvMfgEngineeringForm.Bands.Items[4].Visible := True;
   gvMfgEngineeringForm.Bands.Items[6].Visible := True;
   gvMfgEngineeringFormCheckOptimization_TotalQty.Visible := True;
   gvMfgEngineeringFormCheckOptimization_PercentComplete.Visible := True;
   gvMfgEngineeringFormCheckOptimization_Hours_Total.Visible := True;


   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Today''s Schedule: ' + sToday;
  end;

  if sColumn = 'Job Review' then begin
   gvMfgEngineeringForm.Bands.Items[5].Visible := True;
   gvMfgEngineeringForm.Bands.Items[6].Visible := True;
   gvMfgEngineeringFormJobReview_TotalQty.Visible := True;
   gvMfgEngineeringFormJobReview_PercentComplete.Visible := True;
   gvMfgEngineeringFormJobReview_Hours_Total.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Today''s Schedule: ' + sToday;
  end;


  //LOAD QUERY
  with dmMfgQuantities.qryMfgEngForm do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM MfgQuantities_MfgEngineeringView ORDER BY Mfg_Start, Orders ');
    Open;
  end;

//  //LOAD QUERY
//  with dmMfgQuantities.qryMfgEngForm do begin
//    Close;
//    Sql.Clear;
//    Sql.Add('SELECT *, ((DoorOrder_Hours_Total)/(60)) AS DoorOrder_Hours, ((JobPrep_Hours_Total)/(60)) AS JobPrep_Hours, ');
//    Sql.Add('((JobEng_Hours_Total)/(60)) AS JobEng_Hours, ((CheckOptimization_Hours_Total)/(60)) AS CheckOptimization_Hours, ');
//    Sql.Add('((JobReview_Hours_Total)/(60)) AS JobReview_Hours FROM MfgQuantities_MfgEngineeringView ORDER BY Mfg_Start, Orders ');
//    Open;
//  end;

  //APPLY FILTERS
    if sColumn = 'Door Ordering' then begin
    with gvMfgEngineeringForm.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    fci := Root.AddItemList(fboOR);
//    fci.AddItem(gvMfgEngineeringFormDoorOrder_PercentComplete, foLess, '1', '100%');
//    fci.AddItem(gvMfgEngineeringFormDoorOrder_PercentComplete, foEqual, NULL, 'NULL');
    fci.AddItem(gvMfgEngineeringFormMfg_Start, foToday, Null, '');
    fci.AddItem(gvMfgEngineeringFormMfg_Start, foInFuture, Null, '');
    Active := True;
    end;
  end;
    if sColumn = 'Job Prep' then begin
    with gvMfgEngineeringForm.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    fci := Root.AddItemList(fboOR);
//    fci.AddItem(gvMfgEngineeringFormJobPrep_PercentComplete, foLess, '1', '100%');
//    fci.AddItem(gvMfgEngineeringFormJobPrep_PercentComplete, foEqual, NULL, 'NULL');
    fci.AddItem(gvMfgEngineeringFormMfg_Start, foToday, Null, '');
    fci.AddItem(gvMfgEngineeringFormMfg_Start, foInFuture, Null, '');
    Active := True;
    end;
  end;
    if sColumn = 'Job Engineering' then begin
    with gvMfgEngineeringForm.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    fci := Root.AddItemList(fboOR);
//    fci.AddItem(gvMfgEngineeringFormJobEng_PercentComplete, foLess, '1', '100%');
//    fci.AddItem(gvMfgEngineeringFormJobEng_PercentComplete, foEqual, NULL, 'NULL');
    fci.AddItem(gvMfgEngineeringFormMfg_Start, foToday, Null, '');
    fci.AddItem(gvMfgEngineeringFormMfg_Start, foInFuture, Null, '');
    Active := True;
    end;
  end;
    if sColumn = 'Check Optimization' then begin
    with gvMfgEngineeringForm.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    fci := Root.AddItemList(fboOR);
//    fci.AddItem(gvMfgEngineeringFormCheckOptimization_PercentComplete, foLess, '1', '100%');
//    fci.AddItem(gvMfgEngineeringFormCheckOptimization_PercentComplete, foEqual, NULL, 'NULL');
    fci.AddItem(gvMfgEngineeringFormMfg_Start, foToday, Null, '');
    fci.AddItem(gvMfgEngineeringFormMfg_Start, foInFuture, Null, '');
    Active := True;
    end;
  end;
    if sColumn = 'Job Review' then begin
    with gvMfgEngineeringForm.DataController.Filter do begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    fci := Root.AddItemList(fboOR);
//    fci.AddItem(gvMfgEngineeringFormJobReview_PercentComplete, foLess, '1', '100%');
//    fci.AddItem(gvMfgEngineeringFormJobReview_PercentComplete, foEqual, NULL, 'NULL');
    fci.AddItem(gvMfgEngineeringFormMfg_Start, foToday, Null, '');
    fci.AddItem(gvMfgEngineeringFormMfg_Start, foInFuture, Null, '');
    Active := True;
    end;
  end;

  gvMfgEngineeringFormMfg_Start.Visible := False;
  gvMfgEngineeringFormOrders.Visible := True;
  gvMfgEngineeringFormTotal_PercentComplete.Visible := True;
  gvMfgEngineeringFormComments.Visible := True;
  gvMfgEngineeringFormDoors_Needed.Visible := True;
  gvMfgEngineeringFormDoors_Due.Visible := True;
  gvMfgEngineeringFormDoor_Vendor.Visible := True;
  gvMfgEngineeringFormPlanned_Shipped_Date.Visible := True;

  sDepartment := 'Mfg Engineering';
  SaveGridToRegistry(gvMfgEngineeringForm);
  PCTExpandAll1.Click;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormCheckOptimization_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sJobID, sSql, sManufTotal, sManufCompleted, sBaseline  : String;
begin
  inherited;

  sOldValue := frmMfgQuantities.VarNullToZero(gvMfgEngineeringForm.DataController.DataSet.FieldValues['CheckOptimization_PercentComplete']);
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

     //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID = '''+sTaskID+''' ');
    Open;
    sBaseline := FieldValues['Baseline_UnitsPerHour'];
  end;

  //CALCULATE CUTTING COMPLETE
  gvMfgEngineeringForm.DataController.DataSet.FieldValues['CheckOptimization_PercentComplete'] := DisplayValue;
  gvMfgEngineeringForm.DataController.DataSet.FieldValues['CheckOptimization_Completed'] := DisplayValue * gvMfgEngineeringForm.DataController.DataSet.FieldValues['CheckOptimization_TotalQty'];
  gvMfgEngineeringForm.DataController.DataSet.Post;

      //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']         := sOldValue * (gvMfgEngineeringForm.DataController.DataSet.FieldValues['CheckOptimization_TotalQty']);
     FieldValues['NewValue']         := DisplayValue * gvMfgEngineeringForm.DataController.DataSet.FieldValues['CheckOptimization_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := 60/gvMfgEngineeringForm.DataController.DataSet.FieldValues['CheckOptimization_LaborRate']; //Divide by sixty for Changelog Report
     FieldValues['ProdBaseline']    := sBaseline;
     Post;
     end;
     
{***************** Manuf_Task_Quantities Validate *****************************************************************************************}

   with dmManufQuantities.qryTaskValidate do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT TotalQty FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ');
      Open;
      sManufTotal := frmMfgQuantities.VarNullToZero(FieldValues['TotalQty']);
   end;

   if sManufTotal <> '0' then begin

    sManufCompleted := DisplayValue * sManufTotal;

    sSql := ' UPDATE Manuf_Task_Quantities SET CompletedQty = '''+sManufCompleted+''' WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;
   end;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormCheckOptimization_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMfgEngineeringFormCheckOptimization_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormCheckOptimization_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sCheckOptimizationStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sCheckOptimizationEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sCheckOptimizationLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sCheckOptimizationStart;
    sEnd       := frmMfgQuantities.sCheckOptimizationEnd;
    sLate      := frmMfgQuantities.sCheckOptimizationLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMfgEngineeringFormCheckOptimization_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvMfgEngineeringFormCheckOptimization_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormDoorOrder_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormDoorOrder_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sJobID, sSql, sManufTotal, sManufCompleted, sBaseline  : String;
begin
  inherited;

  sOldValue := frmMfgQuantities.VarNullToZero(gvMfgEngineeringForm.DataController.DataSet.FieldValues['DoorOrder_PercentComplete']);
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

   //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID = '''+sTaskID+''' ');
    Open;
    sBaseline := FieldValues['Baseline_UnitsPerHour'];
  end;


  //CALCULATE CUTTING COMPLETE
  gvMfgEngineeringForm.DataController.DataSet.FieldValues['DoorOrder_PercentComplete'] := DisplayValue;
  gvMfgEngineeringForm.DataController.DataSet.FieldValues['DoorOrder_Completed'] := DisplayValue * gvMfgEngineeringForm.DataController.DataSet.FieldValues['DoorOrder_TotalQty'];
  gvMfgEngineeringForm.DataController.DataSet.Post;

  //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']         := sOldValue * (gvMfgEngineeringForm.DataController.DataSet.FieldValues['DoorOrder_TotalQty']);
     FieldValues['NewValue']         := DisplayValue * gvMfgEngineeringForm.DataController.DataSet.FieldValues['DoorOrder_TotalQty'];
     FieldValues['LoggedInBy']      := gasBinder.UserID;
     FieldValues['LoggedInDate']    := Now;
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate'] := 60/(gvMfgEngineeringForm.DataController.DataSet.FieldValues['DoorOrder_LaborRate']); //Divide by sixty for Changelog Report
     FieldValues['ProdBaseline']    := sBaseline;
     Post;
     end;
     
{***************** Manuf_Task_Quantities Validate *****************************************************************************************}

   with dmManufQuantities.qryTaskValidate do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT TotalQty FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ');
      Open;
      sManufTotal := frmMfgQuantities.VarNullToZero(FieldValues['TotalQty']);
   end;

   if sManufTotal <> '0' then begin

    sManufCompleted := DisplayValue * sManufTotal;

    sSql := ' UPDATE Manuf_Task_Quantities SET CompletedQty = '''+sManufCompleted+''' WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;
   end;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormDoorOrder_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMfgEngineeringFormDoorOrder_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormDoorOrder_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sDoorOrderStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sDoorOrderEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sDoorOrderLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sDoorOrderStart;
    sEnd       := frmMfgQuantities.sDoorOrderEnd;
    sLate      := frmMfgQuantities.sDoorOrderLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMfgEngineeringFormDoorOrder_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvMfgEngineeringFormDoorOrder_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;
begin
  inherited;
  //Find the index of selected record
   I := gvMfgEngineeringForm.Controller.SelectedRecords[0].RecordIndex;
//  I := gvFaceFrameForm.Controller.FocusedRecordIndex;
  AAllow := False;
  //Allow editing on allowed fields ONLY when the total qty for that dept is not blank
  if (AItem = gvMfgEngineeringFormDoorOrder_PercentComplete) and (gvMfgEngineeringForm.DataController.GetValue(I, gvMfgEngineeringFormDoorOrder_TotalQty.Index) <> NULL) and
     (gvMfgEngineeringForm.DataController.GetValue(I, gvMfgEngineeringFormDoorOrder_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvMfgEngineeringFormJobPrep_PercentComplete) and (gvMfgEngineeringForm.DataController.GetValue(I, gvMfgEngineeringFormJobPrep_TotalQty.Index) <> NULL) and
     (gvMfgEngineeringForm.DataController.GetValue(I, gvMfgEngineeringFormJobPrep_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvMfgEngineeringFormJobEng_PercentComplete) and (gvMfgEngineeringForm.DataController.GetValue(I, gvMfgEngineeringFormJobEng_TotalQty.Index) <> NULL) and
     (gvMfgEngineeringForm.DataController.GetValue(I, gvMfgEngineeringFormJobEng_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvMfgEngineeringFormCheckOptimization_PercentComplete) and (gvMfgEngineeringForm.DataController.GetValue(I, gvMfgEngineeringFormCheckOptimization_TotalQty.Index) <> NULL) and
     (gvMfgEngineeringForm.DataController.GetValue(I, gvMfgEngineeringFormCheckOptimization_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvMfgEngineeringFormJobReview_PercentComplete) and (gvMfgEngineeringForm.DataController.GetValue(I, gvMfgEngineeringFormJobReview_TotalQty.Index) <> NULL) and
     (gvMfgEngineeringForm.DataController.GetValue(I, gvMfgEngineeringFormJobReview_TotalQty.Index) <> 0) then AAllow := True;
  if AItem = gvMfgEngineeringFormComments then AAllow := True;
//  if sColumn = 'Door Ordering' then begin
//    if AItem = gvMfgEngineeringFormDoors_Needed then AAllow := True;
//    if AItem = gvMfgEngineeringFormDoors_Due then AAllow := True;
//    if AItem = gvMfgEngineeringFormDoor_Vendor then AAllow := True;
//  end;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
    if (Key = VK_DOWN) then begin
          key := VK_Return;
          gvMfgEngineeringForm.DataController.GoToNext;
     end;
     if (Key = VK_UP) then begin
          key := VK_Return;
          gvMfgEngineeringForm.DataController.GoToPrev;
     end;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormJobEng_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sJobID, sSql, sManufTotal, sManufCompleted, sBaseline  : String;
begin
  inherited;

  sOldValue := frmMfgQuantities.VarNullToZero(gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobEng_PercentComplete']);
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

   //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID = '''+sTaskID+''' ');
    Open;
    sBaseline := FieldValues['Baseline_UnitsPerHour'];
  end;  

  //CALCULATE CUTTING COMPLETE
  gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobEng_PercentComplete'] := DisplayValue;
  gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobEng_Completed'] := DisplayValue * gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobEng_TotalQty'];
  gvMfgEngineeringForm.DataController.DataSet.Post;

      //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']         := sOldValue * (gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobEng_TotalQty']);
     FieldValues['NewValue']         := DisplayValue * gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobEng_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := 60/gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobEng_LaborRate'];  //Divide by sixty for Changelog Report
     FieldValues['ProdBaseline']    := sBaseline;
     Post;
     end;
     
{***************** Manuf_Task_Quantities Validate *****************************************************************************************}

   with dmManufQuantities.qryTaskValidate do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT TotalQty FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ');
      Open;
      sManufTotal := frmMfgQuantities.VarNullToZero(FieldValues['TotalQty']);
   end;

   if sManufTotal <> '0' then begin

    sManufCompleted := DisplayValue * sManufTotal;

    sSql := ' UPDATE Manuf_Task_Quantities SET CompletedQty = '''+sManufCompleted+''' WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;
   end;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormJobEng_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMfgEngineeringFormJobEng_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormJobEng_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sJobEngStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sJobEngEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sJobEngLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sJobEngStart;
    sEnd       := frmMfgQuantities.sJobEngEnd;
    sLate      := frmMfgQuantities.sJobEngLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMfgEngineeringFormJobEng_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvMfgEngineeringFormJobEng_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormJobPrep_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sJobID, sSql, sManufTotal, sManufCompleted, sBaseline  : String;
begin
  inherited;

  sOldValue := frmMfgQuantities.VarNullToZero(gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobPrep_PercentComplete']);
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

   //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID = '''+sTaskID+''' ');
    Open;
    sBaseline := FieldValues['Baseline_UnitsPerHour'];
  end;

  //CALCULATE CUTTING COMPLETE
  gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobPrep_PercentComplete'] := DisplayValue;
  gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobPrep_Completed'] := DisplayValue * gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobPrep_TotalQty'];
  gvMfgEngineeringForm.DataController.DataSet.Post;

      //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']         := sOldValue * (gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobPrep_TotalQty']);
     FieldValues['NewValue']         := DisplayValue * gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobPrep_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := 60/gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobPrep_LaborRate']; //Divide by sixty for Changelog Report
     FieldValues['ProdBaseline']    := sBaseline;
     Post;
     end;
     
{***************** Manuf_Task_Quantities Validate *****************************************************************************************}

   with dmManufQuantities.qryTaskValidate do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT TotalQty FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ');
      Open;
      sManufTotal := frmMfgQuantities.VarNullToZero(FieldValues['TotalQty']);
   end;

   if sManufTotal <> '0' then begin

    sManufCompleted := DisplayValue * sManufTotal;

    sSql := ' UPDATE Manuf_Task_Quantities SET CompletedQty = '''+sManufCompleted+''' WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;
   end;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormJobPrep_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMfgEngineeringFormJobPrep_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormJobPrep_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sJobPrepStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sJobPrepEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sJobPrepLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sJobPrepStart;
    sEnd       := frmMfgQuantities.sJobPrepEnd;
    sLate      := frmMfgQuantities.sJobPrepLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMfgEngineeringFormJobPrep_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvMfgEngineeringFormJobPrep_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormJobReview_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sJobID, sSql, sManufTotal, sManufCompleted, sBaseline  : String;
begin
  inherited;

  sOldValue := frmMfgQuantities.VarNullToZero(gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobReview_PercentComplete']);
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

   //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID = '''+sTaskID+''' ');
    Open;
    sBaseline := FieldValues['Baseline_UnitsPerHour'];
  end;


  //CALCULATE CUTTING COMPLETE
  gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobReview_PercentComplete'] := DisplayValue;
  gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobReview_Completed'] := DisplayValue * gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobReview_TotalQty'];
  gvMfgEngineeringForm.DataController.DataSet.Post;

      //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']         := sOldValue * (gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobReview_TotalQty']);
     FieldValues['NewValue']         := DisplayValue * gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobReview_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := 60/gvMfgEngineeringForm.DataController.DataSet.FieldValues['JobReview_LaborRate']; //Divide by sixty for Changelog Report
     FieldValues['ProdBaseline']    := sBaseline;
     Post;
     end;
     
{***************** Manuf_Task_Quantities Validate *****************************************************************************************}

   with dmManufQuantities.qryTaskValidate do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT TotalQty FROM Manuf_Task_Quantities WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ');
      Open;
      sManufTotal := frmMfgQuantities.VarNullToZero(FieldValues['TotalQty']);
   end;

   if sManufTotal <> '0' then begin

    sManufCompleted := DisplayValue * sManufTotal;

    sSql := ' UPDATE Manuf_Task_Quantities SET CompletedQty = '''+sManufCompleted+''' WHERE JobID = '''+sJobID+''' AND Task_ID = '''+sTaskID+''' ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;
   end;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormJobReview_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMfgEngineeringFormJobReview_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormJobReview_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sJobReviewStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sJobReviewEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sJobReviewLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sJobReviewStart;
    sEnd       := frmMfgQuantities.sJobReviewEnd;
    sLate      := frmMfgQuantities.sJobReviewLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMfgEngineeringFormJobReview_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMfgEngineeringFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvMfgEngineeringFormJobReview_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgEngineering.gvMfgEngineeringFormOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvMfgEngineeringFormWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvMfgEngineeringFormWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvMfgEngineeringFormWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvMfgEngineeringFormWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvMfgEngineeringFormWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvMfgEngineeringFormWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgEngineering.btnCloseFormClick(Sender: TObject);
begin
  inherited;
  frmMfgEngineering.Close;
end;

procedure TfrmMfgEngineering.Format2DigitYear(Sender: TcxCustomGridTableItem;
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

procedure TfrmMfgEngineering.UpdateDeptPercentComplete;
var sSql : String;
begin
    sSql := ' UPDATE MfgQuantities_MfgEngineeringView SET Total_PercentComplete = (FLOOR((((Total_Hours) - (Total_HoursRemaining))/(Total_Hours))*100))/100 WHERE (Total_Hours) > 0 ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;
end;

end.
