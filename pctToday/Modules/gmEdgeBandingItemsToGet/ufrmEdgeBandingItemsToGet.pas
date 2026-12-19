unit ufrmEdgeBandingItemsToGet;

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
  System.Types, dxUIAClasses, dxPScxDBEditorLnks, dxPSTextLnk, dxPSLbxLnk,
  dxmdaset, frCoreClasses, frxBarcode, frxClass, frxDBSet, Vcl.Grids,
  Vcl.DBGrids;

type
  TfrmEdgeBandingItemsToGet = class(TPCTSecureForm)
    tvItems: TcxGridDBTableView;
    lvItems: TcxGridLevel;
    grdItems: TcxGrid;
    dsItems: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryItems: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvItemsID: TcxGridDBColumn;
    tvItemsJobNumPart: TcxGridDBColumn;
    tvItemsPartNum: TcxGridDBColumn;
    tvItemsPartDescription: TcxGridDBColumn;
    tvItemsLocationSKU: TcxGridDBColumn;
    tvItemsJobID: TcxGridDBColumn;
    tvItemsAllocatedJobNum: TcxGridDBColumn;
    tvItemsAllocatedSKU: TcxGridDBColumn;
    tvItemsAllocatedQty: TcxGridDBColumn;
    tvItemsReceivedLocationCode: TcxGridDBColumn;
    tvItemsReceivedQty: TcxGridDBColumn;
    tvItemsReceivedDateTime: TcxGridDBColumn;
    tvItemsGetLocationCode: TcxGridDBColumn;
    tvItemsGetQty: TcxGridDBColumn;
    tvItemsGetDateTime: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    NewEdgebandingItem1: TMenuItem;
    btnMilling: TButton;
    tvItemsAllocationType: TcxGridDBColumn;
    btnPrintBarcodeLabels: TButton;
    mLabels: TdxMemData;
    frxBarCodeObject1: TfrxBarCodeObject;
    frxEdgeBandingLabels: TfrxReport;
    frxLabels: TfrxDBDataset;
    mLabelsID: TIntegerField;
    mLabelsPONum: TStringField;
    mLabelsExpected_Date: TDateTimeField;
    mLabelsQty: TIntegerField;
    mLabelsJobNumPart: TStringField;
    mLabelsPartNum: TStringField;
    mLabelsPartDescription: TStringField;
    mLabelsprtWONum: TStringField;
    mLabelsRoom_Cabinets: TStringField;
    dsLabels: TDataSource;
    tvItemsNetQty: TcxGridDBColumn;
    tvItemsAllocated: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    ViewallScans1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure NewEdgebandingItem1Click(Sender: TObject);
    procedure btnMillingClick(Sender: TObject);
    procedure btnPrintBarcodeLabelsClick(Sender: TObject);
    procedure CreateLabelRecords;
    procedure ViewallScans1Click(Sender: TObject);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEdgeBandingItemsToGet: TfrmEdgeBandingItemsToGet;

implementation

uses uGasBinder, uGridOperations, udmEdgeBandingItemsToGet, ufrmNewEdgebandingItem,
      ufrmEdgeBandingGetItems, ufrmScanHistory;

{$R *.dfm}

procedure TfrmEdgeBandingItemsToGet.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdItems, False, True, True, 'xls');
  end;
end;

procedure TfrmEdgeBandingItemsToGet.btnMillingClick(Sender: TObject);
var
  frmEdgeBandingGetItems: TfrmEdgeBandingGetItems;
begin
  inherited;
  frmEdgeBandingGetItems := TfrmEdgeBandingGetItems.Create(Self);
  try
    frmEdgeBandingGetItems.ShowModal;
  finally
    frmEdgeBandingGetItems.Release;
  end;
end;

procedure TfrmEdgeBandingItemsToGet.btnPrintBarcodeLabelsClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  CreateLabelRecords;
  if frxEdgeBandingLabels.PrepareReport then frxEdgeBandingLabels.ShowPreparedReport;
  Screen.Cursor := crDefault;
end;

procedure TfrmEdgeBandingItemsToGet.CreateLabelRecords;
begin
  mLabels.Close;
  mLabels.Open;

  qryItems.DisableControls;

  for var i := 0 to tvItems.DataController.FilteredRecordCount  - 1 do
  begin
    var Barcode := VarToStr(tvItems.DataController.DisplayTexts[tvItems.DataController.FilteredRecordIndex[i], 0]);

    if qryItems.Locate('ID',Barcode,[]) then
    begin
      mLabels.Insert;
      mLabels.FieldByName('ID').AsInteger := qryItems.FieldByName('ID').AsInteger;
      mLabels.FieldByName('PONum').AsString := qryItems.FieldByName('PONum').AsString;
      mLabels.FieldByName('Expected_Date').AsDateTime := qryItems.FieldByName('Expected_Date').AsDateTime;
      mLabels.FieldByName('Qty').AsInteger := qryItems.FieldByName('Qty').AsInteger;
      mLabels.FieldByName('JobNumPart').AsString := qryItems.FieldByName('JobNumPart').AsString;
      mLabels.FieldByName('PartNum').AsString := qryItems.FieldByName('PartNum').AsString;
      mLabels.FieldByName('PartDescription').AsString := qryItems.FieldByName('PartDescription').AsString;
      mLabels.FieldByName('prtWONum').AsString := qryItems.FieldByName('prtWONum').AsString;
      mLabels.FieldByName('Room_Cabinets').AsString := qryItems.FieldByName('Room_Cabinets').AsString;
      mLabels.Post;
    end;
  end;
  mLabels.EnableControls;
  qryItems.EnableControls;
  qryItems.First;
end;

procedure TfrmEdgeBandingItemsToGet.FormCreate(Sender: TObject);
begin
  FormRev := '1.0r';
  inherited;
end;

procedure TfrmEdgeBandingItemsToGet.FormShow(Sender: TObject);
begin
  inherited;

  tvItems.DataController.Filter.BeginUpdate;
  try
    tvItems.DataController.Filter.Root.Clear;
    tvItems.DataController.Filter.Root.AddItem(tvItemsNetQty, foNotEqual, '0','0');
  finally
    tvItems.DataController.Filter.Active := True;
    tvItems.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvItems);
  GetData;
  tvItems.DataController.Groups.FullExpand;
end;

procedure TfrmEdgeBandingItemsToGet.GetData;
begin
  qryItems.Close;
  qryItems.Open;
end;

procedure TfrmEdgeBandingItemsToGet.NewEdgebandingItem1Click(Sender: TObject);
var
  frmNewEdgebandingItem: TfrmNewEdgebandingItem;
begin
  inherited;
  frmNewEdgebandingItem := TfrmNewEdgebandingItem.Create(Self);
  try
    frmNewEdgebandingItem.UserID := gasBinder.UserID;
    frmNewEdgebandingItem.ShowModal;
  finally
    frmNewEdgebandingItem.Release;
  end;
end;

procedure TfrmEdgeBandingItemsToGet.tvItemsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmEdgeBandingItemsToGet.tvItemsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmEdgeBandingItemsToGet.ViewallScans1Click(Sender: TObject);
var
  frmScanHistory: TfrmScanHistory;
  iRecordID : integer;
  sItemID: String;
begin
  inherited;
  if tvItems.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  iRecordID := tvItems.Controller.SelectedRecords[0].RecordIndex;
  sItemID := VarToStr(tvItems.DataController.GetValue(iRecordID, tvItemsID.Index));

  frmScanHistory := TfrmScanHistory.Create(Self);
  try
    frmScanHistory.ItemID := StrTointDef(sItemID,0);
    frmScanHistory.ShowModal;
  finally
    frmScanHistory.Free;
  end;

end;

end.


