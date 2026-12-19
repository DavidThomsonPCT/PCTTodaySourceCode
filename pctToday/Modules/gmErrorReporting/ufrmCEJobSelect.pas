unit ufrmCEJobSelect;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, Vcl.ExtCtrls, Vcl.Menus,
  JvMenus, JvComponentBase, JvSystemPopup, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB,
  Data.Win.ADODB, Vcl.ToolWin, Vcl.StdCtrls, cxMaskEdit, cxDropDownEdit,
  cxDBEdit, cxTextEdit, System.Actions, Vcl.ActnList, System.UITypes,
  dxUIAClasses, Vcl.AppEvnts;

type
  TfrmCEJobSelect = class(TPCTSecureForm)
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
    procedure FormCreate(Sender: TObject);
    procedure LoadParts;
    procedure LoadJobInfo;
    procedure edJobNumEnter(Sender: TObject);
    procedure edJobNumPropertiesEditValueChanged(Sender: TObject);
    procedure cbPartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    sJobNum, sJobID : string;
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmCEJobSelect: TfrmCEJobSelect;

implementation

uses udmErrors, uGasBinder;

{$R *.dfm}

procedure TfrmCEJobSelect.acSaveExecute(Sender: TObject);
var
  sJobNumFull : string;
begin
  inherited;

  sJobNumFull := edJobNum.Text;
  if cbPart.Text <> '' then sJobNumFull := sJobNumFull +'-'+cbPart.Text;


  if (MessageDlg('Are you sure you want to create a Company Error for job '+sJobNumFull+' ', mtWarning, [mbOK, mbCancel], 0) = mrOk) then
  begin
    FJobID := StrToInt(sJobID);
  end
  else
  begin
    FJobID := 0;
    exit;
  end;

  self.Close;
end;

procedure TfrmCEJobSelect.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  if sJobID <> '' then acSave.Enabled := True else acSave.Enabled := False;
end;

procedure TfrmCEJobSelect.cbPartPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmCEJobSelect.edJobNumEnter(Sender: TObject);
begin
  inherited;
  sJobID := '';
  cbPart.Clear;
  qryPartSearch.Close;
end;

procedure TfrmCEJobSelect.edJobNumPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if edJobNum.Text <> '' then LoadParts;
  LoadJobInfo;
end;

procedure TfrmCEJobSelect.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;

end;

procedure TfrmCEJobSelect.FormShow(Sender: TObject);
begin
  inherited;
  FJobID := 0;
end;

procedure TfrmCEJobSelect.LoadParts;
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

procedure TfrmCEJobSelect.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmCEJobSelect.LoadJobInfo;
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
