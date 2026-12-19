unit ufrmCities;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  ComCtrls, JvExControls, JvGradient, ExtCtrls, cxGraphics,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLookAndFeelPainters,
  StdCtrls, cxButtons, cxLabel, dxSkinsCore, DB, ADODB, cxLookAndFeels,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  dxScrollbarAnnotations, Vcl.ToolWin, System.Actions, Vcl.ActnList,
  Datasnap.Provider, Datasnap.DBClient, Midaslib, cxMemo, Vcl.AppEvnts,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridExportLink, dxUIAClasses;

type
  TfrmCities = class(TPCTSecureForm)
    pnlBackground: TPanel;
    dsCities: TDataSource;
    tvCities: TcxGridDBTableView;
    lvCities: TcxGridLevel;
    grdCities: TcxGrid;
    tvCitiesID: TcxGridDBColumn;
    tvCitiesCity: TcxGridDBColumn;
    tvCitiesCounty: TcxGridDBColumn;
    tvCitiesRegion: TcxGridDBColumn;
    tvCitiesSub_Region: TcxGridDBColumn;
    tvCitiesMiles_From_Shop: TcxGridDBColumn;
    tvCitiesDelivery_Region: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    Panel1: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    Action1: TAction;
    tvCitiesNotes: TcxGridDBColumn;
    tvCitiesPDSRegion: TcxGridDBColumn;
    qryCities: TFDQuery;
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
    ToolButton4: TToolButton;
    btnNew: TToolButton;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    SalesTerritories1: TMenuItem;
    tvCitiesSalesTerritory: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCitiesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvCitiesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCitiesDblClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure SalesTerritories1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCities: TfrmCities;

implementation

uses udmCities, ufrmCityEditor, ufrmSalesTerritories;

{$R *.dfm}

procedure TfrmCities.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdCities, False, True, True, 'xls');
  end;
end;

procedure TfrmCities.btnNewClick(Sender: TObject);
var
  frmCityEditor: TfrmCityEditor;
begin
  inherited;
  frmCityEditor := TfrmCityEditor.Create(Self);
  try
    frmCityEditor.City := '';
    frmCityEditor.ShowModal;
  finally
    frmCityEditor.Release;
    qryCities.Close;
    qryCities.Open();
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCities.FormCreate(Sender: TObject);
begin
  FormRev:= '1.1k';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmCities.FormShow(Sender: TObject);
begin
  inherited;
  qryCities.Close;
  qryCities.Open();
end;

procedure TfrmCities.SalesTerritories1Click(Sender: TObject);
var
  frmSalesTerritories: TfrmSalesTerritories;
begin
  inherited;
  frmSalesTerritories := TfrmSalesTerritories.Create(Self);
  try
    frmSalesTerritories.ShowModal;
  finally
    frmSalesTerritories.Release;
    qryCities.Close;
    qryCities.Open();
  end;
end;

procedure TfrmCities.tvCitiesCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCities.tvCitiesDblClick(Sender: TObject);
var
  frmCityEditor: TfrmCityEditor;
  iRecordID: integer;
  sCity: String;
begin
  inherited;
  if tvCities.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvCities.Controller.SelectedRecords[0].RecordIndex;
  sCity := tvCities.DataController.GetValue(iRecordID, tvCitiesCity.Index);
  frmCityEditor := TfrmCityEditor.Create(Self);
  try
    frmCityEditor.City := sCity;
    frmCityEditor.ShowModal;
  finally
    frmCityEditor.Release;
    qryCities.Close;
    qryCities.Open();
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCities.tvCitiesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.
