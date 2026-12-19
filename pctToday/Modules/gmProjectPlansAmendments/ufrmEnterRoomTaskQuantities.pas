unit ufrmEnterRoomTaskQuantities;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxLabel, cxMemo, cxTextEdit,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxDBLookupComboBox, Vcl.Grids, Vcl.DBGrids, WinAPI.ShellAPI,
  dxmdaset, cxEditRepositoryItems, dxUIAClasses, frxClass, frxDBSet,
  frCoreClasses, frxExportBaseDialog, frxExportPDF, cxDBLabel;

type
  TfrmEnterRoomTaskQuantities = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel2: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblcontractor: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edtJobLocation: TcxDBTextEdit;
    edState: TcxDBTextEdit;
    edZip: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    mComments: TcxDBMemo;
    edtJobName: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtCommitted_Delivery_Date: TcxDBDateEdit;
    tvMain: TcxGridDBTableView;
    lvMain: TcxGridLevel;
    grdMain: TcxGrid;
    qryRoomTypes: TFDQuery;
    dsRoomTypes: TDataSource;
    mEntry: TdxMemData;
    dsEntry: TDataSource;
    qryTasks: TFDQuery;
    qryQtys: TFDQuery;
    qryRooms: TFDQuery;
    datSpecialtyTasks: TFDQuery;
    updJobTasks: TFDCommand;
    dsSpecialtyTasks: TDataSource;
    tvSpecialty: TcxGridDBTableView;
    lvSpecialty: TcxGridLevel;
    grdSpecialty: TcxGrid;
    tvSpecialtyTaskID: TcxGridDBColumn;
    tvSpecialtyUOMID: TcxGridDBColumn;
    tvSpecialtyUOM: TcxGridDBColumn;
    tvSpecialtyTask: TcxGridDBColumn;
    tvSpecialtySpecialty: TcxGridDBColumn;
    tvSpecialtyRoomTypeID: TcxGridDBColumn;
    tvSpecialtyRoomType: TcxGridDBColumn;
    tvSpecialtyTaskQty: TcxGridDBColumn;
    tvSpecialtyRoomNumber: TcxGridDBColumn;
    tvSpecialtyRoomName: TcxGridDBColumn;
    Panel1: TPanel;
    btnAddSpecialtyTasks: TButton;
    tvBlank: TcxGridTableView;
    datEstimateComplete: TFDQuery;
    dsEstimateComplete: TDataSource;
    Label2: TLabel;
    edtEstimateCompleteBy: TcxDBTextEdit;
    Label8: TLabel;
    edtEstimateCompleteDate: TcxDBDateEdit;
    btnAllTasks: TButton;
    insChangeLog: TFDCommand;
    btnTaskDescriptions: TButton;
    frxReport1: TfrxReport;
    frxDBDataset1: TfrxDBDataset;
    qryProgressReport: TFDQuery;
    dsProgressReport: TDataSource;
    frxPDFExport1: TfrxPDFExport;
    qryAllTasks: TFDQuery;
    frxDBDataset2: TfrxDBDataset;
    updEstimatedComplete: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure mEntryAfterPost(DataSet: TDataSet);
    procedure btnAddSpecialtyTasksClick(Sender: TObject);
    procedure btnAllTasksClick(Sender: TObject);
    procedure edtEstimateCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure datEstimateCompleteNewRecord(DataSet: TDataSet);
    procedure datEstimateCompleteAfterOpen(DataSet: TDataSet);
    procedure datEstimateCompleteAfterPost(DataSet: TDataSet);
    procedure btnTaskDescriptionsClick(Sender: TObject);
    procedure tvMainCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    FChanged : boolean;
    bPostChangeLog: boolean;
    FJobNum: integer;
    FSpecialRoomID: integer;
    procedure GetJobInfo(const aJobID: integer);
    procedure LoadEstimate;
    procedure LoadJobTasks;
    procedure LoadSpecialtyTasks;
    procedure SaveQtys;
    procedure DeleteFields;
    { Private declarations }
  public
    { Public declarations }
    property JobNum: integer read FJobNum write FJobNum;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmEnterRoomTaskQuantities: TfrmEnterRoomTaskQuantities;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmSelectSpecialtyTasks, ufrmAllTasks, ufrmTaskDescriptions;

procedure TfrmEnterRoomTaskQuantities.acCancelExecute(Sender: TObject);
begin
  mEntry.Cancel;
  datEstimateComplete.Cancel;
  LoadJobTasks;
  LoadSpecialtyTasks;
end;

procedure TfrmEnterRoomTaskQuantities.acSaveExecute(Sender: TObject);
begin
  if mEntry.State in [dsEdit, dsInsert] then mEntry.Post;
  if datSpecialtyTasks.State in [dsEdit, dsInsert] then datSpecialtyTasks.Post;
  if datEstimateComplete.State in [dsEdit, dsInsert] then datEstimateComplete.Post;
  SaveQtys;
  ToolBar1.SetFocus;
end;

procedure TfrmEnterRoomTaskQuantities.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (mEntry.Active and ((mEntry.State in [dsEdit, dsInsert]) or FChanged)) or
     (datSpecialtyTasks.Active and ((datSpecialtyTasks.State in [dsEdit, dsInsert]) or (datSpecialtyTasks.ChangeCount > 0))) or
      (datEstimateComplete.Active and ((datEstimateComplete.State in [dsEdit, dsInsert]) or (datEstimateComplete.ChangeCount > 0)));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmEnterRoomTaskQuantities.btnAddSpecialtyTasksClick(
  Sender: TObject);
var
  frmSelectSpecialtyTasks : TfrmSelectSpecialtyTasks;
begin
  if mEntry.State in [dsEdit, dsInsert] then mEntry.Post;
  if datSpecialtyTasks.State in [dsEdit, dsInsert] then datSpecialtyTasks.Post;
  if datEstimateComplete.State in [dsEdit, dsInsert] then datEstimateComplete.Post;

  SaveQtys;

  frmSelectSpecialtyTasks := TfrmSelectSpecialtyTasks.Create(self);
  try
    frmSelectSpecialtyTasks.JobID := FJobID;
    frmSelectSpecialtyTasks.RoomID := FSpecialRoomID;
    frmSelectSpecialtyTasks.UserID := FUserID;
    frmSelectSpecialtyTasks.ShowModal;
  finally
    frmSelectSpecialtyTasks.Release;
  end;
  LoadSpecialtyTasks;
  tvMain.DataController.Search.Locate(tvMain.GetColumnByFieldName('RoomID').Index, IntToStr(FSpecialRoomID));
end;

procedure TfrmEnterRoomTaskQuantities.btnAllTasksClick(Sender: TObject);
var
  frmAllTasks: TfrmAllTasks;
begin
  frmAllTasks := TfrmAllTasks.Create(Self);
  try
    frmAllTasks.JobID := FJobID;
    frmAllTasks.ShowModal;
  finally
    frmAllTasks.Release;
  end;
end;

procedure TfrmEnterRoomTaskQuantities.btnTaskDescriptionsClick(Sender: TObject);
begin
  frmTaskDescriptions.Show;
end;

procedure TfrmEnterRoomTaskQuantities.datEstimateCompleteAfterOpen(
  DataSet: TDataSet);
begin
  bPostChangeLog := not(DataSet.FieldByName('EstimateCompleteDate').IsNull);
end;

procedure TfrmEnterRoomTaskQuantities.datEstimateCompleteAfterPost(
  DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('EstimateCompleteDate').IsNull) then bPostChangeLog := True;
  updEstimatedComplete.ParamByName('JobID').AsInteger := DataSet.FieldByName('JobID').AsInteger;
  updEstimatedComplete.ParamByName('EstimateCompleteDate').AsDateTime := DataSet.FieldByName('EstimateCompleteDate').AsDateTime;
  updEstimatedComplete.ParamByName('EstimateCompleteBy').AsString := DataSet.FieldByName('EstimateCompleteBy').AsString;
  updEstimatedComplete.Execute();
end;

procedure TfrmEnterRoomTaskQuantities.datEstimateCompleteNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmEnterRoomTaskQuantities.DeleteFields;
begin
  while mEntry.FieldCount > 1 do mEntry.Fields[mEntry.FieldCount - 1].Free;
  mEntry.FieldDefs.Clear;
end;

procedure TfrmEnterRoomTaskQuantities.edtEstimateCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datEstimateComplete.State in [dsEdit, dsInsert] then
  begin
    if Length(edtEstimateCompleteDate.Text) = 0 then
      datEstimateComplete.FieldByName('EstimateCompleteBy').Clear
    else
      datEstimateComplete.FieldByName('EstimateCompleteBy').AsString := FUserID;
  end;

  if Length(TcxDBDateEdit(Sender).EditingText) > 0 then
  begin
    qryProgressReport.Close;
    qryProgressReport.ParamByName('JobID').AsInteger := FJobID;
    qryProgressReport.Open();

    qryAllTasks.Close;
    qryAllTasks.ParamByName('JobID').AsInteger := FJobID;
    qryAllTasks.Open();

    frxPDFExport1.FileName :=
      '\\pct-fs1\PCT Public Share\Outside Services\Install Task Tracking\'+ qryJobInfo.FieldByName('JobNumPart').AsString+'.pdf';
    if frxReport1.PrepareReport then frxReport1.Export(frxPDFExport1);
    qryProgressReport.Close;
    ShellExecute(Handle,'open', PChar('\\pct-fs1\PCT Public Share\Outside Services\Install Task Tracking\'), nil, nil, SW_SHOWNORMAL);
  end;
end;

procedure TfrmEnterRoomTaskQuantities.FormShow(Sender: TObject);
begin
  FSpecialRoomID := -1;

  LoadEstimate;
  LoadJobTasks;
  LoadSpecialtyTasks;

  tvMain.Controller.FocusedRowIndex := 0;
  if tvMain.Controller.SelectedRecordCount < 1 then exit;
  var iRecordID := tvMain.Controller.SelectedRecords[0].RecordIndex;
  var sRoomID:= VarToStr(tvMain.DataController.GetValue(iRecordID, tvMain.GetColumnByFieldName('RoomID').Index));
  FSpecialRoomID := StrToIntDef(sRoomID,0);
end;

procedure TfrmEnterRoomTaskQuantities.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := aJobID;
  qryJobInfo.Open();
end;

procedure TfrmEnterRoomTaskQuantities.LoadEstimate;
begin
  datEstimateComplete.Close;
  datEstimateComplete.ParamByName('JobID').AsInteger := FJobID;
  datEstimateComplete.Open();
end;

procedure TfrmEnterRoomTaskQuantities.LoadJobTasks;
var
  I, footerCount: Integer;
begin
  lvMain.GridView := tvBlank;
  footerCount := 0;
  qryTasks.Close;
  qryTasks.Open();

  mEntry.Close;
  DeleteFields;

  with mEntry.FieldDefs.AddFieldDef do
  begin
    Name := 'RoomID';
    DataType := ftInteger;
    CreateField(mEntry);

    Name := 'RoomNumber';
    DataType := ftFloat;
    CreateField(mEntry);

    Name := 'RoomName';
    DataType := ftString;
    Size := 150;
    CreateField(mEntry);
  end;

  while not qryTasks.eof do
  begin
    with mEntry.FieldDefs.AddFieldDef do
    begin
      Name := qryTasks.FieldByName('Description').AsString;
      DataType := ftInteger;
      CreateField(mEntry);
      mEntry.Fields[mEntry.FieldCount - 1].Tag := qryTasks.FieldByName('ID').AsInteger;
    end;
    qryTasks.Next;
  end;
  mEntry.Close;
  mEntry.Open;

  qryRooms.Close;
  qryRooms.ParamByName('JobID').AsInteger := FJobID;
  qryRooms.Open();
  while not qryRooms.eof do
  begin
    mEntry.Insert;
    mEntry.FieldByName('RoomID').AsInteger := qryRooms.FieldByName('RoomID').AsInteger;
    mEntry.FieldByName('RoomNumber').AsFloat := qryRooms.FieldByName('RoomNumber').AsFloat;
    mEntry.FieldByName('RoomName').AsString := qryRooms.FieldByName('RoomName').AsString;
    mEntry.Post;
    qryRooms.Next;
  end;

  qryQtys.Close;
  qryQtys.ParamByName('JobID').AsInteger := FJobID;
  qryQtys.Open();
  while not qryQtys.eof do
  begin
    if mEntry.Locate('RoomID',qryQtys.FieldByName('RoomID').AsInteger,[]) then
    begin
      mEntry.Edit;
      for I := 4 to mEntry.FieldCount - 1 do
      begin
        if mEntry.Fields[i].Tag = qryQtys.FieldByName('TaskID').AsInteger then
        begin
          mEntry.Fields[i].Value := qryQtys.FieldByName('TaskQty').AsInteger;
        end;
      end;
      mEntry.Post;
    end;
    qryQtys.Next;
  end;
  FChanged := False;

  tvMain.ClearItems;
  tvMain.DataController.CreateAllItems;
  for I := 0 to tvMain.ColumnCount - 1 do
  begin
    tvMain.Columns[i].HeaderAlignmentHorz := taCenter;
    tvMain.Columns[i].Options.Focusing := False;
    tvMain.Columns[i].FooterAlignmentHorz := taCenter;
    if i = 1 then
    begin
      tvMain.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
    end;

    if i < 3 then
    begin
      tvMain.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvMain.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvMain.Columns[i].Properties).DecimalPlaces := 1;
      TcxCurrencyEditProperties(tvMain.Columns[i].Properties).DisplayFormat := '0.0';
      tvMain.Columns[i].Width := 55;
    end;

    if i = 3 then
    begin
      tvMain.Columns[i].PropertiesClass := TcxTextEditProperties;
      TcxTextEditProperties(tvMain.Columns[i].Properties).Alignment.Horz := taCenter;
      tvMain.Columns[i].Width := 110;
    end;

    if i > 3 then
    begin
      tvMain.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvMain.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvMain.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvMain.Columns[i].Properties).DisplayFormat := '#';
      tvMain.Columns[i].Options.Focusing := True;
      tvMain.Columns[i].Width := 70;
    end;

    if mEntry.Fields[i].Tag > 0 then
    begin
      tvMain.DataController.Summary.FooterSummaryItems.Add(tvMain.Columns[i] ,spFooter, skSum);
      tvMain.DataController.Summary.FooterSummaryItems[footerCount].Format := ',0';
      Inc(footerCount);
    end;

    if tvMain.Columns[i].DataBinding.FieldName = 'RoomID' then
    begin
      tvMain.Columns[i].Visible := False;
    end;
    if tvMain.Columns[i].DataBinding.FieldName = 'RoomNumber' then
    begin
      tvMain.Columns[i].Caption := 'Room #';
      tvMain.Columns[i].SortOrder := TcxDataSortOrder.soAscending;
      tvMain.Columns[i].SortIndex := 0;
    end;
  end;
  tvMain.OptionsView.Footer := True;

  GetJobInfo(FJobID);
  lvMain.GridView := tvMain;
end;

procedure TfrmEnterRoomTaskQuantities.LoadSpecialtyTasks;
begin
  datSpecialtyTasks.Close;
  datSpecialtyTasks.ParamByName('JobID').AsInteger := FJobID;
  datSpecialtyTasks.Open();
end;

procedure TfrmEnterRoomTaskQuantities.mEntryAfterPost(DataSet: TDataSet);
begin
  FChanged := True;
end;

procedure TfrmEnterRoomTaskQuantities.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  FJobID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmEnterRoomTaskQuantities.SaveQtys;
var
  iRoomID, iTaskID: integer;
  sQty: String;
  I: Integer;
begin
  FChanged := False;

  Screen.Cursor := crSQLWait;
  mEntry.DisableControls;
  mEntry.First;
  while not mEntry.eof do
  begin
    iRoomID := mEntry.FieldByName('RoomID').AsInteger;
    for I := 0 to mEntry.FieldCount - 1 do
    begin
      iTaskID := mEntry.Fields[i].Tag;
      if iTaskID > 0 then
      begin
        sQty := VarToStr(mEntry.Fields[i].Value);
//        if Length(sQty) > 0 then
        begin
          updJobTasks.ParamByName('RoomID').AsInteger := iRoomID;
          updJobTasks.ParamByName('TaskID').AsInteger := iTaskID;
          updJobTasks.ParamByName('Qty').AsInteger := StrToIntDef(sqty,0);
          updJobTasks.ParamByName('UserID').AsString := FUserID;
          updJobTasks.Execute();
          //if bPostChangeLog then SaveChangeLog(iRoomID, iTaskID);
        end;
      end;
    end;
    mEntry.Next;
  end;
  mEntry.EnableControls;

  datSpecialtyTasks.DisableControls;
  datSpecialtyTasks.First;
  while not datSpecialtyTasks.eof do
  begin
    updJobTasks.ParamByName('RoomID').AsInteger := datSpecialtyTasks.FieldByName('ID').AsInteger;
    updJobTasks.ParamByName('TaskID').AsInteger := datSpecialtyTasks.FieldByName('TaskID').AsInteger;
    updJobTasks.ParamByName('Qty').AsInteger := datSpecialtyTasks.FieldByName('TaskQty').AsInteger;
    updJobTasks.ParamByName('UserID').AsString := FUserID;
    updJobTasks.Execute();
    //if bPostChangeLog then SaveChangeLog(datSpecialtyTasks.FieldByName('ID').AsInteger, datSpecialtyTasks.FieldByName('TaskID').AsInteger);
    datSpecialtyTasks.Next;
  end;
  datSpecialtyTasks.First;
  datSpecialtyTasks.EnableControls;

  LoadJobTasks;
  LoadSpecialtyTasks;

  Screen.Cursor := crDefault;
end;

procedure TfrmEnterRoomTaskQuantities.tvMainCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID: integer;
  sRoomID: String;
begin
  if tvMain.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvMain.Controller.SelectedRecords[0].RecordIndex;
  sRoomID:= VarToStr(tvMain.DataController.GetValue(iRecordID, (Sender as TcxGridDBTableView).GetColumnByFieldName('RoomID').Index));
  FSpecialRoomID := StrToIntDef(sRoomID,0);
end;

end.
