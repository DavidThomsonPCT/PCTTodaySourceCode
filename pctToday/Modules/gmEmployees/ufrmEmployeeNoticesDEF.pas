unit ufrmEmployeeNoticesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxDBLookupComboBox, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList, Datasnap.DBClient,
  Datasnap.Provider, cxContainer, cxTextEdit, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxDropDownEdit, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, Vcl.StdCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxMemo, System.UITypes, dxUIAClasses;

type
  TfrmEmployeeNoticesDEF = class(TForm)
    dsEmpNotices: TDataSource;
    pnlToolBar: TPanel;
    dsEmployees: TDataSource;
    dsNoticeTypes: TDataSource;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    edtFullName: TcxDBTextEdit;
    pnlEmpNotices: TJvCaptionPanel;
    Label1: TLabel;
    edtNoticeTypeID: TcxDBLookupComboBox;
    Label2: TLabel;
    edtIssuedDate: TcxDBDateEdit;
    Label3: TLabel;
    Label4: TLabel;
    edtIssuedBy: TcxDBLookupComboBox;
    dsEmployee: TDataSource;
    datEmpNotices: TFDQuery;
    qryEmployees: TFDQuery;
    qryNoticeTypes: TFDQuery;
    qryEmployee: TFDQuery;
    mNotes: TcxDBMemo;
    Label8: TLabel;
    Label6: TLabel;
    edtLoggedby: TcxDBTextEdit;
    Label5: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    qryUserEmployeeID: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datEmpNoticesNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    FEmployeeID: integer;
    FUserID: String;
    FID: integer;
    procedure SetEmployeeID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetID(const Value: integer);
    function GetUserIDEmployeeID(const aUserID: String): integer;
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property EmployeeID: integer read FEmployeeID write SetEmployeeID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmEmployeeNoticesDEF: TfrmEmployeeNoticesDEF;

implementation

{$R *.dfm}

uses udmEmployees;

{ TfrmEmployeeNotices }

procedure TfrmEmployeeNoticesDEF.acCancelExecute(Sender: TObject);
begin
  datEmpNotices.Cancel;
  Close
end;

procedure TfrmEmployeeNoticesDEF.acNewExecute(Sender: TObject);
begin
  if datEmpNotices.State in [dsEdit, dsinsert] then datEmpNotices.Post;
  datEmpNotices.Insert;
end;

procedure TfrmEmployeeNoticesDEF.acSaveExecute(Sender: TObject);
begin
  if datEmpNotices.State in [dsEdit, dsinsert] then datEmpNotices.Post;
end;

procedure TfrmEmployeeNoticesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datEmpNotices.Active and (datEmpNotices.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmEmployeeNoticesDEF.datEmpNoticesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('IssuedBy').AsInteger := GetUserIDEmployeeID(FUserID);
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEmployeeNoticesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datEmpNotices.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datEmpNotices.Post
    else
      datEmpNotices.Cancel;
  end;
end;

procedure TfrmEmployeeNoticesDEF.FormShow(Sender: TObject);
begin
  qryNoticeTypes.Close;
  qryNoticeTypes.Open;

  qryEmployees.Close;
  qryEmployees.Open;

  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  datEmpNotices.Close;
  datEmpNotices.ParamByName('ID').Value := FID;
  datEmpNotices.Open;
  if datEmpNotices.RecordCount = 0 then datEmpNotices.Insert;
end;

function TfrmEmployeeNoticesDEF.GetUserIDEmployeeID(
  const aUserID: String): integer;
begin
  Result := -1;
  qryUserEmployeeID.Close;
  qryUserEmployeeID.ParamByName('UserID').AsString := aUserID;
  qryUserEmployeeID.Open();
  if qryUserEmployeeID.RecordCount = 1 then
    Result := qryUserEmployeeID.FieldByName('ID').AsInteger;
  qryUserEmployeeID.Close;
end;

procedure TfrmEmployeeNoticesDEF.SetEmployeeID(const Value: integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmEmployeeNoticesDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmEmployeeNoticesDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
