unit ufrmMFGProductivityGraph;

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
  System.Types, dxUIAClasses, cxContainer, cxLabel, cxGroupBox, cxRadioGroup,
  cxGeometry, dxCustomData, cxCustomCanvas, dxCoreGraphics, dxChartCore,
  dxChartData, dxChartLegend, dxChartSimpleDiagram, dxChartXYDiagram,
  dxChartXYSeriesLineView, dxChartXYSeriesAreaView, dxChartMarkers,
  dxChartXYSeriesBarView, dxChartDBData, dxCoreClasses, dxChartPalette,
  dxChartControl;

type
  TfrmMFGProductivityGraph = class(TPCTSecureForm)
    dsEng: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnDateRange: TToolButton;
    ToolButton1: TToolButton;
    lblDateRange: TcxLabel;
    cxRadioGroup1: TcxRadioGroup;
    qryEng: TFDQuery;
    ccProductivity: TdxChartControl;
    dxChartXYDiagram1: TdxChartXYDiagram;
    dxChartXYSeries1: TdxChartXYSeries;
    dxChartXYSeries2: TdxChartXYSeries;
    dxChartXYSeries3: TdxChartXYSeries;
    dxChartXYSeries4: TdxChartXYSeries;
    dxChartXYSeries5: TdxChartXYSeries;
    dxChartXYSeries6: TdxChartXYSeries;
    dxChartXYSeries7: TdxChartXYSeries;
    dxChartXYSeries8: TdxChartXYSeries;
    dxChartXYSeries9: TdxChartXYSeries;
    dxChartXYSeries10: TdxChartXYSeries;
    qryFace: TFDQuery;
    dsFace: TDataSource;
    qryNail: TFDQuery;
    dsNail: TDataSource;
    qrySand: TFDQuery;
    dsSand: TDataSource;
    qryDoors: TFDQuery;
    dsDoors: TDataSource;
    qryCustom: TFDQuery;
    dsCustom: TDataSource;
    qryFinish: TFDQuery;
    dsFinish: TDataSource;
    qryFinal: TFDQuery;
    dsFinal: TDataSource;
    qryMill: TFDQuery;
    dsMill: TDataSource;
    qryStor: TFDQuery;
    dsStor: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cxRadioGroup1Click(Sender: TObject);
  private
    YearBeginning, YearEnding: TDateTime;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMFGProductivityGraph: TfrmMFGProductivityGraph;

const

  {$region 'SQL'}
  SQL =
    'DECLARE @STARTDATE DATETIME = :StartDate '+
    'DECLARE @ENDDATE DATETIME = :EndDate '+
    'DECLARE @DEPARTMENT VARCHAR(100) = :Department '+
    ' '+
    'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10), Today FLOAT, NotToday FLOAT, Late FLOAT) '+
    'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10), Late FLOAT) '+
    ' '+
    'INSERT INTO @TABLE '+
    'SELECT Department '+
    '  ,CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date] '+
    '  ,SUM(CASE WHEN Schedule = ''(00) Today'' THEN ProdBaselineHrs END) AS Today '+
    '  ,SUM(CASE WHEN Schedule <> ''(00) Today'' THEN ProdBaselineHrs END) AS NotToday '+
    '  ,0 '+
    'FROM ChangeLog_MfgQuantities CL '+
    '  INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID = CL.JobID '+
    'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN @STARTDATE AND @ENDDATE '+
    '  AND JD.Part NOT LIKE (''%R%'') AND JD.JobNum <> 999 '+
    '  AND Department = @DEPARTMENT '+
    'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120) '+
    ' '+
    'INSERT INTO @LATE '+
    'SELECT MRL.Sort_Dept AS Department '+
    '  ,CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date] '+
    '  ,SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '+
    'FROM Manuf_Late_Tasks MLT '+
    '  INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_ID '+
    '  INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID = MLT.JobID '+
    'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN @STARTDATE AND @ENDDATE '+
    '  AND JD.Part NOT LIKE (''%R%'') AND JD.JobNum <> 999 '+
    '  AND MRL.Sort_Dept = @DEPARTMENT '+
    'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120) '+
    ' '+
    'UPDATE @TABLE SET Late = L.Late '+
    'FROM @TABLE T '+
    '  INNER JOIN @LATE L ON L.Department = T.Department AND L.Date = T.Date '+
    ' '+
    'INSERT INTO @TABLE (Department, Date, Late) '+
    'SELECT L.Department, L.Date , L.Late '+
    'FROM @LATE L '+
    '  LEFT OUTER JOIN @TABLE T ON T.Department = L.Department AND L.Date = T.Date '+
    'WHERE T.Department IS NULL '+
    ' '+
    'SELECT '+
    '  Department '+
    '  --,CAST(Date AS DATETIME) AS ReportDate '+
    '  ,FORMAT(DATEPART(dd,Date),''00'')+''-''+ LEFT(DATENAME(Month,DATEPART(month,DATE)),3) AS ReportDate '+
    '  ,CASE WHEN ISNULL(Today,0)+ISNULL(Late,0) = 0 THEN NULL ELSE (Today /(ISNULL(Today,0)+ISNULL(Late,0))) * 100 END AS TodayPercentage '+
    '  ,CASE WHEN ISNULL(Today,0)+ISNULL(Late,0) = 0 THEN NULL ELSE (Late /(ISNULL(Today,0)+ISNULL(Late,0))) * 100 END AS LatePercentage '+
    '  ,CASE WHEN ISNULL(Today,0)+ISNULL(NotToday,0) = 0 THEN NULL ELSE (NotToday /( ISNULL(Today,0)+ISNULL(NotToday,0) )) * 100 END AS FuturePercentage '+
    '  ,CASE WHEN ISNULL(Today,0)+ISNULL(Late,0) = 0 THEN NULL ELSE ((ISNULL(Today,0)+ISNULL(NotToday,0)) / (ISNULL(Today,0)+ISNULL(Late,0))) * 100 END AS ProductivityPercentage '+
    '  ,DATENAME(WEEKDAY,CAST(Date AS DATETIME)) AS WeekDay '+
    'FROM @TABLE ORDER BY [Date], Department ';


  {$endregion 'SQL'}

implementation

uses uGasBinder, uGridOperations, udmMFGProductivityGraph, ufrmDateRange;

{$R *.dfm}

procedure TfrmMFGProductivityGraph.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange := TfrmDateRange.Create(self);
  try
    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
  finally
    frmDateRange.Release;
  end;
  GetData;
end;

procedure TfrmMFGProductivityGraph.cxRadioGroup1Click(Sender: TObject);
var
  ADataBinding: TdxChartXYSeriesDBDataBinding;
begin
  inherited;
  if cxRadioGroup1.ItemIndex = 3 then
  begin
    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries1.DataBinding);
    ADataBinding.ValueField.FieldName := 'ProductivityPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries2.DataBinding);
    ADataBinding.ValueField.FieldName := 'ProductivityPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries3.DataBinding);
    ADataBinding.ValueField.FieldName := 'ProductivityPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries4.DataBinding);
    ADataBinding.ValueField.FieldName := 'ProductivityPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries5.DataBinding);
    ADataBinding.ValueField.FieldName := 'ProductivityPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries6.DataBinding);
    ADataBinding.ValueField.FieldName := 'ProductivityPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries7.DataBinding);
    ADataBinding.ValueField.FieldName := 'ProductivityPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries8.DataBinding);
    ADataBinding.ValueField.FieldName := 'ProductivityPercentage';
  end
  else
  if cxRadioGroup1.ItemIndex = 2 then
  begin
    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries1.DataBinding);
    ADataBinding.ValueField.FieldName := 'TodayPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries2.DataBinding);
    ADataBinding.ValueField.FieldName := 'TodayPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries3.DataBinding);
    ADataBinding.ValueField.FieldName := 'TodayPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries4.DataBinding);
    ADataBinding.ValueField.FieldName := 'TodayPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries5.DataBinding);
    ADataBinding.ValueField.FieldName := 'TodayPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries6.DataBinding);
    ADataBinding.ValueField.FieldName := 'TodayPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries7.DataBinding);
    ADataBinding.ValueField.FieldName := 'TodayPercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries8.DataBinding);
    ADataBinding.ValueField.FieldName := 'TodayPercentage';
  end
  else
  if cxRadioGroup1.ItemIndex = 1 then
  begin
    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries1.DataBinding);
    ADataBinding.ValueField.FieldName := 'FuturePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries2.DataBinding);
    ADataBinding.ValueField.FieldName := 'FuturePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries3.DataBinding);
    ADataBinding.ValueField.FieldName := 'FuturePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries4.DataBinding);
    ADataBinding.ValueField.FieldName := 'FuturePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries5.DataBinding);
    ADataBinding.ValueField.FieldName := 'FuturePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries6.DataBinding);
    ADataBinding.ValueField.FieldName := 'FuturePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries7.DataBinding);
    ADataBinding.ValueField.FieldName := 'FuturePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries8.DataBinding);
    ADataBinding.ValueField.FieldName := 'FuturePercentage';
  end
  else
  if cxRadioGroup1.ItemIndex = 0 then
  begin
    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries1.DataBinding);
    ADataBinding.ValueField.FieldName := 'LatePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries2.DataBinding);
    ADataBinding.ValueField.FieldName := 'LatePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries3.DataBinding);
    ADataBinding.ValueField.FieldName := 'LatePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries4.DataBinding);
    ADataBinding.ValueField.FieldName := 'LatePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries5.DataBinding);
    ADataBinding.ValueField.FieldName := 'LatePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries6.DataBinding);
    ADataBinding.ValueField.FieldName := 'LatePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries7.DataBinding);
    ADataBinding.ValueField.FieldName := 'LatePercentage';

    ADataBinding := TdxChartXYSeriesDBDataBinding(dxChartXYSeries8.DataBinding);
    ADataBinding.ValueField.FieldName := 'LatePercentage';
  end;
end;

procedure TfrmMFGProductivityGraph.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;
end;

procedure TfrmMFGProductivityGraph.FormShow(Sender: TObject);
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  GetData;
end;

procedure TfrmMFGProductivityGraph.GetData;
begin
  qryEng.Close;
  qryEng.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryEng.ParamByName('EndDate').AsDateTime := YearEnding;
  qryEng.Open();

  qryMill.Close;
  qryMill.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryMill.ParamByName('EndDate').AsDateTime := YearEnding;
  qryMill.Open();

  qryFace.Close;
  qryFace.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryFace.ParamByName('EndDate').AsDateTime := YearEnding;
  qryFace.Open();

  qryNail.Close;
  qryNail.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryNail.ParamByName('EndDate').AsDateTime := YearEnding;
  qryNail.Open();

  qrySand.Close;
  qrySand.ParamByName('StartDate').AsDateTime := YearBeginning;
  qrySand.ParamByName('EndDate').AsDateTime := YearEnding;
  qrySand.Open();

  qryDoors.Close;
  qryDoors.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryDoors.ParamByName('EndDate').AsDateTime := YearEnding;
  qryDoors.Open();

  qryCustom.Close;
  qryCustom.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryCustom.ParamByName('EndDate').AsDateTime := YearEnding;
  qryCustom.Open();

  qryFinish.Close;
  qryFinish.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryFinish.ParamByName('EndDate').AsDateTime := YearEnding;
  qryFinish.Open();

  qryFinal.Close;
  qryFinal.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryFinal.ParamByName('EndDate').AsDateTime := YearEnding;
  qryFinal.Open();

  qryStor.Close;
  qryStor.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryStor.ParamByName('EndDate').AsDateTime := YearEnding;
  qryStor.Open();
end;

end.


