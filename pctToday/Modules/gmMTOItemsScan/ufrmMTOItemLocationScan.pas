unit ufrmMTOItemLocationScan;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxCurrencyEdit,
  cxTextEdit, Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxMaskEdit, cxDropDownEdit, cxCalendar, Winapi.MMSystem,
  System.UITypes, dxUIAClasses;

type
  TfrmMTOItemLocationScan = class(TForm)
    pnlLocationScan: TJvCaptionPanel;
    Label20: TLabel;
    Label21: TLabel;
    Label28: TLabel;
    edtLocationCode: TcxTextEdit;
    edtPutQty: TcxDBCurrencyEdit;
    edtPutComments: TcxDBTextEdit;
    qryItemInfo: TFDQuery;
    dsItemInfo: TDataSource;
    datLocation: TFDQuery;
    dsLocation: TDataSource;
    qryLocationExists: TFDQuery;
    qryItemInLocation: TFDQuery;
    cmdUpdateLocations: TFDCommand;
    pnltemInfo: TJvCaptionPanel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label1: TLabel;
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
    edtMTOID: TcxDBTextEdit;
    Label2: TLabel;
    edtItemLocationCode: TcxDBTextEdit;
    edtLocationQty: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtLocationCodeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtPutCommentsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure datLocationNewRecord(DataSet: TDataSet);
    procedure datLocationAfterPost(DataSet: TDataSet);
    procedure edtPutQtyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FItemID: integer;
    FUserID: string;
    FTotalReceived, FTotalOrdered: integer;
    FLocationCode: String;
    procedure ShowItemInfo(const aItemID: integer);
    function LocationExists(const aLocationCode: String): boolean;
    function ItemInLocation(const aItem: integer; aLocationCode: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ItemID: integer read FItemID write FItemID;
    property LocationCode: string read FLocationCode write FLocationCode;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmMTOItemLocationScan: TfrmMTOItemLocationScan;

implementation

{$R *.dfm}

uses udmMTOItemScan, ufrmMTOItemMove, ufrmMoveAddCancel, ufrmAddQty;

procedure TfrmMTOItemLocationScan.datLocationAfterPost(DataSet: TDataSet);
begin
  cmdUpdateLocations.ParamByName('LocationCode').AsString := DataSet.FieldByName('LocationCode').AsString;
  cmdUpdateLocations.ParamByName('ItemID').AsInteger := DataSet.FieldByName('ItemID').AsInteger;
  cmdUpdateLocations.ParamByName('Qty').AsInteger := DataSet.FieldByName('Qty').AsInteger;
  cmdUpdateLocations.ParamByName('UserID').AsString := FUserID;
  cmdUpdateLocations.ParamByName('Comments').AsString := DataSet.FieldByName('Comments').AsString;
  cmdUpdateLocations.Execute();
end;

procedure TfrmMTOItemLocationScan.datLocationNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ItemID').AsInteger := FItemID;
  DataSet.FieldByName('LocationCode').Asstring := edtLocationCode.Text;
end;

procedure TfrmMTOItemLocationScan.edtLocationCodeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    datLocation.Cancel;
    Close;
  end
  else
  {$endregion}

  if (Key = VK_RETURN) or (key = VK_TAB) then
  begin
    {$region 'Invalid Location'}
    if (dmMTOItemScan.IsNumeric(edtLocationCode.Text)) or (Length(edtLocationCode.Text) = 0) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Location not valid.', mtError, [mbOK], 0);
      exit;
    end
    else
    {$endregion}

    {$region 'Location Exist'}
    if LocationExists(edtLocationCode.Text) then
    begin
      if ItemInLocation(FItemID, edtLocationCode.Text) then
      begin
        case frmMoveAddCancel.ShowModal of
        {$region 'Move Item'}
        mrNo:
          begin
            frmMTOItemMove.ItemID := FItemID;
            frmMTOItemMove.LocationCode := edtLocationCode.Text;
            frmMTOItemMove.UserID := FUserID;
            frmMTOItemMove.ShowModal;
            Close;
          end;
        {$endregion}

        {$region 'Add Item'}
        mrIgnore:
          begin
            PlaySound('C:\Windows\Media\Windows Ding.wav', 0, SND_ASYNC);
            datLocation.Close;
            datLocation.ParamByName('Barcode').AsInteger := FItemID;
            datLocation.ParamByName('Locationcode').AsString := edtLocationCode.Text;
            datLocation.Open;
            frmAddQty.ShowModal;
            datLocation.Edit;
            datLocation.FieldByName('Qty').AsInteger := datLocation.FieldByName('Qty').AsInteger + frmAddQty.Qty;
            datLocation.Post;
          end;
        {$endregion}
        end;
      end
      else
      {$region 'Location not Found'}
      begin
        datLocation.Close;
        datLocation.ParamByName('Barcode').AsInteger := FItemID;
        datLocation.ParamByName('Locationcode').AsString := edtLocationCode.Text;
        datLocation.Open;
        datLocation.Insert;
        if qryItemInfo.FieldByName('Qty').AsInteger = 1 then datLocation.FieldByName('Qty').AsInteger := 1;
        edtPutQty.SetFocus;
      end;
     {$endregion}
    end
    {$endregion}
    else
    {$region 'Location not Found'}
    begin
      datLocation.Close;
      datLocation.ParamByName('Barcode').AsInteger := FItemID;
      datLocation.ParamByName('Locationcode').AsString := edtLocationCode.Text;
      datLocation.Open;
      datLocation.Insert;
      if (qryItemInfo.FieldByName('Qty').AsInteger = 1) and
        not((FTotalReceived > Round(edtPutQty.Value)) or (Round(edtPutQty.Value) > FTotalOrdered)) then
      begin
        datLocation.FieldByName('Qty').AsInteger := 1;
        if datLocation.State in [dsEdit, dsInsert] then datLocation.Post;
        Close;
      end;
      edtPutQty.SetFocus;
    end;
   {$endregion}
  end;
end;

procedure TfrmMTOItemLocationScan.edtPutCommentsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    datLocation.Cancel;
    edtLocationCode.SetFocus;
  end;
  {$endregion}

  {$region 'Enter Comment'}
  if (Key = VK_RETURN) then
  begin
    if (Round(edtPutQty.Value) = 0) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Please enter a Qty.', mtError, [mbOK], 0);
      edtPutQty.SetFocus;
    end
    else
    begin
      if datLocation.State in [dsEdit, dsInsert] then datLocation.Post;
      Close;
    end;
  end;
  {$endregion}
end;

procedure TfrmMTOItemLocationScan.edtPutQtyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    datLocation.Cancel;
    edtLocationCode.SetFocus;
    exit;
  end;
  {$endregion}

  {$region 'Enter Qty'}
  if (Key = VK_RETURN) or (Key = VK_TAB) then
  begin
    if (Round(edtPutQty.Value) = 0) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Please enter a Qty.', mtError, [mbOK], 0);
      edtPutQty.SetFocus;
    end
    else
//    if (FTotalReceived > Round(edtPutQty.Value)) or (Round(edtPutQty.Value) > FTotalOrdered) then
    if (Round(edtPutQty.Value) + FTotalReceived) > FTotalOrdered then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Cannot Receive more than Ordered.', mtError, [mbOK], 0);
      edtPutQty.SetFocus;
    end
    else
    begin
      if datLocation.State in [dsEdit, dsInsert] then datLocation.Post;
      Close;
    end;
  end;
  {$endregion}
end;

procedure TfrmMTOItemLocationScan.FormShow(Sender: TObject);
begin
  ShowItemInfo(FItemID);
  if Length(FLocationCode) > 0 then
  begin
    edtLocationCode.Text := FLocationCode;
    datLocation.Close;
    datLocation.ParamByName('Barcode').AsInteger := FItemID;
    datLocation.ParamByName('Locationcode').AsString := edtLocationCode.Text;
    datLocation.Open;
    datLocation.Edit;
    edtPutQty.SetFocus;
  end;
end;

function TfrmMTOItemLocationScan.ItemInLocation(const aItem: integer;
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

function TfrmMTOItemLocationScan.LocationExists(const aLocationCode: String): boolean;
begin
  Result := False;
  qryLocationExists.Close;
  qryLocationExists.ParamByName('LocationCode').AsString := aLocationCode;
  qryLocationExists.Open();
  if qryLocationExists.RecordCount = 1 then
    Result := qryLocationExists.FieldByName('LocationExists').AsInteger = 1;
  qryLocationExists.Close;
end;

procedure TfrmMTOItemLocationScan.ShowItemInfo(const aItemID: integer);
begin
  pnltemInfo.Visible := True;
  qryItemInfo.Close;
  qryItemInfo.ParamByName('Barcode').AsInteger := aItemID;
  qryItemInfo.Open();
  pnltemInfo.Caption := 'Item Info - Job# '+qryItemInfo.FieldByName('JobNumPart').AsString;
  FTotalReceived := qryItemInfo.FieldByName('TotalReceivedQty').AsInteger;
  FTotalOrdered := qryItemInfo.FieldByName('Qty').AsInteger;
end;

end.
