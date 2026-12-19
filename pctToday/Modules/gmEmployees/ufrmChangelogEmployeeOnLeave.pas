unit ufrmChangelogEmployeeOnLeave;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxContainer, cxCurrencyEdit,
  cxCalendar, cxTextEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxDBEdit, Vcl.StdCtrls, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxDBLookupComboBox, dxUIAClasses, System.UITypes;

type
  TfrmChangelogEmployeeOnLeave = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datOnLeaveDates: TFDQuery;
    qryEmployee: TFDQuery;
    dsOnLeaveDates: TDataSource;
    dsEmployee: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvChangelog: TcxGridDBTableView;
    lvChangelog: TcxGridLevel;
    grdChangelog: TcxGrid;
    Label1: TLabel;
    edtFullName: TcxDBTextEdit;
    Label2: TLabel;
    edtJobTitle: TcxDBTextEdit;
    Label5: TLabel;
    edtManager: TcxDBTextEdit;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogEmployeeID: TcxGridDBColumn;
    tvChangelogOnLeaveStartDate: TcxGridDBColumn;
    tvChangelogLoggedBy: TcxGridDBColumn;
    tvChangelogLoggedDate: TcxGridDBColumn;
    tvChangelogOnLeaveEndDate: TcxGridDBColumn;
    updOnLeaveDate: TFDCommand;
    procedure tvChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure datOnLeaveDatesNewRecord(DataSet: TDataSet);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datOnLeaveDatesBeforePost(DataSet: TDataSet);
    procedure datOnLeaveDatesAfterPost(DataSet: TDataSet);
  private
    FEmployeeID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmChangelogEmployeeOnLeave: TfrmChangelogEmployeeOnLeave;

implementation

{$R *.dfm}

uses udmEmployees;

procedure TfrmChangelogEmployeeOnLeave.acCancelExecute(Sender: TObject);
begin
  datOnLeaveDates.Cancel;
  datOnLeaveDates.Close;
  datOnLeaveDates.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  datOnLeaveDates.Open;
end;

procedure TfrmChangelogEmployeeOnLeave.acNewExecute(Sender: TObject);
begin
  if datOnLeaveDates.State in [dsEdit, dsInsert] then datOnLeaveDates.Post;
  datOnLeaveDates.Insert;
end;

procedure TfrmChangelogEmployeeOnLeave.acSaveExecute(Sender: TObject);
begin
  if datOnLeaveDates.State in [dsEdit, dsInsert] then datOnLeaveDates.Post;
end;

procedure TfrmChangelogEmployeeOnLeave.ActionManager1Update(
  Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datOnLeaveDates.Active and (datOnLeaveDates.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmChangelogEmployeeOnLeave.datOnLeaveDatesAfterPost(
  DataSet: TDataSet);
begin
  updOnLeaveDate.ParamByName('EmployeeID').AsInteger := DataSet.FieldByName('EmployeeID').AsInteger;
  updOnLeaveDate.Execute();
end;

procedure TfrmChangelogEmployeeOnLeave.datOnLeaveDatesBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('OnLeaveStartDate').IsNull then
  begin
    MessageDlg('Please entry an On Leave Start Date.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmChangelogEmployeeOnLeave.datOnLeaveDatesNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangelogEmployeeOnLeave.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datOnLeaveDates.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datOnLeaveDates.Post
    else
      datOnLeaveDates.Cancel;
  end;
end;

procedure TfrmChangelogEmployeeOnLeave.FormShow(Sender: TObject);
begin
  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qryEmployee.Open;

  datOnLeaveDates.Close;
  datOnLeaveDates.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  datOnLeaveDates.Open;
end;

procedure TfrmChangelogEmployeeOnLeave.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvChangelogLoggedBy) or
      (AItem = tvChangelogLoggedDate) or
       (AItem = tvChangelogEmployeeID) or
        (AItem = tvChangelogID) then
  AAllow := False;
end;

end.
