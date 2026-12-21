unit ufrmCalDoorProfiles;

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
  System.Types, cxImage, cxButtons;

type
  TfrmCalDoorProfiles = class(TPCTSecureForm)
    tvDoorProfiles: TcxGridDBTableView;
    lvDoorProfiles: TcxGridLevel;
    grdDoorProfiles: TcxGrid;
    dsDoorProfiles: TDataSource;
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
    qryDoorProfiles: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    CaldoorConstruction1: TMenuItem;
    CaldoorRailSizes1: TMenuItem;
    CaldoorAppliedMoldings1: TMenuItem;
    CaldoorOutsideEdges1: TMenuItem;
    CaldoorWoodTypes1: TMenuItem;
    CaldoorPanels1: TMenuItem;
    CaldoorPanelDetails1: TMenuItem;
    CaldoorInsideEdges1: TMenuItem;
    CaldoorStyleSizes1: TMenuItem;
    tvDoorProfilesID: TcxGridDBColumn;
    tvDoorProfilesConstructionID: TcxGridDBColumn;
    tvDoorProfilesPanelID: TcxGridDBColumn;
    tvDoorProfilesPanelDetailID: TcxGridDBColumn;
    tvDoorProfilesStyleSizeID: TcxGridDBColumn;
    tvDoorProfilesRailSizeID: TcxGridDBColumn;
    tvDoorProfilesAppliedMoldingID: TcxGridDBColumn;
    tvDoorProfilesInsideEdgeID: TcxGridDBColumn;
    tvDoorProfilesOutsideEdgeID: TcxGridDBColumn;
    tvDoorProfilesStandardOverlayOutsideEdgeID: TcxGridDBColumn;
    tvDoorProfilesFullOverlayFramelessOutsideEdgeID: TcxGridDBColumn;
    tvDoorProfilesInsetOutsideEdgeID: TcxGridDBColumn;
    tvDoorProfilesBeadedInsetOutsideEdgeID: TcxGridDBColumn;
    tvDoorProfilesGSeriesDoorNumber: TcxGridDBColumn;
    tvDoorProfilesDrawerStyle: TcxGridDBColumn;
    tvDoorProfilesMinimumDoorSizeWH: TcxGridDBColumn;
    tvDoorProfilesMinimumSolidDrawerFrontSizeWH: TcxGridDBColumn;
    tvDoorProfilesMinimumDB1RoutedDrawerFrontSizeWH: TcxGridDBColumn;
    tvDoorProfilesMinimumDB3RoutedDrawerFrontSizeWH: TcxGridDBColumn;
    tvDoorProfilesMinimum5PieceDrawerFrontSizeWH: TcxGridDBColumn;
    tvDoorProfilesProfile: TcxGridDBColumn;
    tvDoorProfilesConstruction: TcxGridDBColumn;
    tvDoorProfilesPanel: TcxGridDBColumn;
    tvDoorProfilesPanelDetail: TcxGridDBColumn;
    tvDoorProfilesStyleSize: TcxGridDBColumn;
    tvDoorProfilesRailSize: TcxGridDBColumn;
    tvDoorProfilesAppliedMolding: TcxGridDBColumn;
    tvDoorProfilesInsideEdge: TcxGridDBColumn;
    tvDoorProfilesOutsideEdge: TcxGridDBColumn;
    tvDoorProfilesStandardOverlayOutsideEdge: TcxGridDBColumn;
    tvDoorProfilesFullOverlayFramelessOutsideEdge: TcxGridDBColumn;
    tvDoorProfilesInsetOutsideEdge: TcxGridDBColumn;
    tvDoorProfilesBeadedInsetOutsideEdge: TcxGridDBColumn;
    tvDoorProfilesDoorName: TcxGridDBColumn;
    btnNew: TcxButton;
    tvDoorProfilesProfileID: TcxGridDBColumn;
    tvDoorProfilesMaple: TcxGridDBColumn;
    tvDoorProfilesCherry: TcxGridDBColumn;
    tvDoorProfilesAlder: TcxGridDBColumn;
    tvDoorProfilesBeech: TcxGridDBColumn;
    tvDoorProfilesRedOak: TcxGridDBColumn;
    tvDoorProfilesRusticAlder: TcxGridDBColumn;
    tvDoorProfilesPaintGrade: TcxGridDBColumn;
    tvDoorProfilesMDF: TcxGridDBColumn;
    tvDoorProfilesDoorNumber: TcxGridDBColumn;
    tvDoorProfilesWhiteOak: TcxGridDBColumn;
    tvDoorProfilesRiftWhiteOak: TcxGridDBColumn;
    tvDoorProfilesWalnut: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvDoorProfilesDblClick(Sender: TObject);
    procedure tvDoorProfilesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDoorProfilesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure CaldoorConstruction1Click(Sender: TObject);
    procedure CaldoorRailSizes1Click(Sender: TObject);
    procedure CaldoorAppliedMoldings1Click(Sender: TObject);
    procedure CaldoorOutsideEdges1Click(Sender: TObject);
    procedure CaldoorWoodTypes1Click(Sender: TObject);
    procedure CaldoorPanels1Click(Sender: TObject);
    procedure CaldoorPanelDetails1Click(Sender: TObject);
    procedure CaldoorInsideEdges1Click(Sender: TObject);
    procedure CaldoorStyleSizes1Click(Sender: TObject);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCalDoorProfiles: TfrmCalDoorProfiles;

implementation

uses uGasBinder, ufrmCalDoorProfilesDEF, uGridOperations, udmCalDoorProfiles,
  ufrmCalDoorConstructionsDEF, ufrmCalDoorRailSizesDEF, ufrmCalDoorAppliedMoldingsDEF,
  ufrmCalDoorOutsideEdgesDEF, ufrmCalDoorWoodTypesDEF, ufrmCalDoorPanelsDEF,
  ufrmCalDoorPanelDetailsDEF, ufrmCalDoorInsideEdgesDEF, ufrmCalDoorStyleSizesDEF;

{$R *.dfm}

procedure TfrmCalDoorProfiles.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdDoorProfiles, False, True, True, 'xls');
  end;
end;

procedure TfrmCalDoorProfiles.btnNewClick(Sender: TObject);
var
  frmCalDoorProfilesDEF : TfrmCalDoorProfilesDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmCalDoorProfilesDEF := TfrmCalDoorProfilesDEF.Create(self);
  try
    frmCalDoorProfilesDEF.ID := 0;
    frmCalDoorProfilesDEF.UserID := gasBinder.UserID;
    frmCalDoorProfilesDEF.ShowModal;
  finally
    frmCalDoorProfilesDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCalDoorProfiles.CaldoorAppliedMoldings1Click(Sender: TObject);
var
  frmCalDoorAppliedMoldingsDEF: TfrmCalDoorAppliedMoldingsDEF;
begin
  inherited;
  frmCalDoorAppliedMoldingsDEF := TfrmCalDoorAppliedMoldingsDEF.Create(Self);
  try
    frmCalDoorAppliedMoldingsDEF.ShowModal;
  finally
    frmCalDoorAppliedMoldingsDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmCalDoorProfiles.CaldoorConstruction1Click(Sender: TObject);
var
  frmCalDoorConstructionsDEF: TfrmCalDoorConstructionsDEF;
begin
  inherited;
  frmCalDoorConstructionsDEF := TfrmCalDoorConstructionsDEF.Create(Self);
  try
    frmCalDoorConstructionsDEF.ShowModal;
  finally
    frmCalDoorConstructionsDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmCalDoorProfiles.CaldoorInsideEdges1Click(Sender: TObject);
var
  frmCalDoorInsideEdgesDEF: TfrmCalDoorInsideEdgesDEF;
begin
  inherited;
  frmCalDoorInsideEdgesDEF := TfrmCalDoorInsideEdgesDEF.Create(Self);
  try
    frmCalDoorInsideEdgesDEF.ShowModal;
  finally
    frmCalDoorInsideEdgesDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmCalDoorProfiles.CaldoorOutsideEdges1Click(Sender: TObject);
var
  frmCalDoorOutsideEdgesDEF: TfrmCalDoorOutsideEdgesDEF;
begin
  inherited;
  frmCalDoorOutsideEdgesDEF := TfrmCalDoorOutsideEdgesDEF.Create(Self);
  try
    frmCalDoorOutsideEdgesDEF.ShowModal;
  finally
    frmCalDoorOutsideEdgesDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmCalDoorProfiles.CaldoorPanelDetails1Click(Sender: TObject);
var
  frmCalDoorPanelDetailsDEF: TfrmCalDoorPanelDetailsDEF;
begin
  inherited;
  frmCalDoorPanelDetailsDEF := TfrmCalDoorPanelDetailsDEF.Create(Self);
  try
    frmCalDoorPanelDetailsDEF.ShowModal;
  finally
    frmCalDoorPanelDetailsDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmCalDoorProfiles.CaldoorPanels1Click(Sender: TObject);
var
  frmCalDoorPanelsDEF: TfrmCalDoorPanelsDEF;
begin
  inherited;
  frmCalDoorPanelsDEF := TfrmCalDoorPanelsDEF.Create(Self);
  try
    frmCalDoorPanelsDEF.ShowModal;
  finally
    frmCalDoorPanelsDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmCalDoorProfiles.CaldoorRailSizes1Click(Sender: TObject);
var
  frmCalDoorRailSizesDEF: TfrmCalDoorRailSizesDEF;
begin
  inherited;
  frmCalDoorRailSizesDEF := TfrmCalDoorRailSizesDEF.Create(Self);
  try
    frmCalDoorRailSizesDEF.ShowModal;
  finally
    frmCalDoorRailSizesDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmCalDoorProfiles.CaldoorStyleSizes1Click(Sender: TObject);
var
  frmCalDoorStyleSizesDEF: TfrmCalDoorStyleSizesDEF;
begin
  inherited;
  frmCalDoorStyleSizesDEF := TfrmCalDoorStyleSizesDEF.Create(Self);
  try
    frmCalDoorStyleSizesDEF.ShowModal;
  finally
    frmCalDoorStyleSizesDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmCalDoorProfiles.CaldoorWoodTypes1Click(Sender: TObject);
var
  frmCalDoorWoodTypesDEF: TfrmCalDoorWoodTypesDEF;
begin
  inherited;
  frmCalDoorWoodTypesDEF := TfrmCalDoorWoodTypesDEF.Create(Self);
  try
    frmCalDoorWoodTypesDEF.ShowModal;
  finally
    frmCalDoorWoodTypesDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmCalDoorProfiles.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
end;

procedure TfrmCalDoorProfiles.FormShow(Sender: TObject);
begin
  inherited;

//  tvDoorProfiles.DataController.Filter.BeginUpdate;
//  try
//    tvDoorProfiles.DataController.Filter.Root.Clear;
//    tvDoorProfiles.DataController.Filter.Root.AddItem(tvDoorProfilesClosedDate, foLike, '', 'blank');
//  finally
//    tvDoorProfiles.DataController.Filter.Active := True;
//    tvDoorProfiles.DataController.Filter.EndUpdate;
//  end;

  SaveGridToRegistry(tvDoorProfiles);
  GetData;
end;

procedure TfrmCalDoorProfiles.GetData;
begin
  qryDoorProfiles.Close;
  qryDoorProfiles.Open;
end;

procedure TfrmCalDoorProfiles.tvDoorProfilesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCalDoorProfiles.tvDoorProfilesDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmCalDoorProfilesDEF : TfrmCalDoorProfilesDEF;
begin
  inherited;
  if tvDoorProfiles.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvDoorProfiles.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvDoorProfiles.DataController.GetValue(iRecordID, tvDoorProfilesID.Index));

  frmCalDoorProfilesDEF := TfrmCalDoorProfilesDEF.Create(self);
  try
    frmCalDoorProfilesDEF.ID := StrToIntDef(sID,0);
    frmCalDoorProfilesDEF.UserID := gasBinder.UserID;
    frmCalDoorProfilesDEF.ShowModal;
  finally
    frmCalDoorProfilesDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCalDoorProfiles.tvDoorProfilesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


