unit ufrmApplianceProviderDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, System.StrUtils, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMaskEdit, cxDropDownEdit, cxImageComboBox, cxDBEdit, cxTextEdit, Vcl.Grids,
  Vcl.DBGrids, cxHyperLinkEdit;

type
  TfrmApplianceProviderDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlNoBidReason: TJvCaptionPanel;
    datApplianceProvider: TADODataSet;
    dsApplianceProvider: TDataSource;
    edtName: TcxDBTextEdit;
    Label1: TLabel;
    Label3: TLabel;
    edtWebSite: TcxDBHyperLinkEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    FID: integer;
    procedure SetID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmApplianceProviderDEF: TfrmApplianceProviderDEF;

implementation

{$R *.dfm}

uses udmApplianceProvider;

{ TfrmNoBidReasonsDEF }

procedure TfrmApplianceProviderDEF.acCancelExecute(Sender: TObject);
begin
  datApplianceProvider.Cancel;
end;

procedure TfrmApplianceProviderDEF.acSaveExecute(Sender: TObject);
begin
  if datApplianceProvider.State in [dsEdit, dsInsert] then datApplianceProvider.Post;
end;

procedure TfrmApplianceProviderDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
      ((datApplianceProvider.Active) and (datApplianceProvider.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmApplianceProviderDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datApplianceProvider.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datApplianceProvider.Post
    else
      datApplianceProvider.Cancel;
  end;
end;

procedure TfrmApplianceProviderDEF.FormShow(Sender: TObject);
begin
  datApplianceProvider.Close;
  datApplianceProvider.Parameters.ParamByName('ID').Value := FID;
  datApplianceProvider.Open;
end;

procedure TfrmApplianceProviderDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

end.
