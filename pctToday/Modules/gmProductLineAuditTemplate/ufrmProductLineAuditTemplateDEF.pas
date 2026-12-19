unit ufrmProductLineAuditTemplateDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Data.DB, Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, cxCurrencyEdit,
  cxDBEdit, cxImageComboBox, cxMaskEdit, cxDropDownEdit, cxMemo, cxTextEdit,
  cxCalendar, System.ImageList, Vcl.ImgList, cxImageList, cxHyperLinkEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.UITypes;

type
  TfrmProductLineAuditTemplateDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    datTemplate: TADODataSet;
    dsTemplate: TDataSource;
    pnlProductLineAuditTemplate: TJvCaptionPanel;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    Label5: TLabel;
    Label1: TLabel;
    edtStage: TcxDBComboBox;
    Label4: TLabel;
    edtSortOrder: TcxDBCurrencyEdit;
    Label2: TLabel;
    edtDescription: TcxDBTextEdit;
    Label3: TLabel;
    edtExplaination: TcxDBMemo;
    Label6: TLabel;
    edtEffectiveDate: TcxDBDateEdit;
    Label7: TLabel;
    edtClosedDate: TcxDBDateEdit;
    Label8: TLabel;
    edtLinkToDoc: TcxDBHyperLinkEdit;
    btnAuditDoc: TButton;
    cxImageList1: TcxImageList;
    OpenDialog1: TOpenDialog;
    qryProductLine: TADODataSet;
    dsProductLine: TDataSource;
    cbProductLine: TcxDBLookupComboBox;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnNewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAuditDocClick(Sender: TObject);
  private
    FID: integer;
    FUserID: String;
    procedure SetID(const Value: integer);
    { Private declarations }
    procedure GetTemplate(const aID: integer);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmProductLineAuditTemplateDEF: TfrmProductLineAuditTemplateDEF;

implementation

{$R *.dfm}

uses udmProductLineAuditTemplate;

procedure TfrmProductLineAuditTemplateDEF.acCancelExecute(Sender: TObject);
begin
  datTemplate.Cancel;
end;

procedure TfrmProductLineAuditTemplateDEF.acSaveExecute(Sender: TObject);
begin
  if datTemplate.State in [dsEdit, dsInsert] then datTemplate.Post;
end;

procedure TfrmProductLineAuditTemplateDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTemplate.Active and (datTemplate.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductLineAuditTemplateDEF.btnNewClick(Sender: TObject);
begin
  if datTemplate.State in [dsEdit, dsInsert] then datTemplate.Post;
  datTemplate.Insert;
  edtStage.SetFocus;
end;

procedure TfrmProductLineAuditTemplateDEF.btnAuditDocClick(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    if not(datTemplate.State in [dsEdit, dsinsert]) then datTemplate.Edit;
    datTemplate.FieldByName('LinkToDoc').AsString := OpenDialog1.FileName;
  end;
end;

procedure TfrmProductLineAuditTemplateDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datTemplate.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datTemplate.Post
    else
      datTemplate.Cancel;
  end;
end;

procedure TfrmProductLineAuditTemplateDEF.FormShow(Sender: TObject);
begin
  qryProductLine.Close;
  qryProductLine.Open;

  GetTemplate(FID);
end;

procedure TfrmProductLineAuditTemplateDEF.GetTemplate(const aID: integer);
begin
  datTemplate.Close;
  datTemplate.Parameters.ParamByName('ID').Value := aID;
  datTemplate.Open;
end;

procedure TfrmProductLineAuditTemplateDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmProductLineAuditTemplateDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
