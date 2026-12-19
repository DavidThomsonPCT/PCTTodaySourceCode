unit ufrmEmployeeWaivedDEF;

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
  TfrmEmployeeWaivedDEF = class(TForm)
    dsEmpWaived: TDataSource;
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
    pnlEmpWaived: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    edtWaivedDate: TcxDBDateEdit;
    Label3: TLabel;
    Label4: TLabel;
    edtWaivedBy: TcxDBLookupComboBox;
    dsEmployee: TDataSource;
    datEmpWaived: TFDQuery;
    qryEmployees: TFDQuery;
    qryEmployee: TFDQuery;
    mNotes: TcxDBMemo;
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
    procedure datEmpWaivedNewRecord(DataSet: TDataSet);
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
  frmEmployeeWaivedDEF: TfrmEmployeeWaivedDEF;

implementation

{$R *.dfm}

uses udmEmployees;

{ TfrmEmployeeWaived }

procedure TfrmEmployeeWaivedDEF.acCancelExecute(Sender: TObject);
begin
  datEmpWaived.Cancel;
  Close
end;

procedure TfrmEmployeeWaivedDEF.acNewExecute(Sender: TObject);
begin
  if datEmpWaived.State in [dsEdit, dsinsert] then datEmpWaived.Post;
  datEmpWaived.Insert;
end;

procedure TfrmEmployeeWaivedDEF.acSaveExecute(Sender: TObject);
begin
  if datEmpWaived.State in [dsEdit, dsinsert] then datEmpWaived.Post;
end;

procedure TfrmEmployeeWaivedDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datEmpWaived.Active and (datEmpWaived.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmEmployeeWaivedDEF.datEmpWaivedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEmployeeWaivedDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datEmpWaived.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datEmpWaived.Post
    else
      datEmpWaived.Cancel;
  end;
end;

procedure TfrmEmployeeWaivedDEF.FormShow(Sender: TObject);
begin
  qryEmployees.Close;
  qryEmployees.Open;

  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  datEmpWaived.Close;
  datEmpWaived.ParamByName('ID').Value := FID;
  datEmpWaived.Open;
//  if datEmpWaived.RecordCount = 0 then datEmpWaived.Insert;
end;

function TfrmEmployeeWaivedDEF.GetUserIDEmployeeID(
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

procedure TfrmEmployeeWaivedDEF.SetEmployeeID(const Value: integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmEmployeeWaivedDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmEmployeeWaivedDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
