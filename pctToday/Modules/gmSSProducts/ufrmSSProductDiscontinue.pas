unit ufrmSSProductDiscontinue;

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
  cxDBLookupComboBox, cxCurrencyEdit, System.UITypes;

type
  TfrmSSProductDiscontinue = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryReason: TFDQuery;
    dsReason: TDataSource;
    datProduct: TFDQuery;
    dsProduct: TDataSource;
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
    GroupBox1: TGroupBox;
    Label11: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    edtDiscontinuedBy: TcxDBTextEdit;
    cbDiscontinuedReasonID: TcxDBLookupComboBox;
    edtDiscontinued: TcxDBDateEdit;
    Label3: TLabel;
    Label4: TLabel;
    qrySKUCount: TFDQuery;
    dsSKUCount: TDataSource;
    qryLocationCount: TFDQuery;
    dsLocationCount: TDataSource;
    edtSKUCount: TcxCurrencyEdit;
    edtLocationCount: TcxCurrencyEdit;
    Label5: TLabel;
    updDiscontinueSKUs: TFDCommand;
    procedure edtDiscontinuedPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datProductBeforePost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure datProductAfterPost(DataSet: TDataSet);
  private
    FProductID: integer;
    FUserID: String;
    procedure GetProduct(const aProductID: integer);
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSSProductDiscontinue: TfrmSSProductDiscontinue;

implementation

{$R *.dfm}

uses udmSSProducts;

procedure TfrmSSProductDiscontinue.acCancelExecute(Sender: TObject);
begin
  datProduct.Cancel;
end;

procedure TfrmSSProductDiscontinue.acSaveExecute(Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then datProduct.Post;
end;

procedure TfrmSSProductDiscontinue.datProductAfterPost(DataSet: TDataSet);
begin
  updDiscontinueSKUs.ParamByName('ProductID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  updDiscontinueSKUs.ParamByName('UserID').AsString := FUserID;
  updDiscontinueSKUs.ParamByName('ReasonID').AsInteger := DataSet.FieldByName('DiscontinuedReasonID').AsInteger;
  updDiscontinueSKUs.ParamByName('DiscontinuedDate').AsDateTime := DataSet.FieldByName('Discontinued').AsDateTime;
  updDiscontinueSKUs.Execute();
end;

procedure TfrmSSProductDiscontinue.datProductBeforePost(DataSet: TDataSet);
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
  if (MessageDlg('Are you Sure?'+#13+#10+'All Product SKU will be Discontinued.', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then Abort;
end;

procedure TfrmSSProductDiscontinue.edtDiscontinuedPropertiesChange(
  Sender: TObject);
begin
  if datProduct.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      datProduct.FieldByName('DiscontinuedBy').Clear;
      datProduct.FieldByName('Discontinued').Clear;
    end
    else
    begin
      datProduct.FieldByName('DiscontinuedBy').AsString := FUserID;
    end;
  end;
end;

procedure TfrmSSProductDiscontinue.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProduct.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProduct.Post
    else
      datProduct.Cancel;
  end;
end;

procedure TfrmSSProductDiscontinue.FormShow(Sender: TObject);
begin
  qryReason.Close;
  qryReason.Open();
  GetProduct(FProductID);

  qrySKUCount.Close;
  qrySKUCount.ParamByName('ProductID').Value := FProductID;
  qrySKUCount.Open;
  edtSKUCount.Value := 0;
  if qrySKUCount.RecordCount = 1 then edtSKUCount.Value := qrySKUCount.FieldByName('SKUCount').AsInteger;
  qrySKUCount.Close;

  qryLocationCount.Close;
  qryLocationCount.ParamByName('ProductID').Value := FProductID;
  qryLocationCount.Open;
  edtLocationCount.Value := 0;
  if qryLocationCount.RecordCount = 1 then edtLocationCount.Value := qryLocationCount.FieldByName('LocationCount').AsInteger;
  qryLocationCount.Close;
end;

procedure TfrmSSProductDiscontinue.GetProduct(const aProductID: integer);
begin
  datProduct.Close;
  datProduct.ParamByName('ProductID').Value := aProductID;
  datProduct.Open;
end;

end.
