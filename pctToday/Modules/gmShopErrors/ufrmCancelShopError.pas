unit ufrmCancelShopError;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxControls, cxContainer,
  cxEdit, cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel;

type
  TfrmCancelShopError = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnCancelError: TcxButton;
    datShopError: TFDQuery;
    dsShopError: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtCancelledDate: TcxDBDateEdit;
    cxLabel2: TcxLabel;
    edtCancelledBy: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    mCancelledReason: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acCancelUpdate(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure edtCancelledDatePropertiesChange(Sender: TObject);
  private
    FID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmCancelShopError: TfrmCancelShopError;

implementation

{$R *.dfm}

uses udmShopErrors;

procedure TfrmCancelShopError.acCancelExecute(Sender: TObject);
begin
  datShopError.Cancel;
end;

procedure TfrmCancelShopError.acCancelUpdate(Sender: TObject);
begin
  acSave.Enabled := datShopError.Active and (datShopError.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCancelShopError.acSaveExecute(Sender: TObject);
begin
  if datShopError.State in dsEditModes then datShopError.Post;
end;

procedure TfrmCancelShopError.edtCancelledDatePropertiesChange(Sender: TObject);
begin
  if datShopError.State in [dsEdit, dsInsert] then
  begin
    if Length(VarToStr(edtCancelledDate.EditingValue)) <> 0 then
    begin
      edtCancelledBy.Text := FUserID;
    end
    else
    begin
      edtCancelledBy.Clear;
    end;
  end;
end;

procedure TfrmCancelShopError.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datShopError.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datShopError.Post
    else
      datShopError.Cancel;
    end;
end;

procedure TfrmCancelShopError.FormShow(Sender: TObject);
begin
  datShopError.Close;
  datShopError.ParamByName('ID').AsInteger := FID;
  datShopError.Open;
end;

end.
