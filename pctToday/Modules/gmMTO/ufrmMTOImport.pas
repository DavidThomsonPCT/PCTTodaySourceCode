unit ufrmMTOImport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, dxmdaset, Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxDBData, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, dxScrollbarAnnotations,
  dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.UITypes;

type
  TfrmMTOImport = class(TForm)
    mImport: TdxMemData;
    dsImport: TDataSource;
    mImportQty: TStringField;
    mImportHeight: TStringField;
    mImportWidth: TStringField;
    mImportCab: TStringField;
    mImportFeet: TStringField;
    mImportPartNumber: TStringField;
    mImportiQty: TIntegerField;
    JvCaptionPanel1: TJvCaptionPanel;
    grdImport: TcxGrid;
    tvImport: TcxGridDBTableView;
    tvImportRecId: TcxGridDBColumn;
    tvImportQty: TcxGridDBColumn;
    tvImportiQty: TcxGridDBColumn;
    tvImportPartNumber: TcxGridDBColumn;
    tvImportWidth: TcxGridDBColumn;
    tvImportHeight: TcxGridDBColumn;
    tvImportCab: TcxGridDBColumn;
    tvImportFeet: TcxGridDBColumn;
    lvImport: TcxGridLevel;
    Panel1: TPanel;
    btnCreateItems: TButton;
    pnlMemo: TPanel;
    Memo1: TMemo;
    btnImport: TButton;
    Splitter1: TSplitter;
    pnlItemDescription: TJvCaptionPanel;
    lbItemDescription: TLabel;
    edtItemDescription: TEdit;
    datMTOOrders: TFDQuery;
    procedure btnImportClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure mImportCalcFields(DataSet: TDataSet);
    procedure btnCreateItemsClick(Sender: TObject);
    procedure Memo1Change(Sender: TObject);
  private
    FMTOID: Integer;
    FUserID: String;
    { Private declarations }
    procedure CreateMTOItems;
    procedure SetMTOID(const Value: Integer);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property MTOID: Integer read FMTOID write SetMTOID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmMTOImport: TfrmMTOImport;

implementation

{$R *.dfm}

uses udmMTO;

procedure TfrmMTOImport.btnImportClick(Sender: TObject);
var
  I, J: Integer;
  sl: TStringList;
  iQty: Integer;
  fn: string;
begin
  if Memo1.Lines.Count = 0 then
  begin
    MessageDlg('Nothing to Import.', mtInformation, [mbOK], 0);
  end
  else
  begin
    mImport.Close;
    mImport.Open;
    sl := TStringList.Create;
    sl.Delimiter := CHR(9);
    sl.StrictDelimiter := True;
    for I := 0 to Memo1.Lines.Count - 1 do
    begin
      sl.DelimitedText := Memo1.Lines[I];
      if Length(Trim(sl.Strings[0])) = 0 then continue;
      iQty := StrToIntDef(Trim(sl.Strings[0]),-1);
      if iQty = -1 then continue;

      mImport.Append;
      for J := 0 to sl.Count - 1 do
      begin
        if j > 5 then continue;
        fn := mImport.Fields[j].FieldName;
        mImport.Fields[j+1].AsString := sl.Strings[j];
      end;
      mImport.Post;
    end;
    sl.Free;
  end;
  btnCreateItems.Enabled := mImport.RecordCount > 0;
end;

procedure TfrmMTOImport.CreateMTOItems;
var
  iQty: Integer;
begin
  datMTOOrders.Close;
  datMTOOrders.ParamByName('MTOID').AsInteger := FMTOID;
  datMTOOrders.Open;

  mImport.DisableControls;

  mImport.First;
  while not mImport.eof do
  begin
    if mImport.FieldByName('Qty').AsInteger > 0 then
    begin
      if Length(Trim(mImport.FieldByName('Qty').AsString)) > 0 then
      begin
        iQty := StrTointDef(mImport.FieldByName('Qty').AsString,0);
        datMTOOrders.Insert;
        datMTOOrders.FieldByName('MTO_ID').AsInteger := FMTOID;
        datMTOOrders.FieldByName('PartNum').AsString := mImport.FieldByName('PartNumber').AsString;
        datMTOOrders.FieldByName('PartDescription').AsString := edtItemDescription.Text;
        datMTOOrders.FieldByName('Room_Cabinets').AsString := mImport.FieldByName('Cab').AsString;
        datMTOOrders.FieldByName('Qty').AsInteger := iQty;
        datMTOOrders.FieldByName('Order_LoggedInDate').AsDateTime := Now;
        datMTOOrders.FieldByName('Order_LoggedInBy').AsString := FUserID;
        datMTOOrders.Post;
      end;
    end;
    mImport.Next;
  end;
  mImport.First;
  mImport.EnableControls;

end;

procedure TfrmMTOImport.btnCreateItemsClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to create MTOs for these items?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CreateMTOItems;
    Close;
  end;
end;

procedure TfrmMTOImport.mImportCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('PartNumber').AsString :=
    Trim(DataSet.FieldByName('Width').AsString) + ' x '+
      Trim(DataSet.FieldByName('Height').AsString);

  DataSet.FieldByName('iQty').AsInteger :=
    StrToIntDef(DataSet.FieldByName('Qty').AsString,0);
end;

procedure TfrmMTOImport.FormShow(Sender: TObject);
begin
  Memo1.Lines.Clear;
end;

procedure TfrmMTOImport.Memo1Change(Sender: TObject);
begin
  btnImport.Enabled := Memo1.Lines.Count > 0;
end;

procedure TfrmMTOImport.SetMTOID(const Value: Integer);
begin
  FMTOID := Value;
end;

procedure TfrmMTOImport.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
