unit ufrmFinishMaterials;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxMaskEdit,
  cxSpinEdit, cxCurrencyEdit, cxTextEdit, Vcl.StdCtrls, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.UITypes;

type
  TfrmFinishMaterials = class(TForm)
    datFinishMaterials: TADODataSet;
    dsFinishMaterials: TDataSource;
    pnlToolBar: TPanel;
    pnlFinishMaterials: TJvCaptionPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    qryVendor: TADODataSet;
    dsVendor: TDataSource;
    qryUOM: TADODataSet;
    dsUOM: TDataSource;
    Label1: TLabel;
    edtID: TcxDBTextEdit;
    Label2: TLabel;
    edtVendor: TcxDBLookupComboBox;
    Label3: TLabel;
    edtDescription: TcxDBTextEdit;
    Label7: TLabel;
    edtAdditionalInfo: TcxDBTextEdit;
    Label4: TLabel;
    edtProductNumber: TcxDBTextEdit;
    Label11: TLabel;
    edtSMIS: TcxDBTextEdit;
    Label5: TLabel;
    edtUnitPrice: TcxDBCurrencyEdit;
    Label6: TLabel;
    edtUOM: TcxDBLookupComboBox;
    Label12: TLabel;
    edtSWPrice: TcxDBCurrencyEdit;
    Label13: TLabel;
    edtFCPrice: TcxDBCurrencyEdit;
    Label9: TLabel;
    edtMinQty: TcxDBTextEdit;
    Label10: TLabel;
    edtReorderQty: TcxDBCurrencyEdit;
    Label8: TLabel;
    edtNotes: TcxDBMemo;
    btnNew: TToolButton;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    FID: integer;
    procedure SetID(const Value: integer);
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmFinishMaterials: TfrmFinishMaterials;

implementation

{$R *.dfm}

uses udmOptionsPricing;

procedure TfrmFinishMaterials.acCancelExecute(Sender: TObject);
begin
  datFinishMaterials.Cancel;
end;

procedure TfrmFinishMaterials.acNewExecute(Sender: TObject);
begin
  if datFinishMaterials.State in [dsEdit,dsInsert] then datFinishMaterials.Post;
  datFinishMaterials.Insert;
  edtVendor.SetFocus;
end;

procedure TfrmFinishMaterials.acSaveExecute(Sender: TObject);
begin
  if datFinishMaterials.State in [dsEdit,dsInsert] then datFinishMaterials.Post;
end;

procedure TfrmFinishMaterials.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datFinishMaterials.Active and (datFinishMaterials.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmFinishMaterials.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datFinishMaterials.State in [dsEdit,dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datFinishMaterials.Post
    else
      datFinishMaterials.Cancel;
  end;
end;

procedure TfrmFinishMaterials.FormShow(Sender: TObject);
begin
  qryVendor.Close;
  qryVendor.Open;

  qryUOM.Close;
  qryUOM.Open;

  datFinishMaterials.Close;
  datFinishMaterials.Parameters.ParamByName('ID').Value := FID;
  datFinishMaterials.Open;

  if FID = -1 then
  begin
    datFinishMaterials.Insert;
  end;
  edtVendor.SetFocus;
end;

procedure TfrmFinishMaterials.SetID(const Value: integer);
begin
  FID := Value;
end;

end.
