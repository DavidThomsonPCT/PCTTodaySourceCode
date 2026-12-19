unit ufrmApplianceScan;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, Vcl.StdCtrls, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, System.StrUtils,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxTextEdit, cxCalendar, cxButtonEdit, cxContainer, System.UITypes,
  Vcl.ComCtrls;

type
  TfrmApplianceScan = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    Label1: TLabel;
    qryAppliancePO: TFDQuery;
    dsAppliancePO: TDataSource;
    tvPO: TcxGridDBTableView;
    lvPO: TcxGridLevel;
    grdPO: TcxGrid;
    tvPOID: TcxGridDBColumn;
    tvPOBrand: TcxGridDBColumn;
    tvPOOrderQuantity: TcxGridDBColumn;
    tvPOModelNumber: TcxGridDBColumn;
    tvPOPartDescription: TcxGridDBColumn;
    tvPOJobNumPart: TcxGridDBColumn;
    tvPOScanInBy: TcxGridDBColumn;
    tvPOScanInDate: TcxGridDBColumn;
    tvPOLocationIn: TcxGridDBColumn;
    tvPOScanOutBy: TcxGridDBColumn;
    tvPOScanOutDate: TcxGridDBColumn;
    tvPOClearScanIn: TcxGridDBColumn;
    lbItemInNotFound: TLabel;
    updClearScanIn: TFDCommand;
    qryItemFound: TFDQuery;
    tvPOPONum: TcxGridDBColumn;
    edtScanIn: TcxCurrencyEdit;
    tvPOtvPOLocationOut: TcxGridDBColumn;
    edtScanOut: TcxCurrencyEdit;
    lbItemOutNotFound: TLabel;
    tvPOClearScanOut: TcxGridDBColumn;
    updClearScanOut: TFDCommand;
    procedure tvPOClearScanInfoPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvPOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edtScanInKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtScanOutKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvPOClearScanOutPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FPONum: integer;
    { Private declarations }
    function ItemFound(const aID: integer): boolean;
    procedure GetPO(const aPONum: integer);
    procedure ClearScanIn(const aID: integer);
    procedure ClearScanOut(const aID: integer);
  public
    { Public declarations }
    property PONum: integer read FPONum write FPONum;
  end;

var
  frmApplianceScan: TfrmApplianceScan;

implementation

{$R *.dfm}

uses udmApplianceScan, ufrmItemScanIn, ufrmItemScanOut;

procedure TfrmApplianceScan.ClearScanIn(const aID: integer);
begin
  updClearScanIn.ParamByName('ID').AsInteger := aID;
  updClearScanIn.Execute();
  GetPO(FPONum);
end;

procedure TfrmApplianceScan.ClearScanOut(const aID: integer);
begin
  updClearScanOut.ParamByName('ID').AsInteger := aID;
  updClearScanOut.Execute();
  GetPO(FPONum);
end;

procedure TfrmApplianceScan.edtScanInKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  frmItemScanIn: TfrmItemScanIn;
begin
  if (Key = VK_RETURN) and (edtScanIn.Value <> 0) then
  begin
    if ItemFound(Trunc(edtScanIn.Value)) then
    begin
      GetPO(FPONum);
      frmItemScanIn := TfrmItemScanIn.Create(self);
      try
        frmItemScanIn.ID := Trunc(edtScanIn.Value);
        frmItemScanIn.ShowModal;
      finally
        frmItemScanIn.Release;
        GetPO(FPONum);
        edtScanIn.Clear;
      end;
    end
    else
    begin
      lbItemInNotFound.Visible := True;
    end;
  end;
end;

procedure TfrmApplianceScan.edtScanOutKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  frmItemScanOut: TfrmItemScanOut;
begin
  if (Key = VK_RETURN) and (edtScanOut.Value <> 0) then
  begin
    if ItemFound(Trunc(edtScanOut.Value)) then
    begin
      GetPO(FPONum);
      frmItemScanOut := TfrmItemScanOut.Create(self);
      try
        frmItemScanOut.ID := Trunc(edtScanOut.Value);
        frmItemScanOut.ShowModal;
      finally
        frmItemScanOut.Release;
        GetPO(FPONum);
        edtScanOut.Clear;
      end;
    end
    else
    begin
      lbItemInNotFound.Visible := True;
    end;
  end;
end;

procedure TfrmApplianceScan.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmApplianceScan.FormShow(Sender: TObject);
var
  i: integer;
begin
  inherited;
  if (ParamCount > 0) then
  begin
    for i := 0 to ParamCount do
    begin
      if (ContainsText(ParamStr(i),'ScanIn')) then
      begin
        edtScanIn.Visible := True;
        edtScanOut.Visible := False;
        tvPOClearScanIn.Visible := True;
        tvPOClearScanOut.Visible :=False;
      end;

      if (ContainsText(ParamStr(i),'ScanOut')) then
      begin
        edtScanIn.Visible := False;
        edtScanOut.Visible := True;
        edtScanOut.Left := edtScanIn.Left;
        lbItemOutNotFound.Left := lbItemInNotFound.Left;
        JvCaptionPanel1.Caption := 'Appliance Scan Out';
        tvPOClearScanIn.Visible := False;
        tvPOClearScanOut.Visible :=True;
      end;
    end;
  end;
end;

procedure TfrmApplianceScan.GetPO(const aPONum: integer);
begin
  qryAppliancePO.CLose;
  qryAppliancePO.ParamByName('PONum').AsInteger := aPONum;
  qryAppliancePO.Open();
end;

function TfrmApplianceScan.ItemFound(const aID: integer): boolean;
begin
  Result := False;
  FPONum := 0;
  qryItemFound.Close;
  qryItemFound.ParamByName('ID').AsInteger := aID;
  qryItemFound.Open();
  if qryItemFound.RecordCount = 1 then
  begin
    FPONum := qryItemFound.FieldByName('PO_Num').AsInteger;
    Result := True;
  end;
end;

procedure TfrmApplianceScan.tvPOClearScanInfoPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  iID, iRecordID: integer;
  FBookMark : TBookmark;
begin
  if (MessageDlg('Clear Scan In?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    FBookMark := TcxGridDBTableView(grdPO.ActiveView).DataController.DataSet.BookMark;
    iRecordID := tvPO.Controller.SelectedRecords[0].RecordIndex;
    iID := StrToIntDef(VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOID.Index)),0);
    ClearScanIn(iID);
    GetPO(FPONum);
    TcxGridDBTableView(grdPO.ActiveView).DataController.DataSet.BookMark := FBookMark;
  end;
end;

procedure TfrmApplianceScan.tvPOClearScanOutPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iID, iRecordID: integer;
  FBookMark : TBookmark;
begin
  if (MessageDlg('Clear Scan Out?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    FBookMark := TcxGridDBTableView(grdPO.ActiveView).DataController.DataSet.BookMark;
    iRecordID := tvPO.Controller.SelectedRecords[0].RecordIndex;
    iID := StrToIntDef(VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOID.Index)),0);
    ClearScanOut(iID);
    GetPO(FPONum);
    TcxGridDBTableView(grdPO.ActiveView).DataController.DataSet.BookMark := FBookMark;
  end;
end;

procedure TfrmApplianceScan.tvPOCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmApplianceScan.tvPOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvPOClearScanIn) or (AItem = tvPOClearScanOut) then AAllow := True;
end;

end.
