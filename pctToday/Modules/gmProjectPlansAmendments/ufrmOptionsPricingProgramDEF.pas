unit ufrmOptionsPricingProgramDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit, cxDBEdit, cxMemo,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxTextEdit, cxLabel, System.UITypes,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid;

type
  TfrmOptionsPricingProgramDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlArchitectural: TJvCaptionPanel;
    datOptionsPricingProgram: TFDQuery;
    dsOptionsPricingProgram: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    mComments: TcxDBMemo;
    edtVersion: TcxDBCurrencyEdit;
    qryAlreadyExists: TFDQuery;
    qryNextVersion: TFDQuery;
    insPricing: TFDCommand;
    insProjectPlans: TFDCommand;
    procedure datOptionsPricingProgramNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datOptionsPricingProgramBeforePost(DataSet: TDataSet);
    procedure datOptionsPricingProgramAfterPost(DataSet: TDataSet);
  private
    FUserID: String;
    FProjectID: integer;
    FOptionsPricingID: integer;
    function AlreadyExists(const aProjectID, aVersion: integer): boolean;
    function GetNextVersion(const aProjectID: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property OptionsPricingID: integer read FOptionsPricingID write FOptionsPricingID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmOptionsPricingProgramDEF: TfrmOptionsPricingProgramDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments;

procedure TfrmOptionsPricingProgramDEF.acCancelExecute(Sender: TObject);
begin
  datOptionsPricingProgram.Cancel;
end;

procedure TfrmOptionsPricingProgramDEF.acNewExecute(Sender: TObject);
begin
  if datOptionsPricingProgram.State in [dsEdit, dsInsert] then datOptionsPricingProgram.Post;
  datOptionsPricingProgram.Insert;
end;

procedure TfrmOptionsPricingProgramDEF.acSaveExecute(Sender: TObject);
begin
  if datOptionsPricingProgram.State in [dsEdit, dsInsert] then datOptionsPricingProgram.Post;
end;

procedure TfrmOptionsPricingProgramDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOptionsPricingProgram.Active and (datOptionsPricingProgram.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmOptionsPricingProgramDEF.AlreadyExists(
  const aProjectID, aVersion: integer): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryAlreadyExists.ParamByName('Version').AsInteger := aVersion;
  qryAlreadyExists.Open();
  if (qryAlreadyExists.RecordCount = 1) then
  begin
    Result := qryAlreadyExists.FieldByName('VersionCount').AsInteger > 0
  end;
  qryAlreadyExists.Close;
end;

procedure TfrmOptionsPricingProgramDEF.datOptionsPricingProgramAfterPost(
  DataSet: TDataSet);
begin
  insPricing.ParamByName('ProjectID').AsInteger := FProjectID;
  insPricing.ParamByName('ProjectOptionsPricingProgramID').Asinteger := DataSet.FieldByName('ID').AsInteger;
  insPricing.Execute;

  insProjectPlans.ParamByName('OptionsPricingID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  insProjectPlans.ParamByName('UserID').AsString := FUserID;
  insProjectPlans.Execute();
end;

procedure TfrmOptionsPricingProgramDEF.datOptionsPricingProgramBeforePost(DataSet: TDataSet);
begin
  if (DataSet.FieldByName('ID').AsInteger < 1) and
       (AlreadyExists(FProjectID, DataSet.FieldByName('Version').AsInteger)) then
  begin
    MessageDlg('Version already exists.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmOptionsPricingProgramDEF.datOptionsPricingProgramNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('Version').AsInteger := GetNextVersion(FProjectID);
end;

procedure TfrmOptionsPricingProgramDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datOptionsPricingProgram.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datOptionsPricingProgram.Post
    else
      datOptionsPricingProgram.Cancel;
  end;
end;

procedure TfrmOptionsPricingProgramDEF.FormShow(Sender: TObject);
begin
  datOptionsPricingProgram.Close;
  datOptionsPricingProgram.ParamByName('OptionsPricingID').AsInteger := FOptionsPricingID;
  datOptionsPricingProgram.Open();
end;

function TfrmOptionsPricingProgramDEF.GetNextVersion(
  const aProjectID: integer): integer;
begin
  Result := -1;
  qryNextVersion.Close;
  qryNextVersion.ParamByName('ProjectID').AsInteger := aProjectID;
  qryNextVersion.Open();
  if qryNextVersion.RecordCount = 1 then
    Result := qryNextVersion.FieldByName('NextVersion').AsInteger;
  qryNextVersion.Close;

end;

end.
