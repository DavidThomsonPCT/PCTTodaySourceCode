unit ufrmProductTypeDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.Win.ADODB, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.Buttons, cxHyperLinkEdit, cxDBEdit, Vcl.StdCtrls,
  cxTextEdit, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxMemo, StrUtils;

type
  TfrmProductTypeDEF = class(TForm)
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlProduct: TJvCaptionPanel;
    acNew: TAction;
    datProductType: TADODataSet;
    dsProductType: TDataSource;
    Label2: TLabel;
    edtProductTypeName: TcxDBTextEdit;
    Label3: TLabel;
    mComments: TcxDBMemo;
    Label4: TLabel;
    Label5: TLabel;
    edtProductSizeType: TcxDBComboBox;
    edtMfgProcess: TcxDBComboBox;
    Label1: TLabel;
    lbUOM: TcxDBTextEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure edtMfgProcessPropertiesChange(Sender: TObject);
  private
    FProductTypeID: integer;
    FUserID: String;
    procedure SetProductTypeID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ProductTypeID: integer read FProductTypeID write SetProductTypeID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmProductTypeDEF: TfrmProductTypeDEF;

implementation

{$R *.dfm}

uses udmProducts;

procedure TfrmProductTypeDEF.acCancelExecute(Sender: TObject);
begin
  if datProductType.State in [dsEdit, dsInsert] then datProductType.Cancel;
end;

procedure TfrmProductTypeDEF.acNewExecute(Sender: TObject);
begin
  if datProductType.State in [dsEdit, dsInsert] then datProductType.Post;
  datProductType.Insert;
  edtProductTypeName.SetFocus;
end;

procedure TfrmProductTypeDEF.acSaveExecute(Sender: TObject);
begin
  if datProductType.State in [dsEdit, dsInsert] then datProductType.Post;
  datProductType.Refresh;
end;

procedure TfrmProductTypeDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled :=
    ((datProductType.Active) and ((datProductType.State in [dsEdit, dsInsert])));

  acSave.Enabled :=
    ((datProductType.Active) and ((datProductType.State in [dsEdit, dsInsert])));
end;

procedure TfrmProductTypeDEF.edtMfgProcessPropertiesChange(Sender: TObject);
begin
  if datProductType.State in [dsEdit, dsInsert] then
  begin
    if ContainsText(edtMfgProcess.Text,'Man Made') then
    begin
      datProductType.FieldByName('ProductSizeType').AsString := 'Exact';
    end;

    if ContainsText(edtMfgProcess.Text,'Natural') then
    begin
      datProductType.FieldByName('ProductSizeType').AsString := 'Average';
    end;
  end;
end;

procedure TfrmProductTypeDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProductType.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProductType.Post
    else
      datProductType.Cancel;
  end;
end;

procedure TfrmProductTypeDEF.FormShow(Sender: TObject);
begin
  if FProductTypeID = -1 then
  begin
    datProductType.Close;
    datProductType.Open;
    datProductType.Insert;
    edtProductTypeName.SetFocus;
  end
  else
  begin
    datProductType.Close;
    datProductType.Parameters.ParamByName('ProductTypeID').Value := FProductTypeID;
    datProductType.Open;
    ToolBar1.SetFocus;
  end;
end;

procedure TfrmProductTypeDEF.SetProductTypeID(const Value: integer);
begin
  FProductTypeID := Value;
end;

procedure TfrmProductTypeDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
