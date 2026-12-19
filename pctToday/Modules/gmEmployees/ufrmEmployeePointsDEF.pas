unit ufrmEmployeePointsDEF;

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
  TfrmEmployeePointsDEF = class(TForm)
    dsEmpPoints: TDataSource;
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
    edtReason: TcxDBLookupComboBox;
    Label2: TLabel;
    edtIssuedDate: TcxDBDateEdit;
    Label3: TLabel;
    Label4: TLabel;
    edtIssuedBy: TcxDBLookupComboBox;
    dsEmployee: TDataSource;
    edtPointValue: TcxDBTextEdit;
    Label7: TLabel;
    edtExpireDate: TcxDBDateEdit;
    datEmpPoints: TFDQuery;
    qryEmployees: TFDQuery;
    qryPoints: TFDQuery;
    qryEmployee: TFDQuery;
    mNotes: TcxDBMemo;
    Label8: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label9: TLabel;
    Label10: TLabel;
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
    procedure datEmpPointsNewRecord(DataSet: TDataSet);
    procedure edtIssuedDateExit(Sender: TObject);
    procedure datEmpPointsBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    FEmployeeID: integer;
    FUserID: String;
    FID: integer;
    function GetUserIDEmployeeID(const aUserID: String): integer;
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmEmployeePointsDEF: TfrmEmployeePointsDEF;

implementation

{$R *.dfm}

uses udmEmployees;

{ TfrmEmployeePoints }

procedure TfrmEmployeePointsDEF.acCancelExecute(Sender: TObject);
begin
  datEmpPoints.Cancel;
  Close
end;

procedure TfrmEmployeePointsDEF.acNewExecute(Sender: TObject);
begin
  if datEmpPoints.State in [dsEdit, dsinsert] then datEmpPoints.Post;
  datEmpPoints.Insert;
end;

procedure TfrmEmployeePointsDEF.acSaveExecute(Sender: TObject);
begin
  if datEmpPoints.State in [dsEdit, dsinsert] then datEmpPoints.Post;
end;

procedure TfrmEmployeePointsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datEmpPoints.Active and (datEmpPoints.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmEmployeePointsDEF.datEmpPointsBeforePost(DataSet: TDataSet);
begin
  if (not(DataSet.FieldByName('IssuedDate').IsNull)) and
      (DataSet.FieldByName('ExpireDate').IsNull) then
  begin
    DataSet.FieldByName('ExpireDate').AsDateTime :=
        IncMonth(DataSet.FieldByName('IssuedDate').AsDateTime,
          qryPoints.FieldByName('ExpireMonths').AsInteger);
  end;
end;

procedure TfrmEmployeePointsDEF.datEmpPointsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('IssuedBy').AsInteger := GetUserIDEmployeeID(FUserID);
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEmployeePointsDEF.edtIssuedDateExit(Sender: TObject);
begin
  if (not(datEmpPoints.FieldByName('IssuedDate').IsNull)) and
      (datEmpPoints.FieldByName('ExpireDate').IsNull) then
  begin
    if not(datEmpPoints.State in [dsInsert, dsEdit]) then datEmpPoints.Edit;
    datEmpPoints.FieldByName('ExpireDate').AsDateTime :=
        IncMonth(datEmpPoints.FieldByName('IssuedDate').AsDateTime,
          qryPoints.FieldByName('ExpireMonths').AsInteger);
  end;
end;

procedure TfrmEmployeePointsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datEmpPoints.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datEmpPoints.Post
    else
      datEmpPoints.Cancel;
  end;
end;

procedure TfrmEmployeePointsDEF.FormShow(Sender: TObject);
begin
  qryPoints.Close;
  qryPoints.Open;

  qryEmployees.Close;
  qryEmployees.Open;

  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  datEmpPoints.Close;
  datEmpPoints.ParamByName('ID').Value := FID;
  datEmpPoints.Open;
//  if datEmpPoints.RecordCount = 0 then datEmpPoints.Insert;
end;

function TfrmEmployeePointsDEF.GetUserIDEmployeeID(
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

end.
