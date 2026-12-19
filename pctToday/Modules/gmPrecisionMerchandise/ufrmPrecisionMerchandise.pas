unit ufrmPrecisionMerchandise;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, cxDBLookupComboBox, cxButtons, System.RegularExpressions,
  cxButtonEdit;

type
  TfrmPrecisionMerchandise = class(TPCTSecureForm)
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Products1: TMenuItem;
    grdProducts: TcxGrid;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    Colors1: TMenuItem;
    Sizes1: TMenuItem;
    btnResetGrid: TPCTResetGrid;
    Locations1: TMenuItem;
    N1: TMenuItem;
    SKUs1: TMenuItem;
    lvOrders: TcxGridLevel;
    tvOrders: TcxGridDBTableView;
    qryOrders: TFDQuery;
    dsOrders: TDataSource;
    ToolButton2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    tvOrdersID: TcxGridDBColumn;
    tvOrdersItemCount: TcxGridDBColumn;
    tvOrdersCost: TcxGridDBColumn;
    tvOrdersOrderedBy: TcxGridDBColumn;
    tvOrdersOrderedDate: TcxGridDBColumn;
    tvOrdersCompleteBy: TcxGridDBColumn;
    tvOrdersCompleteDate: TcxGridDBColumn;
    tvOrdersReceivedDate: TcxGridDBColumn;
    tvOrdersReceivedBy: TcxGridDBColumn;
    lvRequests: TcxGridLevel;
    tvRequests: TcxGridDBTableView;
    qryRequests: TFDQuery;
    dsRequests: TDataSource;
    tvRequestsLoggedBy: TcxGridDBColumn;
    tvRequestsLoggedDate: TcxGridDBColumn;
    tvRequestsCompleteDate: TcxGridDBColumn;
    tvRequestsItemCount: TcxGridDBColumn;
    tvRequestsTotalQty: TcxGridDBColumn;
    lvInventory: TcxGridLevel;
    tvInventory: TcxGridDBTableView;
    qryInventory: TFDQuery;
    dsInventory: TDataSource;
    tvInventorySKUID: TcxGridDBColumn;
    tvInventoryLocationID: TcxGridDBColumn;
    tvInventoryColor: TcxGridDBColumn;
    tvInventoryID1: TcxGridDBColumn;
    tvInventoryID2: TcxGridDBColumn;
    tvInventoryID3: TcxGridDBColumn;
    tvInventoryID4: TcxGridDBColumn;
    tvInventoryID5: TcxGridDBColumn;
    tvInventoryID6: TcxGridDBColumn;
    tvInventoryID7: TcxGridDBColumn;
    tvInventoryID8: TcxGridDBColumn;
    tvInventoryID9: TcxGridDBColumn;
    tvInventoryDescription: TcxGridDBColumn;
    tvInventoryProduct: TcxGridDBColumn;
    qrySizes: TFDQuery;
    tvRequestsID: TcxGridDBColumn;
    tvRequestsCompleteBy: TcxGridDBColumn;
    tvOrdersTotalQty: TcxGridDBColumn;
    tvOrdersAllocations: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure Products1Click(Sender: TObject);
    procedure Colors1Click(Sender: TObject);
    procedure Sizes1Click(Sender: TObject);
    procedure Locations1Click(Sender: TObject);
    procedure SKUs1Click(Sender: TObject);
    procedure tvProductsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductsColorStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure qryOrdersNewRecord(DataSet: TDataSet);
    procedure btnNewClick(Sender: TObject);
    procedure tvOrdersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOrdersDblClick(Sender: TObject);
    procedure tvOrdersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvRequestsDblClick(Sender: TObject);
    procedure tvOrdersAllocationsPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    function GetSize(const aID: String): String;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrecisionMerchandise: TfrmPrecisionMerchandise;

implementation

uses uGasBinder, uGridOperations, udmPrecisionMerchandise,
  ufrmProductsDEF, ufrmColorsDEF, ufrmSizesDEF, ufrmLocationsDEF,
  ufrmSKUsDEF, ufrmOrdersDEF, ufrmRequestsDEF, ufrmAllocations;

{$R *.dfm}

procedure TfrmPrecisionMerchandise.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdProducts, False, True, True, 'xls');
  end;
end;

procedure TfrmPrecisionMerchandise.btnNewClick(Sender: TObject);
var
  frmOrdersDEF : TfrmOrdersDEF;
  frmRequestsDEF : TfrmRequestsDEF;
begin
  inherited;
  if grdProducts.ActiveView = tvOrders then
  begin
    frmOrdersDEF := TfrmOrdersDEF.Create(Self);
    try
      frmOrdersDEF.OrderID := 0;
      frmOrdersDEF.UserID := gasBinder.UserID;
      frmOrdersDEF.ShowModal;
    finally
      frmOrdersDEF.Release;
      qryOrders.Close;
      qryOrders.Open();
    end;
  end
  else
  if grdProducts.ActiveView = tvRequests then
  begin
    frmRequestsDEF := TfrmRequestsDEF.Create(Self);
    try
      frmRequestsDEF.RequestID := 0;
      frmRequestsDEF.UserID := gasBinder.UserID;
      frmRequestsDEF.ShowModal;
    finally
      frmRequestsDEF.Release;
      qryRequests.Close;
      qryRequests.Open();
    end;
  end

end;

procedure TfrmPrecisionMerchandise.Colors1Click(Sender: TObject);
var
  frmColorsDEF: TfrmColorsDEF;
begin
  inherited;
  frmColorsDEF := TfrmColorsDEF.Create(Self);
  try
    frmColorsDEF.ShowModal;
  finally
    frmColorsDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmPrecisionMerchandise.qryOrdersNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := gasBinder.UserID;
end;

procedure TfrmPrecisionMerchandise.FormCreate(Sender: TObject);
begin
  FormRev := '0.0s';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmPrecisionMerchandise.FormShow(Sender: TObject);
begin
  inherited;
  GetData;
end;

procedure TfrmPrecisionMerchandise.GetData;
begin
  qryOrders.Close;
  qryOrders.Open();

  qryRequests.Close;
  qryRequests.Open();

  qryInventory.Close;
  qryInventory.Open();

  if qryInventory.Fields.Count = 1 then qryInventory.Close;

  qrySizes.Close;
  qrySizes.Open();

  for var i := 0 to tvInventory.ColumnCount - 1 do
  begin
    if ContainsText(tvInventory.Columns[i].Caption, 'ID-') then
    begin
      tvInventory.Columns[i].Caption := GetSize(tvInventory.Columns[i].Caption);
    end;
  end;
  qrySizes.Close;
end;

function TfrmPrecisionMerchandise.GetSize(const aID: String): String;
var
  iID: integer;

  function ExtractNumber(const aID: String): string;
  begin
    Result := TRegEx.Match(aID, '\d+').Value;
  end;

begin
  iID := StrTointDef(ExtractNumber(aID),0);
  Result := 'No Size Found';
  if qrySizes.Locate('ID',iID,[]) then
    Result := qrySizes.FieldByName('Description').AsString;
end;

procedure TfrmPrecisionMerchandise.Locations1Click(Sender: TObject);
var
  frmLocationsDEF: TfrmLocationsDEF;
begin
  inherited;
  frmLocationsDEF := TfrmLocationsDEF.Create(Self);
  try
    frmLocationsDEF.ShowModal;
  finally
    frmLocationsDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmPrecisionMerchandise.Products1Click(Sender: TObject);
var
  frmProductsDEF: TfrmProductsDEF;
begin
  inherited;
  frmProductsDEF := TfrmProductsDEF.Create(Self);
  try
    frmProductsDEF.ShowModal;
  finally
    frmProductsDEF.Release;
    btnRefreshGrid.Click;
  end;
end;


procedure TfrmPrecisionMerchandise.Sizes1Click(Sender: TObject);
var
  frmSizesDEF: TfrmSizesDEF;
begin
  inherited;
  frmSizesDEF := TfrmSizesDEF.Create(Self);
  try
    frmSizesDEF.ShowModal;
  finally
    frmSizesDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmPrecisionMerchandise.SKUs1Click(Sender: TObject);
var
  frmSKUsDEF: TfrmSKUsDEF;
begin
  inherited;
  frmSKUsDEF := TfrmSKUsDEF.Create(Self);
  try
    frmSKUsDEF.ShowModal;
  finally
    frmSKUsDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmPrecisionMerchandise.tvOrdersAllocationsPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  frmAllocations : TfrmAllocations;
  iRecordID : integer;
  sOrderID: String;
begin
  inherited;
  if tvOrders.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvOrders.Controller.SelectedRecords[0].RecordIndex;
  sOrderID := VarToStr(tvOrders.DataController.GetValue(iRecordID, tvOrdersID.Index));

  frmAllocations := TfrmAllocations.Create(Self);
  try
    frmAllocations.OrderID := StrToIntDef(sOrderID,0);
    frmAllocations.UserID := gasBinder.UserID;
    frmAllocations.ShowModal;
  finally
    frmAllocations.Release;
    qryOrders.Close;
    qryOrders.Open();
  end;
end;

procedure TfrmPrecisionMerchandise.tvOrdersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPrecisionMerchandise.tvOrdersDblClick(Sender: TObject);
var
  frmOrdersDEF : TfrmOrdersDEF;
  iRecordID : integer;
  sOrderID: String;
begin
  inherited;
  if tvOrders.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvOrders.Controller.SelectedRecords[0].RecordIndex;
  sOrderID := VarToStr(tvOrders.DataController.GetValue(iRecordID, tvOrdersID.Index));

  frmOrdersDEF := TfrmOrdersDEF.Create(Self);
  try
    frmOrdersDEF.OrderID := StrToIntDef(sOrderID,0);
    frmOrdersDEF.UserID := gasBinder.UserID;
    frmOrdersDEF.ShowModal;
  finally
    frmOrdersDEF.Release;
    qryOrders.Close;
    qryOrders.Open();
  end;
end;

procedure TfrmPrecisionMerchandise.tvOrdersEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmPrecisionMerchandise.tvProductsColorStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if cellValue = 'Black' then aStyle := dmPrecisionMerchandise.styBlack
  else
  if cellValue = 'Blue' then aStyle := dmPrecisionMerchandise.styBlue
  else
  if cellValue = 'Gray' then aStyle := dmPrecisionMerchandise.styGray
  else
  if cellValue = 'Light Grey' then aStyle := dmPrecisionMerchandise.styLightGray;
end;

procedure TfrmPrecisionMerchandise.tvProductsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvOrdersAllocations then AAllow := True;
end;

procedure TfrmPrecisionMerchandise.tvRequestsDblClick(Sender: TObject);
var
  frmRequestsDEF : TfrmRequestsDEF;
  iRecordID : integer;
  sRequestID: String;
begin
  inherited;
  if tvRequests.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvRequests.Controller.SelectedRecords[0].RecordIndex;
  sRequestID := VarToStr(tvRequests.DataController.GetValue(iRecordID, tvRequestsID.Index));

  frmRequestsDEF := TfrmRequestsDEF.Create(Self);
  try
    frmRequestsDEF.RequestID := StrToIntDEF(sRequestID,0);
    frmRequestsDEF.UserID := gasBinder.UserID;
    frmRequestsDEF.ShowModal;
  finally
    frmRequestsDEF.Release;
    qryRequests.Close;
    qryRequests.Open();
  end;
end;

end.


