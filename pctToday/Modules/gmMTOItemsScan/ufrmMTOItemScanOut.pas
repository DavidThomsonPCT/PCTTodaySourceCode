unit ufrmMTOItemScanOut;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel, Vcl.StdCtrls,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxTextEdit,
  cxCurrencyEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxDBEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Winapi.MMSystem, cxBlobEdit, cxCheckBox, System.UITypes, uPCTSecureForm,
  Vcl.ComCtrls, Vcl.Menus, dxUIAClasses;

type
  TfrmMTOItemScanOut = class(TPCTSecureForm)
    pnlScanItem: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtItem: TcxCurrencyEdit;
    lblItemFound: TcxLabel;
    qryItemInfo: TFDQuery;
    dsItemInfo: TDataSource;
    qryItemFound: TFDQuery;
    qryPastCommittedDeliveryDate: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    History1: TMenuItem;
    pnltemInfo: TJvCaptionPanel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtPartNum: TcxDBTextEdit;
    edtQty: TcxDBTextEdit;
    edtUOM: TcxDBTextEdit;
    edtManuf: TcxDBTextEdit;
    edtWONum: TcxDBTextEdit;
    edtRoomCabNo: TcxDBTextEdit;
    edtQuantityReceiced: TcxDBTextEdit;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    edtPartDescription: TcxDBTextEdit;
    edtItemLocationCode: TcxDBTextEdit;
    edtMTOID: TcxDBTextEdit;
    edtLocationQty: TcxDBTextEdit;
    qryItemLocationFound: TFDQuery;
    procedure edtItemKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtItemEnter(Sender: TObject);
    procedure History1Click(Sender: TObject);
  private
    { Private declarations }
    function ItemExists(const aItemID: integer): boolean;
    function ItemLocationExists(const aItemID: integer): boolean;
    function PastCommittedDeliveryDate(const aItemID: integer): boolean;
    procedure ShowItemInfo(const aItemID: integer);
  public
    { Public declarations }
  end;

var
  frmMTOItemScanOut: TfrmMTOItemScanOut;

implementation

{$R *.dfm}

uses udmMTOItemScan, ufrmMTOGetItem, ugasBinder, ufrmLocationHistory;

procedure TfrmMTOItemScanOut.edtItemEnter(Sender: TObject);
begin
  edtItem.Clear;
end;

procedure TfrmMTOItemScanOut.edtItemKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  frmMTOGetItem: TfrmMTOGetItem;
begin
  if (edtItem.Value > 0) and (key=VK_RETURN) then
  begin
//    if PastCommittedDeliveryDate(Round(edtItem.Value)) then
//    begin
//      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
//      lblItemFound.Caption := 'Past Committed Delivery Date - Notify Supervisor';
//      lblItemFound.Style.Font.Color := dmMTOItemScan.styBadScan.Color;
//      ShowItemInfo(Round(edtItem.Value));
//      edtItem.Clear;
//      edtItem.SetFocus;
//    end
//    else
    if ItemExists(Round(edtItem.Value)) then
    begin
      if ItemLocationExists(Round(edtItem.Value)) then
      begin
        PlaySound('C:\Windows\Media\Windows Ding.wav', 0, SND_ASYNC);
        lblItemFound.Style.Font.Color := dmMTOItemScan.styGoodScan.Color;
        ShowItemInfo(Round(edtItem.Value));
        lblItemFound.Caption := 'Item Found - Job#:'+ qryItemInfo.FieldByName('JobNumPart').AsString;
        frmMTOGetItem := TfrmMTOGetItem.Create(Self);
        try
          frmMTOGetItem.ItemID := Round(edtItem.Value);
          frmMTOGetItem.LocationCode := edtItemLocationCode.Text;
          frmMTOGetItem.UserID := gasBinder.UserID;
          frmMTOGetItem.ShowModal;
        finally
          frmMTOGetItem.Release;
        end;
        edtItem.Clear;
        edtItem.SetFocus;
      end
      else
      begin
        PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
        lblItemFound.Caption := 'Item not found at any Location';
        lblItemFound.Style.Font.Color := dmMTOItemScan.styBadScan.Color;
        ShowItemInfo(0);
        edtItem.Clear;
        edtItem.SetFocus;
      end;
    end
    else
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      lblItemFound.Caption := 'Item not Found';
      lblItemFound.Style.Font.Color := dmMTOItemScan.styBadScan.Color;
      ShowItemInfo(0);
      edtItem.Clear;
      edtItem.SetFocus;
    end;
  end;
end;

procedure TfrmMTOItemScanOut.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmMTOItemScanOut.FormShow(Sender: TObject);
begin
  lblItemFound.Caption := '';
end;

procedure TfrmMTOItemScanOut.History1Click(Sender: TObject);
var
  frmLocationHistory : TfrmLocationHistory;
begin
  inherited;
  frmLocationHistory := TfrmLocationHistory.Create(Self);
  try
    frmLocationHistory.ShowModal;
  finally
    frmLocationHistory.Release;
  end;
end;

function TfrmMTOItemScanOut.ItemExists(const aItemID: integer): boolean;
begin
  Result := False;
  qryItemFound.Close;
  qryItemFound.ParamByName('Barcode').AsInteger := aItemID;
  qryItemFound.Open();
  if qryItemFound.RecordCount = 1 then
  begin
    Result := qryItemFound.FieldByName('ItemFound').AsInteger > 0;
  end;
  qryItemFound.Close;
end;

function TfrmMTOItemScanOut.ItemLocationExists(const aItemID: integer): boolean;
begin
  Result := False;
  qryItemLocationFound.Close;
  qryItemLocationFound.ParamByName('Barcode').AsInteger := aItemID;
  qryItemLocationFound.Open();
  if qryItemLocationFound.RecordCount = 1 then
  begin
    Result := qryItemLocationFound.FieldByName('LocationFound').AsInteger > 0;
  end;
  qryItemLocationFound.Close;
end;

function TfrmMTOItemScanOut.PastCommittedDeliveryDate(
  const aItemID: integer): boolean;
begin
  Result := False;
  qryPastCommittedDeliveryDate.Close;
  qryPastCommittedDeliveryDate.ParamByName('Barcode').AsInteger := aItemID;
  qryPastCommittedDeliveryDate.Open();
  if qryPastCommittedDeliveryDate.RecordCount = 1 then
    Result := qryPastCommittedDeliveryDate.FieldByName('PastCommittedDeliveryDate').AsInteger = 1;
  qryPastCommittedDeliveryDate.Close;
end;

procedure TfrmMTOItemScanOut.ShowItemInfo(const aItemID: integer);
begin
  qryItemInfo.Close;
  qryItemInfo.ParamByName('Barcode').AsInteger := aItemID;
  qryItemInfo.Open();
end;

end.
