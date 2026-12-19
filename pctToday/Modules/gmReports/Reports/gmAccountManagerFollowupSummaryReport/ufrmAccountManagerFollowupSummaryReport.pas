unit ufrmAccountManagerFollowupSummaryReport;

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
  System.Types, dxUIAClasses, cxMemo, cxPC, cxContainer, cxLabel,
  System.UiTypes;

type
  TfrmAccountManagerFollowupSummaryReport = class(TPCTSecureForm)
    tvReport: TcxGridDBTableView;
    lvReport: TcxGridLevel;
    grdReport: TcxGrid;
    dsReport: TDataSource;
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
    qryReport: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    lblDateRange: TcxLabel;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    tvReportAccountManager: TcxGridDBColumn;
    tvReportNoOfFollowUpsMade: TcxGridDBColumn;
    tvReportNoOfFollowUpsScheduled: TcxGridDBColumn;
    tvReportReportDate: TcxGridDBColumn;
    tvReportDiff: TcxGridDBColumn;
    tvReportAnotherYear: TcxGridDBColumn;
    tvReportAnotherMonth: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
  private
    YearBeginning,
    YearEnding: TDateTime;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAccountManagerFollowupSummaryReport: TfrmAccountManagerFollowupSummaryReport;

implementation

uses uGasBinder, uGridOperations, udmAccountManagerFollowupSummaryReport, ufrmDateRange;

{$R *.dfm}

procedure TfrmAccountManagerFollowupSummaryReport.btnDateRangeClick(Sender: TObject);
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

      if YearEnding > Date then YearEnding := Date;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
  finally
    frmDateRange.Release;
    qryReport.Close;
    qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
    qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
    qryReport.Open();
  end;
end;

procedure TfrmAccountManagerFollowupSummaryReport.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmAccountManagerFollowupSummaryReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmAccountManagerFollowupSummaryReport.FormShow(Sender: TObject);
begin
  inherited;
  tvReport.DataController.Groups.FullExpand;
  tvReport.Controller.FocusedRowIndex := 0;

  YearBeginning := StartOfTheYear(now - 365);
  YearEnding    := Now;

  lblDateRange.Caption :=
    'Start Date: ' + FormatDateTime('mm/dd/yyyy',YearBeginning) + #10#13 + 'End Date:  ' + FormatDateTime('mm/dd/yyyy',YearEnding);

  qryReport.Close;
  qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
  qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
  qryReport.Open();
end;

procedure TfrmAccountManagerFollowupSummaryReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAccountManagerFollowupSummaryReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

