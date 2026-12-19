unit ufrmRawPermitsCSV;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTResetGrid, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, cxTextEdit, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Data.Win.ADODB, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, PCTPrint, PCTPrintPreview, System.DateUtils,
  Vcl.StdCtrls, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon;

type
  TfrmRawPermitsCSV = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    tlbrButtons: TToolBar;
    btnRefresh: TToolButton;
    PCTResetGrid1: TPCTResetGrid;
    Separator1: TToolButton;
    btnPageSetup: TPCTPageSetup;
    Separator2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    qryPermitsCSV: TADODataSet;
    dsPermitsCSV: TDataSource;
    tvCSV: TcxGridDBTableView;
    lvCSV: TcxGridLevel;
    grdCSV: TcxGrid;
    tvCSVOriginalFileName: TcxGridDBColumn;
    tvCSVReportDate: TcxGridDBColumn;
    tvCSVCounty: TcxGridDBColumn;
    tvCSVBuildingDept: TcxGridDBColumn;
    tvCSVProposedWork: TcxGridDBColumn;
    tvCSVWorkIncludes: TcxGridDBColumn;
    tvCSVWorkValuation: TcxGridDBColumn;
    tvCSVPermitStatus: TcxGridDBColumn;
    tvCSVDateApplied: TcxGridDBColumn;
    tvCSVDatePermitIssued: TcxGridDBColumn;
    tvCSVSiteStreetNumber: TcxGridDBColumn;
    tvCSVSiteStreetName: TcxGridDBColumn;
    tvCSVSiteCity: TcxGridDBColumn;
    tvCSVSiteState: TcxGridDBColumn;
    tvCSVSiteZip: TcxGridDBColumn;
    tvCSVOwnerFirstName: TcxGridDBColumn;
    tvCSVOwnerLastName: TcxGridDBColumn;
    tvCSVOwnerStreetNumber: TcxGridDBColumn;
    tvCSVOwnerStreetName: TcxGridDBColumn;
    tvCSVOwnerCity: TcxGridDBColumn;
    tvCSVOwnerState: TcxGridDBColumn;
    tvCSVOwnerZip: TcxGridDBColumn;
    tvCSVOwnerPhone: TcxGridDBColumn;
    tvCSVContractorPermitName: TcxGridDBColumn;
    tvCSVContractorStreetNumber: TcxGridDBColumn;
    tvCSVContractorStreetName: TcxGridDBColumn;
    tvCSVContractorCity: TcxGridDBColumn;
    tvCSVContractorState: TcxGridDBColumn;
    tvCSVContractorZip: TcxGridDBColumn;
    tvCSVContractorPhone: TcxGridDBColumn;
    tvCSVLicense: TcxGridDBColumn;
    tvCSVClass: TcxGridDBColumn;
    tvCSVRanking: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    btnPrint: TPCTPrint;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnPrintPreview: TPCTPrintPreview;
    rgReportDate: TRadioGroup;
    qryReportDates: TADODataSet;
    tvCSVNewRemodel: TcxGridDBColumn;
    procedure rgReportDateClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    dtReportDate: TDateTime;
    procedure GetPermitData();
  public
    { Public declarations }
  end;

var
  frmRawPermitsCSV: TfrmRawPermitsCSV;

implementation

{$R *.dfm}

uses udmJobLeads;

procedure TfrmRawPermitsCSV.FormShow(Sender: TObject);
begin
  dtReportDate := StartoftheMonth((Date - (365 * 0.5)));
  GetPermitData();
end;

procedure TfrmRawPermitsCSV.GetPermitData;
begin
  Screen.Cursor := crHourGlass;
  qryPermitsCSV.DisableControls;
  try
    rgReportDate.Caption := 'Report Start Date: '+DateToStr(dtReportDate);
    qryPermitsCSV.Close;
    qryPermitsCSV.Parameters.ParamByName('ReportDate').Value := dtReportDate;
    qryPermitsCSV.Open;
  finally
    qryPermitsCSV.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmRawPermitsCSV.rgReportDateClick(Sender: TObject);
begin
  case rgReportDate.ItemIndex of
  0:
    begin
      dtReportDate := StartoftheMonth((Date - (365 * 0.5)));
    end;
  1:
    begin
      qryReportDates.Close;
      qryReportDates.Open;
      if qryReportDates.RecordCount = 1 then
        dtReportDate := qryReportDates.FieldByName('StartReportDate').AsDateTime;
      qryReportDates.Close;
    end;
  end;
  GetPermitData();
end;

end.
