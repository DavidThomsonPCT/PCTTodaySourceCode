unit ufrmRequestForActionDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxSpinEdit, cxCurrencyEdit, cxLabel, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox;

type
  TfrmRequestForActionDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsRequest: TDataSource;
    ToolButton1: TToolButton;
    datRequest: TFDQuery;
    Label2: TLabel;
    edtType: TcxDBTextEdit;
    Label4: TLabel;
    edtRequestJobNum: TcxDBTextEdit;
    Label5: TLabel;
    edtRequestPart: TcxDBTextEdit;
    Label6: TLabel;
    edtContactName: TcxDBTextEdit;
    Label7: TLabel;
    edtContactEmail: TcxDBTextEdit;
    Label8: TLabel;
    edtContactPhone: TcxDBTextEdit;
    Label9: TLabel;
    edtSubmittedBy: TcxDBTextEdit;
    Label10: TLabel;
    edtSubmittedOn: TcxDBTextEdit;
    Label11: TLabel;
    edtRoomNumber: TcxDBTextEdit;
    Label12: TLabel;
    edtCabinetNumber: TcxDBTextEdit;
    Label13: TLabel;
    Label14: TLabel;
    edtRequestedLogistics: TcxDBTextEdit;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    edtProcessedDate: TcxDBDateEdit;
    Label18: TLabel;
    edtProcessedBy: TcxDBTextEdit;
    mCauseOfRequest: TcxDBMemo;
    mObservation: TcxDBMemo;
    edtBillable: TcxDBTextEdit;
    pnlJobInfo: TJvCaptionPanel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    lblJobNum: TcxLabel;
    edtJobNum: TcxCurrencyEdit;
    lblPart: TcxLabel;
    cbParts: TcxComboBox;
    lblContractor: TcxLabel;
    lblSalesInitial: TcxLabel;
    lblJobName: TcxLabel;
    edtJobName: TcxDBTextEdit;
    lblStreetAddress: TcxLabel;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    edtSuitePOBox: TcxDBTextEdit;
    cxLabel29: TcxLabel;
    edtZip: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edtJobLocation: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    lblBuyer: TcxLabel;
    edtBuyer: TcxDBTextEdit;
    lblOwner: TcxLabel;
    edtOwner: TcxDBTextEdit;
    qryGetJobID: TFDQuery;
    qryGetParts: TFDQuery;
    qryJobsFound: TFDQuery;
    qryGetJobPartID: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtJobNumExit(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartsPropertiesCloseUp(Sender: TObject);
  private
    FID, FJobID: integer;
    FUserID: String;
    procedure FindJob(const aJobNum: integer);
    function JobMatchesFound(const aJobNum : integer): integer;
    function GetJobID(const aJobNum: integer): integer; overload;
    function GetJobID(const aJobNum: integer; const aPart: String): integer; overload;
    procedure GetParts(const aJobNum: integer);
    procedure GetJobData(const aJobID: integer);
    procedure GetRequest(const aID: integer);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmRequestForActionDEF: TfrmRequestForActionDEF;

implementation

uses udmRequestForAction;

{$R *.dfm}

procedure TfrmRequestForActionDEF.acCancelExecute(Sender: TObject);
begin
  datRequest.Cancel;
  GetRequest(FID);
end;

procedure TfrmRequestForActionDEF.acSaveExecute(Sender: TObject);
begin
  if datRequest.State in [dsEdit, dsInsert] then datRequest.Post;
end;

procedure TfrmRequestForActionDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datRequest.Active and (datRequest.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmRequestForActionDEF.cbPartsPropertiesCloseUp(Sender: TObject);
begin
  if cbParts.ItemIndex < 0 then
  begin
    MessageDlg('Please Select a Part.', mtError, [mbOK], 0);
    exit;
  end;

  FJobID := GetJobID(Trunc(edtJobNum.Value), cbParts.Text);
  GetJobData(FJobID);
end;

procedure TfrmRequestForActionDEF.edtJobNumExit(Sender: TObject);
begin
  FindJob(Trunc(edtJobNum.Value));
end;

procedure TfrmRequestForActionDEF.edtJobNumKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    FindJob(Trunc(edtJobNum.Value));
  end;
end;

procedure TfrmRequestForActionDEF.FindJob(const aJobNum: integer);
begin
  if aJobNum > 0 then
  begin
    if JobMatchesFound(aJobNum) = 0 then
    begin
      MessageDlg('No Job Found.', mtError, [mbOK], 0);
      edtJobNum.SetFocus;
    end
    else
    if JobMatchesFound(aJobNum) = 1 then
    begin
      FJobID := GetJobID(aJobNum);
      cbParts.Enabled := False;
      GetJobData(FJobID);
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

procedure TfrmRequestForActionDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datRequest.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datRequest.Post
    else
      datRequest.Cancel;
  end;
end;

procedure TfrmRequestForActionDEF.FormShow(Sender: TObject);
begin
  GetRequest(FID);
end;

function TfrmRequestForActionDEF.GetJobID(const aJobNum: integer): integer;
begin
  Result := 0;
  qryGetJobID.Close;
  qryGetJobID.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetJobID.Open();
  if qryGetJobID.RecordCount = 1 then
  begin
    Result := qryGetJobID.FieldByName('ID').AsInteger;
  end;
  qryGetJobID.Close;
end;

procedure TfrmRequestForActionDEF.GetJobData(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  if qryJobInfo.RecordCount = 1 then
  begin
    edtJobNum.Text := qryJobInfo.FieldByName('JobNum').AsString;
    cbParts.Text := qryJobInfo.FieldByName('Part').AsString;
  end;

  if FJobID <> datRequest.FieldByName('JobID').AsInteger then
  begin
    if datRequest.State in [dsBrowse] then datRequest.Edit;
    datRequest.FieldByName('JobID').AsInteger := FJobID;
  end;
end;

function TfrmRequestForActionDEF.GetJobID(const aJobNum: integer;
  const aPart: String): integer;
begin
  Result := 0;
  qryGetJobPartID.Close;
  qryGetJobPartID.ParamByName('JobNum').AsInteger := aJobNum;
  qryGetJobPartID.ParamByName('Part').AsString := aPart;
  qryGetJobPartID.Open();
  if qryGetJobPartID.RecordCount = 1 then
  begin
    Result := qryGetJobPartID.FieldByName('ID').AsInteger;
  end;
  qryGetJobPartID.Close;
end;

procedure TfrmRequestForActionDEF.GetParts(const aJobNum: integer);
begin
  qryGetParts.Close;
  qryGetParts.ParamByName('JobNum').AsInteger := aJobNum;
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

procedure TfrmRequestForActionDEF.GetRequest(const aID: integer);
begin
  datRequest.Close;
  datRequest.ParamByName('ID').Value := aID;
  datRequest.Open;

  FJobID := datRequest.FieldByName('JobID').AsInteger;
  GetJobData(FJobID);
end;

function TfrmRequestForActionDEF.JobMatchesFound(
  const aJobNum: integer): integer;
begin
  Result := 0;
  qryJobsFound.Close;
  qryJobsFound.ParamByName('JobNum').AsInteger := aJobNum;
  qryJobsFound.Open();
  if qryJobsFound.RecordCount = 1 then
  begin
    Result := qryJobsFound.FieldByName('Matches').AsInteger;
  end;
  qryJobsFound.Close;
end;

end.


