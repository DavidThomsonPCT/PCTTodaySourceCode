unit ufrmNewEdgebandingItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Data.DB,
  dxmdaset, Vcl.StdCtrls, cxCurrencyEdit, cxDBEdit, System.UITypes, frxBarcode,
  frxClass, frxDBSet, frCoreClasses, Vcl.Grids, Vcl.DBGrids;

type
  TfrmNewEdgebandingItem = class(TForm)
    v: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    qryMaterialClasses: TFDQuery;
    dsMaterialClasses: TDataSource;
    Label4: TLabel;
    cbMaterialClassID: TcxDBLookupComboBox;
    edtPartNum: TcxDBTextEdit;
    edtPartDescription: TcxDBTextEdit;
    edtQty: TcxDBCurrencyEdit;
    btnCreateItem: TButton;
    datMTOOrder: TFDQuery;
    qryGetMTOID: TFDQuery;
    frxMTOLabels: TfrxReport;
    frxBarCodeObject1: TfrxBarCodeObject;
    dsMTOOrder: TDataSource;
    frxLabels: TfrxDBDataset;
    Label5: TLabel;
    edtBarcode: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCreateItemClick(Sender: TObject);
    procedure datMTOOrderNewRecord(DataSet: TDataSet);
    procedure datMTOOrderAfterPost(DataSet: TDataSet);
  private
    FID, FMTOID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property MTOID: integer read FMTOID write FMTOID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmNewEdgebandingItem: TfrmNewEdgebandingItem;

implementation

{$R *.dfm}

uses udmEdgeBandingItemsToGet;

procedure TfrmNewEdgebandingItem.btnCreateItemClick(Sender: TObject);
begin
  if datMTOOrder.State in [dsEdit, dsInsert] then datMTOOrder.Post;

  datMTOOrder.Close;
  datMTOOrder.ParamByName('MTOID').Value := FMTOID;
  datMTOOrder.ParamByName('ID').Value := FID;
  datMTOOrder.Open;

  if frxMTOLabels.PrepareReport then frxMTOLabels.ShowPreparedReport;

  FID := -1;
  datMTOOrder.Close;
  datMTOOrder.ParamByName('MTOID').Value := FMTOID;
  datMTOOrder.ParamByName('ID').Value := FID;
  datMTOOrder.Open;
  edtPartNum.SetFocus;
end;

procedure TfrmNewEdgebandingItem.datMTOOrderAfterPost(DataSet: TDataSet);
begin
  FID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmNewEdgebandingItem.datMTOOrderNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('MaterialClassID').AsInteger := 1;
  DataSet.FieldByName('MTO_ID').AsInteger := FMTOID;
  DataSet.FieldByName('Order_LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('Order_LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('Order_Date').AsDateTime := Now;
  DataSet.FieldByName('Order_By').AsString := FUserID;
  DataSet.FieldByName('Expected_Date').AsDateTime := Now;
  DataSet.FieldByName('Received_Date').AsDateTime := Now;
  DataSet.FieldByName('Received_By').AsString := FUserID;
  DataSet.FieldByName('PONum').AsString := 'in-stcok';
end;

procedure TfrmNewEdgebandingItem.FormShow(Sender: TObject);
begin
  FID := 0;
  qryMaterialClasses.Close;
  qryMaterialClasses.Open();

  qryGetMTOID.Close;
  qryGetMTOID.Open();

  if qryGetMTOID.RecordCount = 1 then
  begin
    FMTOID := qryGetMTOID.FieldByName('MTOID').AsInteger;
  end
  else
    MessageDlg('New Item cannot be created.'+#13+#10+'MTO # is missing For Job # 1.', mtError, [mbOK], 0);

  datMTOOrder.Close;
  datMTOOrder.ParamByName('MTOID').Value := FMTOID;
  datMTOOrder.ParamByName('ID').Value := FID;
  datMTOOrder.Open;
  datMTOOrder.Insert;
  edtPartNum.SetFocus;
end;

end.
