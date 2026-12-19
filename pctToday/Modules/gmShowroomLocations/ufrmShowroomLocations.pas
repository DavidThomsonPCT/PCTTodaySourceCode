unit ufrmShowroomLocations;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.ImageList, Vcl.ImgList,
  cxImageList, cxVariants, System.DateUtils, cxDateUtils, dxPScxDBEditorLnks,
  dxPSTextLnk, System.Types, cxGridExportLink, JvCreateProcess,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.UITypes,
  dxUIAClasses, cxButtons, dxmdaset, Vcl.Grids, Vcl.DBGrids, frxClass,
  frCoreClasses, frxDBSet;

type
  TfrmShowroomLocations = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvAllLocations: TcxGridDBTableView;
    lvAllLocations: TcxGridLevel;
    grdLocations: TcxGrid;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    SaveDialog1: TSaveDialog;
    qryAllLocations: TFDQuery;
    dsAllLocations: TDataSource;
    ToolButton4: TToolButton;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    ShowroomRoom1: TMenuItem;
    ShowroomWall1: TMenuItem;
    ShowroomDesignation1: TMenuItem;
    ShowroomSection1: TMenuItem;
    ShowroomSlot1: TMenuItem;
    ShowroomRoomTypes1: TMenuItem;
    ShowroomSectionTypes1: TMenuItem;
    N1: TMenuItem;
    btnAssign: TButton;
    N2: TMenuItem;
    LocationDataEntry1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    lvEmptyLocations: TcxGridLevel;
    tvEmptyLocations: TcxGridDBTableView;
    lvSolidSurface: TcxGridLevel;
    tvSolidSurface: TcxGridDBTableView;
    lvTile: TcxGridLevel;
    tvTile: TcxGridDBTableView;
    lvWood: TcxGridLevel;
    tvWood: TcxGridDBTableView;
    lvCarpet: TcxGridLevel;
    tvCarpet: TcxGridDBTableView;
    qryEmptyLocations: TFDQuery;
    dsEmptyLocations: TDataSource;
    qrySolidSurface: TFDQuery;
    dsSolidSurface: TDataSource;
    qryTile: TFDQuery;
    dsTile: TDataSource;
    qryWood: TFDQuery;
    dsWood: TDataSource;
    qryCarpet: TFDQuery;
    dsCarpet: TDataSource;
    tvAllLocationsID: TcxGridDBColumn;
    tvAllLocationsRoomType: TcxGridDBColumn;
    tvAllLocationsRoomName: TcxGridDBColumn;
    tvAllLocationsWallDirection: TcxGridDBColumn;
    tvAllLocationsSection: TcxGridDBColumn;
    tvAllLocationsSlot: TcxGridDBColumn;
    tvAllLocationsProductLine: TcxGridDBColumn;
    tvAllLocationsVendor: TcxGridDBColumn;
    tvAllLocationsProductName: TcxGridDBColumn;
    tvEmptyLocationsID: TcxGridDBColumn;
    tvEmptyLocationsRoomType: TcxGridDBColumn;
    tvEmptyLocationsRoomName: TcxGridDBColumn;
    tvEmptyLocationsWallDirection: TcxGridDBColumn;
    tvEmptyLocationsSection: TcxGridDBColumn;
    tvEmptyLocationsSlot: TcxGridDBColumn;
    tvSolidSurfaceID: TcxGridDBColumn;
    tvSolidSurfaceRoomType: TcxGridDBColumn;
    tvSolidSurfaceRoomName: TcxGridDBColumn;
    tvSolidSurfaceWallDirection: TcxGridDBColumn;
    tvSolidSurfaceSection: TcxGridDBColumn;
    tvSolidSurfaceSlot: TcxGridDBColumn;
    tvSolidSurfaceProductLine: TcxGridDBColumn;
    tvSolidSurfaceVendor: TcxGridDBColumn;
    tvSolidSurfaceMaterialType: TcxGridDBColumn;
    tvSolidSurfaceProductName: TcxGridDBColumn;
    tvSolidSurfaceFinish: TcxGridDBColumn;
    tvSolidSurfaceLength: TcxGridDBColumn;
    tvSolidSurfaceWidth: TcxGridDBColumn;
    tvSolidSurfaceThickness: TcxGridDBColumn;
    tvTileID: TcxGridDBColumn;
    tvTileRoomType: TcxGridDBColumn;
    tvTileRoomName: TcxGridDBColumn;
    tvTileWallDirection: TcxGridDBColumn;
    tvTileSection: TcxGridDBColumn;
    tvTileSlot: TcxGridDBColumn;
    tvTileProductLine: TcxGridDBColumn;
    tvTileVendor: TcxGridDBColumn;
    tvTileMaterialType: TcxGridDBColumn;
    tvTileProductName: TcxGridDBColumn;
    tvTileFinish: TcxGridDBColumn;
    tvTileLength: TcxGridDBColumn;
    tvTileWidth: TcxGridDBColumn;
    tvTileThickness: TcxGridDBColumn;
    tvTileColor: TcxGridDBColumn;
    tvTileShape: TcxGridDBColumn;
    tvWoodID: TcxGridDBColumn;
    tvWoodRoomType: TcxGridDBColumn;
    tvWoodRoomName: TcxGridDBColumn;
    tvWoodWallDirection: TcxGridDBColumn;
    tvWoodSection: TcxGridDBColumn;
    tvWoodSlot: TcxGridDBColumn;
    tvWoodProductLine: TcxGridDBColumn;
    tvWoodVendor: TcxGridDBColumn;
    tvWoodSpecies: TcxGridDBColumn;
    tvWoodProductName: TcxGridDBColumn;
    tvWoodMinLength: TcxGridDBColumn;
    tvWoodMaxLength: TcxGridDBColumn;
    tvWoodWidth: TcxGridDBColumn;
    tvWoodThickness: TcxGridDBColumn;
    tvWoodSizing: TcxGridDBColumn;
    tvCarpetID: TcxGridDBColumn;
    tvCarpetRoomType: TcxGridDBColumn;
    tvCarpetRoomName: TcxGridDBColumn;
    tvCarpetWallDirection: TcxGridDBColumn;
    tvCarpetSection: TcxGridDBColumn;
    tvCarpetSlot: TcxGridDBColumn;
    tvCarpetProductLine: TcxGridDBColumn;
    tvCarpetVendor: TcxGridDBColumn;
    tvCarpetMaterialType: TcxGridDBColumn;
    tvCarpetConstructionType: TcxGridDBColumn;
    tvCarpetProductName: TcxGridDBColumn;
    tvCarpetCollection: TcxGridDBColumn;
    tvCarpetPricingGroup: TcxGridDBColumn;
    tvCarpetColor: TcxGridDBColumn;
    tvCarpetShape: TcxGridDBColumn;
    tvCarpetLength: TcxGridDBColumn;
    tvCarpetWidth: TcxGridDBColumn;
    btnPrintLabels: TcxButton;
    mSSLabels: TdxMemData;
    dsSSLabels: TDataSource;
    mSSLabelsLocationID: TIntegerField;
    mSSLabelsProductLine: TStringField;
    mSSLabelsVendor: TStringField;
    mSSLabelsProductName: TStringField;
    mSSLabelsMaterialType: TStringField;
    mSSLabelsFinish: TStringField;
    mSSLabelsSKUID: TIntegerField;
    mSSLabelsLength: TFloatField;
    mSSLabelsWidth: TFloatField;
    mSSLabelsThickness: TStringField;
    mSSLabelsRoomName: TStringField;
    mSSLabelsWallName: TStringField;
    mSSLabelsWallDirection: TStringField;
    mSSLabelsSection: TStringField;
    mSSLabelsSlot: TStringField;
    mSSLabelsSize: TStringField;
    mSSLabelsLocation: TStringField;
    dsSSLocationLabels: TfrxDBDataset;
    frxSSLocationLabels: TfrxReport;
    mTLLabels: TdxMemData;
    mTLLabelsLocationID: TIntegerField;
    mTLLabelsProductLine: TStringField;
    mTLLabelsVendor: TStringField;
    mTLLabelsProductName: TStringField;
    mTLLabelsMaterialType: TStringField;
    mTLLabelsColor: TStringField;
    mTLLabelsSize: TStringField;
    mTLLabelsLocation: TStringField;
    dsTLLabels: TDataSource;
    dsTLLocationLabels: TfrxDBDataset;
    frxTLLocationLabels: TfrxReport;
    tvTileMosaic: TcxGridDBColumn;
    mWDLabels: TdxMemData;
    mWDLabelsLocationID: TIntegerField;
    mWDLabelsProductLine: TStringField;
    mWDLabelsVendor: TStringField;
    mWDLabelsProductName: TStringField;
    mWDLabelsSpecies: TStringField;
    mWDLabelsFinish: TStringField;
    mWDLabelsSize: TStringField;
    mWDLabelsLocation: TStringField;
    mWDLabelsCollection: TStringField;
    mWDLabelsSKUID: TIntegerField;
    mWDLabelsSizing: TStringField;
    mWDLabelsMinLength: TFloatField;
    mWDLabelsMaxLength: TFloatField;
    mWDLabelsRoomName: TStringField;
    mWDLabelsWallName: TStringField;
    mWDLabelsWallDirection: TStringField;
    mWDLabelsSection: TIntegerField;
    mWDLabelsSlot: TFloatField;
    mWDLabelsWidth: TFloatField;
    dsWDLabels: TDataSource;
    tvWoodCollection: TcxGridDBColumn;
    tvWoodFinishAttribute: TcxGridDBColumn;
    frxWDLocationLabels: TfrxReport;
    dsWDLocationLabels: TfrxDBDataset;
    mCPLabels: TdxMemData;
    mCPLabelsLocationID: TIntegerField;
    mCPLabelsProductLine: TStringField;
    mCPLabelsVendor: TStringField;
    mCPLabelsProductName: TStringField;
    mCPLabelsMaterialType: TStringField;
    mCPLabelsColor: TStringField;
    mCPLabelsConstructionType: TStringField;
    mCPLabelsLocation: TStringField;
    dsCPLabels: TDataSource;
    frxCPLocationLabels: TfrxReport;
    dsCPLocationLabels: TfrxDBDataset;
    tvTileWallOnly: TcxGridDBColumn;
    mTLLabelsWallOnly: TStringField;
    tvSolidSurfaceWallName: TcxGridDBColumn;
    tvTileWallName: TcxGridDBColumn;
    tvWoodWallOnly: TcxGridDBColumn;
    tvCarpetWallName: TcxGridDBColumn;
    tvSolidSurfaceSKUID: TcxGridDBColumn;
    tvTileSKUID: TcxGridDBColumn;
    tvWoodSKUID: TcxGridDBColumn;
    tvCarpetSKUID: TcxGridDBColumn;
    mTLLabelsSKUID: TIntegerField;
    mCPLabelsSKUID: TIntegerField;
    updSSLabelPrintedDate: TFDCommand;
    updSSLabelsAudit: TFDCommand;
    tvSolidSurfaceNeedRePrint: TcxGridDBColumn;
    updTLLabelsAudit: TFDCommand;
    updTLLabelPrintedDate: TFDCommand;
    mTLLabelsWidth: TFloatField;
    mTLLabelsFinish: TStringField;
    mTLLabelsMosaic: TStringField;
    mTLLabelsLength: TFloatField;
    mTLLabelsShape: TStringField;
    mTLLabelsRoomName: TStringField;
    mTLLabelsWallName: TStringField;
    mTLLabelsWallDirection: TStringField;
    mTLLabelsSection: TIntegerField;
    mTLLabelsSlot: TFloatField;
    tvTileNeedRePrint: TcxGridDBColumn;
    updWDLabelsAudit: TFDCommand;
    updWDLabelPrintedDate: TFDCommand;
    tvWoodNeedRePrint: TcxGridDBColumn;
    mCPLabelsRoomName: TStringField;
    mCPLabelsWallName: TStringField;
    mCPLabelsWallDirection: TStringField;
    mCPLabelsSection: TIntegerField;
    mCPLabelsSlot: TFloatField;
    updCPLabelPrintedDate: TFDCommand;
    updCPLabelsAudit: TFDCommand;
    tvCarpetNeedRePrint: TcxGridDBColumn;
    mWDLabelsFinishAttribute: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvAllLocationsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvAllLocationsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExportClick(Sender: TObject);
    procedure ShowroomRoom1Click(Sender: TObject);
    procedure ShowroomWall1Click(Sender: TObject);
    procedure ShowroomSection1Click(Sender: TObject);
    procedure ShowroomSlot1Click(Sender: TObject);
    procedure ShowroomDesignation1Click(Sender: TObject);
    procedure ShowroomRoomTypes1Click(Sender: TObject);
    procedure ShowroomSectionTypes1Click(Sender: TObject);
    procedure tvAllLocationsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnAssignClick(Sender: TObject);
    procedure tvLocationsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure LocationDataEntry1Click(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure grdLocationsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure btnPrintLabelsClick(Sender: TObject);
    procedure frxSSLocationLabelsAfterPrintReport(Sender: TObject);
    procedure frxTLLocationLabelsAfterPrintReport(Sender: TObject);
    procedure tvSolidSurfaceStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure frxWDLocationLabelsAfterPrintReport(Sender: TObject);
    procedure frxCPLocationLabelsAfterPrintReport(Sender: TObject);
    procedure tvSolidSurfaceDblClick(Sender: TObject);
    procedure tvTileDblClick(Sender: TObject);
    procedure tvWoodDblClick(Sender: TObject);
    procedure tvCarpetDblClick(Sender: TObject);
  private
    procedure PrintLabels(const aProductLine: String);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmShowroomLocations: TfrmShowroomLocations;

implementation

uses uGasBinder, udmShowroomLocations, ufrmShowroomLocationsDEF, uGridOperations,
  ufrmShowroomRooms, ufrmShowroomWalls, ufrmShowroomSections, ufrmShowroomSlots,
  ufrmShowroomDesignations, ufrmShowroomRoomTypes, ufrmShowroomSectionTypes,
  ufrmAssignSKUtoLocation, ufrmShowroomHotSpots;

{$R *.dfm}

procedure TfrmShowroomLocations.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdLocations, False, True, True, 'xls');
  end;
end;

procedure TfrmShowroomLocations.btnExportClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdLocations, False, True, True, 'xls');
  end;
end;

procedure TfrmShowroomLocations.btnPrintLabelsClick(Sender: TObject);
var
  sLabels: String;
begin
  inherited;
  if ContainsText(TcxButton(Sender).Caption,'Solid') then sLabels := 'SolidSurface';
  if ContainsText(TcxButton(Sender).Caption,'Tile') then sLabels := 'Tile';
  if ContainsText(TcxButton(Sender).Caption,'Wood') then sLabels := 'Wood';
  if ContainsText(TcxButton(Sender).Caption,'Carpet') then sLabels := 'Carpet';

  PrintLabels(sLabels);
end;

procedure TfrmShowroomLocations.btnAssignClick(Sender: TObject);
var
  frmAssignSKUtoLocation : TfrmAssignSKUtoLocation;
begin
  inherited;
  frmAssignSKUtoLocation := TfrmAssignSKUtoLocation.Create(Self);
  try
    frmAssignSKUtoLocation.UserID := gasBinder.UserID;
    frmAssignSKUtoLocation.ShowModal;
  finally
    frmAssignSKUtoLocation.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmShowroomLocations.FormCreate(Sender: TObject);
begin
  FormRev := '1.2r';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmShowroomLocations.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvAllLocations);
  SaveGridToRegistry(tvEmptyLocations);
  SaveGridToRegistry(tvSolidSurface);
  SaveGridToRegistry(tvTile);
  SaveGridToRegistry(tvWood);
  SaveGridToRegistry(tvCarpet);
  qryAllLocations.Close;
  qryAllLocations.Open();

  qryEmptyLocations.Close;
  qrySolidSurface.Close;
  qryTile.Close;
  qryWood.Close;
  qryCarpet.Close;
end;

procedure TfrmShowroomLocations.frxCPLocationLabelsAfterPrintReport(
  Sender: TObject);
begin
  inherited;
  mCPLabels.First;
  while not mCPLabels.eof do
  begin
    updCPLabelPrintedDate.ParamByName('SKUID').AsInteger := mCPLabels.FieldByName('SKUID').AsInteger;
    updCPLabelPrintedDate.Execute();

    updCPLabelsAudit.ParamByName('SKUID').AsInteger := mCPLabelsSKUID.AsInteger;
    updCPLabelsAudit.ParamByName('LocationID').AsInteger := mCPLabelsLocationID.AsInteger;
    updCPLabelsAudit.ParamByName('Color').AsString := mCPLabelsColor.AsString;
    updCPLabelsAudit.ParamByName('Vendor').AsString := mCPLabelsVendor.AsString;
    updCPLabelsAudit.ParamByName('ProductName').AsString := mCPLabelsProductName.AsString;
    updCPLabelsAudit.ParamByName('MaterialType').AsString := mCPLabelsMaterialType.AsString;
    updCPLabelsAudit.ParamByName('ConstructionType').AsString := mCPLabelsConstructionType.AsString;
    updCPLabelsAudit.ParamByName('RoomName').AsString := mCPLabelsRoomName.AsString;
    updCPLabelsAudit.ParamByName('WallName').AsString := mCPLabelsWallName.AsString;
    updCPLabelsAudit.ParamByName('WallDirection').AsString := mCPLabelsWallDirection.AsString;
    updCPLabelsAudit.ParamByName('Section').AsInteger := mCPLabelsSection.AsInteger;
    updCPLabelsAudit.ParamByName('Slot').AsFloat := mCPLabelsSlot.AsFloat;
    updCPLabelsAudit.Execute();

    mCPLabels.Next;
  end;
  mCPLabels.First;
end;

procedure TfrmShowroomLocations.frxSSLocationLabelsAfterPrintReport(
  Sender: TObject);
begin
  inherited;
  mSSLabels.First;
  while not mSSLabels.eof do
  begin
    updSSLabelPrintedDate.ParamByName('SKUID').AsInteger := mSSLabels.FieldByName('SKUID').AsInteger;
    updSSLabelPrintedDate.Execute();

    updSSLabelsAudit.ParamByName('SKUID').AsInteger := mSSLabelsSKUID.AsInteger;
    updSSLabelsAudit.ParamByName('LocationID').AsInteger := mSSLabelsLocationID.AsInteger;
    updSSLabelsAudit.ParamByName('Length').AsFloat := mSSLabelsLength.AsFloat;
    updSSLabelsAudit.ParamByName('Width').AsFloat := mSSLabelsWidth.AsFloat;
    updSSLabelsAudit.ParamByName('Thickness').AsString := mSSLabelsThickness.AsString;
    updSSLabelsAudit.ParamByName('Finish').AsString := mSSLabelsFinish.AsString;
    updSSLabelsAudit.ParamByName('Vendor').AsString := mSSLabelsVendor.AsString;
    updSSLabelsAudit.ParamByName('ProductName').AsString := mSSLabelsProductName.AsString;
    updSSLabelsAudit.ParamByName('MaterialType').AsString := mSSLabelsMaterialType.AsString;
    updSSLabelsAudit.ParamByName('RoomName').AsString := mSSLabelsRoomName.AsString;
    updSSLabelsAudit.ParamByName('WallName').AsString := mSSLabelsWallName.AsString;
    updSSLabelsAudit.ParamByName('WallDirection').AsString := mSSLabelsWallDirection.AsString;
    updSSLabelsAudit.ParamByName('Section').AsInteger := mSSLabelsSection.AsInteger;
    updSSLabelsAudit.ParamByName('Slot').AsFloat := mSSLabelsSlot.AsFloat;
    updSSLabelsAudit.Execute();

    mSSLabels.Next;
  end;
  mSSLabels.First;
end;

procedure TfrmShowroomLocations.frxTLLocationLabelsAfterPrintReport(
  Sender: TObject);
begin
  inherited;
  mTLLabels.First;
  while not mTLLabels.eof do
  begin
    updTLLabelPrintedDate.ParamByName('SKUID').AsInteger := mTLLabels.FieldByName('SKUID').AsInteger;
    updTLLabelPrintedDate.Execute();

    updTLLabelsAudit.ParamByName('SKUID').AsInteger := mTLLabelsSKUID.AsInteger;
    updTLLabelsAudit.ParamByName('LocationID').AsInteger := mTLLabelsLocationID.AsInteger;
    updTLLabelsAudit.ParamByName('Length').AsFloat := mTLLabelsLength.AsFloat;
    updTLLabelsAudit.ParamByName('Width').AsFloat := mTLLabelsWidth.AsFloat;
    updTLLabelsAudit.ParamByName('Finish').AsString := mTLLabelsFinish.AsString;
    updTLLabelsAudit.ParamByName('Color').AsString := mTLLabelsColor.AsString;
    updTLLabelsAudit.ParamByName('Shape').AsString := mTLLabelsShape.AsString;
    updTLLabelsAudit.ParamByName('Vendor').AsString := mTLLabelsVendor.AsString;
    updTLLabelsAudit.ParamByName('Mosaic').AsString := mTLLabelsMosaic.AsString;
    updTLLabelsAudit.ParamByName('WallOnly').AsString := mTLLabelsWallOnly.AsString;
    updTLLabelsAudit.ParamByName('ProductName').AsString := mTLLabelsProductName.AsString;
    updTLLabelsAudit.ParamByName('MaterialType').AsString := mTLLabelsMaterialType.AsString;
    updTLLabelsAudit.ParamByName('RoomName').AsString := mTLLabelsRoomName.AsString;
    updTLLabelsAudit.ParamByName('WallName').AsString := mTLLabelsWallName.AsString;
    updTLLabelsAudit.ParamByName('WallDirection').AsString := mTLLabelsWallDirection.AsString;
    updTLLabelsAudit.ParamByName('Section').AsInteger := mTLLabelsSection.AsInteger;
    updTLLabelsAudit.ParamByName('Slot').AsFloat := mTLLabelsSlot.AsFloat;
    updTLLabelsAudit.Execute();

    mTLLabels.Next;
  end;
  mTLLabels.First;
end;

procedure TfrmShowroomLocations.frxWDLocationLabelsAfterPrintReport(
  Sender: TObject);
begin
  inherited;
  mWDLabels.First;
  while not mWDLabels.eof do
  begin
    updWDLabelPrintedDate.ParamByName('SKUID').AsInteger := mWDLabels.FieldByName('SKUID').AsInteger;
    updWDLabelPrintedDate.Execute();

    updWDLabelsAudit.ParamByName('LocationID').AsInteger := mWDLabelsLocationID.AsInteger;
    updWDLabelsAudit.ParamByName('SKUID').AsInteger := mWDLabelsSKUID.AsInteger;
    updWDLabelsAudit.ParamByName('Vendor').AsString := mWDLabelsVendor.AsString;
    updWDLabelsAudit.ParamByName('Collection').AsString := mWDLabelsCollection.AsString;
    updWDLabelsAudit.ParamByName('ProductName').AsString := mWDLabelsProductName.AsString;
    updWDLabelsAudit.ParamByName('Species').AsString := mWDLabelsSpecies.AsString;
    updWDLabelsAudit.ParamByName('Finish').AsString := mWDLabelsFinishAttribute.AsString;
    updWDLabelsAudit.ParamByName('Sizing').AsString := mWDLabelsSizing.AsString;
    updWDLabelsAudit.ParamByName('MinLength').AsFloat := mWDLabelsMinLength.AsFloat;
    updWDLabelsAudit.ParamByName('MaxLength').AsFloat := mWDLabelsMaxLength.AsFloat;
    updWDLabelsAudit.ParamByName('Width').AsFloat := mWDLabelsWidth.AsFloat;
    updWDLabelsAudit.ParamByName('RoomName').AsString := mWDLabelsRoomName.AsString;
    updWDLabelsAudit.ParamByName('WallName').AsString := mWDLabelsWallName.AsString;
    updWDLabelsAudit.ParamByName('WallDirection').AsString := mWDLabelsWallDirection.AsString;
    updWDLabelsAudit.ParamByName('Section').AsInteger := mWDLabelsSection.AsInteger;
    updWDLabelsAudit.ParamByName('Slot').AsFloat := mWDLabelsSlot.AsFloat;
    updWDLabelsAudit.Execute();

    mWDLabels.Next;
  end;
  mWDLabels.First;
end;

procedure TfrmShowroomLocations.grdLocationsActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  btnPrintLabels.Visible := False;
    btnPrintLabels.Colors.Default := clDefault;
  inherited;
  if ALevel = lvAllLocations then
  begin
    if not(qryAllLocations.Active) then qryAllLocations.Open()
  end
  else
  if ALevel = lvEmptyLocations then
  begin
    if not(qryEmptyLocations.Active) then qryEmptyLocations.Open()
  end
  else
  if ALevel = lvSolidSurface then
  begin
    if not(qrySolidSurface.Active) then qrySolidSurface.Open();
    btnPrintLabels.Caption := 'Print Solid Surface Labels';
    btnPrintLabels.Colors.Default := gasBinder.stySolidSurface.Color;
    btnPrintLabels.Visible := True;
  end
  else
  if ALevel = lvTile then
  begin
    if not(qryTile.Active) then qryTile.Open();
    btnPrintLabels.Caption := 'Print Tile Labels';
    btnPrintLabels.Colors.Default := gasBinder.styTile.Color;
    btnPrintLabels.Visible := True;
  end
  else
  if ALevel = lvWood then
  begin
    if not(qryWood.Active) then qryWood.Open();
    btnPrintLabels.Caption := 'Print Wood Labels';
    btnPrintLabels.Colors.Default := gasBinder.styWood.Color;
    btnPrintLabels.Visible := True;
  end
  else
  if ALevel = lvCarpet then
  begin
    if not(qryCarpet.Active) then qryCarpet.Open();
    btnPrintLabels.Caption := 'Print Carpet Labels';
    btnPrintLabels.Colors.Default := gasBinder.styCarpet.Color;
    btnPrintLabels.Visible := True;
  end;
end;

procedure TfrmShowroomLocations.LocationDataEntry1Click(Sender: TObject);
var
  frmShowroomLocationsDEF: TfrmShowroomLocationsDEF;
begin
  inherited;
  frmShowroomLocationsDEF := TfrmShowroomLocationsDEF.Create(Self);
  try
    frmShowroomLocationsDEF.UserID := gasBinder.UserID;
    frmShowroomLocationsDEF.ShowModal;
  finally
    frmShowroomLocationsDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmShowroomLocations.PrintLabels(const aProductLine: String);
var
  iRow: integer;
begin
  if aProductLine = 'SolidSurface' then
  begin
    mSSLabels.Close;
    mSSLabels.Open;
    with tvSolidSurface.DataController do
    begin
      for iRow := 0 to FilteredRecordCount - 1 do
      begin
        mSSLabels.Insert;
        mSSLabels.FieldByName('SKUID').AsString := DisplayTexts[FilteredRecordIndex[iRow],15];
        mSSLabels.FieldByName('LocationID').AsString := DisplayTexts[FilteredRecordIndex[iRow],0];
        mSSLabels.FieldByName('ProductLine').AsString := DisplayTexts[FilteredRecordIndex[iRow],5];
        mSSLabels.FieldByName('Vendor').AsString := DisplayTexts[FilteredRecordIndex[iRow],7];
        mSSLabels.FieldByName('ProductName').AsString := DisplayTexts[FilteredRecordIndex[iRow],9];
        mSSLabels.FieldByName('MaterialType').AsString := DisplayTexts[FilteredRecordIndex[iRow],8];
        mSSLabels.FieldByName('Finish').AsString := DisplayTexts[FilteredRecordIndex[iRow], 10];
        mSSLabels.FieldByName('Length').AsString := DisplayTexts[FilteredRecordIndex[iRow], 11];
        mSSLabels.FieldByName('Width').AsString := DisplayTexts[FilteredRecordIndex[iRow], 12];
        mSSLabels.FieldByName('Thickness').AsString := DisplayTexts[FilteredRecordIndex[iRow], 13];
        mSSLabels.FieldByName('RoomName').AsString := DisplayTexts[FilteredRecordIndex[iRow],2];
        mSSLabels.FieldByName('WallName').AsString := DisplayTexts[FilteredRecordIndex[iRow],14];
        mSSLabels.FieldByName('WallDirection').AsString := DisplayTexts[FilteredRecordIndex[iRow],3];
        mSSLabels.FieldByName('Section').AsString := DisplayTexts[FilteredRecordIndex[iRow],4];
        mSSLabels.FieldByName('Slot').AsString := DisplayTexts[FilteredRecordIndex[iRow],5];

        mSSLabels.FieldByName('Size').AsString :=
          DisplayTexts[FilteredRecordIndex[iRow], 11]+' x '+
           DisplayTexts[FilteredRecordIndex[iRow], 12]+' - '+
            DisplayTexts[FilteredRecordIndex[iRow], 13];

        mSSLabels.FieldByName('Location').AsString :=
          DisplayTexts[FilteredRecordIndex[iRow],2]+', '+
           DisplayTexts[FilteredRecordIndex[iRow],14]+', '+
//            DisplayTexts[FilteredRecordIndex[iRow],3]+', '+
             DisplayTexts[FilteredRecordIndex[iRow],4]+', '+
              DisplayTexts[FilteredRecordIndex[iRow],5];
        mSSLabels.Post;
      end;
    end;
    if frxSSLocationLabels.PrepareReport then frxSSLocationLabels.ShowPreparedReport;
  end
  else
  if aProductLine = 'Tile' then
  begin
    mTLLabels.Close;
    mTLLabels.Open;
    with tvTile.DataController do
    begin
      for iRow := 0 to FilteredRecordCount - 1 do
      begin
        mTLLabels.Insert;
        mTLLabels.FieldByName('SKUID').AsString := DisplayTexts[FilteredRecordIndex[iRow],19];
        mTLLabels.FieldByName('LocationID').AsString := DisplayTexts[FilteredRecordIndex[iRow],0];
        mTLLabels.FieldByName('Vendor').AsString := DisplayTexts[FilteredRecordIndex[iRow],7];
        mTLLabels.FieldByName('ProductName').AsString := DisplayTexts[FilteredRecordIndex[iRow],9];
        mTLLabels.FieldByName('MaterialType').AsString := DisplayTexts[FilteredRecordIndex[iRow],8];
        mTLLabels.FieldByName('Color').AsString := DisplayTexts[FilteredRecordIndex[iRow], 14];
        mTLLabels.FieldByName('WallOnly').AsString := DisplayTexts[FilteredRecordIndex[iRow], 17];
        mTLLabels.FieldByName('Mosaic').AsString := DisplayTexts[FilteredRecordIndex[iRow], 16];
        mTLLabels.FieldByName('Finish').AsString := DisplayTexts[FilteredRecordIndex[iRow], 10];
        mTLLabels.FieldByName('Shape').AsString := DisplayTexts[FilteredRecordIndex[iRow], 15];
        mTLLabels.FieldByName('Length').AsString := DisplayTexts[FilteredRecordIndex[iRow], 11];
        mTLLabels.FieldByName('Width').AsString := DisplayTexts[FilteredRecordIndex[iRow], 12];
        mTLLabels.FieldByName('RoomName').AsString := DisplayTexts[FilteredRecordIndex[iRow],2];
        mTLLabels.FieldByName('WallName').AsString := DisplayTexts[FilteredRecordIndex[iRow],18];
        mTLLabels.FieldByName('WallDirection').AsString := DisplayTexts[FilteredRecordIndex[iRow],3];
        mTLLabels.FieldByName('Section').AsString := DisplayTexts[FilteredRecordIndex[iRow],4];
        mTLLabels.FieldByName('Slot').AsString := DisplayTexts[FilteredRecordIndex[iRow],5];

        if ContainsText(DisplayTexts[FilteredRecordIndex[iRow], 16],'Mosaic') then
        begin
          mTLLabels.FieldByName('Size').AsString :=
            DisplayTexts[FilteredRecordIndex[iRow], 16]+' - '+
             DisplayTexts[FilteredRecordIndex[iRow], 15]+' - '+
              DisplayTexts[FilteredRecordIndex[iRow], 11]+' X '+
               DisplayTexts[FilteredRecordIndex[iRow], 12];
        end
        else
        begin
          mTLLabels.FieldByName('Size').AsString :=
             DisplayTexts[FilteredRecordIndex[iRow], 15]+' - '+
              DisplayTexts[FilteredRecordIndex[iRow], 11]+' X '+
               DisplayTexts[FilteredRecordIndex[iRow], 12];
        end;

        mTLLabels.FieldByName('Location').AsString :=
          DisplayTexts[FilteredRecordIndex[iRow],2]+', '+
           DisplayTexts[FilteredRecordIndex[iRow],18]+', '+
//            DisplayTexts[FilteredRecordIndex[iRow],3]+', '+
             DisplayTexts[FilteredRecordIndex[iRow],4]+', '+
              DisplayTexts[FilteredRecordIndex[iRow],5];
        mTLLabels.Post;
      end;
    end;
    if frxTLLocationLabels.PrepareReport then frxTLLocationLabels.ShowPreparedReport;
  end
  else
  if aProductLine = 'Wood' then
  begin
    mWDLabels.Close;
    mWDLabels.Open;
    with tvWood.DataController do
    begin
      for iRow := 0 to FilteredRecordCount - 1 do
      begin
        mWDLabels.Insert;
        mWDLabels.FieldByName('SKUID').AsString := DisplayTexts[FilteredRecordIndex[iRow],18];
        mWDLabels.FieldByName('LocationID').AsString := DisplayTexts[FilteredRecordIndex[iRow],0];
        mWDLabels.FieldByName('ProductLine').AsString := DisplayTexts[FilteredRecordIndex[iRow],6];
        mWDLabels.FieldByName('Vendor').AsString := DisplayTexts[FilteredRecordIndex[iRow],7];
        mWDLabels.FieldByName('Collection').AsString := DisplayTexts[FilteredRecordIndex[iRow],15];
        mWDLabels.FieldByName('ProductName').AsString := DisplayTexts[FilteredRecordIndex[iRow],9];
        mWDLabels.FieldByName('Species').AsString := DisplayTexts[FilteredRecordIndex[iRow],8];
        mWDLabels.FieldByName('Sizing').AsString := DisplayTexts[FilteredRecordIndex[iRow], 14];
        mWDLabels.FieldByName('MinLength').AsString := DisplayTexts[FilteredRecordIndex[iRow], 10];
        mWDLabels.FieldByName('MaxLength').AsString := DisplayTexts[FilteredRecordIndex[iRow], 11];
        mWDLabels.FieldByName('Width').AsString := DisplayTexts[FilteredRecordIndex[iRow], 12];
        mWDLabels.FieldByName('RoomName').AsString := DisplayTexts[FilteredRecordIndex[iRow], 2];
        mWDLabels.FieldByName('WallName').AsString := DisplayTexts[FilteredRecordIndex[iRow], 17];
        mWDLabels.FieldByName('WallDirection').AsString := DisplayTexts[FilteredRecordIndex[iRow], 3];
        mWDLabels.FieldByName('Section').AsString := DisplayTexts[FilteredRecordIndex[iRow], 4];
        mWDLabels.FieldByName('Slot').AsString := DisplayTexts[FilteredRecordIndex[iRow], 5];
        mWDLabels.FieldByName('FinishAttribute').AsString := DisplayTexts[FilteredRecordIndex[iRow], 16];

        if ContainsText(DisplayTexts[FilteredRecordIndex[iRow], 14],'Various') then
        begin
          mWDLabels.FieldByName('Size').AsString :=
            'Varoius Length '+
             DisplayTexts[FilteredRecordIndex[iRow], 10]+' - '+
              DisplayTexts[FilteredRecordIndex[iRow], 11]+' , Width '+
               DisplayTexts[FilteredRecordIndex[iRow], 12];
        end
        else
        begin
          mWDLabels.FieldByName('Size').AsString :=
            'Exact - Length '+
              DisplayTexts[FilteredRecordIndex[iRow], 10]+', Width '+
               DisplayTexts[FilteredRecordIndex[iRow], 12];
        end;

        mWDLabels.FieldByName('Location').AsString :=
            DisplayTexts[FilteredRecordIndex[iRow],2]+', '+
             DisplayTexts[FilteredRecordIndex[iRow],3]+', '+
               DisplayTexts[FilteredRecordIndex[iRow],4]+', '+
                DisplayTexts[FilteredRecordIndex[iRow],5];
        mWDLabels.Post;
      end;
    end;
    if frxWDLocationLabels.PrepareReport then frxWDLocationLabels.ShowPreparedReport;
  end
  else
  if aProductLine = 'Carpet' then
  begin
    mCPLabels.Close;
    mCPLabels.Open;
    with tvCarpet.DataController do
    begin
      for iRow := 0 to FilteredRecordCount - 1 do
      begin
        mCPLabels.Insert;
        mCPLabels.FieldByName('SKUID').AsString := DisplayTexts[FilteredRecordIndex[iRow],18];
        mCPLabels.FieldByName('LocationID').AsString := DisplayTexts[FilteredRecordIndex[iRow],0];
        mCPLabels.FieldByName('ProductLine').AsString := DisplayTexts[FilteredRecordIndex[iRow],6];
        mCPLabels.FieldByName('Vendor').AsString := DisplayTexts[FilteredRecordIndex[iRow],7];
        mCPLabels.FieldByName('MaterialType').AsString := DisplayTexts[FilteredRecordIndex[iRow],8];
        mCPLabels.FieldByName('ProductName').AsString := DisplayTexts[FilteredRecordIndex[iRow],10];
        mCPLabels.FieldByName('Color').AsString := DisplayTexts[FilteredRecordIndex[iRow],13];
        mCPLabels.FieldByName('ConstructionType').AsString := DisplayTexts[FilteredRecordIndex[iRow], 09];
        mCPLabels.FieldByName('RoomName').AsString := DisplayTexts[FilteredRecordIndex[iRow],2];
        mCPLabels.FieldByName('WallName').AsString := DisplayTexts[FilteredRecordIndex[iRow],17];
        mCPLabels.FieldByName('WallDirection').AsString := DisplayTexts[FilteredRecordIndex[iRow],3];
        mCPLabels.FieldByName('Section').AsString := DisplayTexts[FilteredRecordIndex[iRow],4];
        mCPLabels.FieldByName('Slot').AsString := DisplayTexts[FilteredRecordIndex[iRow],5];

        mCPLabels.FieldByName('Location').AsString :=
          DisplayTexts[FilteredRecordIndex[iRow],2]+', '+
           DisplayTexts[FilteredRecordIndex[iRow],17]+', '+
//            DisplayTexts[FilteredRecordIndex[iRow],3]+', '+
             DisplayTexts[FilteredRecordIndex[iRow],4]+', '+
              DisplayTexts[FilteredRecordIndex[iRow],5];
        mCPLabels.Post;
      end;
    end;
    if frxCPLocationLabels.PrepareReport then frxCPLocationLabels.ShowPreparedReport;
  end;
end;

procedure TfrmShowroomLocations.ShowroomDesignation1Click(Sender: TObject);
var
  frmShowroomDesignations : TfrmShowroomDesignations;
begin
  inherited;
  frmShowroomDesignations := TfrmShowroomDesignations.Create(Self);
  try
    frmShowroomDesignations.ShowModal;
  finally
    frmShowroomDesignations.Release;
  end;
end;

procedure TfrmShowroomLocations.ShowroomRoom1Click(Sender: TObject);
var
  frmShowroomRooms : TfrmShowroomRooms;
begin
  inherited;
  frmShowroomRooms := TfrmShowroomRooms.Create(Self);
  try
    frmShowroomRooms.ShowModal;
  finally
    frmShowroomRooms.Release;
  end;
end;

procedure TfrmShowroomLocations.ShowroomRoomTypes1Click(Sender: TObject);
var
  frmShowroomRoomTypes : TfrmShowroomRoomTypes;
begin
  inherited;
  frmShowroomRoomTypes := TfrmShowroomRoomTypes.Create(Self);
  try
    frmShowroomRoomTypes.ShowModal;
  finally
    frmShowroomRoomTypes.Release;
  end;
end;

procedure TfrmShowroomLocations.ShowroomSection1Click(Sender: TObject);
var
  frmShowroomSections : TfrmShowroomSections;
begin
  inherited;
  frmShowroomSections := TfrmShowroomSections.Create(Self);
  try
    frmShowroomSections.ShowModal;
  finally
    frmShowroomSections.Release;
  end;
end;

procedure TfrmShowroomLocations.ShowroomSectionTypes1Click(Sender: TObject);
var
  frmShowroomSectionTypes : TfrmShowroomSectionTypes;
begin
  inherited;
  frmShowroomSectionTypes := TfrmShowroomSectionTypes.Create(Self);
  try
    frmShowroomSectionTypes.ShowModal;
  finally
    frmShowroomSectionTypes.Release;
  end;
end;

procedure TfrmShowroomLocations.ShowroomSlot1Click(Sender: TObject);
var
  frmShowroomSlots : TfrmShowroomSlots;
begin
  inherited;
  frmShowroomSlots := TfrmShowroomSlots.Create(Self);
  try
    frmShowroomSlots.ShowModal;
  finally
    frmShowroomSlots.Release;
  end;
end;

procedure TfrmShowroomLocations.ShowroomWall1Click(Sender: TObject);
var
  frmShowroomWalls : TfrmShowroomWalls;
begin
  inherited;
  frmShowroomWalls := TfrmShowroomWalls.Create(Self);
  try
    frmShowroomWalls.ShowModal;
  finally
    frmShowroomWalls.Release;
  end;
end;

procedure TfrmShowroomLocations.tvAllLocationsCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
//var
//  iRecordID : Integer;
//  APoint: TPoint;
//  AColumn: TcxGridDBColumn;
//  AHitTest: TcxCustomGridHitTest;
//  frmShowroomLocationsDEF: TfrmShowroomLocationsDEF;
//  frmAssignSKUtoLocation: TfrmAssignSKUtoLocation;
//  sID: String;
begin
  inherited;
//  if tvLocations.Controller.SelectedRecordCount < 1 then exit;
//
//  Screen.Cursor := crHourGlass;
//
//  APoint := GetMouseCursorPos;
//  APoint := Sender.Site.ScreenToClient((APoint));
//  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
//  iRecordID := tvLocations.Controller.SelectedRecords[0].RecordIndex;
//
//  if AHitTest is TcxGridRecordHitTest then
//  begin
//    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
//    if AColumn.DataBinding.FieldName = 'SKUCount' then
//    begin
//      sID := VarToStr(tvLocations.DataController.GetValue(iRecordID, tvLocationsID.Index));
//      frmAssignSKUtoLocation := TfrmAssignSKUtoLocation.Create(Self);
//      try
//        frmAssignSKUtoLocation.UserID := gasBinder.UserID;
//        frmAssignSKUtoLocation.ShowModal;
//      finally
//        frmAssignSKUtoLocation.Release;
//        btnRefreshGrid.Click;
//      end;
//    end
//    else
//    begin
//      sID := VarToStr(tvLocations.DataController.GetValue(iRecordID, tvLocationsID.Index));
//      frmShowroomLocationsDEF := TfrmShowroomLocationsDEF.Create(Self);
//      try
//        frmShowroomLocationsDEF.ID := StrToIntDef(sID,0);
//        frmShowroomLocationsDEF.UserID := gasBinder.UserID;
//        frmShowroomLocationsDEF.ShowModal;
//      finally
//        frmShowroomLocationsDEF.Release;
//        btnRefreshGrid.Click;
//      end;
//    end;
//  end;
//  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomLocations.tvAllLocationsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmShowroomLocations.tvAllLocationsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmShowroomLocations.tvCarpetDblClick(Sender: TObject);
var
//  frmShowroomHotSpots: TfrmShowroomHotSpots;
  iRecordID : integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  sLocationID: String;
begin
  inherited;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvCarpet.Controller.SelectedRecords[0].RecordIndex;
      sLocationID := VarToStr(tvCarpet.DataController.GetValue(iRecordID, tvCarpetID.Index));
    end;
  end;

//  frmShowroomHotSpots := TfrmShowroomHotSpots.Create(self);
  try
    frmShowroomHotSpots.LocationID := StrToIntDef(SlocationID,0);
    frmShowRoomHotSpots.UserID := gasBinder.UserID;
    frmShowroomHotSpots.Show;
    frmShowroomHotSpots.FindOnMap;
  finally
//  frmShowroomHotSpots.Release;
  end;
end;

procedure TfrmShowroomLocations.tvLocationsProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Solid')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmShowroomLocations.tvSolidSurfaceDblClick(Sender: TObject);
var
//  frmShowroomHotSpots: TfrmShowroomHotSpots;
  iRecordID : integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  sLocationID: String;
begin
  inherited;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvSolidSurface.Controller.SelectedRecords[0].RecordIndex;
      sLocationID := VarToStr(tvSolidSurface.DataController.GetValue(iRecordID, tvSolidSurfaceID.Index));
    end;
  end;

//  frmShowroomHotSpots := TfrmShowroomHotSpots.Create(self);
  try
    frmShowroomHotSpots.LocationID := StrToIntDef(SlocationID,0);
    frmShowRoomHotSpots.UserID := gasBinder.UserID;
    frmShowroomHotSpots.Show;
    frmShowroomHotSpots.FindOnMap;
  finally
//  frmShowroomHotSpots.Release;
  end;
end;

procedure TfrmShowroomLocations.tvSolidSurfaceStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
begin
  inherited;
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('NeedRePrint');

  if (UhOhColumn <> nil) and (UpperCase(VarToStr(ARecord.Values[UhOhColumn.Index])) = 'YES') then
    aStyle := dmShowroomLocations.styNeedRePrint;
end;

procedure TfrmShowroomLocations.tvTileDblClick(Sender: TObject);
var
//  frmShowroomHotSpots: TfrmShowroomHotSpots;
  iRecordID : integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  sLocationID: String;
begin
  inherited;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvTile.Controller.SelectedRecords[0].RecordIndex;
      sLocationID := VarToStr(tvTile.DataController.GetValue(iRecordID, tvTileID.Index));
    end;
  end;

//  frmShowroomHotSpots := TfrmShowroomHotSpots.Create(self);
  try
    frmShowroomHotSpots.LocationID := StrToIntDef(SlocationID,0);
    frmShowRoomHotSpots.UserID := gasBinder.UserID;
    frmShowroomHotSpots.Show;
    frmShowroomHotSpots.FindOnMap;
  finally
//  frmShowroomHotSpots.Release;
  end;
end;

procedure TfrmShowroomLocations.tvWoodDblClick(Sender: TObject);
var
//  frmShowroomHotSpots: TfrmShowroomHotSpots;
  iRecordID : integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  sLocationID: String;
begin
  inherited;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvWood.Controller.SelectedRecords[0].RecordIndex;
      sLocationID := VarToStr(tvWood.DataController.GetValue(iRecordID, tvWoodID.Index));
    end;
  end;

//  frmShowroomHotSpots := TfrmShowroomHotSpots.Create(self);
  try
    frmShowroomHotSpots.LocationID := StrToIntDef(SlocationID,0);
    frmShowRoomHotSpots.UserID := gasBinder.UserID;
    frmShowroomHotSpots.Show;
    frmShowroomHotSpots.FindOnMap;
  finally
//  frmShowroomHotSpots.Release;
  end;
end;

end.


