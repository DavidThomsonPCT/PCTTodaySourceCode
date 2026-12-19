unit ufrmWorkFlows;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, cxPC, dxUIAClasses, dxPScxEditorLnks, cxHyperLinkEdit,
  Vcl.Grids, Vcl.DBGrids, cxMemo;

type
  TfrmWorkFlows = class(TPCTSecureForm)
    tvWorkFlows: TcxGridDBTableView;
    lvWorkFlows: TcxGridLevel;
    grdWorkFlows: TcxGrid;
    dsWorkFlows: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryWorkFlows: TFDQuery;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    imgSortGlyphs: TcxImageList;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvWorkFlowsDepartment: TcxGridDBColumn;
    tvWorkFlowsWorkFlowName: TcxGridDBColumn;
    tvWorkFlowsSOPCount: TcxGridDBColumn;
    tvWorkFlowsTrainginCount: TcxGridDBColumn;
    tvWorkFlowsLastEdited: TcxGridDBColumn;
    btnNew: TButton;
    tvWorkFlowsWorkFlowID: TcxGridDBColumn;
    qryDepartments: TFDQuery;
    cxTabControl1: TcxTabControl;
    btnApprovals: TButton;
    tvWorkFlowsDiscontinuedDate: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    UserPermissions1: TMenuItem;
    qrySecurityLevel: TFDQuery;
    Drafts1: TMenuItem;
    Departments1: TMenuItem;
    qryWorkFlowsDepartmentID: TIntegerField;
    qryWorkFlowsDepartment: TStringField;
    qryWorkFlowsWorkFlowID: TIntegerField;
    qryWorkFlowsWorkFlowName: TStringField;
    qryWorkFlowsDiscontinuedDate: TSQLTimeStampField;
    qryWorkFlowsSOPCount: TIntegerField;
    qryWorkFlowsSOPDocument: TStringField;
    tvWorkFlowsSOPDocument: TcxGridDBColumn;
    qryWorkFlowsTrainingGuideCount: TIntegerField;
    qryWorkFlowsNoDups: TFDMemTable;
    qryWorkFlowsLastEditedDate: TDateTimeField;
    btnRefreshGrid: TToolButton;
    tvWorkFlowsPurpose: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvWorkFlowsDblClick(Sender: TObject);
    procedure tvWorkFlowsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWorkFlowsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvWorkFlowsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvWorkFlowsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvWorkFlowsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnApprovalsClick(Sender: TObject);
    procedure UserPermissions1Click(Sender: TObject);
    procedure Drafts1Click(Sender: TObject);
    procedure Departments1Click(Sender: TObject);
    procedure qryWorkFlowsCalcFields(DataSet: TDataSet);
    procedure btnRefreshGridClick(Sender: TObject);
  private
    HitColumn: Integer;
    FSecurityLevel: integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GetData;
    procedure tabFilter;
    procedure SetUpTabs;
    procedure SetSecurityLevel(const Value: integer);
    function GetLastEditDate(const FileName: String): String;
//    property SecurityLevel: integer read FSecurityLevel write SetSecurityLevel;
    { Private declarations }
  public
    { Public declarations }
  end;

  const
    cGroupByWeek    = 1;
    cGroupByMonth   = 2;
    cGroupByQuarter = 3;
    cGroupByYear    = 4;

var
  frmWorkFlows: TfrmWorkFlows;

implementation

uses uGasBinder, uGridOperations, udmWorkFlows, ufrmWorkFlowStepsSOPs,
  ufrmDocumentApproval, ufrmWorkFlow, ufrmUserPermissions, ufrmWorkFlowDrafts,
  ufrmWorkFlowDepartments;

{$R *.dfm}

procedure TfrmWorkFlows.btnApprovalsClick(Sender: TObject);
var
  frmDocumentApproval: TfrmDocumentApproval;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmDocumentApproval := TfrmDocumentApproval.Create(self);
  try
    frmDocumentApproval.UserID := gasBinder.UserID;
    frmDocumentApproval.ShowModal;
  finally
    frmDocumentApproval.Release;
    GetData;
    tvWorkFlows.DataController.Groups.FullExpand;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmWorkFlows.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdWorkFlows, False, True, True, 'xls');
  end;
end;

procedure TfrmWorkFlows.btnNewClick(Sender: TObject);
var
  frmWorkFlowStepsSOPs : TfrmWorkFlowStepsSOPs;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmWorkFlowStepsSOPs := TfrmWorkFlowStepsSOPs.Create(self);
  try
    frmWorkFlowStepsSOPs.WorkFlowID := 0;
    frmWorkFlowStepsSOPs.UserID := gasBinder.UserID;
    frmWorkFlowStepsSOPs.ShowModal;
  finally
    frmWorkFlowStepsSOPs.Release;
    SetUpTabs;
    GetData;
    tvWorkFlows.DataController.Groups.FullExpand;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmWorkFlows.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmWorkFlows.cxTabControl1Change(Sender: TObject);
begin
  inherited;
  if cxTabControl1.Tabs.Count > 0 then tabFilter;
end;

procedure TfrmWorkFlows.Departments1Click(Sender: TObject);
var
  frmWorkFlowDepartments: TfrmWorkFlowDepartments;
begin
  inherited;
  frmWorkFlowDepartments := TfrmWorkFlowDepartments.Create(Self);
  try
    frmWorkFlowDepartments.ShowModal;
  finally
    frmWorkFlowDepartments.Release;
  end;
end;

procedure TfrmWorkFlows.Drafts1Click(Sender: TObject);
var
  frmWorkFlowDrafts: TfrmWorkFlowDrafts;
  iCurrentTabIndex: integer;
begin
  inherited;
  iCurrentTabIndex := cxTabControl1.TabIndex;

  frmWorkFlowDrafts := TfrmWorkFlowDrafts.Create(Self);
  try
    frmWorkFlowDrafts.UserID  := gasBinder.UserID;
    frmWorkFlowDrafts.ShowModal;
  finally
    frmWorkFlowDrafts.Release;
    GetData;
//    SetupTabs;
    tvWorkFlows.DataController.Groups.FullExpand;
    cxTabControl1.TabIndex := iCurrentTabIndex;
  end;
end;

function TfrmWorkFlows.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmWorkFlows.FormCreate(Sender: TObject);
begin
  FormRev := '1.1h';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmWorkFlows.FormShow(Sender: TObject);
begin
  inherited;
  SetSecurityLevel(0);
  qrySecurityLevel.Close;
  qrySecurityLevel.ParamByName('UserID').AsString := gasBinder.UserID;
  qrySecurityLevel.Open();
  if qrySecurityLevel.RecordCount = 1 then
  begin
    SetSecurityLevel(qrySecurityLevel.FieldByName('SecurityLevel').AsInteger);
  end;
  qrySecurityLevel.Close;

  UserPermissions1.Enabled := FSecurityLevel >= UserPermissions1.Tag;
  Drafts1.Visible := FSecurityLevel >= Drafts1.Tag;
  btnNew.Enabled := FSecurityLevel >= btnNew.Tag;
  btnApprovals.Enabled := FSecurityLevel >= btnApprovals.Tag;
  grdWorkFlows.Enabled := FSecurityLevel >= grdWorkFlows.Tag;
  cxTabControl1.Enabled := FSecurityLevel >= cxTabControl1.Tag;

  SetupTabs;

  tvWorkFlows.DataController.Filter.BeginUpdate;
  try
    tvWorkFlows.DataController.Filter.Root.Clear;
    tvWorkFlows.DataController.Filter.Root.AddItem
          (tvWorkFlowsDiscontinuedDate, foEqual, NULL,'Blank');
  finally
    tvWorkFlows.DataController.Filter.Active := True;
    tvWorkFlows.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvWorkFlows);

  GetData;
  tvWorkFlows.DataController.Groups.FullExpand;
end;

procedure TfrmWorkFlows.GetData;
var
  I: Integer;
begin
  qryWorkFlows.Filtered := False;
  qryWorkFlowsNoDups.Filtered := False;

  qryWorkFlows.Close;
  qryWorkFlows.Open;

  qryWorkFlowsNoDups.CopyDataSet(qryWorkFlows,[coStructure]);
  qryWorkFlowsNoDups.Open();
  qryWorkFlowsNoDups.EmptyDataSet;

  qryWorkFlows.DisableControls;
  qryWorkFlowsNoDups.DisableControls;
  while not qryWorkFlows.eof do
  begin
    if not(qryWorkFlowsNoDups.Locate('DepartmentID;WorkFlowID',
      VarArrayof([qryWorkFlows.FieldByName('DepartmentID').AsInteger, qryWorkFlows.FieldByName('WorkFlowID').AsInteger]),[])) then
    begin
      qryWorkFlowsNoDups.Insert;
      for I := 0 to qryWorkFlows.FieldCount - 1 do
      begin
        qryWorkFlowsNoDups.Fields[i].ReadOnly := False;
        qryWorkFlowsNoDups.Fields[i] := qryWorkFlows.Fields[i];
      end;
      qryWorkFlowsNoDups.Post;
    end;
    qryWorkFlows.Next;
  end;
  qryWorkFlows.EnableControls;
  qryWorkFlowsNoDups.EnableControls;
//  qryWorkFlows.Close;
  qryWorkFlows.Filtered := True;
  qryWorkFlowsNoDups.Filtered := True;
end;

function TfrmWorkFlows.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
  iQtr := -1;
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

function TfrmWorkFlows.GetLastEditDate(const FileName: String): String;
var
  FileDateTime: TDateTime;
begin
  Result := '';
  if not(FileExists(FileName)) then Exit;

  if FileAge(FileName, FileDateTime) then
    Result := DateTimeToStr(FileDateTime);
end;

procedure TfrmWorkFlows.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWorkFlows.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWorkFlows.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWorkFlows.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWorkFlows.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWorkFlows.qryWorkFlowsCalcFields(DataSet: TDataSet);
begin
  inherited;
  if Length(DataSet.FieldByName('SOPDocument').AsString) > 0 then
  begin
    DataSet.FieldByName('LastEditedDate').AsString :=
      GetLastEditDate(DataSet.FieldByName('SOPDocument').AsString);
  end;
end;

procedure TfrmWorkFlows.SetSecurityLevel(const Value: integer);
begin
  FSecurityLevel := Value;
end;

procedure TfrmWorkFlows.SetUpTabs;
begin
  cxTabControl1.Tabs.Clear;
  qryDepartments.Close;
  qryDepartments.Open();
  while not qryDepartments.eof do
  begin
    cxTabControl1.Properties.Tabs.Append(qryDepartments.FieldByName('Department').AsString);
    qryDepartments.Next;
  end;
  qryDepartments.Close;

  if cxTabControl1.Tabs.Count > 0 then cxTabControl1.TabIndex := 0;
  cxTabControl1Change(self);
end;

function TfrmWorkFlows.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmWorkFlows.tabFilter;
begin
  qryWorkFlows.Filter := 'Department = '+QuotedStr(cxTabControl1.Tabs[cxTabControl1.TabIndex].Caption);
  qryWorkFlowsNoDups.Filter := 'Department = '+QuotedStr(cxTabControl1.Tabs[cxTabControl1.TabIndex].Caption);
end;

procedure TfrmWorkFlows.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  qryWorkFlows.Refresh;
end;

procedure TfrmWorkFlows.tvWorkFlowsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkFlows.tvWorkFlowsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmWorkFlows.tvWorkFlowsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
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
  else
  if (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWorkFlows.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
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

procedure TfrmWorkFlows.tvWorkFlowsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmWorkFlow: TfrmWorkFlow;
begin
  inherited;
  if  tvWorkFlows.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvWorkFlows.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvWorkFlows.DataController.GetValue(iRecordID, tvWorkFlowsWorkFlowID.Index));
  frmWorkFlow := TfrmWorkFlow.Create(Self);
  try
    frmWorkFlow.WorkFlowID := StrToIntDef(sID,0);
    frmWorkFlow.UserID := gasBinder.UserID;
    frmWorkFlow.SecurityLevel := FSecurityLevel;
    frmWorkFlow.ShowModal;
  finally
    frmWorkFlow.Release;
    GetData;
  end;
end;

procedure TfrmWorkFlows.tvWorkFlowsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmWorkFlows.tvWorkFlowsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight)  then
  begin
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
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end;
    end;
  end;
end;

procedure TfrmWorkFlows.UserPermissions1Click(Sender: TObject);
var
  frmUserPermissions:TfrmUserPermissions;
begin
  inherited;
  frmUserPermissions := TfrmUserPermissions.Create(Self);
  try
    frmUserPermissions.ShowModal;
  finally
    frmUserPermissions.Release;

    SetSecurityLevel(0);
    qrySecurityLevel.Close;
    qrySecurityLevel.ParamByName('UserID').AsString := gasBinder.UserID;
    qrySecurityLevel.Open();
    if qrySecurityLevel.RecordCount = 1 then
    begin
      SetSecurityLevel(qrySecurityLevel.FieldByName('SecurityLevel').AsInteger);
    end;
    qrySecurityLevel.Close;

    UserPermissions1.Enabled := FSecurityLevel >= UserPermissions1.Tag;
    Drafts1.Visible := FSecurityLevel >= Drafts1.Tag;
  end;
end;

end.


