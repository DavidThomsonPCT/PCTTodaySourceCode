unit ufrmRequestCausesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, System.StrUtils, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMaskEdit, cxDropDownEdit, cxImageComboBox, cxDBEdit, cxTextEdit, Vcl.Grids,
  Vcl.DBGrids, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, dxUIAClasses;

type
  TfrmRequestCausesDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlNoBidReason: TJvCaptionPanel;
    datRequestCauses: TADODataSet;
    dsRequestCauses: TDataSource;
    edtNoBidReason: TcxDBTextEdit;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FID: integer;
    FProductLine: String;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
  end;

var
  frmRequestCausesDEF: TfrmRequestCausesDEF;

implementation

{$R *.dfm}

uses udmRequestCauses;

{ TfrmRequestCausesDEF }

procedure TfrmRequestCausesDEF.acCancelExecute(Sender: TObject);
begin
  datRequestCauses.Cancel;
end;

procedure TfrmRequestCausesDEF.acSaveExecute(Sender: TObject);
begin
  if datRequestCauses.State in [dsEdit, dsInsert] then datRequestCauses.Post;
end;

procedure TfrmRequestCausesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
      ((datRequestCauses.Active) and (datRequestCauses.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmRequestCausesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datRequestCauses.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datRequestCauses.Post
    else
      datRequestCauses.Cancel;
  end;
end;

procedure TfrmRequestCausesDEF.FormShow(Sender: TObject);
begin
  datRequestCauses.Close;
  datRequestCauses.Parameters.ParamByName('ID').Value := FID;
  datRequestCauses.Open;
end;

end.
