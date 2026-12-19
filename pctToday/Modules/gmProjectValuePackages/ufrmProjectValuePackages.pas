unit ufrmProjectValuePackages;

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
  System.Types, dxUIAClasses;

type
  TfrmProjectValuePackages = class(TPCTSecureForm)
    tvProjectValuePackages: TcxGridDBTableView;
    lvProjectValuePackages: TcxGridLevel;
    grdProjectValuePackages: TcxGrid;
    dsValueOptions: TDataSource;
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
    qryValueOptions: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    SimpleMaintenance1: TMenuItem;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    imgSortGlyphs: TcxImageList;
    cxGridPopupMenu1: TcxGridPopupMenu;
    Button1: TButton;
    tvProjectValuePackagesProjectID: TcxGridDBColumn;
    tvProjectValuePackagesBuilder: TcxGridDBColumn;
    tvProjectValuePackagesProjectName: TcxGridDBColumn;
    tvProjectValuePackagesOptionCode: TcxGridDBColumn;
    tvProjectValuePackagesDescription: TcxGridDBColumn;
    tvProjectValuePackagesID: TcxGridDBColumn;
    tvProjectValuePackagesAssignedOptions: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvProjectValuePackagesDblClick(Sender: TObject);
    procedure tvProjectValuePackagesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProjectValuePackagesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProjectValuePackages: TfrmProjectValuePackages;

implementation

uses uGasBinder, ufrmProjectValuePackagesDEF, uGridOperations, udmProjectValuePackages;

{$R *.dfm}

procedure TfrmProjectValuePackages.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdProjectValuePackages, False, True, True, 'xls');
  end;
end;

procedure TfrmProjectValuePackages.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmProjectValuePackages.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvProjectValuePackages);
  qryValueOptions.Close;
  qryValueOptions.Open;
end;

procedure TfrmProjectValuePackages.tvProjectValuePackagesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjectValuePackages.tvProjectValuePackagesDblClick(Sender: TObject);
var
  iRecordID : integer;
  sProjectOptionsID: String;
  frmProjectValuePackagesDEF : TfrmProjectValuePackagesDEF;
begin
  inherited;
  if tvProjectValuePackages.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvProjectValuePackages.Controller.SelectedRecords[0].RecordIndex;
  sProjectOptionsID := VarToStr(tvProjectValuePackages.DataController.GetValue(iRecordID, tvProjectValuePackagesID.Index));

  frmProjectValuePackagesDEF := TfrmProjectValuePackagesDEF.Create(self);
  try
    frmProjectValuePackagesDEF.ValuePackageOptionsID := StrToIntDef(sProjectOptionsID,0);
    frmProjectValuePackagesDEF.UserID := gasBinder.UserID;
    frmProjectValuePackagesDEF.ShowModal;
  finally
    frmProjectValuePackagesDEF.Release;
  qryValueOptions.Close;
  qryValueOptions.Open;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProjectValuePackages.tvProjectValuePackagesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


