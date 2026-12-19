unit ufrmEdgeBandingScanOut;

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
  TfrmEdgeBandingScanOut = class(TPCTSecureForm)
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
    qryLocation: TFDQuery;
    dsLocation: TDataSource;
    qryLocationExists: TFDQuery;
    qrySelectJobs: TFDQuery;
    dsSelectJobs: TDataSource;
    Label11: TLabel;
    edtGetQty: TcxCurrencyEdit;
    cmdStockandAllocation: TFDCommand;
    cmdUpdateLocations: TFDCommand;
    cbJobNumPart: TcxLookupComboBox;
    edtLocationCode: TcxTextEdit;
    procedure edtItemEnter(Sender: TObject);
    procedure edtItemKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtLocationCodeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure qryLocationNewRecord(DataSet: TDataSet);
    procedure edtGetQtyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbJobNumPartKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbJobNumPartPropertiesCloseUp(Sender: TObject);
    procedure qrySelectJobsAfterOpen(DataSet: TDataSet);
    procedure edtGetQtyEnter(Sender: TObject);
  private
    function ItemExists(const aItemID: integer): boolean;
    procedure ShowItemInfo(const aItemID: integer);
    function LocationExists(const aLocationCode: String): boolean;
    procedure ResizeForm;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEdgeBandingScanOut: TfrmEdgeBandingScanOut;

implementation

{$R *.dfm}

uses udmEdgeBandingScan, ugasBinder;

procedure TfrmEdgeBandingScanOut.cbJobNumPartKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    qryLocation.Cancel;
    pnlScanItem.Visible := True;
    edtLocationCode.Clear;
    edtLocationCode.SetFocus;
    qryLocation.Close;
    exit;
  end;
  {$endregion}
  if KEY= VK_RETURN then edtGetQty.SetFocus;
end;

procedure TfrmEdgeBandingScanOut.qryLocationNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('ItemID').AsInteger := Round(edtItem.Value);
  DataSet.FieldByName('LocationCode').AsString := edtLocationCode.Text;
  DataSet.FieldByName('SKU').AsString := qryItemInfo.FieldByName('PartNum').AsString;
  DataSet.FieldByName('MaterialID').AsInteger := qryItemInfo.FieldByName('MaterialID').AsInteger;
end;

procedure TfrmEdgeBandingScanOut.qrySelectJobsAfterOpen(DataSet: TDataSet);
begin
  inherited;
//  cbJobNumPart.Properties.Items.Clear;
//  while not DataSet.eof do
//  begin
//    cbJobNumPart.Properties.Items.Append(DataSet.FieldByName('JobNumPart').AsString);
//    DataSet.Next;
//  end;
end;

procedure TfrmEdgeBandingScanOut.edtItemEnter(Sender: TObject);
begin
  pnlLocationScan.Visible := False;
  edtItem.Clear;
end;

procedure TfrmEdgeBandingScanOut.edtItemKeyDown(Sender: TObject; var Key: Word;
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

      edtLocationCode.Text :=  qryItemInfo.FieldByName('LocationCode').AsString;
      qryLocation.Close;
      qryLocation.ParamByName('Barcode').AsInteger := Round(edtItem.Value);
      qryLocation.ParamByName('Locationcode').AsString := edtLocationCode.Text;
      qryLocation.Open;

      pnlScanItem.Visible := False;
      pnlLocationScan.Visible := True;
//      edtLocationCode.SetFocus;
      edtGetQty.SetFocus;

      qrySelectJobs.Close;
      qrySelectJobs.Open();
      ResizeForm;
    end
    {$endregion}
    else

    {$region 'BarCode/Item Not Found'}
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      lblItemFound.Caption := 'Item not Found';
      lblItemFound.Style.Font.Color := dmEdgeBandingScan.styBadScan.Color;
      edtLocationCode.Clear;
      ShowItemInfo(0);
      edtItem.Clear;
      edtItem.SetFocus;
    end;
    {$endregion}
  end;
end;

procedure TfrmEdgeBandingScanOut.edtLocationCodeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    pnlScanItem.Visible := True;
    pnlLocationScan.Visible := False;
    ResizeForm;
    edtItem.Clear;
    edtItem.SetFocus;
    qryLocation.Close;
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
      if LocationExists(edtLocationCode.Text) then
      begin
        PlaySound('C:\Windows\Media\Windows Ding.wav', 0, SND_ASYNC);
        qryLocation.Close;
        qryLocation.ParamByName('Barcode').AsInteger := Round(edtItem.Value);
        qryLocation.ParamByName('Locationcode').AsString := edtLocationCode.Text;
        qryLocation.Open;
        cbJobNumPart.SetFocus
      end
      else
      {$endregion}

      {$region 'Location not Found'}
      begin
        PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
        lblItemFound.Caption := 'Location not Found';
        lblItemFound.Style.Font.Color := dmEdgeBandingScan.styBadScan.Color;
        ShowItemInfo(0);
        edtLocationCode.Clear;
        edtLocationCode.SetFocus;
      end
      {$endregion}
    end;
  end;
end;

procedure TfrmEdgeBandingScanOut.cbJobNumPartPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  edtGetQty.SetFocus;
end;

procedure TfrmEdgeBandingScanOut.edtGetQtyEnter(Sender: TObject);
begin
  inherited;
  {$region 'No Job Entered'}
//  if Length(cbJobNumPart.Text) = 0 then
//  begin
//    PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
//    MessageDlg('Please enter a Job#.', mtError, [mbOK], 0);
//    cbJobNumPart.SetFocus;
//  end
  {$endregion}
end;

procedure TfrmEdgeBandingScanOut.edtGetQtyKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    pnlScanItem.Visible := True;
    pnlLocationScan.Visible := False;
    pnlScanItem.Visible := True;
    pnlItemInfo.Visible := True;
    pnlLocationScan.Visible := False;
    ResizeForm;
    edtItem.Clear;
    edtItem.SetFocus;
    qryLocation.Close;
    exit;
  end;
  {$endregion}

  {$region 'Enter Qty'}
  if (Key = VK_RETURN) or (Key = VK_TAB) then
  begin
    if (edtGetQty.Value = 0) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Please enter a Qty.', mtError, [mbOK], 0);
      edtGetQty.SetFocus;
    end
    else
    begin
      if (edtGetQty.Value) > (qryItemInfo.FieldByName('InStockQty').AsFloat) then
      begin
        PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
        MessageDlg('Cannot Scan Out more than Location Qty.', mtError, [mbOK], 0);
        edtGetQty.Clear;
        edtGetQty.SetFocus;
      end
      else
      begin
        cmdStockandAllocation.ParamByName('JobNumPart').AsString := qryItemInfo.FieldByName('JobNumPart').AsString; // cbJobNumPart.Text;
        cmdStockandAllocation.ParamByName('SKU').AsString := edtPartNum.Text;
        cmdStockandAllocation.ParamByName('Qty').AsFloat := edtGetQty.Value;
        cmdStockandAllocation.ParamByName('LocationCode').AsString := qryLocation.FieldByName('LocationCode').AsString;
        cmdStockandAllocation.ParamByName('ItemID').AsInteger := qryLocation.FieldByName('ItemID').AsInteger;
        cmdStockandAllocation.ParamByName('MaterialID').AsInteger := qryLocation.FieldByName('MaterialID').AsInteger;
        cmdStockandAllocation.Execute();

        cmdUpdateLocations.ParamByName('LocationCode').AsString := qryLocation.FieldByName('LocationCode').AsString;
        cmdUpdateLocations.ParamByName('ItemID').AsInteger := qryLocation.FieldByName('ItemID').AsInteger;
        cmdUpdateLocations.ParamByName('Qty').AsFloat := edtGetQty.Value * -1;
        cmdUpdateLocations.ParamByName('UserID').AsString := gasBinder.UserID;
        cmdUpdateLocations.ParamByName('MaterialID').AsInteger := qryLocation.FieldByName('MaterialID').AsInteger;
        cmdUpdateLocations.Execute();

        qryLocation.Close;
        ShowItemInfo(Round(edtItem.Value));
        edtGetQty.Clear;
        pnlScanItem.Visible := True;
        pnlLocationScan.Visible := False;
        pnlScanItem.Visible := True;
        pnlItemInfo.Visible := True;
        pnlLocationScan.Visible := False;
        ResizeForm;
        edtLocationCode.Clear;
        cbJobNumPart.Clear;

        edtItem.Clear;
        edtItem.SetFocus;
      end;
    end;
  end;
  {$endregion}
end;

procedure TfrmEdgeBandingScanOut.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;
end;

procedure TfrmEdgeBandingScanOut.FormShow(Sender: TObject);
begin
  inherited;
  pnlScanItem.Visible := True;
  pnlItemInfo.Visible := True;
  pnlLocationScan.Visible := False;
  ResizeForm;
  edtItem.SetFocus;
end;

function TfrmEdgeBandingScanOut.ItemExists(const aItemID: integer): boolean;
begin
  Result := False;
  qryItemFound.Close;
  qryItemFound.ParamByName('Barcode').AsInteger := aItemID;
  qryItemFound.Open();
  if qryItemFound.RecordCount = 1 then
    Result := qryItemFound.FieldByName('ItemFound').AsInteger = 1;
  qryItemFound.Close;
end;

function TfrmEdgeBandingScanOut.LocationExists(
  const aLocationCode: String): boolean;
begin
  Result := False;
  qryLocationExists.Close;
  qryLocationExists.ParamByName('LocationCode').AsString := aLocationCode;
  qryLocationExists.Open();
  if qryLocationExists.RecordCount = 1 then
    Result := qryLocationExists.FieldByName('LocationExists').AsInteger = 1;
  qryLocationExists.Close;
end;

procedure TfrmEdgeBandingScanOut.ResizeForm;
var
  iHeight: integer;
begin
  iHeight := 0;
  if pnlScanItem.Visible then iHeight := iHeight + pnlScanItem.Height;
  if pnlItemInfo.Visible then iHeight := iHeight + pnlItemInfo.Height;
  if pnlLocationScan.Visible then iHeight := iHeight + pnlLocationScan.Height;

  frmEdgeBandingScanOut.Height := 58 + iHeight;
end;

procedure TfrmEdgeBandingScanOut.ShowItemInfo(const aItemID: integer);
begin
  qryItemInfo.Close;
  qryItemInfo.ParamByName('Barcode').AsInteger := aItemID;
  qryItemInfo.Open();

  qryLocations.Close;
  qryLocations.ParamByName('ItemID').AsInteger := aItemID;
  qryLocations.Open();
  if qryLocations.RecordCount > 0 then cbLocations.ItemIndex := 0;

  qryJobs.Close;
  qryJobs.ParamByName('SKU').AsString := qryItemInfo.FieldByName('PartNum').AsString;
  qryJobs.Open();
  if qryJobs.RecordCount > 0 then cbJobs.ItemIndex := 0;
end;

end.
