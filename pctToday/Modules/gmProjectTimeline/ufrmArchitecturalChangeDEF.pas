unit ufrmArchitecturalChangeDEF;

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
  TfrmArchitecturalChangeDEF = class(TForm)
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
    datArchitect: TFDQuery;
    dsArchitect: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    mComments: TcxDBMemo;
    edtDeltaNumber: TcxDBCurrencyEdit;
    qryAlreadyExists: TFDQuery;
    cmdAdd: TFDCommand;
    pnlPlanNotes: TJvCaptionPanel;
    datPlans: TFDQuery;
    dsPlans: TDataSource;
    tvPlans: TcxGridDBTableView;
    lvPlans: TcxGridLevel;
    grdPlans: TcxGrid;
    tvPlansID: TcxGridDBColumn;
    tvPlansProjectID: TcxGridDBColumn;
    tvPlansPlanID: TcxGridDBColumn;
    tvPlansArchitecturalID: TcxGridDBColumn;
    tvPlansDeltaNumber: TcxGridDBColumn;
    tvPlansNotes: TcxGridDBColumn;
    tvPlansLoggedBy: TcxGridDBColumn;
    tvPlansLoggedDate: TcxGridDBColumn;
    tvPlansPlan: TcxGridDBColumn;
    procedure datArchitectNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datArchitectBeforePost(DataSet: TDataSet);
    procedure datArchitectAfterPost(DataSet: TDataSet);
  private
    FID: integer;
    FUserID: String;
    FProjectID: integer;
    function AlreadyExists(const aProjectID, aDeltaNumber: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmArchitecturalChangeDEF: TfrmArchitecturalChangeDEF;

implementation

{$R *.dfm}

uses udmProjectTimeline;

procedure TfrmArchitecturalChangeDEF.acCancelExecute(Sender: TObject);
begin
  datArchitect.Cancel;
  datPlans.Cancel;
end;

procedure TfrmArchitecturalChangeDEF.acNewExecute(Sender: TObject);
begin
  if datArchitect.State in [dsEdit, dsInsert] then datArchitect.Post;
  if datPlans.State in [dsEdit, dsInsert] then datPlans.Post;
  datArchitect.Insert;
end;

procedure TfrmArchitecturalChangeDEF.acSaveExecute(Sender: TObject);
begin
  if datArchitect.State in [dsEdit, dsInsert] then datArchitect.Post;
  if datPlans.State in [dsEdit, dsInsert] then datPlans.Post;
end;

procedure TfrmArchitecturalChangeDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datArchitect.Active and (datArchitect.State in [dsEdit, dsInsert])) or
     (datPlans.Active and (datPlans.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmArchitecturalChangeDEF.AlreadyExists(
  const aProjectID, aDeltaNumber: integer): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryAlreadyExists.ParamByName('DeltaNumber').AsInteger := aDeltaNumber;
  qryAlreadyExists.Open();
  if (qryAlreadyExists.RecordCount = 1) then
  begin
    Result := qryAlreadyExists.FieldByName('DeltaCount').AsInteger > 0
  end;
  qryAlreadyExists.Close;
end;

procedure TfrmArchitecturalChangeDEF.datArchitectAfterPost(DataSet: TDataSet);
begin
  FID := DataSet.FieldByName('ID').AsInteger;
  cmdAdd.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdAdd.ParamByName('ArchitecturalID').AsInteger := FID;
  cmdAdd.ParamByName('UserID').AsString := FUserID;
  cmdAdd.Execute();

  if datArchitect.RecordCount = 1 then
  begin
    datPlans.Close;
    datPlans.ParamByName('ArchitecturalID').AsInteger := FID;
    datPlans.Open();
  end;
end;

procedure TfrmArchitecturalChangeDEF.datArchitectBeforePost(DataSet: TDataSet);
begin
  if (DataSet.FieldByName('ID').AsInteger < 1) and
       (AlreadyExists(FProjectID, DataSet.FieldByName('DeltaNumber').AsInteger)) then
  begin
    MessageDlg('Delta # already exists.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmArchitecturalChangeDEF.datArchitectNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmArchitecturalChangeDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datArchitect.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datArchitect.Post
    else
      datArchitect.Cancel;
  end;
end;

procedure TfrmArchitecturalChangeDEF.FormShow(Sender: TObject);
begin
  datArchitect.Close;
  datArchitect.ParamByName('ID').AsInteger := FID;
  datArchitect.Open();

  if datArchitect.RecordCount = 1 then
  begin
    datPlans.Close;
    datPlans.ParamByName('ArchitecturalID').AsInteger := FID;
    datPlans.Open();
  end;
end;

end.
