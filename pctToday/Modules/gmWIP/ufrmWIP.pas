unit ufrmWIP;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, dxPScxCommon, DateUtils, System.Types, System.UITypes,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxVariants, cxContainer, cxMaskEdit,
  cxDropDownEdit, StdCtrls, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, dxCore, cxDateUtils, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu,
  Vcl.AppEvnts, dxUIAClasses;

type
  TfrmWIP = class(TPCTSecureForm)
    cxGrid1: TcxGrid;
    gvWIP: TcxGridDBTableView;
    gvWIPJobNum: TcxGridDBColumn;
    gvWIPPart: TcxGridDBColumn;
    gvWIPFinalized_Sales: TcxGridDBColumn;
    gvWIPWIPPercent: TcxGridDBColumn;
    gvWIPWIPAmount: TcxGridDBColumn;
    Level1: TcxGridLevel;
    gvWIPShipped: TcxGridDBColumn;
    gvWIPSales_Class: TcxGridDBColumn;
    gvWIPContractor: TcxGridDBColumn;
    gvWIPJob_Name: TcxGridDBColumn;
    gvWIPJob_Location: TcxGridDBColumn;
    gvWIPFinalized_Sales_Amount: TcxGridDBColumn;
    gvWIPctJobID: TcxGridDBColumn;
    gvWIPorders: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvWIPLF_Size_Final: TcxGridDBColumn;
    gvWIPWIP_LF: TcxGridDBColumn;
    gvWIPMfg_Start: TcxGridDBColumn;
    SaveDialog2: TSaveDialog;
    gvWIPClosed_by_Mfg: TcxGridDBColumn;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    gvWIPCommitted_Delivery_Date: TcxGridDBColumn;
    gvWIPWIP_Mfg_Total_WIP2: TcxGridDBColumn;
    gvWIPOverallWIP: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    ManufacturingRevenueReport1: TMenuItem;
    gvWIPNewWIPCalc: TcxGridDBColumn;
    gvWIPCalcColor: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnLoadAll: TToolButton;
    ToolButton5: TToolButton;
    btnCheckResult: TToolButton;
    ToolButton7: TToolButton;
    btnExport: TToolButton;
    ToolButton8: TToolButton;
    gbDate: TGroupBox;
    Label1: TLabel;
    dbWIPDate: TcxDateEdit;
    btnPM: TButton;
    btnAM: TButton;
    gvWIPSalesInitial: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure gvWIPWIPPercentGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure FormCreate(Sender: TObject);
    procedure gvWIPDblClick(Sender: TObject);
    procedure gvWIPCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnLoadAllClick(Sender: TObject);
    procedure btnCheckResultClick(Sender: TObject);
    procedure gvWIPFinalized_SalesGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure btnExportClick(Sender: TObject);
    procedure gvWIPMaster_Total_WIPGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvWIPMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure gvWIPMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure gvWIPDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure StartGridLoadTime;
    procedure EndGridLoadTime;
    procedure ManufacturingRevenueReport1Click(Sender: TObject);
    procedure gvWIPNewWIPCalcStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnPMClick(Sender: TObject);
    procedure btnAMClick(Sender: TObject);
  private
    { Private declarations }
    FAMPM: String;
  public
    HitColumn: Integer;
    StartTime: TDateTime;
    TotalTime: Integer;
  end;

var
  frmWIP: TfrmWIP;

implementation

uses
  udmWIP, ufrmWIPDataEntry, ufrmWIPReport, uGasBinder, ufrmAbout, uVersioning,
  uGridOperations, cxGridExportLink, MMSystem, ufrmCheckResult, ufrmMfgRevenue;

{$R *.dfm}

procedure TfrmWIP.FormCreate(Sender: TObject);
begin
  FormRev := '1.3x';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

procedure TfrmWIP.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  StartGridLoadTime;
  dmWIP.ADOCommand1.CommandText :=

      'UPDATE dbo.PCJobData SET WIP_Mfg_Total_WIP2 = '+
      '  ROUND((((((((COALESCE(E.Eng_Total_PercentComplete, 0) * 6 + '+
      '    COALESCE(T.CDR_DoorReceive_PercentComplete, 0) * 15) + '+
      '    COALESCE(T.CDR_DoorSanding_PercentComplete, 0) * 2) + '+
      '    COALESCE(M.Mil_Total_PercentComplete, 0) * 15) + '+
      '    COALESCE(T.FF_Total_PercentComplete, 0) * 6) + '+
      '    COALESCE(T.Nail_Total_PercentComplete, 0) * 7) + '+
      '    COALESCE(a.Custom_Completed / NULLIF(a.Custom_TotalQty, 0), 0) * 8) + '+
      '    COALESCE(T.Finishing_Total_PercentComplete, 0) * 21) + '+
      '    COALESCE(T.Final_FinalInspection_PercentComplete, 0) * 10, 0) '+
      'FROM dbo.PCJobData JD '+
      ' LEFT OUTER JOIN dbo.Manuf_Schedule_Milling M ON JD.ID = M.JobID '+
      ' LEFT OUTER JOIN dbo.Manuf_Schedule_Nailing N ON JD.ID = N.JobID '+
      ' LEFT OUTER JOIN dbo.Manuf_Schedule_Eng E ON JD.ID = E.JobID '+
      ' LEFT OUTER JOIN dbo.MfgDeptTasks_View T ON JD.ID = T.JobID '+
      ' LEFT OUTER JOIN dbo.Calendar C ON JD.Mfg_Start = C.CalendarDays '+
      ' LEFT OUTER JOIN ( '+
      '   SELECT JobID '+
      '     ,SUM(TotalQty) AS Custom_TotalQty '+
      '     ,SUM(Completed) AS Custom_Completed '+
      '   FROM dbo.MfgQuantities_CustomView '+
      '   GROUP BY JobID '+
      '   ) AS a ON JD.ID = a.JobID '+
      'WHERE (JD.Mfg_Start IS NOT NULL) '+
      '  AND (JD.Mfg_Start >= ''1/1/2020'') '+
      '  AND (C.WeekDays NOT LIKE ''Sunday'') '+
      '  AND JD.WIP_Mfg_Total_WIP2 <> 	ROUND((((((((COALESCE(E.Eng_Total_PercentComplete, 0) * 6 + '+
      '    COALESCE(T.CDR_DoorReceive_PercentComplete, 0) * 15) + '+
      '    COALESCE(T.CDR_DoorSanding_PercentComplete, 0) * 2) + '+
      '    COALESCE(M.Mil_Total_PercentComplete, 0) * 15) + '+
      '    COALESCE(T.FF_Total_PercentComplete, 0) * 6) + '+
      '    COALESCE(T.Nail_Total_PercentComplete, 0) * 7) + '+
      '    COALESCE(a.Custom_Completed / NULLIF(a.Custom_TotalQty, 0), 0) * 8) + '+
      '    COALESCE(T.Finishing_Total_PercentComplete, 0) * 21) + '+
      '    COALESCE(T.Final_FinalInspection_PercentComplete, 0) * 10, 0) ';

  dmWIP.ADOCommand1.Execute;

  FAMPM := 'PM';
  dmWIP.qryGrid.Close;
  dmWIP.qryGrid.Parameters.ParamByName('AMPM').Value := FAMPM;
  dmWIP.qryGrid.Open;
  SaveGridToRegistry(gvWIP);
  EndGridLoadTime;
  gvWIP.DataController.FocusedRowIndex := 0;
end;

procedure TfrmWIP.StartGridLoadTime;
begin
  Toolbar1.SetFocus;
  StartTime       := Now;
  pctSecureStatusBar.Panels.Items[1].Text := 'Loading grid...';
  pctSecureStatusBar.Repaint;
  Screen.Cursor   := crSQLWait;
end;

procedure TfrmWIP.EndGridLoadTime;
begin
  Screen.Cursor:= crDefault;
  TotalTime:= SecondsBetween(StartTime, Now)+1;
  pctSecureStatusBar.Panels.Items[1].Text :=
    ('Grid loaded in '+IntToStr(TotalTime) + ' seconds');
  pctSecureStatusBar.Repaint;
end;

procedure TfrmWIP.gvWIPCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWIP.gvWIPDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
begin
  inherited;
  // default compare
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := 1
  end
  else
  begin
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
  end;
end;

procedure TfrmWIP.gvWIPDblClick(Sender: TObject);
var
  iRecID, iJobID: Integer;
  sTempJobNum, sTempPart: String;
begin
  inherited;
  try
    if frmWIPDataEntry = nil then
      Application.CreateForm(TfrmWIPDataEntry, frmWIPDataEntry);

    iRecID          := gvWIP.Controller.SelectedRecords[0].RecordIndex;
    sTempJobNum     := gvWIP.DataController.GetValue(iRecID, gvWIPJobNum.Index);
    sTempPart       := gvWIP.DataController.GetValue(iRecID, gvWIPPart.Index);
    iJobID          := gvWIP.DataController.GetValue(iRecID, gvWIPctJobID.Index);

    frmWIPDataEntry.JobID := iJobID;
    frmWIPDataEntry.UserID := gasBinder.UserID;
    frmWIPDataEntry.WIPDate := dbWIPDate.Date;
    frmWIPDataEntry.ShowModal;
  finally
    FreeAndNil(frmWIPDataEntry);
  end;
  btnRefreshGrid.Click;
  gvWIP.DataController.LocateByKey(iJobID);
end;

procedure TfrmWIP.gvWIPFinalized_SalesGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Pos(':',AText) > 0 then
  begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;
end;

procedure TfrmWIP.gvWIPMaster_Total_WIPGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText = NULL) OR (AText = '') then AText := '0';

  if (AText <> NULL) OR (AText <> '') then AText := AText + '%';
end;

procedure TfrmWIP.gvWIPMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbLeft) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if gvWIP.Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := cxGrid1.ClientToScreen(APoint);
        HitColumn := s;
      end;
    end
  end;
end;

procedure TfrmWIP.gvWIPMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
var
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  Item: TcxCustomGridTableItem;
  I,RecIdx,ColIdx: Integer;
  Sum: Real;
begin
  inherited;
begin
  inherited;
  Site := Sender as TcxGridSite;
  HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);

  if HitTest is TcxGridRecordCellHitTest then
  begin
    Item := TcxGridRecordCellHitTest(HitTest).Item;
    Sum := 0;
    Application.HintHidePause := 5000; //10000;
    // WIP% hint
    if Item.Index = gvWIPWIPPercent.Index then
    begin
      for I := 0 to gvWIP.Controller.SelectedRecordCount-1 do
      begin
        RecIdx := gvWIP.Controller.SelectedRecords[i].RecordIndex;
        ColIdx := gvWIP.DataController.GetItemByFieldName('WIPPercent').Index;
        if gvWIP.DataController.Values[RecIdx, ColIdx] <> Null then
          Sum := Sum + gvWIP.DataController.Values[RecIdx, ColIdx];
        cxGrid1.Hint := SysUtils.Format('Sum = %n', [Sum * 100]);
      end;
    end
    // MFG WIP% hint
    else
    if Item.Index = gvWIPWIP_Mfg_Total_WIP2.Index then
    begin
      for I := 0 to gvWIP.Controller.SelectedRecordCount-1 do
      begin
        RecIdx := gvWIP.Controller.SelectedRecords[i].RecordIndex;
        ColIdx := gvWIP.DataController.GetItemByFieldName('WIP_Mfg_Total_WIP2').Index;
        if gvWIP.DataController.Values[RecIdx, ColIdx] <> Null then
          Sum := Sum + gvWIP.DataController.Values[RecIdx, ColIdx];
        cxGrid1.Hint := SysUtils.Format('Sum = %n', [Sum]);
      end;
    end
    // WIP$ hint
    else
    if Item.Index = gvWIPWIPAmount.Index then
    begin
      for I := 0 to gvWIP.Controller.SelectedRecordCount-1 do
      begin
        RecIdx := gvWIP.Controller.SelectedRecords[i].RecordIndex;
        ColIdx := gvWIP.DataController.GetItemByFieldName('WIPAmount').Index;
        if gvWIP.DataController.Values[RecIdx, ColIdx] <> Null then
          Sum := Sum + gvWIP.DataController.Values[RecIdx, ColIdx];
        cxGrid1.Hint := SysUtils.Format('Sum = %m', [Sum]);
      end;
    end
    // Finalized $ hint
    else
    if Item.Index = gvWIPFinalized_Sales_Amount.Index then
    begin
      for I := 0 to gvWIP.Controller.SelectedRecordCount-1 do
      begin
        RecIdx := gvWIP.Controller.SelectedRecords[i].RecordIndex;
        ColIdx := gvWIP.DataController.GetItemByFieldName('Finalized_Sales_Amount').Index;
        if gvWIP.DataController.Values[RecIdx, ColIdx] <> Null then
          Sum := Sum + gvWIP.DataController.Values[RecIdx, ColIdx];
        cxGrid1.Hint := SysUtils.Format('Sum = %m', [Sum]);
      end;
    end
    // WIP lf hint
    else
    if Item.Index = gvWIPWIP_LF.Index then
    begin
      for I := 0 to gvWIP.Controller.SelectedRecordCount-1 do
      begin
        RecIdx := gvWIP.Controller.SelectedRecords[i].RecordIndex;
        ColIdx := gvWIP.DataController.GetItemByFieldName('WIP_LF').Index;
        if gvWIP.DataController.Values[RecIdx, ColIdx] <> Null then
          Sum := Sum + gvWIP.DataController.Values[RecIdx, ColIdx];
        cxGrid1.Hint := SysUtils.Format('Sum = %n lf', [Sum]);
      end;
    end
    // default: no hint
    else
      cxGrid1.Hint := '';
    end
  end;
end;

procedure TfrmWIP.gvWIPNewWIPCalcStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  CalcColor : String;
begin
  inherited;
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcColor');
  if Column <> nil then
  begin
    CalcColor := VarToStr(ARecord.Values[Column.Index]);
    if CalcColor = 'Green' then aStyle := dmWip.styGreen;
    if CalcColor = 'Orange' then aStyle := dmWip.styOrange;
    if CalcColor = 'Yellow' then aStyle := dmWip.styYellow;
  end;
end;

procedure TfrmWIP.gvWIPWIPPercentGetDisplayText(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
begin
  inherited;
  if (AText <> NULL) OR (AText <> '') then begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWIP.ManufacturingRevenueReport1Click(Sender: TObject);
var
  frmMfgRevenue: TfrmMfgRevenue;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmMfgRevenue := TfrmMfgRevenue.Create(Self);
  try
    frmMfgRevenue.ShowModal;
  finally
    frmMfgRevenue.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWIP.btnAMClick(Sender: TObject);
begin
  inherited;
  FAMPM := 'AM';
  btnPM.Font.Style := [];
  btnAM.Font.Style := [fsBold];
  dmWIP.qryGrid.Close;
  dmWIP.qryGrid.Parameters.ParamByName('AMPM').Value := FAMPM;
  dmWIP.qryGrid.Open;
end;

procedure TfrmWIP.btnCheckResultClick(Sender: TObject);
var
  slRecords : TStringList;
  strErr : String;
begin
  inherited;

  slRecords := TStringList.Create;
  strErr := '';

  with dmWIP.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Check_Sum_WIP ');
    Open;
  end;

  if dmWIP.qrySearch.RecordCount > 0 then
  begin
    try
      if frmCheckResult = nil then
        Application.CreateForm(TfrmCheckResult, frmCheckResult);
      with frmCheckResult do
      begin
        frmCheckResult.ShowModal;
      end;
    finally
      FreeAndNil(frmCheckResult);
    end;
  end
  else
  begin
    MessageDlg('Congratulations Deb! No problems with WIP!', mtError, [mbOK], 0);
  end;
  FreeAndNil(slRecords);
end;

procedure TfrmWIP.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog2 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog2.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmWIP.btnLoadAllClick(Sender: TObject);
begin
  inherited;
  gvWip.BeginUpdate;
  Screen.Cursor := crSQLWait;
  cxGrid1.Hide;
  Refresh;
  Application.ProcessMessages;

  if btnLoadAll.Down = True then
  begin
    dmWIP.qryLoadAll.Close;
    dmWIP.qryLoadAll.Parameters.ParamByName('AMPM').Value := FAMPM;
    dmWIP.qryLoadAll.Open;
    dmWIP.dsGrid.DataSet := dmWIP.qryLoadAll;
  end
  else
  begin
    dmWIP.qryGrid.Close;
    dmWIP.qryGrid.Parameters.ParamByName('AMPM').Value := FAMPM;
    dmWIP.qryGrid.Open;
    dmWIP.dsGrid.DataSet := dmWIP.qryGrid;
  end;
  Screen.Cursor:= crDefault;
  cxGrid1.Show;
  gvWip.EndUpdate;
end;

procedure TfrmWIP.btnPMClick(Sender: TObject);
begin
  inherited;
  FAMPM := 'PM';
  btnPM.Font.Style := [fsBold];
  btnAM.Font.Style := [];
  dmWIP.qryGrid.Close;
  dmWIP.qryGrid.Parameters.ParamByName('AMPM').Value := FAMPM;
  dmWIP.qryGrid.Open;
end;

end.
