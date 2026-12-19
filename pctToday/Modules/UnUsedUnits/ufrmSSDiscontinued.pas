unit ufrmSSDiscontinued;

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
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit,
  cxCalendar, cxCurrencyEdit, cxMemo, System.UITypes;

type
  TfrmSSSKUDisconutined = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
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
    datSKU: TFDQuery;
    dsSKU: TDataSource;
    pnlSSProducts: TJvCaptionPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label3: TLabel;
    mComments: TcxDBMemo;
    edtLength: TcxDBCurrencyEdit;
    edtWidth: TcxDBCurrencyEdit;
    edtThickness: TcxDBTextEdit;
    edtWasteFactor: TcxDBCurrencyEdit;
    edtFinish: TcxDBTextEdit;
    qryReason: TFDQuery;
    dsReason: TDataSource;
    GroupBox1: TGroupBox;
    Label11: TLabel;
    Label1: TLabel;
    edtDiscontinuedBy: TcxDBTextEdit;
    Label2: TLabel;
    cbDiscontinuedReasonID: TcxDBLookupComboBox;
    edtDiscontinued: TcxDBDateEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datSKUBeforePost(DataSet: TDataSet);
    procedure edtDiscontinuedPropertiesChange(Sender: TObject);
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
  frmSSSKUDisconutined: TfrmSSSKUDisconutined;

implementation

{$R *.dfm}

uses udmSSProducts;

procedure TfrmSSSKUDisconutined.acCancelExecute(Sender: TObject);
begin
  datSKU.Cancel;
end;

procedure TfrmSSSKUDisconutined.acSaveExecute(Sender: TObject);
begin
  if datSKU.State in [dsEdit, dsInsert] then datSKU.Post;
end;

procedure TfrmSSSKUDisconutined.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSKU.Active and (datSKU.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSSSKUDisconutined.datSKUBeforePost(DataSet: TDataSet);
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

procedure TfrmSSSKUDisconutined.edtDiscontinuedPropertiesChange(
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

procedure TfrmSSSKUDisconutined.FormClose(Sender: TObject;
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

procedure TfrmSSSKUDisconutined.FormShow(Sender: TObject);
begin
  qryReason.Close;
  qryReason.Open();
  GetSKU(FSKUID);
end;

procedure TfrmSSSKUDisconutined.GetProduct(const aProductID: integer);
begin
  qryProducts.Close;
  qryProducts.ParamByName('ProductID').Value := aProductID;
  qryProducts.Open;
end;

procedure TfrmSSSKUDisconutined.GetSKU(const aSKUID: integer);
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
