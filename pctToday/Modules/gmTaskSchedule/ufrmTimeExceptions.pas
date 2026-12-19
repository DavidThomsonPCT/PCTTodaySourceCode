unit ufrmTimeExceptions;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxDataUtils,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxCurrencyEdit, cxTextEdit, cxCalendar, cxImageComboBox,
  cxDBLookupComboBox, System.Actions, Vcl.ActnList, cxContainer, cxLabel,
  dxCore, cxDateUtils, cxMaskEdit, cxDropDownEdit, cxCheckBox,
  cxEditRepositoryItems, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  System.StrUtils, Vcl.Grids, Vcl.DBGrids, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, dxUIAClasses;

type
  TfrmTimeExceptions = class(TForm)
    datTimeExceptions: TFDQuery;
    dsTimeExceptions: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    updExceptions: TFDCommand;
    cxEditRepository1: TcxEditRepository;
    cbCanApprove: TcxEditRepositoryCheckBoxItem;
    cbCannotApprove: TcxEditRepositoryCheckBoxItem;
    JvCaptionPanel1: TJvCaptionPanel;
    grdExceptions: TcxGrid;
    tvExceptions: TcxGridDBTableView;
    tvExceptionsUserID: TcxGridDBColumn;
    tvExceptionsScheduledHours: TcxGridDBColumn;
    tvExceptionsDateOfTask: TcxGridDBColumn;
    tvExceptionsTotalTimeOnTask: TcxGridDBColumn;
    tvExceptionsDateOfException: TcxGridDBColumn;
    tvExceptionsExceptionResolvedBy: TcxGridDBColumn;
    tvExceptionsExceptionResolvedDate: TcxGridDBColumn;
    tvExceptionsExceptionResolved: TcxGridDBColumn;
    tvExceptionsCanApprove: TcxGridDBColumn;
    lvExceptions: TcxGridLevel;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton3: TToolButton;
    tvExceptionsReason: TcxGridDBColumn;
    tvExceptionsDifference: TcxGridDBColumn;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton4: TToolButton;
    btnAdmin: TToolButton;
    qryAllowOvertime: TFDQuery;
    datTimeExceptionsUserID: TStringField;
    datTimeExceptionsDateOfTask: TSQLTimeStampField;
    datTimeExceptionsTotalTimeOnTask: TFloatField;
    datTimeExceptionsScheduledHours: TBCDField;
    datTimeExceptionsDateOfException: TSQLTimeStampField;
    datTimeExceptionsExceptionResolvedBy: TWideStringField;
    datTimeExceptionsExceptionResolvedDate: TSQLTimeStampField;
    datTimeExceptionsExceptionResolved: TBooleanField;
    datTimeExceptionsCanApprove: TBooleanField;
    datTimeExceptionsReason: TStringField;
    datTimeExceptionsTheDifference: TFloatField;
    tvExceptionsPCTOfficeSchedule: TcxGridDBColumn;
    datTimeExceptionsPCTOfficeSchedule: TWideStringField;
    datTimeExceptionsID: TLargeintField;
    datTimeExceptionsEmployeeStatus: TStringField;
    procedure FormShow(Sender: TObject);
    procedure tvExceptionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure tvExceptionsExceptionResolvedGetProperties(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure tvExceptionsStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvExceptionsDblClick(Sender: TObject);
    procedure cbCanApprovePropertiesEditValueChanged(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FUserID: string;
    procedure GetExceptions();
    function AllowOvertime(const aUserID: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property UserID: string read FUserID write FUserID;
  end;

var
  frmTimeExceptions: TfrmTimeExceptions;

implementation

{$R *.dfm}

uses udmTimeTracking, ufrmTimeTracker, uGridOperations;

procedure TfrmTimeExceptions.acCancelExecute(Sender: TObject);
begin
  datTimeExceptions.Cancel;
  if datTimeExceptions.ChangeCount > 0 then datTimeExceptions.CancelUpdates;
  tvExceptions.DataController.Groups.FullExpand;
end;

procedure TfrmTimeExceptions.acSaveExecute(Sender: TObject);
begin
  if datTimeExceptions.State in [dsEdit] then datTimeExceptions.Post;
  datTimeExceptions.DisableControls;
  datTimeExceptions.First;
  while not datTimeExceptions.eof do
  begin
    if datTimeExceptions.FieldByName('ExceptionResolved').AsBoolean then
    begin
      datTimeExceptions.Edit;
      datTimeExceptions.FieldByName('ExceptionResolvedDate').AsDateTime := Now;
      datTimeExceptions.FieldByName('ExceptionResolvedBy').AsString := FUserID;
      datTimeExceptions.Post;
      updExceptions.ParamByName('UserID').AsString := datTimeExceptions.FieldByName('UserID').AsString;
      updExceptions.ParamByName('DateOfException').AsDateTime := datTimeExceptions.FieldByName('DateOfTask').AsDateTime;
      updExceptions.ParamByName('ExceptionResolvedDate').AsDateTime := Now;
      updExceptions.ParamByName('ExceptionResolvedBy').AsString := FUserID;
      updExceptions.Execute();
    end
    else
    begin
      datTimeExceptions.Edit;
      datTimeExceptions.FieldByName('ExceptionResolvedDate').Clear;
      datTimeExceptions.FieldByName('ExceptionResolvedBy').Clear;
      datTimeExceptions.Post;
    end;

    datTimeExceptions.Next;
  end;
  GetExceptions();
  tvExceptions.DataController.Groups.FullExpand;
  datTimeExceptions.EnableControls;
end;

procedure TfrmTimeExceptions.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datTimeExceptions.Active and
      ((datTimeExceptions.State in [dsEdit, dsInsert]) or (datTimeExceptions.ChangeCount >0));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmTimeExceptions.AllowOvertime(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowOvertime.Close;
  qryAllowOvertime.ParamByName('UserID').AsString := aUserID;
  qryAllowOvertime.Open();
  if qryAllowOvertime.RecordCount = 1 then
  begin
    Result := qryAllowOvertime.FieldByName('allowOvertime').AsBoolean;
  end;
  qryAllowOvertime.Close;
end;

procedure TfrmTimeExceptions.cbCanApprovePropertiesEditValueChanged(
  Sender: TObject);
var
  Edit: TcxCheckBox;
  Value: Double;
  View: TcxGridDBTableView;
  AnotherColumn: TcxGridColumn;
begin
  Edit := Sender as TcxCheckBox;
  if Edit.Checked then
  begin
    Value := Edit.EditValue;
    Edit.PostEditValue; // To 'stick' the new value in the active cell
    View := grdExceptions.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('ExceptionResolvedBy');
    View.DataController.SetEditValue(AnotherColumn.Index, FUserID, evsValue);
    AnotherColumn := View.GetColumnByFieldName('ExceptionResolvedDate');
    View.DataController.SetEditValue(AnotherColumn.Index, Now, evsValue);
  end
  else
  begin
    Value := Edit.EditValue;
    Edit.PostEditValue; // To 'stick' the new value in the active cell
    View := grdExceptions.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('ExceptionResolvedBy');
    View.DataController.SetEditValue(AnotherColumn.Index, NULL, evsValue);
    AnotherColumn := View.GetColumnByFieldName('ExceptionResolvedDate');
    View.DataController.SetEditValue(AnotherColumn.Index, NULL, evsValue);
  end;
end;

procedure TfrmTimeExceptions.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmTimeExceptions.FormShow(Sender: TObject);
begin
  GetExceptions();
  btnAdmin.Enabled := AllowOvertime(FUserID);
  tvExceptions.DataController.Groups.FullExpand;
  SaveGridtoRegistry(tvExceptions);
end;

procedure TfrmTimeExceptions.GetExceptions();
begin
  datTimeExceptions.Close;
  datTimeExceptions.Open();
end;

procedure TfrmTimeExceptions.tvExceptionsDblClick(Sender: TObject);
var
  frmTimeTracker: TfrmTimeTracker;
  iRecordID: integer;
  dtDateOfTask: TDateTime;
  sUserID: String;
begin
  inherited;
//  LaunchReports('gmTaskSchedule.exe');

  if tvExceptions.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvExceptions.Controller.SelectedRecords[0].RecordIndex;
  dtDateOfTask := StrToDate(VarToStr(tvExceptions.DataController.GetValue(iRecordID, tvExceptionsDateOfTask.Index)));
  sUserID := VarToStr(tvExceptions.DataController.GetValue(iRecordID, tvExceptionsUserID.Index));

  frmTimeTracker := TfrmTimeTracker.Create(Application);
  try
    frmTimeTracker.UserID := FUserID;
    frmTimeTracker.ExceptionUserID := sUserID;
    frmTimeTracker.DateOfTask := dtDateOfTask;
    frmTimeTracker.ShowModal;
  finally
    frmTimeTracker.Release;
    GetExceptions();
    tvExceptions.DataController.Groups.FullExpand;
  end;
end;

procedure TfrmTimeExceptions.tvExceptionsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvExceptionsExceptionResolved) then
    AAllow := True;
end;

procedure TfrmTimeExceptions.tvExceptionsExceptionResolvedGetProperties(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  if (ARecord.Values[tvExceptionsCanApprove.Index] = 'true') and (btnAdmin.Down) then
    AProperties := cbCanApprove.Properties
  else
    AProperties := cbCannotApprove.Properties;
end;

procedure TfrmTimeExceptions.tvExceptionsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CanApprove: TcxCustomGridTableItem;
begin
  CanApprove := (Sender as TcxGridDBTableView).GetColumnByFieldName('CanApprove');
  if (CanApprove <> nil) and
     (ContainsText(VarToStr(ARecord.Values[CanApprove.Index]),'true')) then
    aStyle := dmTimeTracking.styCanApprove;
end;

end.
