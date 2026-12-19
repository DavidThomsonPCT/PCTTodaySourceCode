unit ufrmCabinetBid;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls, System.UITypes,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit,
  cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.StdCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB;

type
  TfrmCabinetBid = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    datCabBid: TADODataSet;
    dsCabBid: TDataSource;
    pnlCabinetBid: TJvCaptionPanel;
    Label45: TLabel;
    edtBidDate: TcxDBDateEdit;
    Label203: TLabel;
    edtCabBidBy: TcxDBTextEdit;
    Label46: TLabel;
    edtBidAmount: TcxDBCurrencyEdit;
    LabelProd5: TLabel;
    edtProdBidLFbid: TcxDBCurrencyEdit;
    LabelProd6: TLabel;
    edtProdBidPricePerLF: TcxCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtBidAmountPropertiesChange(Sender: TObject);
    procedure edtBidDatePropertiesCloseUp(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    function CalcBidPricePerLF(const aPrice, aLF: real): real;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCabinetBid: TfrmCabinetBid;

implementation

{$R *.dfm}

uses udmProductLines;

procedure TfrmCabinetBid.acCancelExecute(Sender: TObject);
begin
  datCabBid.Cancel;
end;

procedure TfrmCabinetBid.acSaveExecute(Sender: TObject);
begin
  if datCabBid.State in [dsInsert, dsEdit] then datCabBid.Post;
end;

procedure TfrmCabinetBid.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datCabBid.Active and (datCabBid.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmCabinetBid.CalcBidPricePerLF(const aPrice, aLF: real): real;
begin
  Result := 0;
  if (aLF = 0) or (aPrice = 0) then
  else
    Result := aPrice / aLF;
end;

procedure TfrmCabinetBid.edtBidAmountPropertiesChange(Sender: TObject);
begin
  edtProdBidPricePerLF.Value := CalcBidPricePerLF(edtBidAmount.Value, edtProdBidLFbid.Value);
end;

procedure TfrmCabinetBid.edtBidDatePropertiesCloseUp(Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('BidBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('BidBy').AsString := FUserID;
  end;
end;

procedure TfrmCabinetBid.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datCabBid.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datCabBid.Post;
    end;
  end;
end;

procedure TfrmCabinetBid.FormShow(Sender: TObject);
begin
  datCabBid.Close;
  datCabBid.Parameters.ParamByName('JobID').Value := FJobID;
  datCabBid.Open;
end;

end.
