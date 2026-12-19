unit ufrmEmployeeVerbalsDEF;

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
  FireDAC.Comp.Client, cxMemo, System.UITypes;

type
  TfrmEmployeeVerbalsDEF = class(TForm)
    dsEmpVerbals: TDataSource;
    pnlToolBar: TPanel;
    dsEmployees: TDataSource;
    dsPoints: TDataSource;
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
    datEmpVerbals: TFDQuery;
    qryEmployees: TFDQuery;
    qryPoints: TFDQuery;
    qryEmployee: TFDQuery;
    mNotes: TcxDBMemo;
    Label8: TLabel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtReasonPropertiesChange(Sender: TObject);
    procedure edtIssuedDateExit(Sender: TObject);
    procedure datEmpVerbalsNewRecord(DataSet: TDataSet);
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
  frmEmployeeVerbalsDEF: TfrmEmployeeVerbalsDEF;

implementation

{$R *.dfm}

uses udmEmployees;

{ TfrmEmployeePoints }

procedure TfrmEmployeeVerbalsDEF.acCancelExecute(Sender: TObject);
begin
  datEmpVerbals.Cancel;
  Close
end;

procedure TfrmEmployeeVerbalsDEF.acNewExecute(Sender: TObject);
begin
  if datEmpVerbals.State in [dsEdit, dsinsert] then datEmpVerbals.Post;
  datEmpVerbals.Insert;
end;

procedure TfrmEmployeeVerbalsDEF.acSaveExecute(Sender: TObject);
begin
  if datEmpVerbals.State in [dsEdit, dsinsert] then datEmpVerbals.Post;
end;

procedure TfrmEmployeeVerbalsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datEmpVerbals.Active and (datEmpVerbals.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmEmployeeVerbalsDEF.datEmpVerbalsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEmployeeVerbalsDEF.edtIssuedDateExit(Sender: TObject);
begin
  if not(datEmpVerbals.FieldByName('IssuedDate').IsNull) then
  begin
  datEmpVerbals.FieldByName('ExpireDate').AsDateTime :=
    datEmpVerbals.FieldByName('IssuedDate').AsDateTime + 365;
  end;
end;

procedure TfrmEmployeeVerbalsDEF.edtReasonPropertiesChange(Sender: TObject);
begin
  if datEmpVerbals.State in [dsinsert, dsEdit] then
  begin
    datEmpVerbals.FieldByName('ExpireDate').AsDateTime :=
      Now + qryPoints.FieldByName('ExpireDays').AsInteger;
  end;
end;

procedure TfrmEmployeeVerbalsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datEmpVerbals.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datEmpVerbals.Post
    else
      datEmpVerbals.Cancel;
  end;
end;

procedure TfrmEmployeeVerbalsDEF.FormShow(Sender: TObject);
begin
  qryPoints.Close;
  qryPoints.Open;

  qryEmployees.Close;
  qryEmployees.Open;

  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  datEmpVerbals.Close;
  datEmpVerbals.ParamByName('ID').Value := FID;
  datEmpVerbals.Open;
  if datEmpVerbals.RecordCount = 0 then datEmpVerbals.Insert;
end;

procedure TfrmEmployeeVerbalsDEF.SetEmployeeID(const Value: integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmEmployeeVerbalsDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmEmployeeVerbalsDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
