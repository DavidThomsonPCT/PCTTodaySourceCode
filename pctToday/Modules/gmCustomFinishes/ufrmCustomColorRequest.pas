unit ufrmCustomColorRequest;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxCurrencyEdit, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLabel, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.Menus, Vcl.StdCtrls, cxButtons, System.Actions,
  Vcl.ActnList, System.UITypes;

type
  TfrmCustomColorRequest = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cbRequestType: TcxComboBox;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cbCustomColors: TcxLookupComboBox;
    qryCustomColors: TFDQuery;
    dsCustomColors: TDataSource;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    btnOK: TcxButton;
    qryJobNumPart: TFDQuery;
    cbJobNumPart: TcxLookupComboBox;
    dsJobNumPart: TDataSource;
    ActionList1: TActionList;
    acOK: TAction;
    qryNextCC: TFDQuery;
    cbFinishCategory: TcxComboBox;
    cxLabel4: TcxLabel;
    procedure cbRequestTypePropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbJobNumPartPropertiesChange(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acOKExecute(Sender: TObject);
    procedure cbCustomColorsPropertiesChange(Sender: TObject);
  private
    FUserID: string;
    FJobID: integer;
    FIsSold: Boolean;
    FCustomColor: integer;
    function NextCCNumber(const aSeries: String): integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property CustomColor: integer read FCustomColor write FCustomColor;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmCustomColorRequest: TfrmCustomColorRequest;

implementation

{$R *.dfm}

uses udmCustomFinishes, ufrmCustomFinishRequest;

procedure TfrmCustomColorRequest.acOKExecute(Sender: TObject);
var
  frmCustomFinishRequest: TfrmCustomFinishRequest;
begin
  if (cbCustomColors.Enabled) and (FCustomColor = 0) then
  begin
    MessageDlg('Please Select a Custom Color.', mtError, [mbOK], 0);
    Exit;
  end;

  if (cbCustomColors.Enabled) and (FJobID <= 0) then
  begin
    MessageDlg('Please Select a Job#.', mtError, [mbOK], 0);
    Exit
  end;

  if cbRequestType.ItemIndex = 0 then
  begin
    if (cbFinishCategory.ItemIndex = 0) then
      FCustomColor := NextCCNumber('4')
    else
      FCustomColor := NextCCNumber('1');
  end;

  frmCustomFinishRequest := TfrmCustomFinishRequest.Create(Self);
  try
    frmCustomFinishRequest.JobID := FJobID;
    frmCustomFinishRequest.CustomColor := FCustomColor;
    frmCustomFinishRequest.RequestType := cbRequestType.Text;
    frmCustomFinishRequest.FullHeight := false;
    frmCustomFinishRequest.CCID := 0;
    frmCustomFinishRequest.UserID := FUserID;
    frmCustomFinishRequest.FinishCategory := cbFinishCategory.Text;
    frmCustomFinishRequest.ShowModal;
  finally
    frmCustomFinishRequest.Release;
    Close;
  end;
end;

procedure TfrmCustomColorRequest.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acOK.Enabled := (Length(cbRequestType.Text) > 0) and (Length(cbJobNumPart.Text) > 0);
end;

procedure TfrmCustomColorRequest.cbCustomColorsPropertiesChange(
  Sender: TObject);
begin
  FCustomColor := StrToIntDef(VarToStr(TcxLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmCustomColorRequest.cbJobNumPartPropertiesChange(Sender: TObject);
begin
  FJobID := StrToIntDef(VarToStr(TcxLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmCustomColorRequest.cbRequestTypePropertiesChange(Sender: TObject);
begin
  cbCustomColors.Enabled := TcxComboBox(Sender).ItemIndex = 1;
  cbJobNumPart.Enabled := TcxComboBox(Sender).ItemIndex <> -1;
end;

procedure TfrmCustomColorRequest.FormShow(Sender: TObject);
begin
  FIsSold := False;
  cbRequestType.SetFocus;

  qryCustomColors.Close;
  qryCustomColors.Open();

  qryJobNumPart.Close;
  qryJobNumPart.Open();
end;

function TfrmCustomColorRequest.NextCCNumber(const aSeries: String): integer;
begin
  Result := 0;
  qryNextCC.Close;
  qryNextCC.ParamByName('Series').AsString := aSeries;
  qryNextCC.Open();
  if qryNextCC.RecordCount = 1 then
    Result := qryNextCC.FieldByName('NextCCNumber').AsInteger;
  qryNextCC.Close;
end;

end.
