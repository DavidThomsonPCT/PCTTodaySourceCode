unit ufrmReAssignCustomApp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxDropDownEdit, cxCurrencyEdit, cxDBEdit, cxMaskEdit,
  cxCalendar, cxTextEdit, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, System.UITypes;

type
  TfrmReAssignCustomApp = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblPlannedInstall: TLabel;
    lblBidLF: TLabel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblFinalLF: TLabel;
    lblJobnum: TcxLabel;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edtSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edtContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edtJobName: TcxDBTextEdit;
    edtFinalizedDate: TcxDBDateEdit;
    edtFinalizedAmount: TcxDBCurrencyEdit;
    lblJobLocation: TcxLabel;
    edtJobLocation: TcxDBTextEdit;
    edtFinalizedLF: TcxDBTextEdit;
    edtPlannedInstall: TcxDBDateEdit;
    edtPlannedDelivery: TcxDBDateEdit;
    edtJobNum: TcxDBTextEdit;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    edtPart: TcxDBTextEdit;
    pnlFindJob: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    edtFindJobNum: TcxCurrencyEdit;
    cbParts: TcxComboBox;
    qryJobsFound: TADODataSet;
    qryGetJobPartID: TADODataSet;
    qryGetJobID: TADODataSet;
    qryGetParts: TADODataSet;
    datCustomApp: TADODataSet;
    btnReassign: TButton;
    procedure edtFindJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtFindJobNumExit(Sender: TObject);
    procedure edtFindJobNumEnter(Sender: TObject);
    procedure cbPartsPropertiesCloseUp(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnReassignClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FJobID, FSaveJobID, FJobNum: integer;
    FCAID: integer;
    procedure FindJob(const aJobNum: integer);
    function JobMatchesFound(const aJobNum : integer): integer;
    function GetJobID(const aJobNum: integer): integer; overload;
    function GetJobID(const aJobNum: integer; const aPart: String): integer; overload;
    procedure GetParts(const aJobNum: integer);
    procedure GetJobData(const aJobID: integer);
    procedure ResetForm;
    { Private declarations }
  public
    { Public declarations }
    property JobNum: integer read FJobNum write FJobNum;
    property CAID: integer read FCAID write FCAID;
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmReAssignCustomApp: TfrmReAssignCustomApp;

implementation

{$R *.dfm}

uses udmCustomAppsForm;

procedure TfrmReAssignCustomApp.acCancelExecute(Sender: TObject);
begin
  datCustomApp.Cancel;
  FJobID := FSaveJobID;
end;

procedure TfrmReAssignCustomApp.acSaveExecute(Sender: TObject);
begin
  if datCustomApp.State in [dsEdit] then datCustomApp.Post;
end;

procedure TfrmReAssignCustomApp.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCustomApp.Active and (datCustomApp.State in [dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmReAssignCustomApp.btnReassignClick(Sender: TObject);
begin
  datCustomApp.Edit;
  datCustomApp.FieldByName('Part').AsString := cbParts.Text;
  datCustomApp.FieldByName('pcJobID').AsInteger := FJobID;
end;

procedure TfrmReAssignCustomApp.cbPartsPropertiesCloseUp(Sender: TObject);
begin
  if cbParts.ItemIndex < 0 then
  begin
    MessageDlg('Please Select a Part.', mtError, [mbOK], 0);
    exit;
  end;

  FJobID := GetJobID(Trunc(edtFindJobNum.Value), cbParts.Text);
  GetJobData(FJobID);
end;

procedure TfrmReAssignCustomApp.edtFindJobNumEnter(Sender: TObject);
begin
  FJobID := 0;
  ResetForm;
end;

procedure TfrmReAssignCustomApp.edtFindJobNumExit(Sender: TObject);
begin
  FindJob(Trunc(edtFindJobNum.Value));
end;

procedure TfrmReAssignCustomApp.edtFindJobNumKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    FindJob(Trunc(edtFindJobNum.Value));
  end;
end;

procedure TfrmReAssignCustomApp.FindJob(const aJobNum: integer);
begin
  if aJobNum > 0 then
  begin
    if JobMatchesFound(aJobNum) = 0 then
    begin
      MessageDlg('No Job Found.', mtError, [mbOK], 0);
      edtFindJobNum.SetFocus;
    end
    else
    if JobMatchesFound(aJobNum) = 1 then
    begin
      FJobID := GetJobID(aJobNum);
      cbParts.Enabled := False;
      GetJobData(FJobID);
//      edtLotNum.SetFocus;
    end
    else
    if JobMatchesFound(aJobNum) > 1 then
    begin
      cbParts.Enabled := True;
      GetParts(aJobNum);
      cbParts.SetFocus;
      cbParts.DroppedDown := true;
    end;
  end;
end;

procedure TfrmReAssignCustomApp.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCustomApp.State in [dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datCustomApp.Post
    else
    begin
      FJobID := FSaveJobID;
      datCustomApp.Cancel;
    end;
    FJobID := FSaveJobID;
  end
  else
    FJobID := FSaveJobID;
end;

procedure TfrmReAssignCustomApp.FormShow(Sender: TObject);
begin
  edtFindJobNum.Value := FJobNum;
  FSaveJobID := FJobID;
  datCustomApp.Close;
  datCustomApp.Parameters.ParamByName('CAID').Value := FCAID;
  datCustomApp.Open;
end;

procedure TfrmReAssignCustomApp.GetJobData(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

function TfrmReAssignCustomApp.GetJobID(const aJobNum: integer;
  const aPart: String): integer;
begin
  Result := 0;
  qryGetJobPartID.Close;
  qryGetJobPartID.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryGetJobPartID.Parameters.ParamByName('Part').Value := aPart;
  qryGetJobPartID.Open();
  if qryGetJobPartID.RecordCount = 1 then
  begin
    Result := qryGetJobPartID.FieldByName('ID').AsInteger;
  end;
  qryGetJobPartID.Close;
end;

procedure TfrmReAssignCustomApp.GetParts(const aJobNum: integer);
begin
  qryGetParts.Close;
  qryGetParts.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryGetParts.Open();
  if qryGetParts.RecordCount > 0 then
  begin
    cbParts.Properties.Items.Clear;
    while not qryGetParts.eof do
    begin
      cbParts.Properties.Items.Append(qryGetParts.FieldByName('Part').AsString);
      qryGetParts.Next;
    end;
  end;
  qryGetParts.Close;
end;

function TfrmReAssignCustomApp.GetJobID(const aJobNum: integer): integer;
begin
  Result := 0;
  qryGetJobID.Close;
  qryGetJobID.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryGetJobID.Open();
  if qryGetJobID.RecordCount = 1 then
  begin
    Result := qryGetJobID.FieldByName('ID').AsInteger;
  end;
  qryGetJobID.Close;
end;

function TfrmReAssignCustomApp.JobMatchesFound(const aJobNum: integer): integer;
begin
  Result := 0;
  qryJobsFound.Close;
  qryJobsFound.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobsFound.Open();
  if qryJobsFound.RecordCount = 1 then
  begin
    Result := qryJobsFound.FieldByName('Matches').AsInteger;
  end;
  qryJobsFound.Close;
end;

procedure TfrmReAssignCustomApp.ResetForm;
begin
  qryJobInfo.Close;
end;

end.
