unit ufrmMfgTemperatureGraph;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit, cxTextEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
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
  System.Types, dxUIAClasses, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxLabel, VclTee.TeeGDIPlus, VclTee.TeEngine, VclTee.Series, VclTee.TeeProcs,
  VclTee.Chart, VclTee.DBChart, cxPC, cxContainer, cxGeometry, dxCustomData,
  cxCustomCanvas, dxCoreGraphics, dxChartCore, dxChartData, dxChartLegend,
  dxChartSimpleDiagram, dxChartXYDiagram, dxChartXYSeriesLineView,
  dxChartXYSeriesAreaView, dxChartMarkers, dxChartXYSeriesBarView,
  dxChartDBData, dxCoreClasses, dxChartPalette, dxChartControl,
  Vcl.WinXCalendars, AdvEdit, AdvEdBtn, PlannerDatePicker, PlannerDBDatePicker;

type
  TfrmMfgTemperatureGraph = class(TPCTSecureForm)
    qryMolding: TFDQuery;
    qryWarehouse: TFDQuery;
    qryOutside: TFDQuery;
    qryMainShop: TFDQuery;
    dsMainShop: TDataSource;
    dsOutside: TDataSource;
    dsWarehouse: TDataSource;
    dsMolding: TDataSource;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    JvCaptionPanel3: TJvCaptionPanel;
    DBChart1: TDBChart;
    Series1: TLineSeries;
    Series2: TLineSeries;
    Series3: TLineSeries;
    Series4: TLineSeries;
    Series5: TLineSeries;
    Series6: TLineSeries;
    CalendarPicker1: TCalendarPicker;
    qryAvailableDates: TFDQuery;
    dsAvailableDates: TDataSource;
    qryFinishing1: TFDQuery;
    dsFinishing1: TDataSource;
    qryFinishing2: TFDQuery;
    dsFinishing2: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure CalendarPicker1CloseUp(Sender: TObject);
    procedure CalendarPicker1CalendarDrawDayItem(Sender: TObject;
      DrawParams: TDrawViewInfoParams; CalendarViewViewInfo: TCellItemViewInfo);
  private
    DateBeginning, DateEnding: TDateTime;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMfgTemperatureGraph: TfrmMfgTemperatureGraph;

implementation

uses uGasBinder, uGridOperations, udmMfgTemperatureGraph, ufrmDateRangeDlg;

{$R *.dfm}

procedure TfrmMfgTemperatureGraph.CalendarPicker1CalendarDrawDayItem(
  Sender: TObject; DrawParams: TDrawViewInfoParams;
  CalendarViewViewInfo: TCellItemViewInfo);
begin
  inherited;
  if qryAvailableDates.Locate('Frequency',CalendarViewViewInfo.Date) then DrawParams.BkColor := $00ABFEB6;
end;

procedure TfrmMfgTemperatureGraph.CalendarPicker1CloseUp(Sender: TObject);
begin
  inherited;
  DateBeginning := CalendarPicker1.Date;
  DateEnding := CalendarPicker1.Date;
  lblDateRange.Caption :=
    'Start Date: '+DateToStr(DateBeginning)+#10#13+'End Date: '+DateToStr(DateEnding);
  if (DateToStr(DateBeginning) = '0/0/0000') or (DateToStr(DateEnding) = '0/0/0000') then exit;
  GetData;
end;

procedure TfrmMfgTemperatureGraph.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmMfgTemperatureGraph.FormShow(Sender: TObject);
begin
  inherited;
  DateBeginning := Now;
  DateEnding := Now;
  lblDateRange.Caption :=
    'Start Date: '+DateToStr(DateBeginning)+#10#13+'End Date: '+DateToStr(DateEnding);

  qryAvailableDates.Close;
  qryAvailableDates.Open();

  GetData;
end;

procedure TfrmMfgTemperatureGraph.GetData;
begin
  qryMolding.Close;
  qryMolding.ParamByName('StartDate').AsDate := DateBeginning;
  qryMolding.ParamByName('EndDate').AsDate := DateEnding;
  qryMolding.Open;

  qryFinishing1.Close;
  qryFinishing1.ParamByName('StartDate').AsDate := DateBeginning;
  qryFinishing1.ParamByName('EndDate').AsDate := DateEnding;
  qryFinishing1.Open;

  qryFinishing2.Close;
  qryFinishing2.ParamByName('StartDate').AsDate := DateBeginning;
  qryFinishing2.ParamByName('EndDate').AsDate := DateEnding;
  qryFinishing2.Open;

  qryOutside.Close;
  qryOutside.ParamByName('StartDate').AsDate := DateBeginning;
  qryOutside.ParamByName('EndDate').AsDate := DateEnding;
  qryOutside.Open;

  qryMainShop.Close;
  qryMainShop.ParamByName('StartDate').AsDate := DateBeginning;
  qryMainShop.ParamByName('EndDate').AsDate := DateEnding;
  qryMainShop.Open;

  qryWarehouse.Close;
  qryWarehouse.ParamByName('StartDate').AsDate := DateBeginning;
  qryWarehouse.ParamByName('EndDate').AsDate := DateEnding;
  qryWarehouse.Open;
  DBCHart1.Refresh;
end;

procedure TfrmMfgTemperatureGraph.btnDateRangeClick(Sender: TObject);
var
  frmDateRangeDlg: TfrmDateRangeDlg;
begin
  inherited;
  frmDateRangeDlg := TfrmDateRangeDlg.Create(Self);
  try
    frmDateRangeDlg.Top := btnDateRange.Top + 20;
    frmDateRangeDlg.Left := btnDateRange.Left + btnDateRange.Width;
    frmDateRangeDlg.StartDate := DateBeginning;
    frmDateRangeDlg.EndDate := DateEnding;

    if frmDateRangeDlg.ShowModal = mrOK then
    begin
      DateBeginning := frmDateRangeDlg.StartDate;
      DateEnding := frmDateRangeDlg.EndDate;
      lblDateRange.Caption :=
        'Start Date: '+DateToStr(DateBeginning)+#10#13+'End Date: '+DateToStr(DateEnding);
    end;
  finally
    frmDateRangeDlg.Release;
  end;
  GetData;
end;

end.
