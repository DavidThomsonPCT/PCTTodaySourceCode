unit ufrmMTOPOInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, Datasnap.DBClient, Datasnap.Provider, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxCurrencyEdit, cxDBEdit, cxTextEdit, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, System.ImageList, Vcl.ImgList, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMTOPOInfo = class(TForm)
    dsMTOPO: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlMain: TPanel;
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    btnCancel: TToolButton;
    Label1: TLabel;
    edtPONum: TcxDBTextEdit;
    Label2: TLabel;
    edtGLAccount: TcxDBTextEdit;
    Label3: TLabel;
    edtFreight: TcxDBCurrencyEdit;
    datMTOPO: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtGLAccountKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
  private
    FPONum: String;
    FGLAccount: String;
    procedure GLCodeSearch(const aSearch: String);
    { Private declarations }
  public
    { Public declarations }
    property PONum: String read FPONum write FPONum;
    property GLAccount: String read FGLAccount write FGLAccount;
  end;

var
  frmMTOPOInfo: TfrmMTOPOInfo;

implementation

{$R *.dfm}

uses udmMTO, ufrmMTOFindGLCode;

procedure TfrmMTOPOInfo.acCancelExecute(Sender: TObject);
begin
  datMTOPO.Cancel;
end;

procedure TfrmMTOPOInfo.acSaveExecute(Sender: TObject);
begin
  if datMTOPO.State in [dsEdit, dsInsert] then datMTOPO.Post;
end;

procedure TfrmMTOPOInfo.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datMTOPO.Active and (datMTOPO.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMTOPOInfo.edtGLAccountKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if (Length(edtGLAccount.Text) > 0) then
      GLCodeSearch(edtGLAccount.Text)
    else
      edtGLAccount.Clear;
  end;
end;

procedure TfrmMTOPOInfo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datMTOPO.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datMTOPO.Post
    else
      datMTOPO.Cancel;
  end;
  FGLAccount := datMTOPO.FieldByName('GLAccount').AsString;
end;

procedure TfrmMTOPOInfo.FormCreate(Sender: TObject);
begin
  pnlMain.Enabled := true;
end;

procedure TfrmMTOPOInfo.FormShow(Sender: TObject);
begin
  datMTOPO.Close;
  datMTOPO.ParamByName('PONum').Value := FPONum;
  datMTOPO.Open;
  if datMTOPO.RecordCount = 0 then
  begin
    datMTOPO.Insert;
    datMTOPO.FieldByName('PONum').AsString := FPONum;
    datMTOPO.FieldByName('GLAccount').AsString := FGLAccount;
  end
  else
  begin
    datMTOPO.Edit;
    datMTOPO.FieldByName('GLAccount').AsString := FGLAccount;
  end;
  edtGLAccount.SetFocus;
end;

procedure TfrmMTOPOInfo.GLCodeSearch(const aSearch: String);
var
  GLCodeFound: String;
begin
  Screen.Cursor := crSQLWait;
  if FindMTOGLCode(aSearch, GLCodeFound) then
  begin
    edtGLAccount.Text := GLCodeFound;
  end;
  Screen.Cursor := crDefault;
end;

end.
