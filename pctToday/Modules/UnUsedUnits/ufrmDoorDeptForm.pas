unit ufrmDoorDeptForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, DateUtils,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxTextEdit, cxCalc, cxCurrencyEdit, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBBandedTableView,
  cxControls, cxGridCustomView, cxClasses, cxGridLevel, cxGrid, ToolWin,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, dxPSCore, dxPScxCommon, dxPScxGrid6Lnk, cxCalendar;

type
  TfrmDoorDeptForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvDoorDeptForm: TcxGridDBBandedTableView;
    gvDoorDeptFormJobID: TcxGridDBBandedColumn;
    gvDoorDeptFormJobNum: TcxGridDBBandedColumn;
    gvDoorDeptFormPart: TcxGridDBBandedColumn;
    gvDoorDeptFormJob_Name: TcxGridDBBandedColumn;
    gvDoorDeptFormMfg_Start: TcxGridDBBandedColumn;
    gvDoorDeptFormOrders: TcxGridDBBandedColumn;
    gvDoorDeptFormNum_of_Cabs: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorReceiving_TotalQty: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorReceiving_Completed: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorReceiving_Remaining: TcxGridDBBandedColumn;
    gvDoorDeptFormDoor_Receiving_PercentComplete: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorBoring_TotalQty: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorBoring_Completed: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorBoring_Remaining: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorBoring_PercentComplete: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorSanding_TotalQty: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorSanding_Completed: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorSanding_Remaining: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorSanding_PercentComplete: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorReceiving_Hours_Total: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorBoring_Hours_Total: TcxGridDBBandedColumn;
    gvDoorDeptFormDoorSanding_Hours_Total: TcxGridDBBandedColumn;
    gvDoorDeptFormDoors_Needed: TcxGridDBBandedColumn;
    gvDoorDeptFormDoors_Due: TcxGridDBBandedColumn;
    gvDoorDeptFormJobSchedule: TcxGridDBBandedColumn;
    gvDoorDeptFormHoursPerJob: TcxGridDBBandedColumn;
    gvDoorDeptFormWood: TcxGridDBBandedColumn;
    gvDoorDeptFormFinish_Type: TcxGridDBBandedColumn;
    gvDoorDeptFormFinish_Color: TcxGridDBBandedColumn;
    gvDoorDeptFormDoor_Vendor: TcxGridDBBandedColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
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
    gvDoorDeptFormWeekDays: TcxGridDBBandedColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvDoorDeptFormDoor_Receiving_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDoorDeptFormDoorBoring_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDoorDeptFormDoorSanding_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvDoorDeptFormEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvDoorDeptFormCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvDoorDeptFormEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvDoorDeptFormDoorReceiving_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvDoorDeptFormDoorBoring_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvDoorDeptFormDoorSanding_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvDoorDeptFormDoor_Receiving_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvDoorDeptFormDoorBoring_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvDoorDeptFormDoorSanding_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvDoorDeptFormOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvDoorDeptFormDoor_Receiving_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    { Private declarations }
  public
    { Public declarations }
    sColumn, sTomorrow, sToday, sDept, sTaskID, sHours, sTomHours, sStart, sEnd, sLate : string;
    bTomorrow : Boolean;
  end;

var
  frmDoorDeptForm: TfrmDoorDeptForm;

implementation
uses udmMfgQuantities, udmManufQuantities, ufrmMfgQuantities, uGasBinder;

{$R *.dfm}


procedure TfrmDoorDeptForm.Format2DigitYear(Sender: TcxCustomGridTableItem;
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

procedure TfrmDoorDeptForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
var sSql : String;
begin
    sSql := ' UPDATE MfgQuantities_CDRView SET CDR_Total_PercentComplete = (FLOOR((((CDR_Total_Hours) - (CDR_Total_HoursRemaining))/(CDR_Total_Hours))*100))/100 WHERE ((CDR_Total_Hours) - (CDR_Total_HoursRemaining)) > 0 ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;
end;

procedure TfrmDoorDeptForm.FormCreate(Sender: TObject);
begin
  FormRev := '0.0D';
  inherited;

end;

procedure TfrmDoorDeptForm.FormShow(Sender: TObject);
var I : integer; fci: TcxFilterCriteriaItemList;
begin
  inherited;
  Toolbar1.SetFocus;
  //set everything NOT in Job Information to visible False (individual fields are toggled true below)
  for I := 14 to gvDoorDeptForm.ColumnCount - 1 do
    gvDoorDeptForm.Columns[I].Visible := False;
  for I := 1 to gvDoorDeptForm.Bands.Count - 1 do
    gvDoorDeptForm.Bands.Items[I].Visible := False;


  //Pull grid data
  with dmMfgQuantities.qryDoorDeptForm do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM MfgQuantities_DoorDeptView ');
    Open;
  end;

   if sColumn = 'Door Receiving' then begin
   gvDoorDeptForm.Bands.Items[1].Visible := True;
   gvDoorDeptFormDoorReceiving_TotalQty.Visible := True;
   gvDoorDeptFormDoor_Receiving_PercentComplete.Visible := True;
   gvDoorDeptFormDoorReceiving_Hours_Total.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Today''s Schedule: ' + sToday;

   with gvDoorDeptForm.DataController.Filter do begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          fci := Root.AddItemList(fboAND);
          fci.AddItem(gvDoorDeptFormDoor_Receiving_PercentComplete, foLess, '1', '100%');
          fci.AddItem(gvDoorDeptFormDoorReceiving_TotalQty, foGreater, '0', '0');
          fci.AddItem(gvDoorDeptFormDoors_Needed, foNotEqual, NULL, 'NULL');
          Active := True;
          end;
  end;

  if sColumn = 'Door Boring' then begin
   gvDoorDeptForm.Bands.Items[2].Visible := True;
   gvDoorDeptFormDoorBoring_TotalQty.Visible := True;
   gvDoorDeptFormDoorBoring_PercentComplete.Visible := True;
   gvDoorDeptFormDoorBoring_Hours_Total.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sColumn + ' - ' + 'Today''s Schedule: ' + sToday;

         with gvDoorDeptForm.DataController.Filter do begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          fci := Root.AddItemList(fboAND);
          fci.AddItem(gvDoorDeptFormDoorBoring_PercentComplete, foLess, '1', '100%');
          fci.AddItem(gvDoorDeptFormDoorSanding_TotalQty, foGreater, '0', '0');
          fci.AddItem(gvDoorDeptFormDoors_Needed, foNotEqual, NULL, 'NULL');
          Active := True;
          end;

  end;

  if sColumn = 'Door Sanding' then begin
   gvDoorDeptForm.Bands.Items[3].Visible := True;
   gvDoorDeptFormDoorSanding_TotalQty.Visible := True;
   gvDoorDeptFormDoorSanding_PercentComplete.Visible := True;
   gvDoorDeptFormDoorSanding_Hours_Total.Visible := True;

   if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sDept + ': ' + sColumn + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sDept + ': ' + sColumn + ' - ' + 'Today''s Schedule: ' + sToday;

          with gvDoorDeptForm.DataController.Filter do begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          fci := Root.AddItemList(fboAND);
          fci.AddItem(gvDoorDeptFormDoorSanding_PercentComplete, foLess, '1', '100%');
          fci.AddItem(gvDoorDeptFormDoorSanding_TotalQty, foGreater, '0', '0');
          fci.AddItem(gvDoorDeptFormDoors_Needed, foNotEqual, NULL, 'NULL');
          Active := True;
          end;

  end;
  PCTExpandAll1.Click;
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
 // if AViewInfo.Column.Filtered then
//    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormDoorBoring_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sJobID, sSql, sManufTotal, sManufCompleted, sBaseline : String;
begin
  inherited;

  sOldValue := frmMfgQuantities.VarNullToZero(gvDoorDeptForm.DataController.DataSet.FieldValues['DoorBoring_PercentComplete']);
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
  gvDoorDeptForm.DataController.DataSet.FieldValues['DoorBoring_PercentComplete'] := DisplayValue;
  gvDoorDeptForm.DataController.DataSet.FieldValues['DoorBoring_Completed'] := DisplayValue * gvDoorDeptForm.DataController.DataSet.FieldValues['DoorBoring_TotalQty'];
  gvDoorDeptForm.DataController.DataSet.Post;

   //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID = '''+sTaskID+''' ');
    Open;
    sBaseline := FieldValues['Baseline_UnitsPerHour'];
  end;


      //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvDoorDeptForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDept;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']         := sOldValue * (gvDoorDeptForm.DataController.DataSet.FieldValues['DoorBoring_TotalQty']);
     FieldValues['NewValue']         := DisplayValue * gvDoorDeptForm.DataController.DataSet.FieldValues['DoorBoring_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := gvCDRForm.DataController.DataSet.FieldValues['CDR_DoorBoring_LaborRate'];
     FieldValues['ProdBaseline']     := sBaseline;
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

procedure TfrmDoorDeptForm.gvDoorDeptFormDoorBoring_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
   if (ARecord.Values[gvDoorDeptFormDoorBoring_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormDoorBoring_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);
  
  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sDoorBoringStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sDoorBoringEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sDoorBoringLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sDoorBoringStart;
    sEnd       := frmMfgQuantities.sDoorBoringEnd;
    sLate      := frmMfgQuantities.sDoorBoringLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvDoorDeptFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvDoorDeptFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvDoorDeptFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvDoorDeptFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvDoorDeptFormDoorBoring_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvDoorDeptFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvDoorDeptFormDoorBoring_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormDoorReceiving_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sDoorReceivingStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sDoorReceivingEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sDoorReceivingLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sDoorReceivingStart;
    sEnd       := frmMfgQuantities.sDoorReceivingEnd;
    sLate      := frmMfgQuantities.sDoorReceivingLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvDoorDeptFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvDoorDeptFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvDoorDeptFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvDoorDeptFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvDoorDeptFormDoorReceiving_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvDoorDeptFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvDoorDeptFormDoorReceiving_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormDoorSanding_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sJobID, sSql, sManufTotal, sManufCompleted, sBaseline : String;
begin
  inherited;

  sOldValue := frmMfgQuantities.VarNullToZero(gvDoorDeptForm.DataController.DataSet.FieldValues['DoorSanding_PercentComplete']);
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
  gvDoorDeptForm.DataController.DataSet.FieldValues['DoorSanding_PercentComplete'] := DisplayValue;
  gvDoorDeptForm.DataController.DataSet.FieldValues['DoorSanding_Completed'] := DisplayValue * gvDoorDeptForm.DataController.DataSet.FieldValues['DoorSanding_TotalQty'];
  gvDoorDeptForm.DataController.DataSet.Post;

   //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID = '''+sTaskID+''' ');
    Open;
    sBaseline := FieldValues['Baseline_UnitsPerHour'];
  end;


      //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvDoorDeptForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDept;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']         := sOldValue * (gvDoorDeptForm.DataController.DataSet.FieldValues['DoorSanding_TotalQty']);
     FieldValues['NewValue']         := DisplayValue * gvDoorDeptForm.DataController.DataSet.FieldValues['DoorSanding_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := gvCDRForm.DataController.DataSet.FieldValues['CDR_DoorSanding_LaborRate'];
     FieldValues['ProdBaseline']     := sBaseline;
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

procedure TfrmDoorDeptForm.gvDoorDeptFormDoorSanding_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
   if (ARecord.Values[gvDoorDeptFormDoorSanding_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormDoorSanding_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);
    
  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sDoorSandingStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sDoorSandingEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sDoorSandingLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sDoorSandingStart;
    sEnd       := frmMfgQuantities.sDoorSandingEnd;
    sLate      := frmMfgQuantities.sDoorSandingLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvDoorDeptFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvDoorDeptFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvDoorDeptFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvDoorDeptFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvDoorDeptFormDoorSanding_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvDoorDeptFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvDoorDeptFormDoorSanding_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormDoor_Receiving_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormDoor_Receiving_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sJobID, sSql, sManufTotal, sManufCompleted, sBaseline : String;
begin
  inherited;
  sJobID       := gvDoorDeptForm.DataController.DataSet.FieldValues['JobID'];
  sOldValue := frmMfgQuantities.VarNullToZero(gvDoorDeptForm.DataController.DataSet.FieldValues['DoorReceiving_PercentComplete']);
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

  gvDoorDeptForm.DataController.DataSet.FieldValues['DoorReceiving_PercentComplete'] := DisplayValue;
  gvDoorDeptForm.DataController.DataSet.FieldValues['DoorReceiving_Completed'] := DisplayValue * gvDoorDeptForm.DataController.DataSet.FieldValues['DoorReceiving_TotalQty'];
  gvDoorDeptForm.DataController.DataSet.Post;

    //Post changes to ChangeLog
  sNewValue    := DisplayValue;

 //Get Manuf baseline
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID = '''+sTaskID+''' ');
    Open;
    sBaseline := FieldValues['Baseline_UnitsPerHour'];
  end;


  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDept;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']       := sOldValue * (gvDoorDeptForm.DataController.DataSet.FieldValues['DoorReceiving_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvDoorDeptForm.DataController.DataSet.FieldValues['DoorReceiving_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
//     FieldValues['StaticLaborRate']  := gvCDRForm.DataController.DataSet.FieldValues['CDR_DoorReceive_LaborRate'];
     FieldValues['ProdBaseline']     := sBaseline;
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

procedure TfrmDoorDeptForm.gvDoorDeptFormDoor_Receiving_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
   if (ARecord.Values[gvDoorDeptFormDoorReceiving_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;
begin
  inherited;
  //Find the index of selected record
   I := gvDoorDeptForm.Controller.SelectedRecords[0].RecordIndex;
//  I := gvFaceFrameForm.Controller.FocusedRecordIndex;
  AAllow := False;
  //Allow editing on allowed fields ONLY when the total qty for that dept is not blank
  if (AItem = gvDoorDeptFormDoor_Receiving_PercentComplete) and (gvDoorDeptForm.DataController.GetValue(I, gvDoorDeptFormDoorReceiving_TotalQty.Index) <> NULL) and
     (gvDoorDeptForm.DataController.GetValue(I, gvDoorDeptFormDoorReceiving_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvDoorDeptFormDoorBoring_PercentComplete) and (gvDoorDeptForm.DataController.GetValue(I, gvDoorDeptFormDoorBoring_TotalQty.Index) <> NULL) and
     (gvDoorDeptForm.DataController.GetValue(I, gvDoorDeptFormDoorBoring_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvDoorDeptFormDoorSanding_PercentComplete) and (gvDoorDeptForm.DataController.GetValue(I, gvDoorDeptFormDoorSanding_TotalQty.Index) <> NULL) and
     (gvDoorDeptForm.DataController.GetValue(I, gvDoorDeptFormDoorSanding_TotalQty.Index) <> 0) then AAllow := True;

//  if AItem = gvCDRFormCDR_Comments then AAllow := True;
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
if (Key = VK_DOWN) then begin
          key := VK_Return;
          gvDoorDeptForm.DataController.GoToNext;
     end;
     if (Key = VK_UP) then begin
          key := VK_Return;
          gvDoorDeptForm.DataController.GoToPrev;
     end;
end;

procedure TfrmDoorDeptForm.gvDoorDeptFormOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvDoorDeptFormWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvDoorDeptFormWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvDoorDeptFormWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvDoorDeptFormWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvDoorDeptFormWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvDoorDeptFormWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

end.
