unit ufrmProductLineActivityReport;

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
  Data.Win.ADODB, cxTextEdit, cxCalendar, cxCurrencyEdit, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxGridExportLink, System.DateUtils, cxDBLookupComboBox, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxBarBuiltInMenu, Vcl.AppEvnts, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProductLineActivityReport = class(TPCTSecureForm)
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
    grdSalesActive: TcxGrid;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    dsActiveStage: TDataSource;
    lvActiveStage: TcxGridLevel;
    tvActiveStage: TcxGridDBTableView;
    tvActiveStageJobID: TcxGridDBColumn;
    tvActiveStageJobNum: TcxGridDBColumn;
    tvActiveStagePart: TcxGridDBColumn;
    tvActiveStageSalesClass: TcxGridDBColumn;
    tvActiveStageContractor: TcxGridDBColumn;
    tvActiveStageArchitect: TcxGridDBColumn;
    tvActiveStageDesigner: TcxGridDBColumn;
    tvActiveStageJob_Name: TcxGridDBColumn;
    tvActiveStageJob_Location: TcxGridDBColumn;
    tvActiveStageReportStage: TcxGridDBColumn;
    tvActiveStageStageDate: TcxGridDBColumn;
    tvActiveStageStageAmount: TcxGridDBColumn;
    tvActiveStageLead_Provider: TcxGridDBColumn;
    tvActiveStageLead_Type: TcxGridDBColumn;
    tvActiveStageLead_Category: TcxGridDBColumn;
    tvActiveStageLead_Source: TcxGridDBColumn;
    tvActiveStageBidSentDate: TcxGridDBColumn;
    tvActiveStageBidSentAmount: TcxGridDBColumn;
    tvActiveStageSoldDate: TcxGridDBColumn;
    tvActiveStageSoldAmount: TcxGridDBColumn;
    tvActiveStageFinalizedDate: TcxGridDBColumn;
    tvActiveStageFinalizeAmount: TcxGridDBColumn;
    tvActiveStageSalesRep: TcxGridDBColumn;
    qryActiveStage: TFDQuery;
    tvActiveStageProductLine: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure grdSalesActiveActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvActiveBidsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvActiveStageProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);

  private
    { Private declarations }
    procedure LoadActiveStage;
  public
    { Public declarations }
    iWeekNumber, iYear: Integer;
    dtDate : TDateTime;
  end;

var
  frmProductLineActivityReport: TfrmProductLineActivityReport;

implementation

uses uGasBinder, udmProductLineActivityReport, uGridOperations, ufrmDayPicker;

{$R *.dfm}

procedure TfrmProductLineActivityReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDayPicker = nil then
      Application.CreateForm(TfrmDayPicker, frmDayPicker);

    with frmDayPicker do
    begin
      frmDayPicker.StartDate := dtDate;
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;

    if frmDayPicker.ShowModal = mrOK then
    begin
      dtDate := frmDayPicker.StartDate;
      lblDateRange.Caption:= 'Date: ' + DateToStr(dtDate) ;
    end;
  finally
    FreeAndNil(frmDayPicker);

    lblDateRange.Caption:= 'Date Ending: ' + DateToStr(dtDate);
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Sales Active Report for Date: ' + DateToStr(dtDate);

    if grdSalesActive.ActiveLevel = lvActiveStage then LoadActiveStage;
  end;
end;

procedure TfrmProductLineActivityReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdSalesActive, False, True, True, 'xls');
  end;
end;

procedure TfrmProductLineActivityReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
  TdxVisualRefinements.Reset;
  dtDate := Today;
end;

procedure TfrmProductLineActivityReport.FormShow(Sender: TObject);
begin
  inherited;

  lblDateRange.Caption:= 'Date Ending: ' + DateToStr(dtDate);
  dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Sales Active Report for Date: ' + DateToStr(dtDate);

  grdSalesActiveActiveTabChanged(grdSalesActive,lvActiveStage);
end;

procedure TfrmProductLineActivityReport.grdSalesActiveActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
var
  dOneYear: TDateTime;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;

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

procedure TfrmProductLineActivityReport.LoadActiveStage;
var
  dOneYear: TDateTime;
begin
  Screen.Cursor := crSQLWait;
  dOneYear := dtDate - 365;
  qryActiveStage.Close;
  qryActiveStage.ParamByName('Date').Value := dtDate;
  qryActiveStage.Open;

  Screen.Cursor := crDefault;
end;

procedure TfrmProductLineActivityReport.tvActiveBidsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductLineActivityReport.tvActiveStageProductLineStylesGetContentStyle(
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
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

end.

