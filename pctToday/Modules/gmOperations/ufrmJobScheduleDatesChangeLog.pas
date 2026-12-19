unit ufrmJobScheduleDatesChangeLog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, Vcl.StdCtrls, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridBandedTableView, cxGridDBTableView, cxClasses,
  cxGridLevel, cxGrid, System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin,
  cxDBLookupComboBox, cxCurrencyEdit, System.UITypes, cxDataUtils, System.StrUtils;

type
  TfrmJobScheduleDatesChangeLog = class(TForm)
    pnlDateChangeInfo: TJvCaptionPanel;
    datJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    pnlGrid: TPanel;
    pnlToolBar: TPanel;
    pnlDeliveryDate: TPanel;
    GroupBox1: TGroupBox;
    Label7: TLabel;
    Label68: TLabel;
    edtCommitted_Delivery_Date: TcxDBDateEdit;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    lvChangeLog: TcxGridLevel;
    grdChangeLog: TcxGrid;
    btvChangeLog: TcxGridDBTableView;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    dsChangeLog: TDataSource;
    btvChangeLogID: TcxGridDBColumn;
    btvChangeLogJobID: TcxGridDBColumn;
    btvChangeLogProjectID: TcxGridDBColumn;
    btvChangeLogProductLineID: TcxGridDBColumn;
    btvChangeLogMaterialReceivedDate: TcxGridDBColumn;
    btvChangeLogMaterialReceivedAdj: TcxGridDBColumn;
    btvChangeLogMaterialDeliveryDate: TcxGridDBColumn;
    btvChangeLogMaterialDeliveryAdj: TcxGridDBColumn;
    btvChangeLogInstallStartDate: TcxGridDBColumn;
    btvChangeLogInstallStartAdj: TcxGridDBColumn;
    btvChangeLogInstallCompleteDate: TcxGridDBColumn;
    btvChangeLogInstallCompleteAdj: TcxGridDBColumn;
    btvChangeLogLoggedBy: TcxGridDBColumn;
    btvChangeLogLoggedDate: TcxGridDBColumn;
    qryProductLine: TFDQuery;
    dsProductLine: TDataSource;
    btvChangeLogMaterialReceived: TcxGridDBColumn;
    btvChangeLogMaterialDelivery: TcxGridDBColumn;
    btvChangeLogInstallStart: TcxGridDBColumn;
    btvChangeLogInstallComplete: TcxGridDBColumn;
    btvChangeLogMaterialReceivedActual: TcxGridDBColumn;
    btvChangeLogMaterialDeliveryActual: TcxGridDBColumn;
    btvChangeLogInstallStartActual: TcxGridDBColumn;
    btvChangeLogInstallCompleteActual: TcxGridDBColumn;
    datChangeLog: TFDQuery;
    qryProjectSchedule: TFDQuery;
    updJobSchedule: TFDCommand;
    qryActuals: TFDQuery;
    qrySchedule: TFDQuery;
    pnlHeader: TPanel;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    StaticText5: TStaticText;
    qryGetDate: TFDQuery;
    qryGetScheduleDays: TFDQuery;
    qryDaysDiff: TFDQuery;
    qryDaysBetween: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure btvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure btvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure btvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure btvChangeLogProductLineIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure datChangeLogAfterOpen(DataSet: TDataSet);
    procedure btvChangeLogMaterialReceivedDatePropertiesEditValueChanged(
      Sender: TObject);
    procedure btvChangeLogMaterialDeliveryDatePropertiesEditValueChanged(
      Sender: TObject);
    procedure btvChangeLogInstallStartDatePropertiesEditValueChanged(
      Sender: TObject);
    procedure btvChangeLogInstallCompleteDatePropertiesEditValueChanged(
      Sender: TObject);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
    procedure edtCustomerExpectedDeliveryPropertiesEditValueChanged(
      Sender: TObject);
  private
    FJobID: integer;
    FUserID: string;
    FProductLineID: integer;
    FReceivedDays, FDeliveryDays, FStartDays, FCompleteDays : integer;
    FCommittedDate, FReceivedDate, FDeliveryDate, FStartDate, FCompleteDate : TDateTime;

    function GetOldDate(const aJobID, aProductLineID: integer;
      aReturnDate: String): TDateTime;
    procedure GetDaysFromSchedule;
    function GetDaysDiff(const aStartDate, aEndDate: TDateTime): integer;
    function GetAdjustDays(const aBaseDate, aInputDate: TDateTime; aProjectDays: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmJobScheduleDatesChangeLog: TfrmJobScheduleDatesChangeLog;

implementation

{$R *.dfm}

uses udmOperations, ugasBinder;

procedure TfrmJobScheduleDatesChangeLog.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  datChangeLog.Cancel;
  Close;
end;

procedure TfrmJobScheduleDatesChangeLog.acSaveExecute(Sender: TObject);
begin
  if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  if datChangeLog.State in [dsInsert, dsEdit] then datChangeLog.Post;
  Close;
end;

procedure TfrmJobScheduleDatesChangeLog.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsinsert, dsEdit])) or
    (datChangeLog.Active and (datChangeLog.State in [dsinsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobScheduleDatesChangeLog.btvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmJobScheduleDatesChangeLog.btvChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmJobScheduleDatesChangeLog.btvChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;

  if (btvChangeLog.Controller.FocusedRowIndex = -1) and
    ((AItem = btvChangeLogMaterialReceivedDate) or
      (AItem = btvChangeLogMaterialDeliveryDate) or
        (AItem = btvChangeLogInstallStartDate) or
          (AItem = btvChangeLogInstallCompleteDate)) then
  begin
    AAllow := True;
  end;
end;

procedure TfrmJobScheduleDatesChangeLog.btvChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_DOWN) or (Key = VK_UP) then abort;
end;

procedure TfrmJobScheduleDatesChangeLog.btvChangeLogInstallCompleteDatePropertiesEditValueChanged(
  Sender: TObject);
var
	Edit: TcxCustomEdit;
	View: TcxGridDBTableView;
	AnotherColumn: TcxGridColumn;
  ProjectDaysColumn: TcxGridColumn;
begin
  if not(datChangeLog.Active) then exit;

	Edit := Sender as TcxCustomEdit;
	Edit.PostEditValue; // To 'stick' the new value in the active cell
	View := grdChangeLog.FocusedView as TcxGridDBTableView;
	AnotherColumn := View.GetColumnByFieldName('InstallCompleteAdj');
  ProjectDaysColumn := View.GetColumnByFieldName('ProjectInstallCompleteAdj');
  FCompleteDays := GetAdjustDays(FStartDate, Edit.EditValue, StrToIntDef(VarToStr(ProjectDaysColumn.EditValue),0)-1);
  FCompleteDate := StrToDate(VarToStr(Edit.EditValue));

	if VarIsNull(Edit.EditValue) then
		View.DataController.SetEditValue(AnotherColumn.Index, '', evsValue)
	else
		View.DataController.SetEditValue(AnotherColumn.Index, (FCompleteDays), evsValue);
end;

procedure TfrmJobScheduleDatesChangeLog.btvChangeLogInstallStartDatePropertiesEditValueChanged(
  Sender: TObject);
var
	Edit: TcxCustomEdit;
	View: TcxGridDBTableView;
	AnotherColumn: TcxGridColumn;
  ProjectDaysColumn: TcxGridColumn;
begin
  if not(datChangeLog.Active) then exit;

	Edit := Sender as TcxCustomEdit;
	Edit.PostEditValue; // To 'stick' the new value in the active cell
	View := grdChangeLog.FocusedView as TcxGridDBTableView;
	AnotherColumn := View.GetColumnByFieldName('InstallStartAdj');
  ProjectDaysColumn := View.GetColumnByFieldName('ProjectInstallStartAdj');
  FStartDays := GetAdjustDays(FDeliveryDate, Edit.EditValue, StrToIntDef(VarToStr(ProjectDaysColumn.EditValue),0));
  FStartDate := StrToDate(VarToStr(Edit.EditValue));

	if VarIsNull(Edit.EditValue) then
		View.DataController.SetEditValue(AnotherColumn.Index, '', evsValue)
	else
		View.DataController.SetEditValue(AnotherColumn.Index, (FStartDays), evsValue);
end;

procedure TfrmJobScheduleDatesChangeLog.btvChangeLogMaterialDeliveryDatePropertiesEditValueChanged(
  Sender: TObject);
var
	Edit: TcxCustomEdit;
	View: TcxGridDBTableView;
	AnotherColumn: TcxGridColumn;
  ProjectDaysColumn: TcxGridColumn;
begin
  if not(datChangeLog.Active) then exit;

	Edit := Sender as TcxCustomEdit;
	Edit.PostEditValue; // To 'stick' the new value in the active cell
	View := grdChangeLog.FocusedView as TcxGridDBTableView;
	AnotherColumn := View.GetColumnByFieldName('MaterialDeliveryAdj');
  ProjectDaysColumn := View.GetColumnByFieldName('ProjectMaterialDeliveryAdj');
  FDeliveryDays := GetAdjustDays(FReceivedDate, Edit.EditValue, StrToIntDef(VarToStr(ProjectDaysColumn.EditValue),0));
  FDeliveryDate := StrToDate(VarToStr(Edit.EditValue));

	if VarIsNull(Edit.EditValue) then
		View.DataController.SetEditValue(AnotherColumn.Index, '', evsValue)
	else
		View.DataController.SetEditValue(AnotherColumn.Index, (FDeliveryDays), evsValue);
end;

procedure TfrmJobScheduleDatesChangeLog.btvChangeLogMaterialReceivedDatePropertiesEditValueChanged(
  Sender: TObject);
var
	Edit: TcxCustomEdit;
	View: TcxGridDBTableView;
	AnotherColumn: TcxGridColumn;
  ProjectDaysColumn: TcxGridColumn;
begin
  if not(datChangeLog.Active) then exit;

	Edit := Sender as TcxCustomEdit;
	Edit.PostEditValue; // To 'stick' the new value in the active cell
	View := grdChangeLog.FocusedView as TcxGridDBTableView;
	AnotherColumn := View.GetColumnByFieldName('MaterialReceivedAdj');
  ProjectDaysColumn := View.GetColumnByFieldName('ProjectMaterialReceivedAdj');
  FReceivedDays := GetAdjustDays(FCommittedDate, Edit.EditValue, StrToIntDef(VarToStr(ProjectDaysColumn.EditValue),0));
  FReceivedDate := StrToDate(VarToStr(Edit.EditValue));

	if VarIsNull(Edit.EditValue) then
		View.DataController.SetEditValue(AnotherColumn.Index, '', evsValue)
	else
		View.DataController.SetEditValue(AnotherColumn.Index, (FReceivedDays), evsValue);

end;

procedure TfrmJobScheduleDatesChangeLog.btvChangeLogProductLineIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr((ARecord.DisplayTexts[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmJobScheduleDatesChangeLog.datChangeLogAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount = 0 then
    GetDaysFromSchedule
  else
  begin
    FReceivedDays := DataSet.FieldByName('MaterialReceivedAdj').AsInteger;
    FDeliveryDays := DataSet.FieldByName('MaterialDeliveryAdj').AsInteger;
    FStartDays := DataSet.FieldByName('InstallStartAdj').AsInteger;
    FCompleteDays := DataSet.FieldByName('InstallCompleteAdj').AsInteger;

    FReceivedDate := DataSet.FieldByName('MaterialReceivedDate').AsDateTime;
    FDeliveryDate := DataSet.FieldByName('MaterialDeliveryDate').AsDateTime;
    FStartDate := DataSet.FieldByName('InstallStartDate').AsDateTime;
    FCompleteDate := DataSet.FieldByName('InstallCompleteDate').AsDateTime;
  end;
end;

procedure TfrmJobScheduleDatesChangeLog.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updJobSchedule.ParamByName('JobID').AsInteger := DataSet.FieldByName('JobID').AsInteger;
  updJobSchedule.ParamByName('ProductLineID').AsInteger := FProductLineID;
  updJobSchedule.Execute();
end;

procedure TfrmJobScheduleDatesChangeLog.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('ProjectID').AsInteger := datJobInfo.FieldByName('ProjectID').AsInteger;
  DataSet.FieldByName('ProductLineID').AsInteger := FProductLineID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;

  qryProjectSchedule.Close;
  qryProjectSchedule.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  qryProjectSchedule.ParamByName('ProductLineID').AsInteger := FProductLineID;
  qryProjectSchedule.Open();

  DataSet.FieldByName('ProjectMaterialReceivedAdj').AsInteger := qryProjectSchedule.FieldByName('MaterialReceived').AsInteger;
  DataSet.FieldByName('ProjectMaterialDeliveryAdj').AsInteger := qryProjectSchedule.FieldByName('MaterialDelivery').AsInteger;
  DataSet.FieldByName('ProjectInstallStartAdj').AsInteger := qryProjectSchedule.FieldByName('InstallStart').AsInteger;
  DataSet.FieldByName('ProjectInstallCompleteAdj').AsInteger := qryProjectSchedule.FieldByName('InstallComplete').AsInteger;
  qryProjectSchedule.Close;

  qryActuals.Close;
  qryActuals.ParamByName('JobID').AsInteger := DataSet.FieldByName('JobID').AsInteger;
  qryActuals.ParamByName('ProductLineID').AsInteger := FProductLineID;
  qryActuals.Open();

  if not(qryActuals.FieldByName('MaterialReceivedActual').IsNull) then
    DataSet.FieldByName('MaterialReceivedActual').AsDateTime := qryActuals.FieldByName('MaterialReceivedActual').AsDateTime;
  if not(qryActuals.FieldByName('MaterialDeliveryActual').IsNull) then
    DataSet.FieldByName('MaterialDeliveryActual').AsDateTime := qryActuals.FieldByName('MaterialDeliveryActual').AsDateTime;
  if not(qryActuals.FieldByName('InstallStartActual').IsNull) then
    DataSet.FieldByName('InstallStartActual').AsDateTime := qryActuals.FieldByName('InstallStartActual').AsDateTime;
  if not(qryActuals.FieldByName('InstallCompleteActual').IsNull) then
    DataSet.FieldByName('InstallCompleteActual').AsDateTime := qryActuals.FieldByName('InstallCompleteActual').AsDateTime;
  qryActuals.Close;

  qrySchedule.Close;
  qrySchedule.ParamByName('JobID').AsInteger := DataSet.FieldByName('JobID').AsInteger;
  qrySchedule.ParamByName('ProductLineID').AsInteger := ProductLineID;
  qrySchedule.Open();

	DataSet.FieldByName('MaterialReceivedDate').AsDateTime := qrySchedule.FieldByName('MaterialReceivedDate').AsDateTime;
	DataSet.FieldByName('MaterialReceivedAdj').AsInteger := qrySchedule.FieldByName('MaterialReceivedAdj').AsInteger;
	DataSet.FieldByName('MaterialDeliveryDate').AsDateTime := qrySchedule.FieldByName('MaterialDeliveryDate').AsDateTime;
	DataSet.FieldByName('MaterialDeliveryAdj').AsInteger := qrySchedule.FieldByName('MaterialDeliveryAdj').AsInteger;
	DataSet.FieldByName('InstallStartDate').AsDateTime := qrySchedule.FieldByName('InstallStartDate').AsDateTime;
	DataSet.FieldByName('InstallStartAdj').AsInteger := qrySchedule.FieldByName('InstallStartAdj').AsInteger;
	DataSet.FieldByName('InstallCompleteDate').AsDateTime := qrySchedule.FieldByName('InstallCompleteDate').AsDateTime;
	DataSet.FieldByName('InstallCompleteAdj').AsInteger := qrySchedule.FieldByName('InstallCompleteAdj').AsInteger;

  qrySchedule.Close;
end;

procedure TfrmJobScheduleDatesChangeLog.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Committed_Delivery_Date').IsNull then
    FCommittedDate := DataSet.FieldByName('Customer_Expected_Delivery').AsDateTime
  else
    FCommittedDate := DataSet.FieldByName('Committed_Delivery_Date').AsDateTime;
end;

procedure TfrmJobScheduleDatesChangeLog.edtCustomerExpectedDeliveryPropertiesEditValueChanged(
  Sender: TObject);
var
	Edit: TcxCustomEdit;
begin
  if not(datChangeLog.Active) then exit;

	Edit := Sender as TcxCustomEdit;
	Edit.PostEditValue; // To 'stick' the new value in the active cell

  FCommittedDate := Edit.EditValue;
end;

procedure TfrmJobScheduleDatesChangeLog.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datJobInfo.State in [dsInsert, dsEdit]) or
      (datChangeLog.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datJobInfo.State in [dsInsert, dsEdit]) then datJobInfo.Post;
      if (datChangeLog.State in [dsInsert, dsEdit]) then datChangeLog.Post;
    end;
  end;
end;

procedure TfrmJobScheduleDatesChangeLog.FormShow(Sender: TObject);
begin
  qryProductLine.Close;
  qryProductLine.ParamByName('JobID').AsInteger := FJobID;
  qryProductLine.Open();

  qryProductLine.Locate('ID',FProductLineID,[]);

  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := FJobID;
  datJobInfo.Open();

  datChangeLog.Close;
  datChangeLog.ParamByName('JobID').AsInteger := FJobID;
  datChangeLog.Open();
  datChangeLog.Insert;
end;

function TfrmJobScheduleDatesChangeLog.GetAdjustDays(const aBaseDate,
  aInputDate: TDateTime; aProjectDays: integer): integer;
begin
  Result := 0;
  qryDaysBetween.Close;
  qryDaysBetween.ParamByName('BaseDate').AsDateTime := aBaseDate;
  qryDaysBetween.ParamByName('InputDate').AsDateTime := aInputDate;
  qryDaysBetween.ParamByName('ProjectDays').AsInteger := aProjectDays;
  qryDaysBetween.Open();
  if qryDaysBetween.RecordCount = 1 then
    Result := qryDaysBetween.FieldByName('DaysDiff').AsInteger;
  qryDaysBetween.Close;
end;

function TfrmJobScheduleDatesChangeLog.GetDaysDiff(const aStartDate,
  aEndDate: TDateTime): integer;
begin
  Result := 0;
  qryDaysDiff.Close;
  qryDaysDiff.ParamByName('StartDate').AsDateTime := aStartDate;
  qryDaysDiff.ParamByName('EndDate').AsDateTime := aEndDate;
  qryDaysDiff.Open();
  if qryDaysDiff.RecordCount = 1 then
    Result := qryDaysDiff.FieldByName('DaysDiff').AsInteger;
  qryDaysDiff.Close;
end;

procedure TfrmJobScheduleDatesChangeLog.GetDaysFromSchedule;
begin
  qryGetScheduleDays.Close;
  qryGetScheduleDays.ParamByName('JobID').AsInteger := FJobID;
  qryGetScheduleDays.ParamByName('ProductLineID').AsInteger := FProductLineID;
  qryGetScheduleDays.Open();
  if qryGetScheduleDays.RecordCount = 1 then
  begin
    FReceivedDays := qryGetScheduleDays.FieldByName('MaterialReceivedAdj').AsInteger;
    FDeliveryDays := qryGetScheduleDays.FieldByName('MaterialDeliveryAdj').AsInteger;
    FStartDays := qryGetScheduleDays.FieldByName('InstallStartAdj').AsInteger;
    FCompleteDays := qryGetScheduleDays.FieldByName('InstallCompleteAdj').AsInteger;
  end;
  qryGetScheduleDays.Close;
end;

function TfrmJobScheduleDatesChangeLog.GetOldDate(const aJobID,
  aProductLineID: integer; aReturnDate: String): TDateTime;
begin
  Result := 0;
  qryGetDate.Close;
  qryGetDate.ParamByName('JobID').AsInteger := aJobID;
  qryGetDate.ParamByName('ProductLineID').AsInteger := aProductLineID;
  qryGetDate.ParamByName('ReturnDate').AsString := aReturnDate;
  qryGetDate.Open();
  if qryGetDate.RecordCount = 1 then
    Result := qryGetDate.Fields[0].AsDateTime;
  qryGetDate.Close;
end;

end.
