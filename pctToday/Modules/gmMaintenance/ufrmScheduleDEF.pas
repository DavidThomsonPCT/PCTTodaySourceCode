unit ufrmScheduleDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxImage, cxCurrencyEdit, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxMemo, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, Data.Win.ADODB,
  System.Actions, Vcl.ActnList, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.Grids, Vcl.DBGrids, JvLabel, JvDBControls, cxVariants, cxDataUtils,
  DateUtils, Vcl.ExtDlgs, cxHyperLinkEdit;

type
  TfrmScheduleDEF = class(TForm)
    pnlEquipment: TJvCaptionPanel;
    pnlSchedule: TJvCaptionPanel;
    grdTasks: TcxGrid;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    Label3: TLabel;
    Label4: TLabel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    edtLoggedBy: TcxDBTextEdit;
    Label2: TLabel;
    Label5: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    Label6: TLabel;
    mNotes: TcxDBMemo;
    datMaintenanceItem: TADODataSet;
    dsMaintenanceItem: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryEquipment: TADODataSet;
    dsEquipment: TDataSource;
    edtDept: TcxDBTextEdit;
    edtName: TcxDBTextEdit;
    Label1: TLabel;
    Label7: TLabel;
    edtStartDate: TcxDBDateEdit;
    cbFrequency: TcxDBComboBox;
    insNewSchedule: TADOCommand;
    datMaintenanceTasks: TADODataSet;
    dsMaintenanceTasks: TDataSource;
    tvTasksID: TcxGridDBColumn;
    tvTasksMaintenanceItemID: TcxGridDBColumn;
    tvTasksCompleteDate: TcxGridDBColumn;
    tvTasksCompleteBy: TcxGridDBColumn;
    tvTasksTimeTaken: TcxGridDBColumn;
    tvTasksComments: TcxGridDBColumn;
    tvTasksLoggedBy: TcxGridDBColumn;
    tvTasksLoggedDate: TcxGridDBColumn;
    edtMaintenanceItem: TcxDBTextEdit;
    Label8: TLabel;
    tvTasksScheduledDate: TcxGridDBColumn;
    qryHasOpenTask: TADODataSet;
    tvTasksImagePath: TcxGridDBColumn;
    pmImage: TPopupMenu;
    AddImage1: TMenuItem;
    OpenPictureDialog1: TOpenPictureDialog;
    updImagePath: TADOCommand;
    ClearImage1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datMaintenanceItemNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datMaintenanceTasksNewRecord(DataSet: TDataSet);
    procedure datMaintenanceItemAfterPost(DataSet: TDataSet);
    procedure tvTasksCompleteDatePropertiesEditValueChanged(Sender: TObject);
    procedure datMaintenanceTasksAfterPost(DataSet: TDataSet);
    procedure AddImage1Click(Sender: TObject);
    procedure ClearImage1Click(Sender: TObject);
    procedure tvTasksImagePathGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
  private
    FItemID: integer;
    FUserID: String;
    FScheduleID: integer;
    FEquipmentID: integer;
    procedure GetItem(const aItemID: integer);
    procedure GetTasks(const aItemID: integer);
    procedure CreateInitialTask;
    procedure CreateCompleteTask;
    function HasOpenTask(const aItemID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property EquipmentID: integer read FEquipmentID write FEquipmentID;
    property ItemID: integer read FItemID write FItemID;
    property UserID: String read FUserID write FUserID;
    property ScheduleID: integer read FScheduleID write FScheduleID;
  end;

var
  frmScheduleDEF: TfrmScheduleDEF;

implementation

uses ufrmMaintenance, udmMaintenance, uGasBinder, ufrmMaintAddItem;

{$R *.dfm}

procedure TfrmScheduleDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datMaintenanceItem.Cancel;
  datMaintenanceTasks.Cancel;
end;

procedure TfrmScheduleDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datMaintenanceItem.State in [dsEdit, dsinsert] then datMaintenanceItem.Post;
  if datMaintenanceTasks.State in [dsEdit, dsinsert] then datMaintenanceTasks.Post;
  GetItem(FItemID);
end;

procedure TfrmScheduleDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    (datMaintenanceItem.Active and (datMaintenanceItem.State in [dsEdit, dsinsert])) or
    (datMaintenanceTasks.Active and (datMaintenanceTasks.State in [dsEdit, dsinsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmScheduleDEF.AddImage1Click(Sender: TObject);
var
  iRecordID, iID: integer;
begin
  Screen.Cursor := crSQLWait;
  if tvTasks.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvTasks.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvTasks.DataController.GetValue(iRecordID, tvTasksID.Index)),0);

  if OpenPictureDialog1.Execute then
  begin
    if FileExists(OpenPictureDialog1.FileName) then
    begin
      updImagePath.Parameters.ParamByName('ImagePath').Value := OpenPictureDialog1.FileName;
      updImagePath.Parameters.ParamByName('ID').Value := iID;
      updImagePath.Execute;
      GetTasks(FItemID);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmScheduleDEF.ClearImage1Click(Sender: TObject);
var
  iRecordID, iID: integer;
begin
  Screen.Cursor := crSQLWait;
  if tvTasks.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvTasks.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvTasks.DataController.GetValue(iRecordID, tvTasksID.Index)),0);

  updImagePath.Parameters.ParamByName('ID').Value := iID;
  updImagePath.Execute;
  GetTasks(FItemID);

  Screen.Cursor := crDefault;
end;

procedure TfrmScheduleDEF.CreateCompleteTask;
begin
  if not(datMaintenanceTasks.FieldByName('CompleteDate').IsNull) and not(HasOpenTask(FItemID)) then
  begin
    insNewSchedule.Parameters.ParamByName('ItemID').Value := FItemID;
    insNewSchedule.Parameters.ParamByName('UserID').Value := FUserID;
    insNewSchedule.Execute;
  end;
end;

procedure TfrmScheduleDEF.CreateInitialTask;
begin
  if (Length(datMaintenanceItem.FieldByName('Frequency').AsString) > 0) and
      not(datMaintenanceItem.FieldByName('StartDate').IsNull) then
  begin
    if not(datMaintenanceTasks.Active) then GetTasks(FItemID);
    if datMaintenanceTasks.RecordCount = 0 then
    begin
      begin
        datMaintenanceTasks.Insert;
        datMaintenanceTasks.FieldByName('ScheduledDate').AsDateTime :=
          datMaintenanceItem.FieldByName('StartDate').AsDateTime;
        datMaintenanceTasks.Post;
      end;
    end
  end;
end;

procedure TfrmScheduleDEF.datMaintenanceItemAfterPost(DataSet: TDataSet);
begin
  FItemID := DataSet.FieldByName('ID').AsInteger;
  CreateInitialTask;
end;

procedure TfrmScheduleDEF.datMaintenanceItemNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('EquipmentID').AsInteger := FEquipmentID;
  Dataset.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmScheduleDEF.datMaintenanceTasksAfterPost(DataSet: TDataSet);
begin
  CreateCompleteTask;
end;

procedure TfrmScheduleDEF.datMaintenanceTasksNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('MaintenanceItemID').AsInteger := FItemID;
  Dataset.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmScheduleDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datMaintenanceItem.State in [dsInsert, dsEdit]) or
      (datMaintenanceTasks.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datMaintenanceItem.State in [dsInsert, dsEdit] then datMaintenanceItem.Post;
      if datMaintenanceTasks.State in [dsInsert, dsEdit] then datMaintenanceTasks.Post;
    end;
  end;
end;

procedure TfrmScheduleDEF.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  GetItem(FItemID);
end;

procedure TfrmScheduleDEF.GetItem(const aItemID: integer);
begin
  datMaintenanceItem.Close;
  datMaintenanceItem.Parameters.ParamByName('ItemID').Value := aItemID;
  datMaintenanceItem.Open;

  if datMaintenanceItem.RecordCount > 0 then
    GetTasks(datMaintenanceItem.FieldByName('ID').AsInteger);

  qryEquipment.Close;
  qryEquipment.Parameters.ParamByName('EquipmentID').Value := FEquipmentID;
  qryEquipment.Open;
end;

procedure TfrmScheduleDEF.GetTasks(const aItemID: integer);
begin
  datMaintenanceTasks.Close;
  datMaintenanceTasks.Parameters.ParamByName('MaintenanceItemID').Value := aItemID;
  datMaintenanceTasks.Open;
end;

function TfrmScheduleDEF.HasOpenTask(const aItemID: integer): boolean;
begin
  Result := False;
  qryHasOpenTask.Close;
  qryHasOpenTask.Parameters.ParamByName('ItemID').Value := aItemID;
  qryHasOpenTask.Open;
  if qryHasOpenTask.RecordCount = 1 then
    Result := qryHasOpenTask.FieldByName('HasOpenTask').AsInteger = 1;
  qryHasOpenTask.Close;
end;

procedure TfrmScheduleDEF.tvTasksCompleteDatePropertiesEditValueChanged(
  Sender: TObject);
var
	Edit: TcxCustomEdit;
	View: TcxGridDBTableView;
	AnotherColumn: TcxGridColumn;
begin
  if not(datMaintenanceTasks.Active) then exit;
	Edit := Sender as TcxCustomEdit;
	Edit.PostEditValue; // To 'stick' the new value in the active cell
	View := grdTasks.FocusedView as TcxGridDBTableView;
	AnotherColumn := View.GetColumnByFieldName('CompleteBy');
  if VarIsNull(Edit.EditValue) then
  	View.DataController.SetEditValue(AnotherColumn.Index, '', evsValue)
  else
	  View.DataController.SetEditValue(AnotherColumn.Index, FUserID, evsValue);
end;

procedure TfrmScheduleDEF.tvTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvTasksCompleteDate) or
      (AItem = tvTasksTimeTaken) or
       (AItem = tvTasksComments) or
        (AItem = tvTasksImagePath) then
    AAllow := True;
end;

procedure TfrmScheduleDEF.tvTasksImagePathGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := ExtractFileName(AText);
end;

end.
