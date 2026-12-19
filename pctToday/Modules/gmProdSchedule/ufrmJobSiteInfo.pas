unit ufrmJobSiteInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList, Data.DB,
  Data.Win.ADODB, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxDBEdit, cxTextEdit, cxCurrencyEdit, cxLabel, cxCalendar, cxMemo,
  System.UITypes, cxImageComboBox, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox;

type
  TfrmJobSiteInfo = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    datCustomTeamLog: TADODataSet;
    dsCustomTeamLog: TDataSource;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel5: TcxLabel;
    mRevisionComments: TcxDBMemo;
    edtRevisionDate: TcxDBDateEdit;
    edtRevisionBy: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtStreetNum: TcxDBTextEdit;
    cxLabel40: TcxLabel;
    cxLabel58: TcxLabel;
    edtStreetName: TcxDBTextEdit;
    cxLabel30: TcxLabel;
    cxLabel49: TcxLabel;
    cxLabel57: TcxLabel;
    edtState: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    cbJobLocation: TcxDBLookupComboBox;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datCustomTeamLogNewRecord(DataSet: TDataSet);
    procedure mRevisionCommentsPropertiesChange(Sender: TObject);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmJobSiteInfo: TfrmJobSiteInfo;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmJobSiteInfo.acCancelExecute(Sender: TObject);
begin
  datCustomTeamLog.Cancel;
  datJobInfo.Cancel;
end;

procedure TfrmJobSiteInfo.acSaveExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if datCustomTeamLog.State in [dsInsert, dsEdit] then datCustomTeamLog.Post;
    if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  end;
end;

procedure TfrmJobSiteInfo.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsInsert, dsEdit])) or
    (datJobInfo.Active and (datJobInfo.State in [dsInsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobSiteInfo.datJobInfoBeforePost(DataSet: TDataSet);
begin
  if Length(datCustomTeamLog.FieldByName('AddressRevisionComments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Revision Comments.', mtError, [mbOK], 0);
    Abort;
  end;

  datCustomTeamLog.Edit;
  datCustomTeamLog.Post;
end;

procedure TfrmJobSiteInfo.datCustomTeamLogBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('AddressRevisionComments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Revision Comments.', mtError, [mbOK], 0);
    Abort;
  end;

  DataSet.FieldByName('AddressRevisionDate').AsDateTime := Now;
  DataSet.FieldByName('AddressRevisionBy').AsString := FUserID;
end;

procedure TfrmJobSiteInfo.datCustomTeamLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmJobSiteInfo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if(datCustomTeamLog.State in [dsInsert, dsEdit]) or
     (datJobInfo.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if(datCustomTeamLog.State in [dsInsert, dsEdit]) then datCustomTeamLog.Post;
      if (datJobInfo.State in [dsInsert, dsEdit]) then datJobInfo.Post;
    end;
  end;
end;

procedure TfrmJobSiteInfo.FormShow(Sender: TObject);
begin
  qryCities.Close;
  qryCities.Open;

  datCustomTeamLog.Close;
  datCustomTeamLog.Parameters.ParamByName('JobID').Value := FJobID;
  datCustomTeamLog.Open;

  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;
end;

procedure TfrmJobSiteInfo.mRevisionCommentsPropertiesChange(Sender: TObject);
begin
  if Length(mRevisionComments.Text) > 0 then
  begin
    if datCustomTeamLog.State in [dsInsert, dsEdit] then
    begin
      datCustomTeamLog.FieldByName('AddressRevisionDate').AsDateTime := Now;
      datCustomTeamLog.FieldByName('AddressRevisionBy').AsString := FUserID;
    end;
  end;
end;

end.
