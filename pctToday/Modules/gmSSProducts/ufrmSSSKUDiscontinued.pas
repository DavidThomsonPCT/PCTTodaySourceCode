unit ufrmSSSKUDiscontinued;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxCurrencyEdit,
  cxTextEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxDropDownEdit, cxCalendar, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, System.UITypes;

type
  TfrmSSSKUDiscontinued = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datSKU: TFDQuery;
    dsSKU: TDataSource;
    qryReason: TFDQuery;
    dsReason: TDataSource;
    qryProducts: TFDQuery;
    dsProducts: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    edtProductName: TcxDBTextEdit;
    edtVendor: TcxDBTextEdit;
    edtMaterialType: TcxDBTextEdit;
    edtPatternType: TcxDBTextEdit;
    edtBookMatch: TcxDBTextEdit;
    edtDimension: TcxDBTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    Label3: TLabel;
    edtFinish: TcxDBTextEdit;
    Label7: TLabel;
    edtLength: TcxDBCurrencyEdit;
    Label9: TLabel;
    edtThickness: TcxDBTextEdit;
    Label8: TLabel;
    edtWidth: TcxDBCurrencyEdit;
    Label10: TLabel;
    edtWasteFactor: TcxDBCurrencyEdit;
    Label6: TLabel;
    mComments: TcxDBMemo;
    GroupBox1: TGroupBox;
    Label11: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    edtDiscontinuedBy: TcxDBTextEdit;
    cbDiscontinuedReasonID: TcxDBLookupComboBox;
    edtDiscontinued: TcxDBDateEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtDiscontinuedPropertiesChange(Sender: TObject);
    procedure datSKUBeforePost(DataSet: TDataSet);
  private
    FSKUID: integer;
    FUserID: String;
    procedure GetSKU(const aSKUID: integer);
    procedure GetProduct(const aProductID: integer);
    { Private declarations }
  public
    { Public declarations }
    property SKUID: integer read FSKUID write FSKUID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSSSKUDiscontinued: TfrmSSSKUDiscontinued;

implementation

{$R *.dfm}

uses udmSSProducts;

procedure TfrmSSSKUDiscontinued.acCancelExecute(Sender: TObject);
begin
  datSKU.Cancel;
end;

procedure TfrmSSSKUDiscontinued.acSaveExecute(Sender: TObject);
begin
  if datSKU.State in [dsEdit, dsInsert] then datSKU.Post;
end;

procedure TfrmSSSKUDiscontinued.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSKU.Active and (datSKU.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSSSKUDiscontinued.datSKUBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('DiscontinuedReasonID').IsNull then
  begin
    MessageDlg('Please select a Reason.', mtError, [mbOK], 0);
    Abort;
  end;
  if DataSet.FieldByName('Discontinued').IsNull then
  begin
    MessageDlg('Please select a Date.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmSSSKUDiscontinued.edtDiscontinuedPropertiesChange(
  Sender: TObject);
begin
  if datSKU.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      datSKU.FieldByName('DiscontinuedBy').Clear;
      datSKU.FieldByName('Discontinued').Clear;
    end
    else
    begin
      datSKU.FieldByName('DiscontinuedBy').AsString := FUserID;
    end;
  end;
end;

procedure TfrmSSSKUDiscontinued.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datSKU.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datSKU.Post
    else
      datSKU.Cancel;
  end;
end;

procedure TfrmSSSKUDiscontinued.FormShow(Sender: TObject);
begin
  qryReason.Close;
  qryReason.Open();
  GetSKU(FSKUID);
end;

procedure TfrmSSSKUDiscontinued.GetProduct(const aProductID: integer);
begin
  qryProducts.Close;
  qryProducts.ParamByName('ProductID').Value := aProductID;
  qryProducts.Open;
end;

procedure TfrmSSSKUDiscontinued.GetSKU(const aSKUID: integer);
begin
  datSKU.Close;
  datSKU.ParamByName('SKUID').Value := aSKUID;
  datSKU.Open;
  if datSKU.RecordCount = 1 then
  begin
    GetProduct(datSKU.FieldByName('ProductID').AsInteger);
  end;
end;

end.
