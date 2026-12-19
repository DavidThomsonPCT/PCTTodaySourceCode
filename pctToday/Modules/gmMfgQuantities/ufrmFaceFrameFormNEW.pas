unit ufrmFaceFrameFormNEW;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxCurrencyEdit, cxMemo, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView,
  cxControls, cxGridCustomView, cxClasses, cxGridLevel, cxGrid,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore,
  dxPScxCommon, DateUtils, cxContainer, cxLabel,
  dxSkinscxPCPainter, StrUtils, StdCtrls, cxGridExportLink, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu, Vcl.AppEvnts;

type
  TfrmFaceFrameFormNew = class(TPCTSecureForm)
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
    gvFaceFrameFormNEW: TcxGridDBBandedTableView;
    gvFaceFrameFormNEWManufID: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWJobID: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWJobNum: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWPart: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWContractor: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWJob_Name: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWWood_Type_Final: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWFinish_Type: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWOrders: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWJobSchedule: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWMfg_Stage: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWMfg_Start: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWDepartment: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWTask_Group: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWTotalQty: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWCompletedQty: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWRemainingQty: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWPercentComplete: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWFF_Task_Hours_Total: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWWeekDays: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWFF_Comments: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWTask_ID: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWFF_Total_PercentComplete: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWNum_of_Cabs: TcxGridDBBandedColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    lblDate: TcxLabel;
    btnFormClose: TToolButton;
    btnLoadAll: TToolButton;
    gvFaceFrameFormNEWCommitted_Delivery_Date: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWOldValue: TcxGridDBBandedColumn;
    gvFaceFrameFormNEWConstruction_Type: TcxGridDBBandedColumn;
    GroupBox1: TGroupBox;
    btnAllTypes: TRadioButton;
    btnFrameless: TRadioButton;
    btnFramed: TRadioButton;
    ToolButton5: TToolButton;
    gvFaceFrameFormNEWMasterSchedule_Comment: TcxGridDBBandedColumn;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvFaceFrameFormNEWPercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFaceFrameFormNEWCompletedQtyPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    function VarNullToZero(varValue: Variant):String;
    procedure gvFaceFrameFormNEWEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFaceFrameFormNEWOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFaceFrameFormNEWFF_Total_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFaceFrameFormNEWTotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFaceFrameFormNEWTotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvFaceFrameFormNEWCompletedQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnFormCloseClick(Sender: TObject);
    procedure gvFaceFrameFormNEWEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvFaceFrameFormNEWPlanned_Shipped_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnLoadAllClick(Sender: TObject);
    procedure GetFormTaskRanges;
    procedure gvFaceFrameFormNEWConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnFramelessClick(Sender: TObject);
    procedure btnAllTypesClick(Sender: TObject);
    procedure btnFramedClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
  private
    { Private declarations }
    sUnitType, sCompletedType : string;
  public
    { Public declarations }
    sTaskID, sColumn, sDepartment, sTask, sStart, sEnd, sToday, sTomorrow, sHours, sLate, sTomHours, sTaskDate : string;
    bTomorrow, bLoading : Boolean;
  end;

var
  frmFaceFrameFormNew: TfrmFaceFrameFormNew;

implementation
uses udmManufQuantities, uGasBinder, udmMfgQuantities, ufrmMfgQuantities;

{$R *.dfm}

procedure TfrmFaceFrameFormNew.FormCreate(Sender: TObject);
begin
  FormRev := '1.1f';
  inherited;
  WindowState := wsMaximized;


end;

procedure TfrmFaceFrameFormNew.FormShow(Sender: TObject);
var fci: TcxFilterCriteriaItemList;   sSql : String;
begin
  inherited;

    //CLEAR OLD VALUES
  sSql := ' UPDATE Manuf_Schedule_FF_NEW SET OldValue = PercentComplete ';
  dmManufQuantities.ADOCommand1.CommandText := sSql;
  dmManufQuantities.ADOCommand1.Execute;

  //Set Band header to Task Name
  gvFaceFrameFormNew.Bands.Items[1].Caption := sColumn;
  with dmManufQuantities.qryFaceFrameFormNew do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Manuf_Schedule_FF_NEW WHERE ((Task_ID = '''+sTaskID+''') AND (JobSchedule >= ''-2'')) ');
    sql.Add('OR ((JobSchedule < ''-2'') AND ((PercentComplete < ''1'') OR (PercentComplete IS NULL))AND (TotalQty > ''0'') AND (Task_ID = '''+sTaskID+''')) ');
    Open;
    sUnitType := FieldValues['UnitType'];
    sCompletedType := FieldValues['CompletedType'];
    sStart := VarToStr(FieldValues['StartRange']);
    sEnd   := FloatToStr(StrToFloat(sStart) + StrToFloat(sHours));
    sLate  := VarToStr(FieldValues['LateRange']);
  end;
 //Set visibility for completed type
  if sCompletedType = 'PercentComplete' then gvFaceFrameFormNEWPercentComplete.Visible := True;
  if sCompletedType = 'CompletedQty' then gvFaceFrameFormNEWCompletedQty.Visible := True;

//  with gvFaceFrameFormNew.DataController.Filter do begin
//     Clear;
//     Root.BoolOperatorKind := fboOR;
//     AddItem(Root, gvFaceFrameFormNEWJobSchedule, foGreaterEqual, '-2', 'Department Start Range');
//     fci := Root.AddItemList(fboAND);
//     fci.AddItem(gvFaceFrameFormNEWJobSchedule, foLess, '-2', 'Department Start Range');
//     fci.AddItem(gvFaceFrameFormNEWPercentComplete, foLess, '1', '100%');
//     fci.AddItem(gvFaceFrameFormNEWTotalQty, foGreater, '0', '0');
//     Active := True;
//   end;

//  with gvFaceFrameFormNew.DataController.Filter do begin
//    Clear;
//    Root.BoolOperatorKind := fboAND;
//    fci := Root.AddItemList(fboAND);
//    fci.AddItem(gvFaceFrameFormNEWRemainingQty, foGreater, '0', '0');
//    fci.AddItem(gvFaceFrameFormNEWTotalQty, foGreater, '0', '0');
//    Active := True;
//  end;

//Set print titles
  if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
  else dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Today''s Schedule: ' + sToday;

  dxComponentPrinter1Link1.PrinterPage.PageHeader.CenterTitle.Text := sDepartment;
  btnAllTypes.OnClick(Self);
//  bLoading := False;
  PCTExpandAll1.Click;
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWCompletedQtyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sTotal, sNewValue, sJobID, sSql, sManufTotal, sManufPercentComplete, sBaseline : String;
begin
  inherited;
//  if sColumn = 'Shaker Panels' then sColumn := 'ShakerPanels';
//  if sColumn = 'Pullout Shelves' then sColumn := 'PulloutShelves';
//  if sColumn = 'Shape & Sand Raised Panels' then sColumn := 'ShapeSandPanels';
//  if sColumn = 'Cut & Glue Raised Panels' then sColumn := 'CutGluePanels';
//  if sColumn = 'Beaded Openings' then sColumn := 'BeadedOpenings';

  sOldValue := VarNullToZero(gvFaceFrameFormNEW.DataController.DataSet.FieldValues['CompletedQty']);
  //prevent NULL ENTRY
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  sTotal := VarToStr(gvFaceFrameFormNEW.DataController.DataSet.FieldValues['TotalQty']);
  //prevent COMPLETED > TOTAL
  if StrToFloat(DisplayValue) > StrToFloat(sTotal) then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //CALCULATE CUTTING COMPLETE
  gvFaceFrameFormNEW.DataController.DataSet.FieldValues['CompletedQty'] := DisplayValue;
  gvFaceFrameFormNEW.DataController.DataSet.FieldValues['PercentComplete'] := DisplayValue / gvFaceFrameFormNEW.DataController.DataSet.FieldValues['TotalQty'];
  sManufPercentComplete := DisplayValue / gvFaceFrameFormNEW.DataController.DataSet.FieldValues['TotalQty'];
  gvFaceFrameFormNEW.DataController.DataSet.Post;

  //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFaceFrameFormNEW.DataController.DataSet.FieldValues['JobID'];
  with dmManufQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['LaborID']        := sTaskID;
     FieldValues['OldValue']       := sOldValue;
     FieldValues['NewValue']       := sNewValue;
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['ProdBaseline']     := gvFaceFrameFormNEW.DataController.DataSet.FieldValues['Baseline_UnitsPerHour'];
     Post;
  end;
 
{***************** Manuf_Task_Quantities Validate *****************************************************************************************}

  if sManufTotal <> '0' then begin

    //Completed Qty
     if sColumn = 'Assembly' then begin
       sSql := ' UPDATE MfgDeptTasks SET FF_Assembly_Completed = '''+DisplayValue+''', FF_Assembly_PercentComplete = '''+sManufPercentComplete+''' WHERE JobID = '''+sJobID+''' ';
       dmManufQuantities.ADOCommand1.CommandText := sSql;
       dmManufQuantities.ADOCommand1.Execute;
     end;

     if sColumn = 'BeadedOpenings' then begin
       sSql := ' UPDATE MfgDeptTasks SET FF_BeadedOpenings_Completed = '''+DisplayValue+''', FF_BeadedOpenings_PercentComplete = '''+sManufPercentComplete+''' WHERE JobID = '''+sJobID+''' ';
       dmManufQuantities.ADOCommand1.CommandText := sSql;
       dmManufQuantities.ADOCommand1.Execute;
     end;

     if sColumn = 'CutGluePanels' then begin
       sSql := ' UPDATE MfgDeptTasks SET FF_CutGlueRaisedPanels_Completed = '''+DisplayValue+''', FF_CutGlueRaisedPanels_PercentComplete = '''+sManufPercentComplete+''' WHERE JobID = '''+sJobID+''' ';
       dmManufQuantities.ADOCommand1.CommandText := sSql;
       dmManufQuantities.ADOCommand1.Execute;
     end;

     if sColumn = 'ShapeSandPanels' then begin
       sSql := ' UPDATE MfgDeptTasks SET FF_ShapeSandRaisedPanels_Completed = '''+DisplayValue+''', FF_ShapeSandRaisedPanels_PercentComplete = '''+sManufPercentComplete+''' WHERE JobID = '''+sJobID+''' ';
       dmManufQuantities.ADOCommand1.CommandText := sSql;
       dmManufQuantities.ADOCommand1.Execute;
     end;

     if sColumn = 'ShakerPanels' then begin
       sSql := ' UPDATE MfgDeptTasks SET FF_ShakerPanels_Completed = '''+DisplayValue+''', FF_ShakerPanels_PercentComplete = '''+sManufPercentComplete+''' WHERE JobID = '''+sJobID+''' ';
       dmManufQuantities.ADOCommand1.CommandText := sSql;
       dmManufQuantities.ADOCommand1.Execute;
     end;

     if sColumn = 'Flutes' then begin
       sSql := ' UPDATE MfgDeptTasks SET FF_Flutes_Completed = '''+DisplayValue+''', FF_Flutes_PercentComplete = '''+sManufPercentComplete+''' WHERE JobID = '''+sJobID+''' ';
       dmManufQuantities.ADOCommand1.CommandText := sSql;
       dmManufQuantities.ADOCommand1.Execute;
     end;

     if sColumn = 'Corbels' then begin
       sSql := ' UPDATE MfgDeptTasks SET FF_Corbels_Completed = '''+DisplayValue+''', FF_Corbels_PercentComplete = '''+sManufPercentComplete+''' WHERE JobID = '''+sJobID+''' ';
       dmManufQuantities.ADOCommand1.CommandText := sSql;
       dmManufQuantities.ADOCommand1.Execute;
     end;

     if sColumn = 'PulloutShelves' then begin
       sSql := ' UPDATE MfgDeptTasks SET FF_PulloutShelves_Completed = '''+DisplayValue+''', FF_PulloutShelves_PercentComplete = '''+sManufPercentComplete+''' WHERE JobID = '''+sJobID+''' ';
       dmManufQuantities.ADOCommand1.CommandText := sSql;
       dmManufQuantities.ADOCommand1.Execute;
     end;
  end;
//  PCTRefreshButton1.Click;
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWCompletedQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //NEED DATA ENTRY
  if (ARecord.Values[gvFaceFrameFormNEWRemainingQty.Index] > 0) then AStyle := dmManufQuantities.cxStyle4;
  if (ARecord.Values[gvFaceFrameFormNEWOldValue.Index] <> ARecord.Values[gvFaceFrameFormNEWPercentComplete.Index])then AStyle := dmManufQuantities.stySaturday;
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := frmMfgQuantities.VarNullToString(ARecord.Values[gvFaceFrameFormNEWConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;
begin
  inherited;
  //Find the index of selected record
   I := gvFaceFrameFormNew.Controller.SelectedRecords[0].RecordIndex;
//  I := gvFaceFrameForm.Controller.FocusedRecordIndex;
  AAllow := False;
  //Allow editing on allowed fields ONLY when the total qty for that dept is not blank
  if (AItem = gvFaceFrameFormNEWPercentComplete) and (gvFaceFrameFormNew.DataController.GetValue(I, gvFaceFrameFormNEWTotalQty.Index) <> NULL) and
     (gvFaceFrameFormNew.DataController.GetValue(I, gvFaceFrameFormNEWTotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFaceFrameFormNEWCompletedQty) and (gvFaceFrameFormNew.DataController.GetValue(I, gvFaceFrameFormNEWTotalQty.Index) <> NULL) and
     (gvFaceFrameFormNew.DataController.GetValue(I, gvFaceFrameFormNEWTotalQty.Index) <> 0) then AAllow := True;

  if (AItem = gvFaceFrameFormNEWFF_Comments) then AAllow := True;
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_DOWN) then begin
          key := VK_Return;
          gvFaceFrameFormNew.DataController.GoToNext;
     end;
     if (Key = VK_UP) then begin
          key := VK_Return;
          gvFaceFrameFormNew.DataController.GoToPrev;
     end;
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWFF_Total_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvFaceFrameFormNEWWeekDays.Index]) = 'Monday' then  AStyle := dmManufQuantities.styMonday;
  if (ARecord.Values[gvFaceFrameFormNEWWeekDays.Index]) = 'Tuesday' then  AStyle := dmManufQuantities.styTuesday;
  if (ARecord.Values[gvFaceFrameFormNEWWeekDays.Index]) = 'Wednesday' then  AStyle := dmManufQuantities.styWednesday;
  if (ARecord.Values[gvFaceFrameFormNEWWeekDays.Index]) = 'Thursday' then  AStyle := dmManufQuantities.styThursday;
  if (ARecord.Values[gvFaceFrameFormNEWWeekDays.Index]) = 'Friday' then  AStyle := dmManufQuantities.styFriday;
  if (ARecord.Values[gvFaceFrameFormNEWWeekDays.Index]) = 'Saturday' then  AStyle := dmManufQuantities.stySaturday;
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWPercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sJobID, sSql, sManufTotal, sManufCompleted : String;
begin
  inherited;

  if sColumn = 'Shaker Panels' then sColumn := 'ShakerPanels';
  if sColumn = 'PulloutShelves' then sColumn := 'Pullout Shelves';
  if sColumn = 'BeadedOpenings' then sColumn := 'Beaded Openings';

  sOldValue := VarNullToZero(gvFaceFrameFormNew.DataController.DataSet.FieldValues['PercentComplete']);
  sManufTotal := gvFaceFrameFormNew.DataController.DataSet.FieldValues['TotalQty'];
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

  //CALCULATE COMPLETED QTY
  gvFaceFrameFormNew.DataController.DataSet.FieldValues['PercentComplete'] := DisplayValue;
  gvFaceFrameFormNew.DataController.DataSet.FieldValues['CompletedQty'] := DisplayValue * gvFaceFrameFormNew.DataController.DataSet.FieldValues['TotalQty'];
  gvFaceFrameFormNew.DataController.DataSet.FieldValues['OldValue'] := sOldValue; 
  gvFaceFrameFormNEW.DataController.DataSet.Post;

  if sTaskDate = '' then sTaskDate := DateTimeToStr(Now);

      //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFaceFrameFormNew.DataController.DataSet.FieldValues['JobID'];
  with dmManufQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['LaborID']        := sTaskID;
     FieldValues['OldValue']       := sOldValue * (gvFaceFrameFormNew.DataController.DataSet.FieldValues['TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFaceFrameFormNew.DataController.DataSet.FieldValues['TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := sTaskDate;
     FieldValues['ProdBaseline']     := gvFaceFrameFormNew.DataController.DataSet.FieldValues['Baseline_UnitsPerHour'];
     Post;
     end;

{***************** MfgDeptTasks Validate *****************************************************************************************}

   if sManufTotal <> '0' then begin

     sManufCompleted := DisplayValue * sManufTotal;

     if sColumn = 'Cutting' then begin
       sSql := ' UPDATE MfgDeptTasks SET FF_Cutting_Completed = '''+sManufCompleted+''', FF_Cutting_PercentComplete = '''+DisplayValue+''' WHERE JobID = '''+sJobID+''' ';
       dmManufQuantities.ADOCommand1.CommandText := sSql;
       dmManufQuantities.ADOCommand1.Execute;
     end;

     if sColumn = 'Kitting' then begin
       sSql := ' UPDATE MfgDeptTasks SET FF_Kitting_Completed = '''+sManufCompleted+''', FF_Kitting_PercentComplete = '''+DisplayValue+''' WHERE JobID = '''+sJobID+''' ';
       dmManufQuantities.ADOCommand1.CommandText := sSql;
       dmManufQuantities.ADOCommand1.Execute;
     end;
   end;
//   PCTRefreshButton1.Click;
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWPlanned_Shipped_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sOne, sTwo, sThree, sFour, sFive, sSix : String; sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(FieldValues['CalendarDays']);
  end;


  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;
  if (ARecord.Values[gvFaceFrameFormNEWCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvFaceFrameFormNEWCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14;
  if (ARecord.Values[gvFaceFrameFormNEWCommitted_Delivery_Date.Index] <= sYellow) then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[gvFaceFrameFormNEWCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvFaceFrameFormNEWCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvFaceFrameFormNEWCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWTotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText +' '+ sUnitType;
end;

procedure TfrmFaceFrameFormNew.gvFaceFrameFormNEWTotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if sColumn = 'ShakerPanels' then sColumn := 'Shaker Panels';
  if sColumn = 'PulloutShelves' then sColumn := 'Pullout Shelves';
  if sColumn = 'ShapeSandPanels' then sColumn := 'Shape & Sand Raised Panels';
  if sColumn = 'CutGluePanels' then sColumn := 'Cut & Glue Raised Panels';
  if sColumn = 'BeadedOpenings' then sColumn := 'Beaded Openings';

  if sColumn = 'ShakerPanels' then sTaskID := '12';
  if sColumn = 'PulloutShelves' then sTaskID := '15';
  if sColumn = 'ShapeSandPanels' then sTaskID := '11';
  if sColumn = 'CutGluePanels' then sTaskID := '10';
  if sColumn = 'BeadedOpenings' then sTaskID := '261';
  GetFormTaskRanges;

  //  if bLoading = True then abort;
  if (sStart <> '') and (sEnd <> '') and (sLate <> '') then begin

    sToday := DateToStr(Now);

  //today or tomorrow?
    if bTomorrow then begin
      sStart     := VarToStr(FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours))));
      sEnd       := VarToStr(FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours))));
      sLate      := VarToStr(FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours))));
    end;

//
//  frmMfgQuantities.GetTodaysHours;
//  if bTomorrow then frmMfgQuantities.GetTomsHours;

  //RED
    if ((ARecord.Values[gvFaceFrameFormNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFaceFrameFormNEWRemainingQty.Index] > 0)) then AStyle := dmManufQuantities.styRed;
//  YELLOW
    if ((ARecord.Values[gvFaceFrameFormNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFaceFrameFormNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFaceFrameFormNEWRemainingQty.Index] > 0)) then AStyle := dmManufQuantities.styYellow;
  //CURRENT
    if ((ARecord.Values[gvFaceFrameFormNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFaceFrameFormNEWJobSchedule.Index] < sEnd)) then AStyle := dmManufQuantities.styGreen;

  end;
  if sColumn = 'Shaker Panels' then sColumn := 'ShakerPanels';
  if sColumn = 'Pullout Shelves' then sColumn := 'PulloutShelves';
  if sColumn = 'Shape & Sand Raised Panels' then sColumn := 'ShapeSandPanels';
  if sColumn = 'Cut & Glue Raised Panels' then sColumn := 'CutGluePanels';
  if sColumn = 'Beaded Openings' then sColumn := 'BeadedOpenings';
end;

procedure TfrmFaceFrameFormNew.btnFramedClick(Sender: TObject);
begin
  inherited;
      with gvFaceFrameFormNew.DataController.Filter do begin
        Clear;
        Root.BoolOperatorKind := fboAnd;
        Root.AddItem(gvFaceFrameFormNewConstruction_Type, foNotLike, '%Frameless%', 'Frameless');
        Active := True;
      end;
end;

procedure TfrmFaceFrameFormNew.btnFramelessClick(Sender: TObject);
begin
  inherited;
      with gvFaceFrameFormNew.DataController.Filter do begin
        Clear;
        Root.BoolOperatorKind := fboAnd;
        Root.AddItem(gvFaceFrameFormNewConstruction_Type, foLike, '%Frameless%', 'Frameless');
        Active := True;
      end;
end;

procedure TfrmFaceFrameFormNew.GetFormTaskRanges;
begin
  with dmMfgQuantities.qryTaskRanges do begin
     Close;
     sql.Clear;
     sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE LaborID = '''+sTaskID+''' ');
     Open;
     sStart  := FieldValues['StartRange'];
     sEnd    := FieldValues['EndRange'];
     sLate   := FieldValues['LateRange'];
  end;
end;

function TfrmFaceFrameFormNew.VarNullToZero(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;

procedure TfrmFaceFrameFormNew.btnAllTypesClick(Sender: TObject);
begin
  inherited;
  btnAllTypes.Checked := True;

    with gvFaceFrameFormNEW.DataController.Filter do begin
      Clear;
      Active := True;
    end;
end;

procedure TfrmFaceFrameFormNew.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmFaceFrameFormNew.btnFormCloseClick(Sender: TObject);
begin
  inherited;
  frmFaceFrameFormNew.Close;
end;

procedure TfrmFaceFrameFormNew.btnLoadAllClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSqlWait;
  // determine operation based on button click state
  if btnLoadAll.Tag = 1 then begin  // if button is currently down
    btnLoadAll.Tag := 0;
    btnLoadAll.Down := False;
    //ALL RECORDS
    with dmManufQuantities.qryFaceFrameFormNew do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM Manuf_Schedule_FF_NEW WHERE ((Task_ID = '''+sTaskID+''') AND (JobSchedule >= ''-2'')) ');
      sql.Add('OR ((JobSchedule < ''-2'') AND ((PercentComplete < ''1'') OR (PercentComplete IS NULL))AND (TotalQty > ''0'') AND (Task_ID = '''+sTaskID+''')) ');
      Open;
      end;
    end
  else begin  // if button is currently up
    btnLoadAll.Tag := 1;
    btnLoadAll.Down := True;
    //FILTERED RECORDS
    with dmManufQuantities.qryFaceFrameFormNew do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM Manuf_Schedule_FF_NEW WHERE Task_ID = '''+sTaskID+''' ');
      Open;
    end;
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmFaceFrameFormNew.Format2DigitYear(Sender: TcxCustomGridTableItem;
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
