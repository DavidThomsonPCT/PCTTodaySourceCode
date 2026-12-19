unit ufrmSolidSurfaceJobSelect;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, Vcl.ExtCtrls, Vcl.Menus,
  JvMenus, JvComponentBase, JvSystemPopup, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB,
  Data.Win.ADODB, Vcl.ToolWin, Vcl.StdCtrls, cxMaskEdit, cxDropDownEdit,
  cxDBEdit, cxTextEdit, System.Actions, Vcl.ActnList, System.UITypes,
  Vcl.AppEvnts;

type
  TfrmSolidSurfaceJobSelect = class(TPCTSecureForm)
    Label1: TLabel;
    Label2: TLabel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    qryJobInfo: TADOQuery;
    dsJobInfo: TDataSource;
    qryPartSearch: TADOQuery;
    dsPartSearch: TDataSource;
    edJobNum: TcxTextEdit;
    cbPart: TcxComboBox;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qrySearch: TADOQuery;
    Label3: TLabel;
    edSales_Initial: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edJobName: TcxDBTextEdit;
    Label4: TLabel;
    Label5: TLabel;
    cmdInsCounterTop: TADOCommand;
    procedure FormCreate(Sender: TObject);
    procedure LoadParts;
    procedure LoadJobInfo;
    procedure edJobNumEnter(Sender: TObject);
    procedure edJobNumPropertiesEditValueChanged(Sender: TObject);
    procedure cbPartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobNum, sJobID : string;
  end;

var
  frmSolidSurfaceJobSelect: TfrmSolidSurfaceJobSelect;

implementation
uses udmSolidSurfaceTracking, uGasBinder;

{$R *.dfm}

procedure TfrmSolidSurfaceJobSelect.acSaveExecute(Sender: TObject);
var sSql, sJobNumFull : string;
begin
  inherited;

  with qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM CounterTop_Jobs WHERE JobID = '''+sJobID+''' ');
    Open;
    if recordcount > 0 then
    begin
      MessageDlg('An CounterTop bid for this job has already been created.', mtError, [mbOK], 0);
      exit;
    end;
  end;

  sJobNumFull := edJobNum.Text;
  if cbPart.Text <> '' then sJobNumFull := sJobNumFull +'-'+cbPart.Text;


  if (MessageDlg('Are you sure you want to create an CounterTop bid for job '+sJobNumFull+' ', mtWarning, [mbOK, mbCancel], 0) = mrOk) then
  begin
    cmdInsCounterTop.Parameters.ParamByName('JobID').Value := sJobID;
    cmdInsCounterTop.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
    cmdInsCounterTop.Execute;

    sSql :=
      'DECLARE @JOBID INT = '+sJobID +
      'BEGIN TRY '+      '  INSERT INTO ProductLineBids (JobID, RequestCounterTopBid) VALUES (@JOBID, 1) '+      'END TRY '+      'BEGIN CATCH '+      '  UPDATE ProductLineBids SET RequestCounterTopBid = 1 WHERE JobID = @JOBID '+      'END CATCH';
    dmSolidSurfaceTracking.ADOCommand1.CommandText := sSql;
    dmSolidSurfaceTracking.ADOCommand1.Execute;
  end
  else
    exit;

  MessageDlg('An CounterTop bid for job '+sJobNumFull+' has been created!', mtInformation, [mbOK], 0);
  self.Close;
end;

procedure TfrmSolidSurfaceJobSelect.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if sJobID <> '' then acSave.Enabled := True else acSave.Enabled := False;

end;


procedure TfrmSolidSurfaceJobSelect.cbPartPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmSolidSurfaceJobSelect.edJobNumEnter(Sender: TObject);
begin
  inherited;
  sJobID := '';
  cbPart.Clear;
  qryPartSearch.Close;
end;

procedure TfrmSolidSurfaceJobSelect.edJobNumPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if edJobNum.Text <> '' then LoadParts;
  LoadJobInfo;
end;

procedure TfrmSolidSurfaceJobSelect.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmSolidSurfaceJobSelect.LoadParts;
begin
  inherited;

  with cbPart do
  begin
    Properties.Items.Clear;
    Clear;
  end;

  with qryPartSearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT ID, Part FROM pcjobdata where jobnum like '''+edJobNum.Text+''' ');
    Open;
    First;
    if recordcount = 1 then sJobID := FieldByName('ID').AsString;

    while not eof do
    begin
      cbPart.Properties.Items.Add(Fields[1].AsString);
      Next;
    end;

  end;

end;

procedure TfrmSolidSurfaceJobSelect.LoadJobInfo;
begin
  inherited;
  with qryJobInfo do
    begin
      Close;
      Parameters.ParamByName('JobNum').Value := edJobNum.Text;
      Parameters.ParamByName('Part').Value := cbPart.Text;
//    Sql.Clear;
//    Sql.Add('SELECT ID, Jobnum, Part, FROM pcjobdata WHERE Jobnum like '''+edJobNum.Text+''' AND Part like '''+cbPart.Text+''' ');
      Open;
      sJobID := FieldByName('ID').AsString;
    end;
  end;

end.
