unit ufrmLoginInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, System.Actions, Vcl.ActnList, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.UITypes;

type
  TfrmLoginInfo = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlClose: TJvCaptionPanel;
    datSubscription: TFDQuery;
    dsSubscription: TDataSource;
    Label2: TLabel;
    edtLoginUser: TcxDBTextEdit;
    Label1: TLabel;
    edtLoginPassword: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    FID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmLoginInfo: TfrmLoginInfo;

implementation

{$R *.dfm}

uses udmSubscriptions;

procedure TfrmLoginInfo.acCancelExecute(Sender: TObject);
begin
  datSubscription.Cancel;
end;

procedure TfrmLoginInfo.acSaveExecute(Sender: TObject);
begin
  if datSubscription.State in [dsEdit, dsInsert] then datSubscription.Post;
end;

procedure TfrmLoginInfo.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSubscription.Active and (datSubscription.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmLoginInfo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datSubscription.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datSubscription.State in [dsEdit, dsInsert] then datSubscription.Post;
    end
    else
    begin
      datSubscription.Cancel;
    end;
  end;
end;

procedure TfrmLoginInfo.FormShow(Sender: TObject);
begin
  datSubscription.Close;
  datSubscription.ParamByName('ID').Value := FID;
  datSubscription.Open;

  ToolBar1.SetFocus;
end;

end.
