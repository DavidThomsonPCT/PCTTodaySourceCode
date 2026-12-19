unit ufrmEvaluation;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, cxCurrencyEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmEvaluation = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsEval: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    pnlEval: TJvCaptionPanel;
    edtNotes: TcxDBMemo;
    Requirement: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    edtEmployeeName: TcxDBTextEdit;
    dsManagers: TDataSource;
    dsEmployee: TDataSource;
    Label3: TLabel;
    edtEvalTypeID: TcxDBLookupComboBox;
    edtEvalDate: TcxDBDateEdit;
    Label4: TLabel;
    Label5: TLabel;
    edtNextEvalDate: TcxDBDateEdit;
    datEval: TFDQuery;
    qryManagers: TFDQuery;
    qryEmployee: TFDQuery;
    cbEvalBy: TcxDBLookupComboBox;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FDQuery1BeforePost(DataSet: TDataSet);
    procedure datEvalNewRecord(DataSet: TDataSet);
  private
    FID: integer;
    FEmployeeID: integer;
    FManagerID: integer;
    FUserID: String;
    procedure SetID(const Value: integer);
    procedure SetEmployeeID(const Value: integer);
    procedure SetManagerID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property EmployeeID: integer read FEmployeeID write SetEmployeeID;
    property ManagerID: integer read FManagerID write SetManagerID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmEvaluation: TfrmEvaluation;

implementation

uses uGasBinder, udmManagerEmployees;

{$R *.dfm}

procedure TfrmEvaluation.acCancelExecute(Sender: TObject);
begin
  inherited;
  datEval.Cancel;
  Close;
end;

procedure TfrmEvaluation.acNewExecute(Sender: TObject);
begin
  inherited;
  if datEval.State in [dsEdit, dsInsert] then datEval.Post;
  datEval.Insert;
end;

procedure TfrmEvaluation.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datEval.State in [dsEdit, dsInsert] then datEval.Post;
end;

procedure TfrmEvaluation.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datEval.Active and (datEval.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmEvaluation.datEvalNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('EvalBy').AsInteger := FManagerID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEvaluation.FDQuery1BeforePost(DataSet: TDataSet);
begin
//  if Length(DataSet.FieldByName('Notes').AsString) = 0 then
//  begin
//    MessageDlg('Please enter some Notes.', mtError, [mbOK], 0);
//    edtNotes.SetFocus;
//    Abort;
//  end;
end;

procedure TfrmEvaluation.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datEval.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datEval.Post
    else
      datEval.Cancel;
  end;
end;

procedure TfrmEvaluation.FormShow(Sender: TObject);
begin
  inherited;
  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  qryManagers.Close;
  qryManagers.Open;

  dmManagerEmployees.qryEvalTypes.Close;
  dmManagerEmployees.qryEvalTypes.Open;

  datEval.Close;
  datEval.ParamByName('ID').Value := FID;
  datEval.Open;

  if FID = 0 then datEval.Insert;
end;

procedure TfrmEvaluation.SetEmployeeID(const Value: integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmEvaluation.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmEvaluation.SetManagerID(const Value: integer);
begin
  FManagerID := Value;
end;

procedure TfrmEvaluation.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



