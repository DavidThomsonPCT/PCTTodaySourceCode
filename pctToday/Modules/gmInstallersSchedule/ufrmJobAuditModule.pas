unit ufrmJobAuditModule;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxCurrencyEdit, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxLabel, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, System.DateUtils;

type
  TfrmJobAuditModule = class(TForm)
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton3: TToolButton;
    btnDateRange: TToolButton;
    ToolButton5: TToolButton;
    lblDateRange: TcxLabel;
    tvAudit: TcxGridDBTableView;
    lvAudit: TcxGridLevel;
    grdAudit: TcxGrid;
    qryAudit: TFDQuery;
    dsAudit: TDataSource;
    tvAuditJobID: TcxGridDBColumn;
    tvAuditJobNum: TcxGridDBColumn;
    tvAuditPart: TcxGridDBColumn;
    tvAuditContractor: TcxGridDBColumn;
    tvAuditJob_Name: TcxGridDBColumn;
    tvAuditSales_Initial: TcxGridDBColumn;
    tvAuditJob_Location: TcxGridDBColumn;
    tvAuditPlanned_Install_Date: TcxGridDBColumn;
    tvAuditEstimateCompleteDate: TcxGridDBColumn;
    tvAuditTotalEstTime: TcxGridDBColumn;
    tvAuditInstallCrew: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure tvAuditCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvAuditEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    DateBeginning, DateEnding: TDateTime;
    procedure GetAuditData;
  public
    { Public declarations }
  end;

var
  frmJobAuditModule: TfrmJobAuditModule;

implementation

{$R *.dfm}

uses udmInstallersSchedule, ufrmDateRange, uGridOperations;

procedure TfrmJobAuditModule.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  frmDateRange := TfrmDateRange.Create(Self);
  try
    frmDateRange.Top:= btnDateRange.Top + 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      DateBeginning := frmDateRange.dtStartDate;
      DateEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    end;
  finally
    frmDateRange.Release;
  end;
  GetAuditData;
end;

procedure TfrmJobAuditModule.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmJobAuditModule.FormShow(Sender: TObject);
begin
  DateBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  DateEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  SaveGridToRegistry(tvAudit);

  GetAuditData;
end;

procedure TfrmJobAuditModule.GetAuditData;
begin
  qryAudit.Close;
  qryAudit.ParamByName('StartDate').AsDateTime := DateBeginning;
  qryAudit.ParamByName('EndDate').AsDateTime := DateEnding;
  qryAudit.Open();
end;

procedure TfrmJobAuditModule.tvAuditCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmJobAuditModule.tvAuditEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
