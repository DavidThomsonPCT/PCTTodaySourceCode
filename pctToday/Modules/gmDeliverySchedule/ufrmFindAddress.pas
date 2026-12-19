unit ufrmFindAddress;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  cxTextEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ExtCtrls, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit, PCTResetGrid,
  PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin, System.ImageList, Vcl.ImgList,
  System.StrUtils, cxCalendar;

type
  TfrmFindAddress = class(TForm)
    pnlToolBar: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    Label1: TLabel;
    edtPONum: TcxTextEdit;
    Label2: TLabel;
    edtJobNum: TcxTextEdit;
    Label3: TLabel;
    edtVendor: TcxTextEdit;
    qryAddresses: TADODataSet;
    dsAddresses: TDataSource;
    tvAddresses: TcxGridDBTableView;
    lvAddresses: TcxGridLevel;
    grdAddresses: TcxGrid;
    tvAddressesPONum: TcxGridDBColumn;
    tvAddressesJobID: TcxGridDBColumn;
    tvAddressesJobNum: TcxGridDBColumn;
    tvAddressesPart: TcxGridDBColumn;
    tvAddressesProductLineID: TcxGridDBColumn;
    tvAddressesVendorID: TcxGridDBColumn;
    tvAddressesDescription: TcxGridDBColumn;
    tvAddressesVendor: TcxGridDBColumn;
    tvAddressesID: TcxGridDBColumn;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshgrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    Images: TImageList;
    tvAddressesProductLine: TcxGridDBColumn;
    tvAddressesSplitNumber: TcxGridDBColumn;
    tvAddressesCompleteDate: TcxGridDBColumn;
    tvAddressesMaterialReceivedDate: TcxGridDBColumn;
    tvAddressesLocation: TcxGridDBColumn;
    tvAddressesMaterialDeliveredDate: TcxGridDBColumn;
    procedure tvAddressesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edtPONumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvAddressesDblClick(Sender: TObject);
    procedure tvAddressesProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
  private
    FAddressID: integer;
    FPONum: integer;
    FJobID: integer;
    { Private declarations }
    procedure GetAddresses(const aPONUm, aJobNum, aVendor: String);
  public
    { Public declarations }
    property AddressID: integer read FAddressID write FAddressID;
    property PONum: integer read FPONum write FPONum;
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmFindAddress: TfrmFindAddress;

implementation

{$R *.dfm}

uses udmDeliverySchedule, ugasBinder;

{ TForm1 }

procedure TfrmFindAddress.edtPONumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then GetAddresses(edtPONum.Text, edtJobNum.Text, edtVendor.Text);
end;

procedure TfrmFindAddress.FormShow(Sender: TObject);
begin
  FAddressID := -1;
end;

procedure TfrmFindAddress.GetAddresses(const aPONUm, aJobNum, aVendor: String);
begin
  qryAddresses.Close;
  qryAddresses.Parameters.ParamByName('PONum').Value := aPONum;
  qryAddresses.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryAddresses.Parameters.ParamByName('Vendor').Value := aVendor;
  qryAddresses.Open;
end;

procedure TfrmFindAddress.tvAddressesDblClick(Sender: TObject);
var
  iRecordID : integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvAddresses.Controller.SelectedRecords[0].RecordIndex;
      FAddressID := StrToIntDef(VarToStr(tvAddresses.DataController.GetValue(iRecordID, tvAddressesID.Index)),0);
      FPONum := StrToIntDef(VarToStr(tvAddresses.DataController.GetValue(iRecordID, tvAddressesPONum.Index)),0);
      FJobID := StrToIntDef(VarToStr(tvAddresses.DataController.GetValue(iRecordID, tvAddressesJobID.Index)),0);
    end;
  end;

  ModalResult := mrOk;
end;

procedure TfrmFindAddress.tvAddressesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmFindAddress.tvAddressesProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

end.
