unit ufrmFinishForm;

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
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxControls, cxGridCustomView, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, cxClasses, cxGridLevel, cxGrid, ToolWin, DateUtils,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPScxCommon, dxPScxGrid6Lnk, cxGridCustomPopupMenu, cxGridPopupMenu,
  uGridOperations, cxCalendar, dxSkinscxPCPainter, cxMemo;

type
  TfrmFinishForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    gvFinishingForm: TcxGridDBBandedTableView;
    gvFinishingFormJobNum: TcxGridDBBandedColumn;
    gvFinishingFormPart: TcxGridDBBandedColumn;
    gvFinishingFormContractor: TcxGridDBBandedColumn;
    gvFinishingFormJob_Name: TcxGridDBBandedColumn;
    gvFinishingFormMfg_Start: TcxGridDBBandedColumn;
    gvFinishingFormJobID: TcxGridDBBandedColumn;
    gvFinishingFormCabinets_TotalQty: TcxGridDBBandedColumn;
    gvFinishingFormCabinets_Remaining: TcxGridDBBandedColumn;
    gvFinishingFormCabinets_Completed: TcxGridDBBandedColumn;
    gvFinishingFormCabinets_PercentComplete: TcxGridDBBandedColumn;
    gvFinishingFormGlazed_TotalQty: TcxGridDBBandedColumn;
    gvFinishingFormGlazed_Remaining: TcxGridDBBandedColumn;
    gvFinishingFormGlazed_Completed: TcxGridDBBandedColumn;
    gvFinishingFormGlazed_PercentComplete: TcxGridDBBandedColumn;
    gvFinishingFormDoors_TotalQty: TcxGridDBBandedColumn;
    gvFinishingFormDoors_Remaining: TcxGridDBBandedColumn;
    gvFinishingFormDoors_Completed: TcxGridDBBandedColumn;
    gvFinishingFormDoors_PercentComplete: TcxGridDBBandedColumn;
    gvFinishingFormDrawerFaces_TotalQty: TcxGridDBBandedColumn;
    gvFinishingFormDrawerFaces_Remaining: TcxGridDBBandedColumn;
    gvFinishingFormDrawerFaces_Completed: TcxGridDBBandedColumn;
    gvFinishingFormDrawerFaces_PercentComplete: TcxGridDBBandedColumn;
    gvFinishingFormFinishShelves_TotalQty: TcxGridDBBandedColumn;
    gvFinishingFormFinishShelves_Remaining: TcxGridDBBandedColumn;
    gvFinishingFormFinishShelves_Completed: TcxGridDBBandedColumn;
    gvFinishingFormFinishShelves_PercentComplete: TcxGridDBBandedColumn;
    gvFinishingFormWoodTopsSmall_TotalQty: TcxGridDBBandedColumn;
    gvFinishingFormWoodTopsSmall_Remaining: TcxGridDBBandedColumn;
    gvFinishingFormWoodTopsSmall_Completed: TcxGridDBBandedColumn;
    gvFinishingFormWoodTopsSmall_PercentComplete: TcxGridDBBandedColumn;
    gvFinishingFormWoodTopsLarge_TotalQty: TcxGridDBBandedColumn;
    gvFinishingFormWoodTopsLarge_Remaining: TcxGridDBBandedColumn;
    gvFinishingFormWoodTopsLarge_Completed: TcxGridDBBandedColumn;
    gvFinishingFormWoodTopsLarge_PercentComplete: TcxGridDBBandedColumn;
    gvFinishingFormFinish_Total_PercentComplete: TcxGridDBBandedColumn;
    gvFinishingFormMoldings_TotalQty: TcxGridDBBandedColumn;
    gvFinishingFormMoldings_Remaining: TcxGridDBBandedColumn;
    gvFinishingFormMoldings_Completed: TcxGridDBBandedColumn;
    gvFinishingFormMoldings_PercentComplete: TcxGridDBBandedColumn;
    gvFinishingFormOrders: TcxGridDBBandedColumn;
    gvFinishingFormWood: TcxGridDBBandedColumn;
    gvFinishingFormFinish_Type: TcxGridDBBandedColumn;
    gvFinishingFormFinish_Color: TcxGridDBBandedColumn;
    gvFinishingFormID: TcxGridDBBandedColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvFinishingFormJobSchedule: TcxGridDBBandedColumn;
    gvFinishingFormMoldings_LaborRate: TcxGridDBBandedColumn;
    gvFinishingFormWoodTopsLarge_LaborRate: TcxGridDBBandedColumn;
    gvFinishingFormWoodTopsSmall_LaborRate: TcxGridDBBandedColumn;
    gvFinishingFormFinishShelves_LaborRate: TcxGridDBBandedColumn;
    gvFinishingFormDrawerFaces_LaborRate: TcxGridDBBandedColumn;
    gvFinishingFormDoors_LaborRate: TcxGridDBBandedColumn;
    gvFinishingFormGlazed_LaborRate: TcxGridDBBandedColumn;
    gvFinishingFormCabinets_LaborRate: TcxGridDBBandedColumn;
    gvFinishingFormHoursPerJob: TcxGridDBBandedColumn;
    gvFinishingFormComments: TcxGridDBBandedColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvFinishingFormCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvFinishingFormEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure UpdateDeptPercentComplete;
    procedure gvFinishingFormEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure GetTaskRanges;
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvFinishingFormDoors_CompletedPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishingFormDrawerFaces_CompletedPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishingFormFinishShelves_CompletedPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishingFormWoodTopsSmall_CompletedPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishingFormWoodTopsLarge_CompletedPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishingFormCabinets_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishingFormGlazed_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishingFormMoldings_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinishingFormFinish_Total_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFinishingFormCabinets_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormGlazed_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormDoors_CompletedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormDrawerFaces_CompletedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormFinishShelves_CompletedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormWoodTopsSmall_CompletedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormWoodTopsLarge_CompletedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormMoldings_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormGlazed_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormDoors_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormDrawerFaces_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormFinishShelves_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormWoodTopsSmall_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormWoodTopsLarge_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormMoldings_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure gvFinishingFormCabinets_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFinishingFormDoors_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    { Private declarations }
  public
    { Public declarations }
    sColumn, sTask, sDepartment, sStart, sEnd, sToday, sHours, sLate, sTomHours : String;
    bTomorrow : Boolean;
  end;

var
  frmFinishForm: TfrmFinishForm;

implementation
uses udmMfgQuantities, ufrmMfgQuantities, uGasBinder;

{$R *.dfm}

procedure TfrmFinishForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Toolbar1.SetFocus;
  UpdateDeptPercentComplete;
end;

procedure TfrmFinishForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;
  WindowState := wsMaximized;
end;


procedure TfrmFinishForm.FormShow(Sender: TObject);
var I : integer; fci: TcxFilterCriteriaItemList;
begin
  inherited;
  Toolbar1.SetFocus;

  for I := 11 to gvFinishingForm.ColumnCount - 1 do
    gvFinishingForm.Columns[I].Visible := False;
  for I := 1 to gvFinishingForm.Bands.Count - 1 do
    gvFinishingForm.Bands.Items[I].Visible := False;

    gvFinishingFormComments.Visible := True;

  if sColumn = 'Cabinets' then begin
   gvFinishingForm.Bands.Items[1].Visible := True;
   gvFinishingFormComments.Position.BandIndex := 1;
   gvFinishingFormCabinets_TotalQty.Visible := True;
   gvFinishingFormCabinets_Remaining.Visible := True;
   gvFinishingFormCabinets_Completed.Visible := True;
   gvFinishingFormCabinets_PercentComplete.Visible := True;
  end;

  if sColumn = 'Glazed' then begin
  gvFinishingForm.Bands.Items[2].Visible := True;
  gvFinishingFormComments.Position.BandIndex := 2;
   gvFinishingFormGlazed_TotalQty.Visible := True;
   gvFinishingFormGlazed_Remaining.Visible := True;
   gvFinishingFormGlazed_Completed.Visible := True;
   gvFinishingFormGlazed_PercentComplete.Visible := True;
  end;

  if sColumn = 'Doors' then begin
  gvFinishingForm.Bands.Items[3].Visible := True;
  gvFinishingFormComments.Position.BandIndex := 3;
   gvFinishingFormDoors_TotalQty.Visible := True;
   gvFinishingFormDoors_Remaining.Visible := True;
   gvFinishingFormDoors_Completed.Visible := True;
   gvFinishingFormDoors_PercentComplete.Visible := True;
  end;

  if sColumn = 'DrawerFaces' then begin
  gvFinishingForm.Bands.Items[4].Visible := True;
  gvFinishingFormComments.Position.BandIndex := 4;
   gvFinishingFormDrawerFaces_TotalQty.Visible := True;
   gvFinishingFormDrawerFaces_Remaining.Visible := True;
   gvFinishingFormDrawerFaces_Completed.Visible := True;
   gvFinishingFormDrawerFaces_PercentComplete.Visible := True;
  end;

  if sColumn = 'FinishShelves' then begin
  gvFinishingForm.Bands.Items[5].Visible := True;
  gvFinishingFormComments.Position.BandIndex := 5;
   gvFinishingFormFinishShelves_TotalQty.Visible := True;
   gvFinishingFormFinishShelves_Remaining.Visible := True;
   gvFinishingFormFinishShelves_Completed.Visible := True;
   gvFinishingFormFinishShelves_PercentComplete.Visible := True;
  end;

  if sColumn = 'SmallWood' then begin
  gvFinishingForm.Bands.Items[6].Visible := True;
  gvFinishingFormComments.Position.BandIndex := 6;
   gvFinishingFormWoodTopsSmall_TotalQty.Visible := True;
   gvFinishingFormWoodTopsSmall_Remaining.Visible := True;
   gvFinishingFormWoodTopsSmall_Completed.Visible := True;
   gvFinishingFormWoodTopsSmall_PercentComplete.Visible := True;
  end;

  if sColumn = 'LargeWood' then begin
  gvFinishingForm.Bands.Items[7].Visible := True;
  gvFinishingFormComments.Position.BandIndex := 7;
   gvFinishingFormWoodTopsLarge_TotalQty.Visible := True;
   gvFinishingFormWoodTopsLarge_Remaining.Visible := True;
   gvFinishingFormWoodTopsLarge_Completed.Visible := True;
   gvFinishingFormWoodTopsLarge_PercentComplete.Visible := True;
  end;

  if sColumn = 'Molding' then begin
  gvFinishingForm.Bands.Items[8].Visible := True;
  gvFinishingFormComments.Position.BandIndex := 8;
   gvFinishingFormMoldings_TotalQty.Visible := True;
   gvFinishingFormMoldings_Remaining.Visible := True;
   gvFinishingFormMoldings_Completed.Visible := True;
   gvFinishingFormMoldings_PercentComplete.Visible := True;
  end;

  with dmMfgQuantities.qryFinishForm do begin
     Close;
     sql.Clear;
     Sql.Add('SELECT * FROM MfgQuantities_FinishView WHERE Mfg_Start >= ''10/1/2011'' ORDER BY Mfg_Start, Orders ');
     Open;
  end;

  with gvFinishingForm.DataController.Filter do begin
          Clear;
          Root.BoolOperatorKind := fboOR;
          fci := Root.AddItemList(fboAND);
          fci.AddItem(gvFinishingFormHoursPerJob, foGreater, '0', 'Not Blank');
          fci.AddItem(gvFinishingFormJobSchedule,foGreaterEqual, '-18', 'Department Start Range');
          fci := Root.AddItemList(fboAND);
          fci.AddItem(gvFinishingFormFinish_Total_PercentComplete, foLess, '1', '100%');
          fci.AddItem(gvFinishingFormHoursPerJob, foGreater, '0', 'Not Blank');
          Active := True;
          end;
  sDepartment := 'Finish';
  SaveGridToRegistry(gvFinishingForm);
  PCTExpandAll1.Click;
end;

procedure TfrmFinishForm.gvFinishingFormCabinets_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sCompletedQtySum, sCompletedHrsSum, sCabinetsTotal, sCabinetsPercent  : String;
begin
  inherited;
  //Set variables
  sLaborRate  := gvFinishingForm.DataController.DataSet.FieldValues['Cabinets_LaborRate'];
  sOldValue   := frmMfgQuantities.VarNullToZero(gvFinishingForm.DataController.DataSet.FieldValues['Cabinets_PercentComplete']);
  sJobID      := gvFinishingForm.DataController.GetValue(gvFinishingForm.Controller.SelectedRecords[0].RecordIndex, gvFinishingFormJobID.Index);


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
  gvFinishingForm.DataController.DataSet.FieldValues['Cabinets_PercentComplete'] := DisplayValue;
  gvFinishingForm.DataController.DataSet.FieldValues['Cabinets_Completed'] := DisplayValue * gvFinishingForm.DataController.DataSet.FieldValues['Cabinets_TotalQty'];
  gvFinishingForm.DataController.DataSet.Post;

  sCompleteQty   := gvFinishingForm.DataController.DataSet.FieldValues['Cabinets_Completed'];
  //update the MfgDeptTask Finish_Hours_Complete field
  sSql := ' UPDATE MfgDeptTasks SET Finish_Cabinets_Hours_Complete = '''+FloatToStr(StrToFloat(sCompleteQty) * StrToFloat(sLaborRate))+''' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;

  //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishingForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']       := sOldValue * (gvFinishingForm.DataController.DataSet.FieldValues['Cabinets_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishingForm.DataController.DataSet.FieldValues['Cabinets_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['StaticLaborRate']  := gvFinishingForm.DataController.DataSet.FieldValues['Cabinets_LaborRate'];
     Post;
     end;


   //UPDATE MFGDEPTTASKS TOTALS
   with dmMfgQuantities.qrySearch do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT SUM(Cabinets_Completed) AS SumCabinetsComp, SUM(Cabinets_Hours_Complete) AS SumCabinetsHours, SUM(Cabinets_TotalQty) AS SumCabinetsTotal FROM Mfg_Finishing_Quantities WHERE JobID LIKE ''' + sJobID + ''' ');
      Open;
      sCompletedQtySum   := FieldValues['SumCabinetsComp'];
      sCompletedHrsSum   := FieldValues['SumCabinetsHours'];
      sCabinetsTotal     := FieldValues['SumCabinetsTotal'];
      if sCabinetsTotal <> '0' then begin
          sCabinetsPercent    := FloatToStr(StrToFloat(sCompletedQtySum) / StrToFloat(sCabinetsTotal));
          sSql := ' UPDATE MfgDeptTasks SET Finish_Cabinets_Completed = '''+sCompletedQtySum+''', Finish_Cabinets_Hours_Complete = '''+sCompletedHrsSum+''', Finish_Cabinets_PercentComplete = '''+sCabinetsPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end
      else begin
          sCabinetsPercent    := '0';
          sSql := ' UPDATE MfgDeptTasks SET Finish_Cabinets_Completed = '''+sCompletedQtySum+''', Finish_Cabinets_Hours_Complete = '''+sCompletedHrsSum+''', Finish_Cabinets_PercentComplete = '''+sCabinetsPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end;
    end;

end;

procedure TfrmFinishForm.gvFinishingFormCabinets_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //NEED DATA ENTRY
  if (ARecord.Values[gvFinishingFormCabinets_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishForm.gvFinishingFormCabinets_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Lf';
end;

procedure TfrmFinishForm.gvFinishingFormCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmFinishForm.gvFinishingFormDoors_CompletedPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sTotal, sLaborRate, sSql, sJobID, sCompletedQtySum, sCompletedHrsSum, sDoorsTotal, sDoorsPercent : String;
begin
  inherited;
  sLaborRate   := gvFinishingForm.DataController.DataSet.FieldValues['Doors_LaborRate'];
  sJobID       := gvFinishingForm.DataController.GetValue(gvFinishingForm.Controller.SelectedRecords[0].RecordIndex, gvFinishingFormJobID.Index);
  sCompleteQty := DisplayValue;
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishingForm.DataController.DataSet.FieldValues['Doors_Completed']);
  //prevent NULL ENTRY
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  sTotal := VarToStr(gvFinishingForm.DataController.DataSet.FieldValues['Doors_TotalQty']);
  //prevent COMPLETED > TOTAL
  if StrToFloat(DisplayValue) > StrToFloat(sTotal) then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //CALCULATE CUTTING COMPLETE
  gvFinishingForm.DataController.DataSet.FieldValues['Doors_Completed'] := DisplayValue;
  gvFinishingForm.DataController.DataSet.FieldValues['Doors_PercentComplete'] := DisplayValue / gvFinishingForm.DataController.DataSet.FieldValues['Doors_TotalQty'];
  gvFinishingForm.DataController.DataSet.Post;
  //update the MfgDeptTask Finish_Hours_Complete field
  sSql := ' UPDATE MfgDeptTasks SET Finish_Doors_Hours_Complete = ' + FloatToStr(StrToFloat(sCompleteQty) * StrToFloat(sLaborRate)) + ' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishingForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']       := sOldValue;
     FieldValues['NewValue']       := sNewValue;
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['StaticLaborRate']  := gvFinishingForm.DataController.DataSet.FieldValues['Doors_LaborRate'];
     Post;
     end;

   //UPDATE MFGDEPTTASKS TOTALS
   with dmMfgQuantities.qrySearch do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT SUM(Doors_Completed) AS SumDoorsComp, SUM(Doors_Hours_Complete) AS SumDoorsHours, SUM(Doors_TotalQty) AS SumDoorsTotal FROM Mfg_Finishing_Quantities WHERE JobID LIKE ''' + sJobID + ''' ');
      Open;
      sCompletedQtySum   := FieldValues['SumDoorsComp'];
      sCompletedHrsSum   := FieldValues['SumDoorsHours'];
      sDoorsTotal     := FieldValues['SumDoorsTotal'];
      if sDoorsTotal <> '0' then begin
          sDoorsPercent    := FloatToStr(StrToFloat(sCompletedQtySum) / StrToFloat(sDoorsTotal));
          sSql := ' UPDATE MfgDeptTasks SET Finish_Doors_Completed = '''+sCompletedQtySum+''', Finish_Doors_Hours_Complete = '''+sCompletedHrsSum+''', Finish_Doors_PercentComplete = '''+sDoorsPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end
      else begin
          sDoorsPercent    := '0';
          sSql := ' UPDATE MfgDeptTasks SET Finish_Doors_Completed = '''+sCompletedQtySum+''', Finish_Doors_Hours_Complete = '''+sCompletedHrsSum+''', Finish_Doors_PercentComplete = '''+sDoorsPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end;
    end;
end;

procedure TfrmFinishForm.gvFinishingFormDoors_CompletedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //NEED DATA ENTRY
  if (ARecord.Values[gvFinishingFormDoors_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishForm.gvFinishingFormDoors_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Pcs';
end;

procedure TfrmFinishForm.gvFinishingFormDoors_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);
                          
  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sFinishDoorsStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sFinishDoorsEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sFinishDoorsLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sFinishDoorsStart;
    sEnd       := frmMfgQuantities.sFinishDoorsEnd;
    sLate      := frmMfgQuantities.sFinishDoorsLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishingFormDoors_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishingFormDoors_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishForm.gvFinishingFormDrawerFaces_CompletedPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sTotal, sLaborRate, sSql, sJobID, sCompletedQtySum, sCompletedHrsSum, sDrawerFacesTotal, sDrawerFacesPercent : String;
begin
  inherited;
  sLaborRate   := gvFinishingForm.DataController.DataSet.FieldValues['DrawerFaces_LaborRate'];
  sJobID       := gvFinishingForm.DataController.GetValue(gvFinishingForm.Controller.SelectedRecords[0].RecordIndex, gvFinishingFormJobID.Index);
  sCompleteQty := DisplayValue;
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishingForm.DataController.DataSet.FieldValues['DrawerFaces_Completed']);
  //prevent NULL ENTRY
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  sTotal := VarToStr(gvFinishingForm.DataController.DataSet.FieldValues['DrawerFaces_TotalQty']);
  //prevent COMPLETED > TOTAL
  if StrToFloat(DisplayValue) > StrToFloat(sTotal) then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //CALCULATE CUTTING COMPLETE
  gvFinishingForm.DataController.DataSet.FieldValues['DrawerFaces_Completed'] := DisplayValue;
  gvFinishingForm.DataController.DataSet.FieldValues['DrawerFaces_PercentComplete'] := DisplayValue / gvFinishingForm.DataController.DataSet.FieldValues['DrawerFaces_TotalQty'];
  gvFinishingForm.DataController.DataSet.Post;
//update the MfgDeptTask Finish_Hours_Complete field
  sSql := ' UPDATE MfgDeptTasks SET Finish_DrawerFaces_Hours_Complete = ' + FloatToStr(StrToFloat(sCompleteQty) * StrToFloat(sLaborRate)) + ' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishingForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']       := sOldValue;
     FieldValues['NewValue']       := sNewValue;
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['StaticLaborRate']  := gvFinishingForm.DataController.DataSet.FieldValues['DrawerFaces_LaborRate'];
     Post;
     end;

   //UPDATE MFGDEPTTASKS TOTALS
   with dmMfgQuantities.qrySearch do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT SUM(DrawerFaces_Completed) AS SumDrawerFacesComp, SUM(DrawerFaces_Hours_Complete) AS SumDrawerFacesHours, SUM(DrawerFaces_TotalQty) AS SumDrawerFacesTotal FROM Mfg_Finishing_Quantities WHERE JobID LIKE ''' + sJobID + ''' ');
      Open;
      sCompletedQtySum   := FieldValues['SumDrawerFacesComp'];
      sCompletedHrsSum   := FieldValues['SumDrawerFacesHours'];
      sDrawerFacesTotal     := FieldValues['SumDrawerFacesTotal'];
      if sDrawerFacesTotal <> '0' then begin
          sDrawerFacesPercent    := FloatToStr(StrToFloat(sCompletedQtySum) / StrToFloat(sDrawerFacesTotal));
          sSql := ' UPDATE MfgDeptTasks SET Finish_DrawerFaces_Completed = '''+sCompletedQtySum+''', Finish_DrawerFaces_Hours_Complete = '''+sCompletedHrsSum+''', Finish_DrawerFaces_PercentComplete = '''+sDrawerFacesPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end
      else begin
          sDrawerFacesPercent    := '0';
          sSql := ' UPDATE MfgDeptTasks SET Finish_DrawerFaces_Completed = '''+sCompletedQtySum+''', Finish_DrawerFaces_Hours_Complete = '''+sCompletedHrsSum+''', Finish_DrawerFaces_PercentComplete = '''+sDrawerFacesPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end;
    end;
end;

procedure TfrmFinishForm.gvFinishingFormDrawerFaces_CompletedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //NEED DATA ENTRY
  if (ARecord.Values[gvFinishingFormDrawerFaces_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishForm.gvFinishingFormDrawerFaces_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);
                            
  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sFinishFacesStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sFinishFacesEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sFinishFacesLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sFinishFacesStart;
    sEnd       := frmMfgQuantities.sFinishFacesEnd;
    sLate      := frmMfgQuantities.sFinishFacesLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishingFormDrawerFaces_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishingFormDrawerFaces_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishForm.gvFinishingFormEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var I : Integer;
begin
  inherited;
  //Find the index of selected record
   I := gvFinishingForm.Controller.SelectedRecords[0].RecordIndex;
//  I := gvFaceFrameForm.Controller.FocusedRecordIndex;
  AAllow := False;
  //Allow editing on allowed fields ONLY when the total qty for that dept is not blank
  if (AItem = gvFinishingFormCabinets_PercentComplete) and (gvFinishingForm.DataController.GetValue(I, gvFinishingFormCabinets_TotalQty.Index) <> NULL) and
     (gvFinishingForm.DataController.GetValue(I, gvFinishingFormCabinets_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishingFormGlazed_PercentComplete) and (gvFinishingForm.DataController.GetValue(I, gvFinishingFormGlazed_TotalQty.Index) <> NULL) and
     (gvFinishingForm.DataController.GetValue(I, gvFinishingFormGlazed_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishingFormDoors_Completed) and (gvFinishingForm.DataController.GetValue(I, gvFinishingFormDoors_TotalQty.Index) <> NULL) and
     (gvFinishingForm.DataController.GetValue(I, gvFinishingFormDoors_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishingFormDrawerFaces_Completed) and (gvFinishingForm.DataController.GetValue(I, gvFinishingFormDrawerFaces_TotalQty.Index) <> NULL) and
     (gvFinishingForm.DataController.GetValue(I, gvFinishingFormDrawerFaces_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishingFormFinishShelves_Completed) and (gvFinishingForm.DataController.GetValue(I, gvFinishingFormFinishShelves_TotalQty.Index) <> NULL) and
     (gvFinishingForm.DataController.GetValue(I, gvFinishingFormFinishShelves_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishingFormWoodTopsSmall_Completed) and (gvFinishingForm.DataController.GetValue(I, gvFinishingFormWoodTopsSmall_TotalQty.Index) <> NULL) and
     (gvFinishingForm.DataController.GetValue(I, gvFinishingFormWoodTopsSmall_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishingFormWoodTopsLarge_Completed) and (gvFinishingForm.DataController.GetValue(I, gvFinishingFormWoodTopsLarge_TotalQty.Index) <> NULL) and
     (gvFinishingForm.DataController.GetValue(I, gvFinishingFormWoodTopsLarge_TotalQty.Index) <> 0) then AAllow := True;
  if (AItem = gvFinishingFormMoldings_PercentComplete) and (gvFinishingForm.DataController.GetValue(I, gvFinishingFormMoldings_TotalQty.Index) <> NULL) and
     (gvFinishingForm.DataController.GetValue(I, gvFinishingFormMoldings_TotalQty.Index) <> 0) then AAllow := True;

  if AItem = gvFinishingFormComments then AAllow := True;

end;

procedure TfrmFinishForm.gvFinishingFormEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_DOWN) then begin
          key := VK_Return;
          gvFinishingForm.DataController.GoToNext;
     end;
     if (Key = VK_UP) then begin
          key := VK_Return;
          gvFinishingForm.DataController.GoToPrev;
     end;
end;

procedure TfrmFinishForm.gvFinishingFormFinishShelves_CompletedPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sTotal, sLaborRate, sSql, sJobID, sCompletedQtySum, sCompletedHrsSum, sFinishShelvesTotal, sFinishShelvesPercent : String;
begin
  inherited;
  sLaborRate   := gvFinishingForm.DataController.DataSet.FieldValues['FinishShelves_LaborRate'];
  sJobID       := gvFinishingForm.DataController.GetValue(gvFinishingForm.Controller.SelectedRecords[0].RecordIndex, gvFinishingFormJobID.Index);
  sCompleteQty := DisplayValue;
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishingForm.DataController.DataSet.FieldValues['FinishShelves_Completed']);
  //prevent NULL ENTRY
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  sTotal := VarToStr(gvFinishingForm.DataController.DataSet.FieldValues['FinishShelves_TotalQty']);
  //prevent COMPLETED > TOTAL
  if StrToFloat(DisplayValue) > StrToFloat(sTotal) then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //CALCULATE CUTTING COMPLETE
  gvFinishingForm.DataController.DataSet.FieldValues['FinishShelves_Completed'] := DisplayValue;
  gvFinishingForm.DataController.DataSet.FieldValues['FinishShelves_PercentComplete'] := DisplayValue / gvFinishingForm.DataController.DataSet.FieldValues['FinishShelves_TotalQty'];
  gvFinishingForm.DataController.DataSet.Post;
//update the MfgDeptTask Finish_Hours_Complete field
  sSql := ' UPDATE MfgDeptTasks SET Finish_FinishShelves_Hours_Complete = ' + FloatToStr(StrToFloat(sCompleteQty) * StrToFloat(sLaborRate)) + ' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishingForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']       := sOldValue;
     FieldValues['NewValue']       := sNewValue;
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['StaticLaborRate']  := gvFinishingForm.DataController.DataSet.FieldValues['FinishShelves_LaborRate'];
     Post;
     end;

   //UPDATE MFGDEPTTASKS TOTALS
   with dmMfgQuantities.qrySearch do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT SUM(FinishShelves_Completed) AS SumFinishShelvesComp, SUM(FinishShelves_Hours_Complete) AS SumFinishShelvesHours, SUM(FinishShelves_TotalQty) AS SumFinishShelvesTotal FROM Mfg_Finishing_Quantities WHERE JobID LIKE ''' + sJobID + ''' ');
      Open;
      sCompletedQtySum   := FieldValues['SumFinishShelvesComp'];
      sCompletedHrsSum   := FieldValues['SumFinishShelvesHours'];
      sFinishShelvesTotal     := FieldValues['SumFinishShelvesTotal'];
      if sFinishShelvesTotal <> '0' then begin
          sFinishShelvesPercent    := FloatToStr(StrToFloat(sCompletedQtySum) / StrToFloat(sFinishShelvesTotal));
          sSql := ' UPDATE MfgDeptTasks SET Finish_FinishShelves_Completed = '''+sCompletedQtySum+''', Finish_FinishShelves_Hours_Complete = '''+sCompletedHrsSum+''', Finish_FinishShelves_PercentComplete = '''+sFinishShelvesPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end
      else begin
          sFinishShelvesPercent    := '0';
          sSql := ' UPDATE MfgDeptTasks SET Finish_FinishShelves_Completed = '''+sCompletedQtySum+''', Finish_FinishShelves_Hours_Complete = '''+sCompletedHrsSum+''', Finish_FinishShelves_PercentComplete = '''+sFinishShelvesPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end;
    end;
end;

procedure TfrmFinishForm.gvFinishingFormFinishShelves_CompletedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //NEED DATA ENTRY
  if (ARecord.Values[gvFinishingFormFinishShelves_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishForm.gvFinishingFormFinishShelves_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);
                              
  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sFinishShelvesStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sFinishShelvesEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sFinishShelvesLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sFinishShelvesStart;
    sEnd       := frmMfgQuantities.sFinishShelvesEnd;
    sLate      := frmMfgQuantities.sFinishShelvesLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishingFormFinishShelves_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishingFormFinishShelves_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishForm.gvFinishingFormFinish_Total_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmFinishForm.gvFinishingFormGlazed_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sCompletedQtySum, sCompletedHrsSum, sGlazedTotal, sGlazedPercent : String;
begin
  inherited;
  //Set variables
  sLaborRate  := gvFinishingForm.DataController.DataSet.FieldValues['Glazed_LaborRate'];
  sJobID      := gvFinishingForm.DataController.GetValue(gvFinishingForm.Controller.SelectedRecords[0].RecordIndex, gvFinishingFormJobID.Index);
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishingForm.DataController.DataSet.FieldValues['Glazed_PercentComplete']);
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
  gvFinishingForm.DataController.DataSet.FieldValues['Glazed_PercentComplete'] := DisplayValue;
  gvFinishingForm.DataController.DataSet.FieldValues['Glazed_Completed'] := DisplayValue * gvFinishingForm.DataController.DataSet.FieldValues['Glazed_TotalQty'];
  gvFinishingForm.DataController.DataSet.Post;
  sCompleteQty   := gvFinishingForm.DataController.DataSet.FieldValues['Glazed_Completed'];
  //update the MfgDeptTask Finish_Hours_Complete field
  sSql := ' UPDATE MfgDeptTasks SET Finish_Glazed_Hours_Complete = ' + (FloatToStr(StrToFloat(sCompleteQty) * StrToFloat(sLaborRate))) + ' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishingForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']       := sOldValue * (gvFinishingForm.DataController.DataSet.FieldValues['Glazed_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishingForm.DataController.DataSet.FieldValues['Glazed_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['StaticLaborRate']  := gvFinishingForm.DataController.DataSet.FieldValues['Glazed_LaborRate'];
     Post;
     end;


   //UPDATE MFGDEPTTASKS TOTALS
   with dmMfgQuantities.qrySearch do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT SUM(Glazed_Completed) AS SumGlazedComp, SUM(Glazed_Hours_Complete) AS SumGlazedHours, SUM(Glazed_TotalQty) AS SumGlazedTotal FROM Mfg_Finishing_Quantities WHERE JobID LIKE ''' + sJobID + ''' ');
      Open;
      sCompletedQtySum   := FieldValues['SumGlazedComp'];
      sCompletedHrsSum   := FieldValues['SumGlazedHours'];
      sGlazedTotal     := FieldValues['SumGlazedTotal'];
      if sGlazedTotal <> '0' then begin
          sGlazedPercent    := FloatToStr(StrToFloat(sCompletedQtySum) / StrToFloat(sGlazedTotal));
          sSql := ' UPDATE MfgDeptTasks SET Finish_Glazed_Completed = '''+sCompletedQtySum+''', Finish_Glazed_Hours_Complete = '''+sCompletedHrsSum+''', Finish_Glazed_PercentComplete = '''+sGlazedPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end
      else begin
          sGlazedPercent    := '0';
          sSql := ' UPDATE MfgDeptTasks SET Finish_Glazed_Completed = '''+sCompletedQtySum+''', Finish_Glazed_Hours_Complete = '''+sCompletedHrsSum+''', Finish_Glazed_PercentComplete = '''+sGlazedPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end;
    end;
end;

procedure TfrmFinishForm.gvFinishingFormGlazed_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //NEED DATA ENTRY
  if (ARecord.Values[gvFinishingFormGlazed_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishForm.gvFinishingFormGlazed_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
    sToday       := DateToStr(Now);
                        
  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetsLFStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetsLFEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sCabinetsLFLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sCabinetsLFStart;
    sEnd       := frmMfgQuantities.sCabinetsLFEnd;
    sLate      := frmMfgQuantities.sCabinetsLFLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishingFormGlazed_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishingFormGlazed_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishForm.gvFinishingFormMoldings_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sLaborRate, sSql, sJobID, sCompletedQtySum, sCompletedHrsSum, sMoldingsTotal, sMoldingsPercent : String;
begin
  inherited;
  sLaborRate  := gvFinishingForm.DataController.DataSet.FieldValues['Moldings_LaborRate'];
  sJobID      := gvFinishingForm.DataController.GetValue(gvFinishingForm.Controller.SelectedRecords[0].RecordIndex, gvFinishingFormJobID.Index);
  sOldValue := frmMfgQuantities.VarNullToZero(gvFinishingForm.DataController.DataSet.FieldValues['Moldings_PercentComplete']);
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
  gvFinishingForm.DataController.DataSet.FieldValues['Moldings_PercentComplete'] := DisplayValue;
  gvFinishingForm.DataController.DataSet.FieldValues['Moldings_Completed'] := DisplayValue * gvFinishingForm.DataController.DataSet.FieldValues['Moldings_TotalQty'];
  gvFinishingForm.DataController.DataSet.Post;

  sCompleteQty := gvFinishingForm.DataController.DataSet.FieldValues['Moldings_Completed'];
//update the MfgDeptTask Finish_Hours_Complete field
  sSql := ' UPDATE MfgDeptTasks SET Finish_Moldings_Hours_Complete = ' + FloatToStr(StrToFloat(sCompleteQty) * StrToFloat(sLaborRate)) + ' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;

  //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishingForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']       := sOldValue * (gvFinishingForm.DataController.DataSet.FieldValues['Moldings_TotalQty']);
     FieldValues['NewValue']       := DisplayValue * gvFinishingForm.DataController.DataSet.FieldValues['Moldings_TotalQty'];
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['StaticLaborRate']  := gvFinishingForm.DataController.DataSet.FieldValues['Moldings_LaborRate'];
     Post;
     end;

   //UPDATE MFGDEPTTASKS TOTALS
   with dmMfgQuantities.qrySearch do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT SUM(Moldings_Completed) AS SumMoldingsComp, SUM(Moldings_Hours_Complete) AS SumMoldingsHours, SUM(Moldings_TotalQty) AS SumMoldingsTotal FROM Mfg_Finishing_Quantities WHERE JobID LIKE ''' + sJobID + ''' ');
      Open;
      sCompletedQtySum   := FieldValues['SumMoldingsComp'];
      sCompletedHrsSum   := FieldValues['SumMoldingsHours'];
      sMoldingsTotal     := FieldValues['SumMoldingsTotal'];
      if sMoldingsTotal <> '0' then begin
          sMoldingsPercent    := FloatToStr(StrToFloat(sCompletedQtySum) / StrToFloat(sMoldingsTotal));
          sSql := ' UPDATE MfgDeptTasks SET Finish_Moldings_Completed = '''+sCompletedQtySum+''', Finish_Moldings_Hours_Complete = '''+sCompletedHrsSum+''', Finish_Moldings_PercentComplete = '''+sMoldingsPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end
      else begin
          sMoldingsPercent    := '0';
          sSql := ' UPDATE MfgDeptTasks SET Finish_Moldings_Completed = '''+sCompletedQtySum+''', Finish_Moldings_Hours_Complete = '''+sCompletedHrsSum+''', Finish_Moldings_PercentComplete = '''+sMoldingsPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end;
    end;
end;

procedure TfrmFinishForm.gvFinishingFormMoldings_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //NEED DATA ENTRY
  if (ARecord.Values[gvFinishingFormMoldings_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishForm.gvFinishingFormMoldings_TotalQtyStylesGetContentStyle(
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
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishingFormMoldings_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishingFormMoldings_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishForm.gvFinishingFormWoodTopsLarge_CompletedPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sTotal, sLaborRate, sSql, sJobID, sCompletedQtySum, sCompletedHrsSum, sWoodTopsLargeTotal, sWoodTopsLargePercent : String;
begin
  inherited;
  sLaborRate   := gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsLarge_LaborRate'];
  sJobID       := gvFinishingForm.DataController.GetValue(gvFinishingForm.Controller.SelectedRecords[0].RecordIndex, gvFinishingFormJobID.Index);
  sCompleteQty := DisplayValue;
  sOldValue := frmMfgQuantities.VarNullToZero(gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsLarge_Completed']);
  //prevent NULL ENTRY
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  sTotal := VarToStr(gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsLarge_TotalQty']);
  //prevent COMPLETED > TOTAL
  if StrToFloat(DisplayValue) > StrToFloat(sTotal) then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //CALCULATE CUTTING COMPLETE
  gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsLarge_Completed'] := DisplayValue;
  gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsLarge_PercentComplete'] := DisplayValue / gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsLarge_TotalQty'];
  gvFinishingForm.DataController.DataSet.Post;
//update the MfgDeptTask Finish_Hours_Complete field
  sSql := ' UPDATE MfgDeptTasks SET Finish_WoodTopsLarge_Hours_Complete = ' + FloatToStr(StrToFloat(sCompleteQty) * StrToFloat(sLaborRate)) + ' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishingForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']       := sOldValue;
     FieldValues['NewValue']       := sNewValue;
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['StaticLaborRate']  := gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsLarge_LaborRate'];
     Post;
     end;

   //UPDATE MFGDEPTTASKS TOTALS
   with dmMfgQuantities.qrySearch do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT SUM(WoodTopsLarge_Completed) AS SumWoodTopsLargeComp, SUM(WoodTopsLarge_Hours_Complete) AS SumWoodTopsLargeHours, SUM(WoodTopsLarge_TotalQty) AS SumWoodTopsLargeTotal FROM Mfg_Finishing_Quantities WHERE JobID LIKE ''' + sJobID + ''' ');
      Open;
      sCompletedQtySum   := FieldValues['SumWoodTopsLargeComp'];
      sCompletedHrsSum   := FieldValues['SumWoodTopsLargeHours'];
      sWoodTopsLargeTotal     := FieldValues['SumWoodTopsLargeTotal'];
      if sWoodTopsLargeTotal <> '0' then begin
          sWoodTopsLargePercent    := FloatToStr(StrToFloat(sCompletedQtySum) / StrToFloat(sWoodTopsLargeTotal));
          sSql := ' UPDATE MfgDeptTasks SET Finish_WoodTopsLarge_Completed = '''+sCompletedQtySum+''', Finish_WoodTopsLarge_Hours_Complete = '''+sCompletedHrsSum+''', Finish_WoodTopsLarge_PercentComplete = '''+sWoodTopsLargePercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end
      else begin
          sWoodTopsLargePercent    := '0';
          sSql := ' UPDATE MfgDeptTasks SET Finish_WoodTopsLarge_Completed = '''+sCompletedQtySum+''', Finish_WoodTopsLarge_Hours_Complete = '''+sCompletedHrsSum+''', Finish_WoodTopsLarge_PercentComplete = '''+sWoodTopsLargePercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end;
    end;
end;

procedure TfrmFinishForm.gvFinishingFormWoodTopsLarge_CompletedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //NEED DATA ENTRY
  if (ARecord.Values[gvFinishingFormWoodTopsLarge_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishForm.gvFinishingFormWoodTopsLarge_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);
                                 
  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sLargeTopsStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sLargeTopsEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sLargeTopsLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sLargeTopsStart;
    sEnd       := frmMfgQuantities.sLargeTopsEnd;
    sLate      := frmMfgQuantities.sLargeTopsLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishingFormWoodTopsLarge_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishingFormWoodTopsLarge_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishForm.gvFinishingFormWoodTopsSmall_CompletedPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue, sNewValue, sCompleteQty, sTotal, sLaborRate, sSql, sJobID, sCompletedQtySum, sCompletedHrsSum, sWoodTopsSmallTotal, sWoodTopsSmallPercent : String;
begin
  inherited;
  sLaborRate   := gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsSmall_LaborRate'];
  sJobID       := gvFinishingForm.DataController.GetValue(gvFinishingForm.Controller.SelectedRecords[0].RecordIndex, gvFinishingFormJobID.Index);
  sCompleteQty := DisplayValue;
  sOldValue    := frmMfgQuantities.VarNullToZero(gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsSmall_Completed']);
  //prevent NULL ENTRY
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  sTotal := VarToStr(gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsSmall_TotalQty']);
  //prevent COMPLETED > TOTAL
  if StrToFloat(DisplayValue) > StrToFloat(sTotal) then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //CALCULATE CUTTING COMPLETE
  gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsSmall_Completed'] := DisplayValue;
  gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsSmall_PercentComplete'] := DisplayValue / gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsSmall_TotalQty'];
  gvFinishingForm.DataController.DataSet.Post;
//update the MfgDeptTask Finish_Hours_Complete field
  sSql := ' UPDATE MfgDeptTasks SET Finish_WoodTopsSmall_Hours_Complete = ' + FloatToStr(StrToFloat(sCompleteQty) * StrToFloat(sLaborRate)) + ' WHERE JobID = '''+sJobID+''' ';
     dmMfgQuantities.ADOCommand1.CommandText := sSql;
     dmMfgQuantities.ADOCommand1.Execute;

       //Post changes to ChangeLog
  sNewValue    := DisplayValue;
  sJobID       := gvFinishingForm.DataController.DataSet.FieldValues['JobID'];
  with dmMfgQuantities.qryChangeLog do begin
     Open;
     Insert;
     FieldValues['JobID']          := sJobID;
     FieldValues['Department']     := sDepartment;
     FieldValues['Task']           := sColumn;
     FieldValues['OldValue']       := sOldValue;
     FieldValues['NewValue']       := sNewValue;
     FieldValues['LoggedInBy']     := gasBinder.UserID;
     FieldValues['LoggedInDate']   := Now;
     FieldValues['TaskCompleteDate'] := Now;
     FieldValues['StaticLaborRate']  := gvFinishingForm.DataController.DataSet.FieldValues['WoodTopsSmall_LaborRate'];
     Post;
     end;

   //UPDATE MFGDEPTTASKS TOTALS
   with dmMfgQuantities.qrySearch do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT SUM(WoodTopsSmall_Completed) AS SumWoodTopsSmallComp, SUM(WoodTopsSmall_Hours_Complete) AS SumWoodTopsSmallHours, SUM(WoodTopsSmall_TotalQty) AS SumWoodTopsSmallTotal FROM Mfg_Finishing_Quantities WHERE JobID LIKE ''' + sJobID + ''' ');
      Open;
      sCompletedQtySum   := FieldValues['SumWoodTopsSmallComp'];
      sCompletedHrsSum   := FieldValues['SumWoodTopsSmallHours'];
      sWoodTopsSmallTotal     := FieldValues['SumWoodTopsSmallTotal'];
      if sWoodTopsSmallTotal <> '0' then begin
          sWoodTopsSmallPercent    := FloatToStr(StrToFloat(sCompletedQtySum) / StrToFloat(sWoodTopsSmallTotal));
          sSql := ' UPDATE MfgDeptTasks SET Finish_WoodTopsSmall_Completed = '''+sCompletedQtySum+''', Finish_WoodTopsSmall_Hours_Complete = '''+sCompletedHrsSum+''', Finish_WoodTopsSmall_PercentComplete = '''+sWoodTopsSmallPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end
      else begin
          sWoodTopsSmallPercent    := '0';
          sSql := ' UPDATE MfgDeptTasks SET Finish_WoodTopsSmall_Completed = '''+sCompletedQtySum+''', Finish_WoodTopsSmall_Hours_Complete = '''+sCompletedHrsSum+''', Finish_WoodTopsSmall_PercentComplete = '''+sWoodTopsSmallPercent+''' WHERE JobID = '''+sJobID+''' ';
          dmMfgQuantities.ADOCommand1.CommandText := sSql;
          dmMfgQuantities.ADOCommand1.Execute;
      end;
    end;
end;

procedure TfrmFinishForm.gvFinishingFormWoodTopsSmall_CompletedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  //NEED DATA ENTRY
  if (ARecord.Values[gvFinishingFormWoodTopsSmall_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle7;
end;

procedure TfrmFinishForm.gvFinishingFormWoodTopsSmall_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
begin
  inherited;
  sToday       := DateToStr(Now);
                                
  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sSmallTopsStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sSmallTopsEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sSmallTopsLate)) + (StrToFloat(sTomHours)));
  end
  else begin
    sStart     := frmMfgQuantities.sSmallTopsStart;
    sEnd       := frmMfgQuantities.sSmallTopsEnd;
    sLate      := frmMfgQuantities.sSmallTopsLate;
  end;

  //CURRENT
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishingFormJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishingFormWoodTopsSmall_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishingFormJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishingFormWoodTopsSmall_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmFinishForm.UpdateDeptPercentComplete;
var sSql : String;
begin
    sSql := ' UPDATE MfgDeptTasks SET Finish_Total_PercentComplete = ROUND((((Finish_Total_Hours) - (Finish_Total_HoursRemaining))/(Finish_Total_Hours)),2) WHERE Finish_Total_Hours > 0 ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;
end;

procedure TfrmFinishForm.GetTaskRanges;
begin
  //with dmMfgQuantities.qryTaskRanges do begin
//     Close;
//     sql.Clear;
//     sql.Add('SELECT * FROM MfgTaskRanges WHERE Department like '''+sDepartment+''' AND Task like '''+sTask+''' ');
//     Open;
//     sStart  := FieldValues['StartRange'];
//     sEnd    := FieldValues['EndRange'];
//  end;
end;

procedure TfrmFinishForm.Format2DigitYear(Sender: TcxCustomGridTableItem;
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
