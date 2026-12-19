unit ufrmMTOItemScanIn;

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
  TfrmMTOItemScanIn = class(TPCTSecureForm)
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
    qryHasLocation: TFDQuery;
    qryItemInLocation: TFDQuery;
    datLocation: TFDQuery;
    cmdUpdateLocations: TFDCommand;
    procedure edtItemKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtItemEnter(Sender: TObject);
    procedure History1Click(Sender: TObject);
    procedure datLocationNewRecord(DataSet: TDataSet);
    procedure datLocationAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    function ItemExists(const aItemID: integer): boolean;
    function PastCommittedDeliveryDate(const aItemID: integer): boolean;
    procedure ShowItemInfo(const aItemID: integer);
    function HasLocation(const aBarCode: integer): string;
    function ItemInLocation(const aItem: integer; aLocationCode: String): boolean;
  public
    { Public declarations }
  end;

var
  frmMTOItemScanIn: TfrmMTOItemScanIn;

implementation

{$R *.dfm}

uses udmMTOItemScan, ufrmMTOItemLocationScan, ugasBinder, ufrmLocationHistory,
  ufrmMoveAddCancel, ufrmMTOItemMove, ufrmAddQty;

procedure TfrmMTOItemScanIn.datLocationAfterPost(DataSet: TDataSet);
begin
  inherited;
  cmdUpdateLocations.ParamByName('LocationCode').AsString := DataSet.FieldByName('LocationCode').AsString;
  cmdUpdateLocations.ParamByName('ItemID').AsInteger := DataSet.FieldByName('ItemID').AsInteger;
  cmdUpdateLocations.ParamByName('Qty').AsInteger := DataSet.FieldByName('Qty').AsInteger;
  cmdUpdateLocations.ParamByName('UserID').AsString := gasBinder.UserID;
  cmdUpdateLocations.ParamByName('Comments').AsString := DataSet.FieldByName('Comments').AsString;
  cmdUpdateLocations.Execute();
end;

procedure TfrmMTOItemScanIn.datLocationNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('ItemID').AsInteger := Round(edtItem.Value);
  DataSet.FieldByName('LocationCode').Asstring := HasLocation(Round(edtItem.Value));
end;

procedure TfrmMTOItemScanIn.edtItemEnter(Sender: TObject);
begin
  edtItem.Clear;
end;

procedure TfrmMTOItemScanIn.edtItemKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  frmMTOItemLocationScan: TfrmMTOItemLocationScan;
begin
  if (edtItem.Value > 0) and (key=VK_RETURN) then
  begin
    {$region 'Committed Delivery Date Check'}
    if PastCommittedDeliveryDate(Round(edtItem.Value)) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      lblItemFound.Caption := 'Past Committed Delivery Date - Notify Supervisor';
      lblItemFound.Style.Font.Color := dmMTOItemScan.styBadScan.Color;
      ShowItemInfo(Round(edtItem.Value));
      edtItem.Clear;
      edtItem.SetFocus;
    end
    else
    {$endregion}

    {$region 'BarCode/Item Found'}
    if ItemExists(Round(edtItem.Value)) then
    begin
      PlaySound('C:\Windows\Media\Windows Ding.wav', 0, SND_ASYNC);
      lblItemFound.Style.Font.Color := dmMTOItemScan.styGoodScan.Color;
      ShowItemInfo(Round(edtItem.Value));
      lblItemFound.Caption := 'Item Found - Job#:'+ qryItemInfo.FieldByName('JobNumPart').AsString;

      {$region 'BarCode/Item - Location Found'}
      if Length(HasLocation(Round(edtItem.Value))) > 0   then
      begin
        if ItemInLocation(Round(edtItem.Value), HasLocation(Round(edtItem.Value))) then
        begin
          case frmMoveAddCancel.ShowModal of
          {$region 'Move Item'}
          mrNo:
            begin
              frmMTOItemMove.ItemID := Round(edtItem.Value);
              frmMTOItemMove.LocationCode := HasLocation(Round(edtItem.Value));
              frmMTOItemMove.UserID := gasBinder.UserID;
              frmMTOItemMove.ShowModal;
              edtItem.Clear;
              edtItem.SetFocus;
            end;
          {$endregion}

          {$region 'Add Item'}
          mrIgnore:
            begin
              PlaySound('C:\Windows\Media\Windows Ding.wav', 0, SND_ASYNC);
              datLocation.Close;
              datLocation.ParamByName('Barcode').AsInteger := Round(edtItem.Value);
              datLocation.ParamByName('Locationcode').AsString := HasLocation(Round(edtItem.Value));
              datLocation.Open;
              frmAddQty.ShowModal;
              datLocation.Edit;
              datLocation.FieldByName('Qty').AsInteger := datLocation.FieldByName('Qty').AsInteger + frmAddQty.Qty;
              datLocation.Post;
              ShowItemInfo(Round(edtItem.Value));
              edtItem.Clear;
              edtItem.SetFocus;
            end;
          {$endregion}
          end;
        end
        else
        {$region 'Location not Found'}
        begin
          datLocation.Close;
          datLocation.ParamByName('Barcode').AsInteger := Round(edtItem.Value);
          datLocation.ParamByName('Locationcode').AsString := HasLocation(Round(edtItem.Value));
          datLocation.Open;
          datLocation.Insert;
          if qryItemInfo.FieldByName('Qty').AsInteger = 1 then datLocation.FieldByName('Qty').AsInteger := 1;
        end;
       {$endregion}
      end
      else
      {$endregion}
      begin
        frmMTOItemLocationScan := TfrmMTOItemLocationScan.Create(Self);
        try
          frmMTOItemLocationScan.ItemID := Round(edtItem.Value);
          frmMTOItemLocationScan.UserID := gasBinder.UserID;
          frmMTOItemLocationScan.ShowModal;
        finally
          frmMTOItemLocationScan.Release;
        end;
        edtItem.Clear;
        edtItem.SetFocus;
      end;
    end
    else
    {$endregion}

    {$region 'BarCode/Item Not Found'}
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      lblItemFound.Caption := 'Item not Found';
      lblItemFound.Style.Font.Color := dmMTOItemScan.styBadScan.Color;
      ShowItemInfo(0);
      edtItem.Clear;
      edtItem.SetFocus;
    end;
    {$endregion}
  end;
end;

procedure TfrmMTOItemScanIn.FormCreate(Sender: TObject);
begin
  FormRev := '1.0h';
  inherited;
end;

procedure TfrmMTOItemScanIn.FormShow(Sender: TObject);
begin
  lblItemFound.Caption := '';
end;

function TfrmMTOItemScanIn.HasLocation(const aBarCode: integer): string;
begin
  Result := '';
  qryHasLocation.Close;
  qryHasLocation.ParamByName('BarCode').AsInteger := Round(edtItem.Value);
  qryHasLocation.Open();
  if qryHasLocation.RecordCount <> 0 then
    Result := qryHasLocation.FieldByName('LocationCode').AsString;
  qryHasLocation.Close;
end;

procedure TfrmMTOItemScanIn.History1Click(Sender: TObject);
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

function TfrmMTOItemScanIn.ItemExists(const aItemID: integer): boolean;
begin
  Result := False;
  qryItemFound.Close;
  qryItemFound.ParamByName('Barcode').AsInteger := aItemID;
  qryItemFound.Open();
  if qryItemFound.RecordCount = 1 then
    Result := qryItemFound.FieldByName('ItemFound').AsInteger = 1;
  qryItemFound.Close;
end;

function TfrmMTOItemScanIn.ItemInLocation(const aItem: integer;
  aLocationCode: String): boolean;
begin
  Result := False;
  qryItemInLocation.Close;
  qryItemInLocation.ParamByName('Barcode').AsInteger := aItem;
  qryItemInLocation.ParamByName('Locationcode').AsString := aLocationCode;
  qryItemInLocation.Open();
  if qryItemInLocation.RecordCount = 1 then
    Result := qryItemInLocation.FieldByName('ItemInLocation').AsInteger = 1;
  qryItemInLocation.Close;
end;

function TfrmMTOItemScanIn.PastCommittedDeliveryDate(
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

procedure TfrmMTOItemScanIn.ShowItemInfo(const aItemID: integer);
begin
  qryItemInfo.Close;
  qryItemInfo.ParamByName('Barcode').AsInteger := aItemID;
  qryItemInfo.Open();
end;

end.
