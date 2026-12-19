unit ufrmCloseSubscription;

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
  TfrmCloseSubscription = class(TForm)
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
    Label1: TLabel;
    edtClosedDate: TcxDBDateEdit;
    Label2: TLabel;
    edtClosedBy: TcxDBTextEdit;
    Label3: TLabel;
    mClosedReason: TcxDBMemo;
    procedure edtClosedDatePropertiesChange(Sender: TObject);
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
  frmCloseSubscription: TfrmCloseSubscription;

implementation

{$R *.dfm}

uses udmSubscriptions;

procedure TfrmCloseSubscription.acCancelExecute(Sender: TObject);
begin
  datSubscription.Cancel;
end;

procedure TfrmCloseSubscription.acSaveExecute(Sender: TObject);
begin
  if datSubscription.State in [dsEdit, dsInsert] then datSubscription.Post;
end;

procedure TfrmCloseSubscription.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSubscription.Active and (datSubscription.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCloseSubscription.edtClosedDatePropertiesChange(Sender: TObject);
begin
  if datSubscription.State in [dsEdit, dsInsert] then
  begin
    if Length(edtClosedDate.Text) = 0 then
      datSubscription.FieldByName('ClosedBy').Clear
    else
      datSubscription.FieldByName('ClosedBy').AsString := FUserID;
  end;
end;

procedure TfrmCloseSubscription.FormClose(Sender: TObject;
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

procedure TfrmCloseSubscription.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;

  datSubscription.Close;
  datSubscription.ParamByName('ID').Value := FID;
  datSubscription.Open;
end;

end.
