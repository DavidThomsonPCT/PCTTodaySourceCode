unit ufrmTaxUploader;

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
  System.Types, cxContainer, cxLabel, cxButtons;

type
  TfrmTaxUploader = class(TPCTSecureForm)
    tvTaxUploader: TcxGridDBTableView;
    lvTaxUploader: TcxGridLevel;
    grdTaxUploader: TcxGrid;
    dsTaxes: TDataSource;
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
    qryTaxes: TFDQuery;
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
    tvTaxUploaderState: TcxGridDBColumn;
    tvTaxUploaderZipCode: TcxGridDBColumn;
    tvTaxUploaderTaxRegionName: TcxGridDBColumn;
    tvTaxUploaderEstimatedCombinedRate: TcxGridDBColumn;
    tvTaxUploaderStateRate: TcxGridDBColumn;
    tvTaxUploaderEstimatedCountyRate: TcxGridDBColumn;
    tvTaxUploaderEstimatedCityRate: TcxGridDBColumn;
    tvTaxUploaderEstimatedSpecialRate: TcxGridDBColumn;
    tvTaxUploaderRiskLevel: TcxGridDBColumn;
    tvTaxUploaderImportedDate: TcxGridDBColumn;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    ToolButton5: TToolButton;
    lblDateRange: TcxLabel;
    btnImport: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvTaxUploaderEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTaxUploaderCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnImportClick(Sender: TObject);
  private
    YearBeginning, YearEnding: TDateTime;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTaxUploader: TfrmTaxUploader;

implementation

uses uGasBinder, ufrmImportTaxRates, uGridOperations, udmTaxUploader, ufrmDateRange;

{$R *.dfm}

procedure TfrmTaxUploader.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange:= TfrmDateRange.Create(Self);
  try
    with frmDateRange do
    begin
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
  finally
    frmDateRange.Release;
    GetData;
  end;
end;

procedure TfrmTaxUploader.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdTaxUploader, False, True, True, 'xls');
  end;
end;

procedure TfrmTaxUploader.btnImportClick(Sender: TObject);
var
  frmImportTaxRates: TfrmImportTaxRates;
begin
  inherited;
  frmImportTaxRates := TfrmImportTaxRates.Create(Self);
  try
    frmImportTaxRates.ShowModal;
  finally
    frmImportTaxRates.Release;
    GetData;
  end;
end;

procedure TfrmTaxUploader.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmTaxUploader.FormShow(Sender: TObject);
begin
  inherited;

  YearBeginning := Now - 365;
  YearEnding    := Now;
  lblDateRange.Caption :=
    'Start Date: '+FormatDateTime('mm/dd/yyyy',YearBeginning) + #10#13 +
     'End Date: '+FormatDateTime('mm/dd/yyyy',YearEnding);

  SaveGridToRegistry(tvTaxUploader);
  GetData;
end;

procedure TfrmTaxUploader.GetData;
begin
  qryTaxes.Close;
  qryTaxes.ParamByName('StartDate').Value := YearBeginning;
  qryTaxes.ParamByName('EndDate').Value := YearEnding;
  qryTaxes.Open;
end;

procedure TfrmTaxUploader.tvTaxUploaderCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTaxUploader.tvTaxUploaderEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


