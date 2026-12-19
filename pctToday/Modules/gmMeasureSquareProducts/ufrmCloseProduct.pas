unit ufrmCloseProduct;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel, cxMemo, cxDBEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes;

type
  TfrmCloseProduct = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlClose: TJvCaptionPanel;
    datProduct: TFDQuery;
    dsProduct: TDataSource;
    edtClosedDate: TcxDBDateEdit;
    edtClosedBy: TcxDBTextEdit;
    mClosedReason: TcxDBMemo;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtDescription: TcxDBTextEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtClosedDatePropertiesChange(Sender: TObject);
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
  frmCloseProduct: TfrmCloseProduct;

implementation

{$R *.dfm}

uses udmMeasureSquareProducts;

procedure TfrmCloseProduct.acCancelExecute(Sender: TObject);
begin
  datProduct.Cancel;
end;

procedure TfrmCloseProduct.acSaveExecute(Sender: TObject);
begin
  if datProduct.State in [dsInsert, dsEdit] then datProduct.Post;
end;

procedure TfrmCloseProduct.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProduct.Active and (datProduct.State IN [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCloseProduct.edtClosedDatePropertiesChange(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then
  begin
    if Length(edtClosedDate.Text) = 0 then
      datProduct.FieldByName('ClosedBy').Clear
    else
      datProduct.FieldByName('ClosedBy').AsString:= FUserID;
  end;
end;

procedure TfrmCloseProduct.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProduct.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProduct.Post
    else
      datProduct.Cancel;
  end;
end;

procedure TfrmCloseProduct.FormShow(Sender: TObject);
begin
  datProduct.Close;
  datProduct.ParamByName('ID').AsInteger := FID;
  datProduct.Open();
end;

end.
