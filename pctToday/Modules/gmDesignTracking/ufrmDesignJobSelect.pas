unit ufrmDesignJobSelect;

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
  TfrmDesignJobSelect = class(TPCTSecureForm)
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
    cmdInsDesign: TADOCommand;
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
  frmDesignJobSelect: TfrmDesignJobSelect;

implementation

uses udmDesignTracking, uGasBinder;

{$R *.dfm}

procedure TfrmDesignJobSelect.acSaveExecute(Sender: TObject);
var
  sSql, sJobNumFull : string;
begin
  inherited;

  with qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Design_Jobs WHERE JobID = '''+sJobID+''' ');
    Open;
    if recordcount > 0 then
    begin
      MessageDlg('An Design bid for this job has already been created.', mtError, [mbOK], 0);
      exit;
    end;
  end;

  sJobNumFull := edJobNum.Text;
  if cbPart.Text <> '' then sJobNumFull := sJobNumFull +'-'+cbPart.Text;

  if (MessageDlg('Create an Design bid for Job '+sJobNumFull+' ', mtWarning, [mbOK, mbCancel], 0) = mrOk) then
  begin
    cmdInsDesign.Parameters.ParamByName('JobID').Value := sJobID;
    cmdInsDesign.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
    cmdInsDesign.Execute;

    sSql :=
      'DECLARE @JOBID INT = '+sJobID +
      'BEGIN TRY '+      '  INSERT INTO ProductLineBids (JobID, RequestDesignBid) VALUES (@JOBID, 1) '+      'END TRY '+      'BEGIN CATCH '+      '  UPDATE ProductLineBids SET RequestDesignBid = 1 WHERE JobID = @JOBID '+      'END CATCH';
    dmDesignTracking.ADOCommand1.CommandText := sSql;
    dmDesignTracking.ADOCommand1.Execute;
  end
  else
    exit;

  MessageDlg('An Design bid for job '+sJobNumFull+' has been created!', mtInformation, [mbOK], 0);
  self.Close;
end;

procedure TfrmDesignJobSelect.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if sJobID <> '' then acSave.Enabled := True else acSave.Enabled := False;
end;

procedure TfrmDesignJobSelect.cbPartPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmDesignJobSelect.edJobNumEnter(Sender: TObject);
begin
  inherited;
  sJobID := '';
  cbPart.Clear;
  qryPartSearch.Close;
end;

procedure TfrmDesignJobSelect.edJobNumPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if edJobNum.Text <> '' then LoadParts;
  LoadJobInfo;
end;

procedure TfrmDesignJobSelect.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmDesignJobSelect.LoadParts;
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
    Sql.Add('SELECT ID, Part FROM pcjobdata WHERE jobnum like '''+edJobNum.Text+''' ');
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

procedure TfrmDesignJobSelect.LoadJobInfo;
begin
  inherited;
  with qryJobInfo do
  begin
    Close;
    Parameters.ParamByName('JobNum').Value := edJobNum.Text;
    Parameters.ParamByName('Part').Value := cbPart.Text;
    Open;
    sJobID := FieldByName('ID').AsString;
  end;
end;

end.
