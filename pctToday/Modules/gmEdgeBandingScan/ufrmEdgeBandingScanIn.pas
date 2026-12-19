unit ufrmEdgeBandingScanIn;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit,
  Vcl.StdCtrls, cxTextEdit, cxCurrencyEdit, cxLabel, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Winapi.MMSystem, uPCTSecureForm,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, System.UITypes, Vcl.ComCtrls;

type
  TfrmEdgeBandingScanIn = class(TPCTSecureForm)
    pnlScanItem: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtItem: TcxCurrencyEdit;
    lblItemFound: TcxLabel;
    pnlItemInfo: TJvCaptionPanel;
    Label6: TLabel;
    Label10: TLabel;
    Label2: TLabel;
    edtPartNum: TcxDBTextEdit;
    edtManuf: TcxDBTextEdit;
    edtPartDescription: TcxDBTextEdit;
    edtInStockQty: TcxDBCurrencyEdit;
    Label1: TLabel;
    qryItemFound: TFDQuery;
    qryItemInfo: TFDQuery;
    dsItemInfo: TDataSource;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    cbLocations: TcxLookupComboBox;
    Label4: TLabel;
    cbJobs: TcxLookupComboBox;
    qryJobs: TFDQuery;
    dsJobs: TDataSource;
    pnlLocationScan: TJvCaptionPanel;
    Label20: TLabel;
    Label21: TLabel;
    edtLocationCode: TcxTextEdit;
    edtPutQty: TcxDBCurrencyEdit;
    datLocation: TFDQuery;
    dsLocation: TDataSource;
    qryLocationExists: TFDQuery;
    pnlLocationExists: TJvCaptionPanel;
    Label5: TLabel;
    Label7: TLabel;
    edtLocationCodeExists: TcxDBTextEdit;
    Label8: TLabel;
    edtQtyExists: TcxDBCurrencyEdit;
    edtQtyAdd: TcxCurrencyEdit;
    cmdUpdateLocations: TFDCommand;
    procedure edtItemEnter(Sender: TObject);
    procedure edtItemKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtLocationCodeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure edtPutQtyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtQtyAddKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure datLocationNewRecord(DataSet: TDataSet);
  private
    function ItemExists(const aItemID: integer): boolean;
    procedure ShowItemInfo(const aItemID: integer);
    function LocationExists(const aBarcode: integer; const aLocationCode: String): boolean;
    procedure ResizeForm;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEdgeBandingScanIn: TfrmEdgeBandingScanIn;

implementation

{$R *.dfm}

uses udmEdgeBandingScan, ugasBinder;

procedure TfrmEdgeBandingScanIn.datLocationNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('ItemID').AsInteger := Round(edtItem.Value);
  DataSet.FieldByName('LocationCode').AsString := edtLocationCode.Text;
  DataSet.FieldByName('SKU').AsString := qryItemInfo.FieldByName('PartNum').AsString;
  DataSet.FieldByName('MaterialID').AsInteger := qryItemInfo.FieldByName('MaterialID').AsInteger;
end;

procedure TfrmEdgeBandingScanIn.edtItemEnter(Sender: TObject);
begin
  pnlLocationScan.Visible := False;
  edtItem.Clear;
end;

procedure TfrmEdgeBandingScanIn.edtItemKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (edtItem.Value > 0) and (key=VK_RETURN) then
  begin
    {$region 'BarCode/Item Found'}
    if ItemExists(Round(edtItem.Value)) then
    begin
      PlaySound('C:\Windows\Media\Windows Ding.wav', 0, SND_ASYNC);
      lblItemFound.Style.Font.Color := dmEdgeBandingScan.styGoodScan.Color;
      ShowItemInfo(Round(edtItem.Value));
      lblItemFound.Caption := 'Item Found - Job#:'+ qryItemInfo.FieldByName('JobNumPart').AsString;
      edtLocationCode.Text := qryItemInfo.FieldByName('LocationCode').AsString;

      if Length(qryItemInfo.FieldByName('LocationCode').AsString) = 0 then
      begin
        pnlScanItem.Visible := False;
        pnlLocationScan.Visible := True;
        edtLocationCode.SetFocus;
        ResizeForm;
      end
      else
      begin
        {$region 'Location Exist'}
        if LocationExists(Round(edtItem.Value), edtLocationCode.Text) then
        begin
          PlaySound('C:\Windows\Media\Windows Ding.wav', 0, SND_ASYNC);
          datLocation.Close;
          datLocation.ParamByName('Barcode').AsInteger := Round(edtItem.Value);
          datLocation.ParamByName('Locationcode').AsString := edtLocationCode.Text;
          datLocation.Open;
          pnlLocationScan.Visible := False;
          pnlLocationExists.Visible := True;
          ResizeForm;
          edtLocationCode.Clear;
          edtQtyAdd.SetFocus;
        end;
        {$endregion}
      end;
    end
    {$endregion}
    else

    {$region 'BarCode/Item Not Found'}
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      lblItemFound.Caption := 'Item not Found';
      lblItemFound.Style.Font.Color := dmEdgeBandingScan.styBadScan.Color;
      ShowItemInfo(0);
      edtItem.Clear;
      edtItem.SetFocus;
    end;
    {$endregion}
  end;
end;

procedure TfrmEdgeBandingScanIn.edtLocationCodeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    datLocation.Cancel;
    pnlScanItem.Visible := True;
    pnlLocationScan.Visible := False;
    ResizeForm;
    edtItem.Clear;
    edtItem.SetFocus;
    datLocation.Close;
    exit;
  end;
  {$endregion}

  begin
    if (Key = VK_RETURN) or (key = VK_TAB) then
    begin
      {$region 'Invalid Location'}
      if (dmEdgeBandingScan.IsNumeric(edtLocationCode.Text)) or (Length(edtLocationCode.Text) = 0) then
      begin
        PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
        MessageDlg('Location not valid.', mtError, [mbOK], 0);
        exit;
      end
      else
      {$endregion}

      {$region 'Location Exist'}
      if LocationExists(Round(edtItem.Value), edtLocationCode.Text) then
      begin
        PlaySound('C:\Windows\Media\Windows Ding.wav', 0, SND_ASYNC);
        datLocation.Close;
        datLocation.ParamByName('Barcode').AsInteger := Round(edtItem.Value);
        datLocation.ParamByName('Locationcode').AsString := edtLocationCode.Text;
        datLocation.Open;
        pnlLocationScan.Visible := False;
        pnlLocationExists.Visible := True;
        ResizeForm;
        edtLocationCode.Clear;
        edtQtyAdd.SetFocus;
      end
      else
      {$endregion}

      {$region 'Location not Found'}
      begin
        datLocation.Close;
        datLocation.ParamByName('Barcode').AsInteger := Round(edtItem.Value);
        datLocation.ParamByName('Locationcode').AsString := edtLocationCode.Text;
        datLocation.Open;
        datLocation.Insert;
        edtPutQty.SetFocus;
      end
      {$endregion}
    end;
  end;
end;

procedure TfrmEdgeBandingScanIn.edtPutQtyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    datLocation.Cancel;
    pnlScanItem.Visible := True;
    pnlLocationScan.Visible := False;
    pnlScanItem.Visible := True;
    pnlItemInfo.Visible := True;
    pnlLocationScan.Visible := False;
    pnlLocationExists.Visible := False;
    ResizeForm;
    edtItem.Clear;
    edtItem.SetFocus;
    datLocation.Close;
    exit;
  end;
  {$endregion}

  {$region 'Enter Qty'}
  if (Key = VK_RETURN) or (Key = VK_TAB) then
  begin
    if (edtPutQty.Value = 0) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Please enter a Qty.', mtError, [mbOK], 0);
      edtPutQty.SetFocus;
    end
    else
    begin
      if datLocation.State in [dsEdit, dsInsert] then datLocation.Post;
      cmdUpdateLocations.ParamByName('LocationCode').AsString := datLocation.FieldByName('LocationCode').AsString;
      cmdUpdateLocations.ParamByName('ItemID').AsInteger := datLocation.FieldByName('ItemID').AsInteger;
      cmdUpdateLocations.ParamByName('Qty').AsFloat := edtPutQty.Value;
      cmdUpdateLocations.ParamByName('UserID').AsString := gasBinder.UserID;
      cmdUpdateLocations.ParamByName('MaterialID').AsInteger := datLocation.FieldByName('MaterialID').AsInteger;
      cmdUpdateLocations.Execute();
      datLocation.Close;
      ShowItemInfo(Round(edtItem.Value));
      edtLocationCode.Clear;
      pnlScanItem.Visible := True;
      pnlLocationScan.Visible := False;
      pnlScanItem.Visible := True;
      pnlItemInfo.Visible := True;
      pnlLocationScan.Visible := False;
      pnlLocationExists.Visible := False;
      ResizeForm;
      edtItem.Clear;
      edtItem.SetFocus;
    end;
  end;
end;

procedure TfrmEdgeBandingScanIn.edtQtyAddKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    datLocation.Cancel;
    pnlScanItem.Visible := True;
    pnlLocationScan.Visible := False;
    pnlScanItem.Visible := True;
    pnlItemInfo.Visible := True;
    pnlLocationScan.Visible := False;
    pnlLocationExists.Visible := False;
    ResizeForm;
    edtItem.Clear;
    edtItem.SetFocus;
    datLocation.Close;
    exit;
  end;
  {$endregion}

  {$region 'Enter Qty'}
  if (Key = VK_RETURN) or (Key = VK_TAB) then
  begin
    if (edtQtyAdd.Value = 0) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Please enter a Qty.', mtError, [mbOK], 0);
      edtQtyAdd.SetFocus;
    end
    else
    begin
      datLocation.Edit;
      datLocation.FieldByName('Qty').AsFloat := datLocation.FieldByName('Qty').AsFloat + edtQtyAdd.Value;
      if datLocation.State in [dsEdit, dsInsert] then datLocation.Post;
      cmdUpdateLocations.ParamByName('LocationCode').AsString := datLocation.FieldByName('LocationCode').AsString;
      cmdUpdateLocations.ParamByName('ItemID').AsInteger := datLocation.FieldByName('ItemID').AsInteger;
      cmdUpdateLocations.ParamByName('Qty').AsFloat := edtQtyAdd.Value;
      cmdUpdateLocations.ParamByName('UserID').AsString := gasBinder.UserID;
      cmdUpdateLocations.Execute();

      datLocation.Close;
      ShowItemInfo(Round(edtItem.Value));
      edtQtyAdd.Clear;
      pnlScanItem.Visible := True;
      pnlLocationScan.Visible := False;
      pnlScanItem.Visible := True;
      pnlItemInfo.Visible := True;
      pnlLocationScan.Visible := False;
      pnlLocationExists.Visible := False;
      ResizeForm;
      edtItem.Clear;
      edtItem.SetFocus;
    end;
  end;
end;

procedure TfrmEdgeBandingScanIn.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmEdgeBandingScanIn.FormShow(Sender: TObject);
begin
  inherited;
  pnlScanItem.Visible := True;
  pnlItemInfo.Visible := True;
  pnlLocationScan.Visible := False;
  pnlLocationExists.Visible := False;
  ResizeForm;
  edtItem.SetFocus;
end;

function TfrmEdgeBandingScanIn.ItemExists(const aItemID: integer): boolean;
begin
  Result := False;
  qryItemFound.Close;
  qryItemFound.ParamByName('Barcode').AsInteger := aItemID;
  qryItemFound.Open();
  if qryItemFound.RecordCount = 1 then
    Result := qryItemFound.FieldByName('ItemFound').AsInteger = 1;
  qryItemFound.Close;
end;

function TfrmEdgeBandingScanIn.LocationExists(
  const aBarcode: integer; const aLocationCode: String): boolean;
begin
  Result := False;
  qryLocationExists.Close;
  qryLocationExists.ParamByName('Barcode').AsInteger := aBarCode;
  qryLocationExists.ParamByName('LocationCode').AsString := aLocationCode;
  qryLocationExists.Open();
  if qryLocationExists.RecordCount = 1 then
    Result := qryLocationExists.FieldByName('LocationExists').AsInteger = 1;
  qryLocationExists.Close;
end;

procedure TfrmEdgeBandingScanIn.ResizeForm;
var
  iHeight: integer;
begin
  iHeight := 0;
  if pnlScanItem.Visible then iHeight := iHeight + pnlScanItem.Height;
  if pnlItemInfo.Visible then iHeight := iHeight + pnlItemInfo.Height;
  if pnlLocationScan.Visible then iHeight := iHeight + pnlLocationScan.Height;
  if pnlLocationExists.Visible then iHeight := iHeight + pnlLocationExists.Height;

  frmEdgeBandingScanIn.Height := 58 + iHeight;
end;

procedure TfrmEdgeBandingScanIn.ShowItemInfo(const aItemID: integer);
begin
  qryItemInfo.Close;
  qryItemInfo.ParamByName('Barcode').AsInteger := aItemID;
  qryItemInfo.Open();

  qryLocations.Close;
  qryLocations.ParamByName('ItemID').AsInteger := aItemID;
  qryLocations.Open();
  if qryLocations.RecordCount > 0 then cbLocations.ItemIndex := 0;

  qryJobs.Close;
  qryJobs.ParamByName('MaterialID').AsInteger := qryItemInfo.FieldByName('MaterialID').AsInteger;
  qryJobs.Open();
  if qryJobs.RecordCount > 0 then cbJobs.ItemIndex := 0;
end;

end.
