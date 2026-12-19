unit ufrmEmployeeWarningsDEF;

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
  FireDAC.Comp.Client, cxMemo;

type
  TfrmEmployeeWarningsDEF = class(TForm)
    dsEmpWarning: TDataSource;
    pnlToolBar: TPanel;
    dsEmployees: TDataSource;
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
    pnlEmpPoints: TJvCaptionPanel;
    Label1: TLabel;
    edtIssuedDate: TcxDBDateEdit;
    Label3: TLabel;
    Label4: TLabel;
    edtIssuedBy: TcxDBLookupComboBox;
    dsEmployee: TDataSource;
    Label5: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    edtLoggedby: TcxDBTextEdit;
    Label6: TLabel;
    Label7: TLabel;
    edtExpireDate: TcxDBDateEdit;
    datEmpWarning: TFDQuery;
    qryEmployees: TFDQuery;
    qryEmployee: TFDQuery;
    mNotes: TcxDBMemo;
    Label8: TLabel;
    Label2: TLabel;
    edtWarningTypeID: TcxDBLookupComboBox;
    qryWarningTypes: TFDQuery;
    dsWarningTypes: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtIssuedDateExit(Sender: TObject);
    procedure datEmpWarningNewRecord(DataSet: TDataSet);
    procedure datEmpWarningBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    FEmployeeID: integer;
    FUserID: String;
    FID: integer;
    procedure SetEmployeeID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetID(const Value: integer);
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property EmployeeID: integer read FEmployeeID write SetEmployeeID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmEmployeeWarningsDEF: TfrmEmployeeWarningsDEF;

implementation

{$R *.dfm}

uses udmEmployees;

{ TfrmEmployeePoints }

procedure TfrmEmployeeWarningsDEF.acCancelExecute(Sender: TObject);
begin
  datEmpWarning.Cancel;
  Close
end;

procedure TfrmEmployeeWarningsDEF.acNewExecute(Sender: TObject);
begin
  if datEmpWarning.State in [dsEdit, dsinsert] then datEmpWarning.Post;
  datEmpWarning.Insert;
end;

procedure TfrmEmployeeWarningsDEF.acSaveExecute(Sender: TObject);
begin
  if datEmpWarning.State in [dsEdit, dsinsert] then datEmpWarning.Post;
end;

procedure TfrmEmployeeWarningsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datEmpWarning.Active and (datEmpWarning.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmEmployeeWarningsDEF.datEmpWarningBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('IssuedBy').AsString) = 0 then
  begin
    MessageDlg('Issued By cannot be blank.', mtError, [mbOK], 0);
    Abort;
    edtIssuedBy.SetFocus;
  end;

  if DataSet.FieldByName('IssuedDate').IsNull then
  begin
    MessageDlg('Please enter an Issued Date.', mtError, [mbOK], 0);
    Abort;
    edtIssuedDate.SetFocus;
  end;
end;

procedure TfrmEmployeeWarningsDEF.datEmpWarningNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEmployeeWarningsDEF.edtIssuedDateExit(Sender: TObject);
begin
  if not(datEmpWarning.FieldByName('IssuedDate').IsNull) then
  begin
  datEmpWarning.FieldByName('ExpireDate').AsDateTime :=
    datEmpWarning.FieldByName('IssuedDate').AsDateTime + 365;
  end;
end;

procedure TfrmEmployeeWarningsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datEmpWarning.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datEmpWarning.Post
    else
      datEmpWarning.Cancel;
  end;
end;

procedure TfrmEmployeeWarningsDEF.FormShow(Sender: TObject);
begin
  qryEmployees.Close;
  qryEmployees.Open;

  qryWarningTypes.Close;
  qryWarningTypes.Open;

  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  datEmpWarning.Close;
  datEmpWarning.ParamByName('ID').Value := FID;
  datEmpWarning.Open;
  if datEmpWarning.RecordCount = 0 then datEmpWarning.Insert;
end;

procedure TfrmEmployeeWarningsDEF.SetEmployeeID(const Value: integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmEmployeeWarningsDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmEmployeeWarningsDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
