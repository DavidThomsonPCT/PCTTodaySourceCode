unit ufrmApplianceJobSelect;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, Vcl.ExtCtrls, Vcl.Menus,
  JvMenus, JvComponentBase, JvSystemPopup, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB,
  Vcl.ToolWin, Vcl.StdCtrls, cxMaskEdit, cxDropDownEdit,
  cxDBEdit, cxTextEdit, System.Actions, Vcl.ActnList, System.UITypes,
  Vcl.AppEvnts, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TfrmApplianceJobSelect = class(TPCTSecureForm)
    Label1: TLabel;
    Label2: TLabel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    dsJobInfo: TDataSource;
    dsPartSearch: TDataSource;
    edJobNum: TcxTextEdit;
    cbPart: TcxComboBox;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    Label3: TLabel;
    edSales_Initial: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edJobName: TcxDBTextEdit;
    Label4: TLabel;
    Label5: TLabel;
    qrySearch: TFDQuery;
    qryPartSearch: TFDQuery;
    qryJobInfo: TFDQuery;
    updProductLineBids: TFDCommand;
    cmdInsAppliance: TFDCommand;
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
  frmApplianceJobSelect: TfrmApplianceJobSelect;

implementation
uses udmApplianceTracking, uGasBinder;

{$R *.dfm}

procedure TfrmApplianceJobSelect.acSaveExecute(Sender: TObject);
var
  sSql, sJobNumFull : string;
begin
  inherited;

  with qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Appliance_Jobs WHERE JobID = '''+sJobID+''' ');
    Open;
    if recordcount > 0 then
    begin
      MessageDlg('An appliance bid for this job has already been created.', mtError, [mbOK], 0);
      exit;
    end;
  end;

  sJobNumFull := edJobNum.Text;
  if cbPart.Text <> '' then sJobNumFull := sJobNumFull +'-'+cbPart.Text;

  if (MessageDlg('Are you sure you want to create an Appliance BBid for Job '+sJobNumFull+' ', mtWarning, [mbOK, mbCancel], 0) = mrOk) then
  begin
    cmdInsAppliance.ParamByName('JobID').AsInteger := StrToIntDef(sJobID,0);
    cmdInsAppliance.ParamByName('UserID').AsString := gasBinder.UserID;
    cmdInsAppliance.Execute;

    sSql :=
      'DECLARE @JOBID INT = '+sJobID +
      'BEGIN TRY '+
      '  INSERT INTO ProductLineBids (JobID, RequestApplianceBid) VALUES (@JOBID, 1) '+
      'END TRY '+
      'BEGIN CATCH '+
      '  UPDATE ProductLineBids SET RequestApplianceBid = 1 WHERE JobID = @JOBID '+
      'END CATCH';
    updProductLineBids.CommandText.Text := sSql;
    updProductLineBids.Execute;
  end
  else exit;

  MessageDlg('An Appliance Bid for Job '+sJobNumFull+' has been created!', mtInformation, [mbOK], 0);
  self.Close;
end;

procedure TfrmApplianceJobSelect.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if sJobID <> '' then acSave.Enabled := True else acSave.Enabled := False;
end;

procedure TfrmApplianceJobSelect.cbPartPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmApplianceJobSelect.edJobNumEnter(Sender: TObject);
begin
  inherited;
  sJobID := '';
  cbPart.Clear;
  qryPartSearch.Close;
end;

procedure TfrmApplianceJobSelect.edJobNumPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if edJobNum.Text <> '' then LoadParts;
  LoadJobInfo;
end;

procedure TfrmApplianceJobSelect.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;

end;

procedure TfrmApplianceJobSelect.LoadParts;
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

procedure TfrmApplianceJobSelect.LoadJobInfo;
begin
  inherited;
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobNum').AsInteger := StrTointDef(edJobNum.Text,0);
  qryJobInfo.ParamByName('Part').AsString := cbPart.Text;
  qryJobInfo.Open();
  sJobID := qryJobInfo.FieldByName('ID').AsString;
end;

end.
