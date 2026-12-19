unit ufrmPermitClosed;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.Win.ADODB, System.Actions, Vcl.ActnList, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.StdCtrls, cxLabel, cxDBLabel;

type
  TfrmPermitClosed = class(TForm)
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datPermit: TADODataSet;
    dspPermit: TDataSetProvider;
    cdsPermit: TClientDataSet;
    dsPermit: TDataSource;
    pnlClosed: TPanel;
    datPermitID: TAutoIncField;
    datPermitClosedDate: TDateTimeField;
    datPermitClosedComments: TWideStringField;
    datPermitLinkedJobID: TIntegerField;
    qryPermitClosedReason: TADODataSet;
    dsPermitClosedReason: TDataSource;
    datPermitClosedReasonID: TIntegerField;
    qryPCJobData: TADODataSet;
    dsPCJobData: TDataSource;
    datPermitContractorID: TIntegerField;
    Label3: TLabel;
    lbJobNumPart: TLabel;
    btnAssignJobNum: TButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    edtClosedDate: TcxDBDateEdit;
    Label4: TLabel;
    edtClosedReason: TcxDBLookupComboBox;
    Label2: TLabel;
    mClosedComments: TcxDBMemo;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cdsPermitBeforePost(DataSet: TDataSet);
    procedure btnAssignJobNumClick(Sender: TObject);
    procedure edtClosedReasonEnter(Sender: TObject);
  private
    FPermitID: integer;
    FContractorID: integer;
    procedure SetPermitID(const Value: integer);
    procedure SetContractorID(const Value: integer);
    function GetJobID(const aContractorID : integer): integer;
    function GetJobNumPart(const aJobID:integer): String;
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property PermitID: integer read FPermitID write SetPermitID;
  end;

var
  frmPermitClosed: TfrmPermitClosed;

implementation

{$R *.dfm}

uses udmLeads, ufrmJobActivity;

{ TfrmPermitClosed }

procedure TfrmPermitClosed.acCancelExecute(Sender: TObject);
begin
  cdsPermit.Cancel;
  if cdsPermit.ChangeCount > 0 then cdsPermit.CancelUpdates;
  lbJobNumPart.Caption := GetJobNumPart(cdsPermit.FieldByName('LinkedJobID').AsInteger);
end;

procedure TfrmPermitClosed.acSaveExecute(Sender: TObject);
begin
  if cdsPermit.State in [dsEdit, dsInsert] then cdsPermit.Post;
  if cdsPermit.ChangeCount > 0 then cdsPermit.ApplyUpdates(0);
end;

procedure TfrmPermitClosed.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (cdsPermit.Active)  then
  begin
    acCancel.Enabled :=
      ((cdsPermit.ChangeCount > 0) or (cdsPermit.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsPermit.ChangeCount > 0) or (cdsPermit.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmPermitClosed.btnAssignJobNumClick(Sender: TObject);
var
  JobID: Integer;
begin
  JobID := GetJobID(FContractorID);

  if not(cdsPermit.State in [dsInsert, dsEdit]) then
  begin
    cdsPermit.Edit;
  end;

  if JobID <> 0 then
  begin
    lbJobNumPart.Caption := GetJobNumPart(JobID);
    cdsPermit.FieldByName('LinkedJobID').AsInteger := JobID;
    cdsPermit.FieldByName('ClosedDate').AsDateTime := Now;
    cdsPermit.FieldByName('ClosedReasonID').AsInteger := 1;
  end;
end;

procedure TfrmPermitClosed.cdsPermitBeforePost(DataSet: TDataSet);
begin
  if (not(DataSet.FieldByName('ClosedDate').IsNull)) and
    (DataSet.FieldByName('ClosedReasonID').AsInteger = 0) then
  begin
    MessageDlg('Please enter a Closed Reason.', mtWarning, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('ClosedReasonID').AsInteger = 3) and
    (Length(DataSet.FieldByName('ClosedComments').AsString) = 0) then
  begin
    MessageDlg('Please enter a Closed Comment.', mtWarning, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPermitClosed.edtClosedReasonEnter(Sender: TObject);
begin
  if not(cdsPermit.State in [dsInsert, dsEdit]) then
  begin
    cdsPermit.Edit;
  end;

  cdsPermit.FieldByName('ClosedDate').AsDateTime := Now;
end;

procedure TfrmPermitClosed.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsPermit.State in [dsEdit, dsInsert] then cdsPermit.Post;
  if cdsPermit.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsPermit.ApplyUpdates(0)
    else
      cdsPermit.CancelUpdates;
  end;
end;

procedure TfrmPermitClosed.FormShow(Sender: TObject);
begin
  cdsPermit.Close;
  datPermit.Parameters.ParamByName('PermitID').Value := FPermitID;
  cdsPermit.Open;

  qryPermitClosedReason.Close;
  qryPermitClosedReason.Open;

  qryPCJobData.Close;
  qryPCJobData.Parameters.ParamByName('JobID').Value :=
    cdsPermit.FieldByName('LinkedJobID').AsInteger;
  qryPCJobData.Open;

  lbJobNumPart.Caption := GetJobNumPart(cdsPermit.FieldByName('LinkedJobID').AsInteger);
end;

function TfrmPermitClosed.GetJobID(const aContractorID : integer): integer;
var
  frmJobActivity: TfrmJobActivity;
  JobID: Integer;
begin
  Result := 0;
  frmJobActivity := TfrmJobActivity.Create(Self);
  try
    frmJobActivity.ContractorID := aContractorID;
    frmJobActivity.ShowModal;
  finally
    JobID := frmJobActivity.JobID;
    frmJobActivity.Free;
  end;

  Result := JobID;
end;

function TfrmPermitClosed.GetJobNumPart(const aJobID: integer): String;
begin
  Result := '';
  qryPCJobData.Close;
  qryPCJobData.Parameters.ParamByName('JobID').Value := aJobID;
  qryPCJobData.Open;
  if qryPCJobData.RecordCount = 1 then
    Result := qryPCJobData.FieldByName('JobNumPart').AsString;
  qryPCJobData.Close;
end;

procedure TfrmPermitClosed.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmPermitClosed.SetPermitID(const Value: integer);
begin
  FPermitID := Value;
end;

end.
