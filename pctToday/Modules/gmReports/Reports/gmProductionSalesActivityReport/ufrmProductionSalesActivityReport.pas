unit ufrmProductionSalesActivityReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxPC, cxLabel, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  cxTextEdit, cxCalendar, cxCurrencyEdit, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxGridExportLink, System.DateUtils, cxDBLookupComboBox, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxBarBuiltInMenu, Vcl.AppEvnts, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  udmProductionSalesActivityReport, Winapi.ShellAPI;

type
  TfrmProductionSalesActivityReport = class(TPCTSecureForm)
    dsActiveFinalized: TDataSource;
    pnlMain: TPanel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvActiveFinalized: TcxGridDBTableView;
    lvActiveFinalized: TcxGridLevel;
    grdSalesActive: TcxGrid;
    tvActiveFinalizedJobID: TcxGridDBColumn;
    tvActiveFinalizedJobNum: TcxGridDBColumn;
    tvActiveFinalizedPart: TcxGridDBColumn;
    tvActiveFinalizedTotalTimeOnJob: TcxGridDBColumn;
    tvActiveFinalizedTotalTimeOnJobEng: TcxGridDBColumn;
    tvActiveFinalizedSales_Class: TcxGridDBColumn;
    tvActiveFinalizedContractor: TcxGridDBColumn;
    tvActiveFinalizedArchitect: TcxGridDBColumn;
    tvActiveFinalizedDesigner: TcxGridDBColumn;
    tvActiveFinalizedBuyer: TcxGridDBColumn;
    tvActiveFinalizedOwner: TcxGridDBColumn;
    tvActiveFinalizedJob_Name: TcxGridDBColumn;
    tvActiveFinalizedJob_Location: TcxGridDBColumn;
    tvActiveFinalizedSales_Initial: TcxGridDBColumn;
    tvActiveFinalizedDepartment: TcxGridDBColumn;
    tvActiveFinalizedteam: TcxGridDBColumn;
    tvActiveFinalizedNumber_Of_Units: TcxGridDBColumn;
    tvActiveFinalizedJobStage: TcxGridDBColumn;
    tvActiveFinalizedBidDate: TcxGridDBColumn;
    tvActiveFinalizedBidAmount: TcxGridDBColumn;
    tvActiveFinalizedBidLF: TcxGridDBColumn;
    tvActiveFinalizedbidtype: TcxGridDBColumn;
    tvActiveFinalizedBidPerLF: TcxGridDBColumn;
    tvActiveFinalizedSaleDate: TcxGridDBColumn;
    tvActiveFinalizedSaleAmount: TcxGridDBColumn;
    tvActiveFinalizedSalesLF: TcxGridDBColumn;
    tvActiveFinalizedSalesPerLF: TcxGridDBColumn;
    tvActiveFinalizedFinalizedDate: TcxGridDBColumn;
    tvActiveFinalizedFinalizedAmount: TcxGridDBColumn;
    tvActiveFinalizedFinalLF: TcxGridDBColumn;
    tvActiveFinalizedFinalPerLF: TcxGridDBColumn;
    tvActiveFinalizedbidlogtype: TcxGridDBColumn;
    tvActiveFinalizedLostBidDate: TcxGridDBColumn;
    tvActiveFinalizedLostBidReason: TcxGridDBColumn;
    tvActiveFinalizedawardedto: TcxGridDBColumn;
    tvActiveFinalizedawardreason: TcxGridDBColumn;
    tvActiveFinalizedLostSaleDate: TcxGridDBColumn;
    tvActiveFinalizedFactor: TcxGridDBColumn;
    tvActiveBidsJobID: TcxGridDBColumn;
    tvActiveBidsJobNum: TcxGridDBColumn;
    tvActiveBidsPart: TcxGridDBColumn;
    tvActiveBidsTotalTimeOnJob: TcxGridDBColumn;
    tvActiveBidsTotalTimeOnJobEng: TcxGridDBColumn;
    tvActiveBidsSales_Class: TcxGridDBColumn;
    tvActiveBidsContractor: TcxGridDBColumn;
    tvActiveBidsArchitect: TcxGridDBColumn;
    tvActiveBidsDesigner: TcxGridDBColumn;
    tvActiveBidsBuyer: TcxGridDBColumn;
    tvActiveBidsOwner: TcxGridDBColumn;
    tvActiveBidsJob_Name: TcxGridDBColumn;
    tvActiveBidsJob_Location: TcxGridDBColumn;
    tvActiveBidsSales_Initial: TcxGridDBColumn;
    tvActiveBidsDepartment: TcxGridDBColumn;
    tvActiveBidsteam: TcxGridDBColumn;
    tvActiveBidsNumber_Of_Units: TcxGridDBColumn;
    tvActiveBidsJobStage: TcxGridDBColumn;
    tvActiveBidsBidDate: TcxGridDBColumn;
    tvActiveBidsBidAmount: TcxGridDBColumn;
    tvActiveBidsBidLF: TcxGridDBColumn;
    tvActiveBidsbidtype: TcxGridDBColumn;
    tvActiveBidsBidPerLF: TcxGridDBColumn;
    tvActiveBidsSaleDate: TcxGridDBColumn;
    tvActiveBidsSaleAmount: TcxGridDBColumn;
    tvActiveBidsSalesLF: TcxGridDBColumn;
    tvActiveBidsSalesPerLF: TcxGridDBColumn;
    tvActiveBidsFinalizedDate: TcxGridDBColumn;
    tvActiveBidsFinalizedAmount: TcxGridDBColumn;
    tvActiveBidsFinalLF: TcxGridDBColumn;
    tvActiveBidsFinalPerLF: TcxGridDBColumn;
    tvActiveBidsbidlogtype: TcxGridDBColumn;
    tvActiveBidsLostBidDate: TcxGridDBColumn;
    tvActiveBidsLostBidReason: TcxGridDBColumn;
    tvActiveBidsawardedto: TcxGridDBColumn;
    tvActiveBidsawardreason: TcxGridDBColumn;
    tvActiveBidsLostSaleDate: TcxGridDBColumn;
    tvActiveBidsFactor: TcxGridDBColumn;
    tvActiveSalesJobID: TcxGridDBColumn;
    tvActiveSalesJobNum: TcxGridDBColumn;
    tvActiveSalesPart: TcxGridDBColumn;
    tvActiveSalesTotalTimeOnJob: TcxGridDBColumn;
    tvActiveSalesTotalTimeOnJobEng: TcxGridDBColumn;
    tvActiveSalesSales_Class: TcxGridDBColumn;
    tvActiveSalesContractor: TcxGridDBColumn;
    tvActiveSalesArchitect: TcxGridDBColumn;
    tvActiveSalesDesigner: TcxGridDBColumn;
    tvActiveSalesBuyer: TcxGridDBColumn;
    tvActiveSalesOwner: TcxGridDBColumn;
    tvActiveSalesJob_Name: TcxGridDBColumn;
    tvActiveSalesJob_Location: TcxGridDBColumn;
    tvActiveSalesSales_Initial: TcxGridDBColumn;
    tvActiveSalesDepartment: TcxGridDBColumn;
    tvActiveSalesteam: TcxGridDBColumn;
    tvActiveSalesNumber_Of_Units: TcxGridDBColumn;
    tvActiveSalesJobStage: TcxGridDBColumn;
    tvActiveSalesBidDate: TcxGridDBColumn;
    tvActiveSalesBidAmount: TcxGridDBColumn;
    tvActiveSalesBidLF: TcxGridDBColumn;
    tvActiveSalesbidtype: TcxGridDBColumn;
    tvActiveSalesBidPerLF: TcxGridDBColumn;
    tvActiveSalesSaleDate: TcxGridDBColumn;
    tvActiveSalesSaleAmount: TcxGridDBColumn;
    tvActiveSalesSalesLF: TcxGridDBColumn;
    tvActiveSalesSalesPerLF: TcxGridDBColumn;
    tvActiveSalesFinalizedDate: TcxGridDBColumn;
    tvActiveSalesFinalizedAmount: TcxGridDBColumn;
    tvActiveSalesFinalLF: TcxGridDBColumn;
    tvActiveSalesFinalPerLF: TcxGridDBColumn;
    tvActiveSalesbidlogtype: TcxGridDBColumn;
    tvActiveSalesLostBidDate: TcxGridDBColumn;
    tvActiveSalesLostBidReason: TcxGridDBColumn;
    tvActiveSalesawardedto: TcxGridDBColumn;
    tvActiveSalesawardreason: TcxGridDBColumn;
    tvActiveSalesLostSaleDate: TcxGridDBColumn;
    tvActiveSalesFactor: TcxGridDBColumn;
    tvActiceGreenJobID: TcxGridDBColumn;
    tvActiceGreenJobNum: TcxGridDBColumn;
    tvActiceGreenPart: TcxGridDBColumn;
    tvActiceGreenTotalTimeOnJob: TcxGridDBColumn;
    tvActiceGreenTotalTimeOnJobEng: TcxGridDBColumn;
    tvActiceGreenSales_Class: TcxGridDBColumn;
    tvActiceGreenContractor: TcxGridDBColumn;
    tvActiceGreenArchitect: TcxGridDBColumn;
    tvActiceGreenDesigner: TcxGridDBColumn;
    tvActiceGreenBuyer: TcxGridDBColumn;
    tvActiceGreenOwner: TcxGridDBColumn;
    tvActiceGreenJob_Name: TcxGridDBColumn;
    tvActiceGreenJob_Location: TcxGridDBColumn;
    tvActiceGreenSales_Initial: TcxGridDBColumn;
    tvActiceGreenDepartment: TcxGridDBColumn;
    tvActiceGreenteam: TcxGridDBColumn;
    tvActiceGreenNumber_Of_Units: TcxGridDBColumn;
    tvActiceGreenJobStage: TcxGridDBColumn;
    tvActiceGreenBidDate: TcxGridDBColumn;
    tvActiceGreenBidAmount: TcxGridDBColumn;
    tvActiceGreenBidLF: TcxGridDBColumn;
    tvActiceGreenbidtype: TcxGridDBColumn;
    tvActiceGreenBidPerLF: TcxGridDBColumn;
    tvActiceGreenSaleDate: TcxGridDBColumn;
    tvActiceGreenSaleAmount: TcxGridDBColumn;
    tvActiceGreenSalesLF: TcxGridDBColumn;
    tvActiceGreenSalesPerLF: TcxGridDBColumn;
    tvActiceGreenFinalizedDate: TcxGridDBColumn;
    tvActiceGreenFinalizedAmount: TcxGridDBColumn;
    tvActiceGreenFinalLF: TcxGridDBColumn;
    tvActiceGreenFinalPerLF: TcxGridDBColumn;
    tvActiceGreenbidlogtype: TcxGridDBColumn;
    tvActiceGreenLostBidDate: TcxGridDBColumn;
    tvActiceGreenLostBidReason: TcxGridDBColumn;
    tvActiceGreenawardedto: TcxGridDBColumn;
    tvActiceGreenawardreason: TcxGridDBColumn;
    tvActiceGreenLostSaleDate: TcxGridDBColumn;
    tvActiceGreenFactor: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    dsBusiness: TDataSource;
    lvActiveBids: TcxGridLevel;
    lvActiveSales: TcxGridLevel;
    tvActiveBids: TcxGridDBTableView;
    tvActiveSales: TcxGridDBTableView;
    dsActiveSales: TDataSource;
    dsActiveBids: TDataSource;
    tvActiveFinalizedComputerCost: TcxGridDBColumn;
    tvActiveFinalizedCabinetCost: TcxGridDBColumn;
    tvActiveFinalizedShippedDate: TcxGridDBColumn;
    lvActiveGreen: TcxGridLevel;
    tvActiveGreen: TcxGridDBTableView;
    dsActiveGreen: TDataSource;
    tvActiveGreenGreen_Folder_Completed: TcxGridDBColumn;
    dsActiveStage: TDataSource;
    lvActiveStage: TcxGridLevel;
    tvActiveStage: TcxGridDBTableView;
    tvActiveStageJobID: TcxGridDBColumn;
    tvActiveStageJobNum: TcxGridDBColumn;
    tvActiveStagePart: TcxGridDBColumn;
    tvActiveStageTotalTimeOnJob: TcxGridDBColumn;
    tvActiveStageTotalTimeOnJobEng: TcxGridDBColumn;
    tvActiveStageSales_Class: TcxGridDBColumn;
    tvActiveStageContractor: TcxGridDBColumn;
    tvActiveStageArchitect: TcxGridDBColumn;
    tvActiveStageDesigner: TcxGridDBColumn;
    tvActiveStageBuyer: TcxGridDBColumn;
    tvActiveStageOwner: TcxGridDBColumn;
    tvActiveStageJob_Name: TcxGridDBColumn;
    tvActiveStageJob_Location: TcxGridDBColumn;
    tvActiveStageSales_Initial: TcxGridDBColumn;
    tvActiveStageteam: TcxGridDBColumn;
    tvActiveStageNumber_Of_Units: TcxGridDBColumn;
    tvActiveStageJobStage: TcxGridDBColumn;
    tvActiveStagebidtype: TcxGridDBColumn;
    tvActiveStagebidlogtype: TcxGridDBColumn;
    tvActiveStageLostBidDate: TcxGridDBColumn;
    tvActiveStageLostBidReason: TcxGridDBColumn;
    tvActiveStageawardedto: TcxGridDBColumn;
    tvActiveStageawardreason: TcxGridDBColumn;
    tvActiveStageLostSaleDate: TcxGridDBColumn;
    tvActiveStageFactor: TcxGridDBColumn;
    tvActiveStageReportStage: TcxGridDBColumn;
    tvActiveStageStageDate: TcxGridDBColumn;
    tvActiveStageStageAmount: TcxGridDBColumn;
    tvActiveStageStageLF: TcxGridDBColumn;
    tvActiveStageStagePerLF: TcxGridDBColumn;
    tvActiveStageLead_Provider: TcxGridDBColumn;
    tvActiveStageLead_Type: TcxGridDBColumn;
    tvActiveStageLead_Category: TcxGridDBColumn;
    tvActiveStageLead_Source: TcxGridDBColumn;
    tvActiveStageMfg_Start: TcxGridDBColumn;
    tvActiveStageShippedDate: TcxGridDBColumn;
    tvActiveStageInstallDate: TcxGridDBColumn;
    tvActiveStageBidDate: TcxGridDBColumn;
    tvActiveStageBidAmount: TcxGridDBColumn;
    tvActiveStageBidLF: TcxGridDBColumn;
    tvActiveStageSoldDate: TcxGridDBColumn;
    tvActiveStageSoldAmount: TcxGridDBColumn;
    tvActiveStageSoldLF: TcxGridDBColumn;
    tvActiveStageFinalizedDate: TcxGridDBColumn;
    tvActiveStageFinalizeAmount: TcxGridDBColumn;
    tvActiveStageFinalizedLF: TcxGridDBColumn;
    qryBusiness: TFDQuery;
    qryActiveBids: TFDQuery;
    qryActiveSales: TFDQuery;
    qryActiveGreen: TFDQuery;
    qryActiveFinalized: TFDQuery;
    qryActiveStage: TFDQuery;
    tvActiveStageProductionCustom: TcxGridDBColumn;
    tvActiveStageProjectName: TcxGridDBColumn;
    tvActiveStageJobType: TcxGridDBColumn;
    tvActiveStagePlan: TcxGridDBColumn;
    tvActiveStageLot_Num: TcxGridDBColumn;
    tvActiveStageBuildingNumber: TcxGridDBColumn;
    tvActiveStagepd_Release: TcxGridDBColumn;
    tvActiveStagepd_BuildSequence: TcxGridDBColumn;
    tvActiveGreenProjectName: TcxGridDBColumn;
    tvActiveGreenProductionCustom: TcxGridDBColumn;
    tvActiveStageDecisionBy: TcxGridDBColumn;
    tvActiveStageDecisionDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure grdSalesActiveActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvActiveBidsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvActiveFinalizedDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvActiveStageDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvActiveStageEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);

  private
    dmProductionSalesActivityReport: TdmProductionSalesActivityReport;
    procedure LoadActiveBids;
    procedure LoadActiveSales;
    procedure LoadActiveGreen;
    procedure LoadActiveFinalized;
    procedure LoadActiveStage;
    { Private declarations }
  public
    { Public declarations }
    iWeekNumber, iYear: Integer;
    dtDate : TDateTime;
    constructor Create(aOwner: TComponent); override;
  end;

var
  frmProductionSalesActivityReport: TfrmProductionSalesActivityReport;

implementation

uses uGasBinder, uGridOperations, ufrmDayPicker;

{$R *.dfm}

procedure TfrmProductionSalesActivityReport.btnDateRangeClick(Sender: TObject);
var
  frmDayPicker: TfrmDayPicker;
begin
  inherited;
  frmDayPicker := TfrmDayPicker.Create(Self);
  try
      frmDayPicker.StartDate := dtDate;
      frmDayPicker.Top:= btnDateRange.Top + 20;
      frmDayPicker.Left:= btnDateRange.Left + btnDateRange.Width;
      if frmDayPicker.ShowModal = mrOK then
      begin
        dtDate := frmDayPicker.StartDate;
        lblDateRange.Caption:= 'Date: ' + DateToStr(dtDate) ;
      end;
  finally
    frmDayPicker.Release;

    lblDateRange.Caption:= 'Date Ending: ' + DateToStr(dtDate);
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Sales Active Report for Date: ' + DateToStr(dtDate);

    if grdSalesActive.ActiveLevel = lvActiveBids then LoadActiveBids;
    if grdSalesActive.ActiveLevel = lvActiveSales then LoadActiveSales;
    if grdSalesActive.ActiveLevel = lvActiveGreen then LoadActiveGreen;
    if grdSalesActive.ActiveLevel = lvActiveFinalized then LoadActiveFinalized;
    if grdSalesActive.ActiveLevel = lvActiveStage then LoadActiveStage;
  end;
end;

procedure TfrmProductionSalesActivityReport.btnExportClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xlsx)|*.XLSX';
  if SaveDialog1.Execute then
  begin
    var FileName := SaveDialog1.FileName;

    if ExtractFileExt(FileName) = '' then
      FileName := FileName + '.xlsx';

    ExportGridToXLSX(FileName, grdSalesActive, False, True, True, 'xlsx');

    ShellExecute(0,'open',PChar(FileName),nil,nil,SW_SHOWNORMAL);
  end;
end;

constructor TfrmProductionSalesActivityReport.Create(aOwner: TComponent);
begin
  inherited;
  dmProductionSalesActivityReport := TdmProductionSalesActivityReport.Create(Self);
end;

procedure TfrmProductionSalesActivityReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0z';
  inherited;
  TdxVisualRefinements.Reset;
  dtDate := Today;
end;

procedure TfrmProductionSalesActivityReport.FormShow(Sender: TObject);
begin
  inherited;
  qryBusiness.Close;
  qryBusiness.Open;

  lblDateRange.Caption:= 'Date Ending: ' + DateToStr(dtDate);
  dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Sales Active Report for Date: ' + DateToStr(dtDate);

  grdSalesActiveActiveTabChanged(grdSalesActive,lvActiveStage);

  tvActiveStage.DataController.Filter.BeginUpdate;
  try
    tvActiveStage.DataController.Filter.Root.Clear;
    tvActiveStage.DataController.Filter.Root.AddItem
          (tvActiveStageProductionCustom, foEqual, 'Production','Production');
  finally
    tvActiveStage.DataController.Filter.Active := True;
    tvActiveStage.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmProductionSalesActivityReport.grdSalesActiveActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
var
  dOneYear: TDateTime;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;

  if ALevel = lvActiveBids then
  begin
    if not(qryActiveBids.Active) then
    begin
      LoadActiveBids;
      tvActiveBids.DataController.Filter.BeginUpdate;
      try
        tvActiveBids.DataController.Filter.Root.Clear;
        tvActiveBids.DataController.Filter.Root.AddItem
              (tvActiveBidsBidDate, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
      finally
        tvActiveBids.DataController.Filter.Active := True;
        tvActiveBids.DataController.Filter.EndUpdate;
        SaveGridToRegistry(tvActiveBids);
      end;
    end
    else
      LoadActiveBids;
  end
  else

  if ALevel = lvActiveSales then
  begin
    if not(qryActiveSales.Active) then
    begin
      LoadActiveSales;
      tvActiveSales.DataController.Filter.BeginUpdate;
      try
        tvActiveSales.DataController.Filter.Root.Clear;
        tvActiveSales.DataController.Filter.Root.AddItem
              (tvActiveSalesSaleDate, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
      finally
        tvActiveSales.DataController.Filter.Active := True;
        tvActiveSales.DataController.Filter.EndUpdate;
        SaveGridToRegistry(tvActiveSales);
      end;
    end
    else
      LoadActiveSales;
  end
  else

  if ALevel = lvActiveGreen then
  begin
    if not(qryActiveGreen.Active) then
    begin
      LoadActiveGreen;
      tvActiveGreen.DataController.Filter.BeginUpdate;
      try
        tvActiveGreen.DataController.Filter.Root.Clear;
        tvActiveGreen.DataController.Filter.Root.AddItem
              (tvActiveGreenGreen_Folder_Completed, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
        tvActiveGreen.DataController.Filter.Root.AddItem
              (tvActiveGreenProductionCustom, foEqual, 'Production','Production');
      finally
        tvActiveGreen.DataController.Filter.Active := True;
        tvActiveGreen.DataController.Filter.EndUpdate;
        SaveGridToRegistry(tvActiveGreen);
      end;
    end
    else
      LoadActiveGreen;
  end
  else

  if ALevel = lvActiveFinalized then
  begin
    if not(qryActiveFinalized.Active) then
    begin
      LoadActiveFinalized;
      SaveGridToRegistry(tvActiveFinalized);
    end
    else
      LoadActiveFinalized;
  end
  else

  if ALevel = lvActiveStage then
  begin
    if not(qryActiveStage.Active) then
    begin
      LoadActiveStage;
      SaveGridToRegistry(tvActiveStage);
    end;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmProductionSalesActivityReport.LoadActiveBids;
var
  dOneYear: TDateTime;
begin
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;
  qryActiveBids.Close;
  qryActiveBids.ParamByName('Date').AsDateTime := dtDate;
  qryActiveBids.Open;
  tvActiveBids.DataController.Filter.BeginUpdate;
  try
    tvActiveBids.DataController.Filter.Root.Clear;
    tvActiveBids.DataController.Filter.Root.AddItem
          (tvActiveBidsBidDate, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
  finally
    tvActiveBids.DataController.Filter.Active := True;
    tvActiveBids.DataController.Filter.EndUpdate;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductionSalesActivityReport.LoadActiveFinalized;
begin
  qryActiveFinalized.Close;
  qryActiveFinalized.ParamByName('Date').AsDateTime := dtDate;
  qryActiveFinalized.Open;
end;

procedure TfrmProductionSalesActivityReport.LoadActiveGreen;
var
  dOneYear: TDateTime;
begin
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;
  qryActiveGreen.Close;
  qryActiveGreen.ParamByName('Date').AsDateTime := dtDate;
  qryActiveGreen.Open;
  tvActiveGreen.DataController.Filter.BeginUpdate;
  try
    tvActiveGreen.DataController.Filter.Root.Clear;
    tvActiveGreen.DataController.Filter.Root.AddItem
          (tvActiveGreenGreen_Folder_Completed, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
  finally
    tvActiveGreen.DataController.Filter.Active := True;
    tvActiveGreen.DataController.Filter.EndUpdate;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductionSalesActivityReport.LoadActiveSales;
var
  dOneYear: TDateTime;
begin
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;
  qryActiveSales.Close;
  qryActiveSales.ParamByName('Date').AsDateTime := dtDate;
  qryActiveSales.Open;
  tvActiveSales.DataController.Filter.BeginUpdate;
  try
    tvActiveSales.DataController.Filter.Root.Clear;
    tvActiveSales.DataController.Filter.Root.AddItem
          (tvActiveSalesSaleDate, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
  finally
    tvActiveSales.DataController.Filter.Active := True;
    tvActiveSales.DataController.Filter.EndUpdate;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductionSalesActivityReport.LoadActiveStage;
var
  dOneYear: TDateTime;
begin
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;
  qryActiveStage.Close;
  qryActiveStage.ParamByName('Date').AsDateTime := dtDate;
  qryActiveStage.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductionSalesActivityReport.tvActiveBidsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductionSalesActivityReport.tvActiveFinalizedDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    if lvActiveFinalized.GridView = tvActiveFinalized then
    begin
      ColCabCost  := tvActiveFinalizedCabinetCost;
      ColCompCost := tvActiveFinalizedComputerCost;
      ColFactor   := tvActiveFinalizedFactor;
    end;

    ASummary := lvActiveFinalized.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];

    //Cabinet Markup
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvActiveFinalized.GridView = tvActiveFinalized then Result := tvActiveFinalized.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    begin
      // year to date view
      if lvActiveFinalized.GridView = tvActiveFinalized then
      begin
        ColCabCost  := tvActiveFinalizedCabinetCost;
        ColCompCost := tvActiveFinalizedComputerCost;
        ColFactor   := tvActiveFinalizedFactor;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmProductionSalesActivityReport.tvActiveStageDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var
    V1, V2, BResult: Variant;
    colStageAmount, colStageLF, colStageAmountLF: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvActiveStage.GridView = tvActiveStage then
    begin
      colStageAmount := tvActiveStageStageAmount;
      colStageLF := tvActiveStageStageLF;
      colStageAmountLF := tvActiveStageStagePerLF;
    end;

    ASummary := lvActiveStage.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(tvActiveStageStageAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colStageLF)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colStageAmountLF)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colStageAmountLF)] := strToFloat('0.00');
  end;

  procedure CalcGroupSummaries;

    function Groups: TcxDataControllerGroups;
    begin
      if lvActiveStage.GridView = tvActiveStage then Result := tvActiveStage.DataController.Groups
    end;

    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colStageAmount, colStageLF, colStageAmountLF: TcxGridColumn;
    begin
      if lvActiveStage.GridView = tvActiveStage then
      begin
        colStageAmount := tvActiveStageStageAmount;
        colStageLF := tvActiveStageStageLF;
        colStageAmountLF := tvActiveStageStagePerLF;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(tvActiveStageStageAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colStageLF)];

      BResult := 0;

      if (V2 > 0) then BResult := (V1 / V2);

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colStageAmountLF)] := BResult;
    end;

    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then exit;

      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
begin
  CalcFooterSummary;
  CalcGroupSummaries;
end;

procedure TfrmProductionSalesActivityReport.tvActiveStageEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

