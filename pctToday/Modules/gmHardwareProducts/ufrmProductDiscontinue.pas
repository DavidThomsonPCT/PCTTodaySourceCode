unit ufrmProductDiscontinue;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxDropDownEdit, cxCalendar, cxMaskEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox;

type
  TfrmProductDiscontinue = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryReasons: TFDQuery;
    dsReasons: TDataSource;
    datProduct: TFDQuery;
    dsProduct: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    GroupBox1: TGroupBox;
    Label11: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    edtDiscontinuedBy: TcxDBTextEdit;
    cbDiscontinuedReasonID: TcxDBLookupComboBox;
    edtDiscontinued: TcxDBDateEdit;
    procedure FormShow(Sender: TObject);
    procedure datProductNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    FProductID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductDiscontinue: TfrmProductDiscontinue;

implementation

{$R *.dfm}

uses udmHardwareProducts;

procedure TfrmProductDiscontinue.acCancelExecute(Sender: TObject);
begin
  datProduct.Cancel;
end;

procedure TfrmProductDiscontinue.acSaveExecute(Sender: TObject);
begin
  if datProduct.State in dsEditModes then datProduct.Post;
end;

procedure TfrmProductDiscontinue.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProduct.Active and (datProduct.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductDiscontinue.datProductNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('DiscontinuedBy').AsString := FUserID;
end;

procedure TfrmProductDiscontinue.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProduct.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProduct.Post
    else
      datProduct.Cancel;
  end;
end;

procedure TfrmProductDiscontinue.FormShow(Sender: TObject);
begin
  qryReasons.Close;
  qryReasons.Open();

  datProduct.Close;
  datProduct.ParamByName('ProductID').AsInteger := FProductID;
  datProduct.Open();
end;

end.
