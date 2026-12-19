unit ufrmPrintingSchedules;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Data.Win.ADODB, Vcl.StdCtrls, frxClass, frCoreClasses, frxDBSet, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit, cxCalendar,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxClasses, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxGridCustomView, cxGrid, System.DateUtils, Vcl.ExtCtrls,
  Vcl.ComCtrls, System.StrUtils, dxCore, dxPScxDBEditorLnks, dxPSTextLnk,
  dxUIAClasses;

type
  TfrmPrintingSchedules = class(TForm)
    qryBuilderProjects: TADODataSet;
    dsBuilderProjects: TDataSource;
    qrySchedules: TADODataSet;
    dsSchedules: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    dxComponentPrinter1: TdxComponentPrinter;
    Panel1: TPanel;
    grdReport: TcxGrid;
    tvReport: TcxGridDBTableView;
    tvReportBuilderID: TcxGridDBColumn;
    tvReportBuilder: TcxGridDBColumn;
    tvReportProjectName: TcxGridDBColumn;
    tvReportJobNum: TcxGridDBColumn;
    tvReportProjectID: TcxGridDBColumn;
    tvReportID: TcxGridDBColumn;
    tvReportPart: TcxGridDBColumn;
    tvReportRole_JobSuper: TcxGridDBColumn;
    tvReportJobSuper: TcxGridDBColumn;
    tvReportLot_Num: TcxGridDBColumn;
    tvReportScheduled_For_Measure: TcxGridDBColumn;
    tvReportFinal_Field_Measure: TcxGridDBColumn;
    tvReportCalcSelectionStatus: TcxGridDBColumn;
    tvReportCabinetSiteReady: TcxGridDBColumn;
    tvReportRevisedCabinetSiteReady: TcxGridDBColumn;
    tvReportDeliveryDate: TcxGridDBColumn;
    tvReportFieldComments: TcxGridDBColumn;
    tvReportDeliveryStage: TcxGridDBColumn;
    lvReport: TcxGridLevel;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvReportRelease: TcxGridDBColumn;
    tvReportBuildSequence: TcxGridDBColumn;
    tvReportBuildingNumber: TcxGridDBColumn;
    tvReportSelectionsComplete: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvReportCalcSelectionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvReportDeliveryDateGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
  private
    FPDFPath: String;
    procedure PrintPDFs;
    { Private declarations }
  public
    { Public declarations }
    property PDFPath: String read FPDFPath write FPDFPath;
  end;

var
  frmPrintingSchedules: TfrmPrintingSchedules;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmPrintingSchedules.FormShow(Sender: TObject);
begin
  qryBuilderProjects.Close;
  qryBuilderProjects.Open;
  PrintPDFs;
  qryBuilderProjects.Close;
end;

procedure TfrmPrintingSchedules.PrintPDFs;
begin
  qryBuilderProjects.First;
  while not qryBuilderProjects.eof do
  begin
    dxComponentPrinter1Link1.ReportTitle.Text :=
      'Delivery Schedule for: ' + qryBuilderProjects.FieldByName('Builder').AsString +
       ';    Project: '+ qryBuilderProjects.FieldByName('ProjectName').AsString;

    qrySchedules.Close;
    qrySchedules.Parameters.ParamByName('ProjectID').Value := qryBuilderProjects.FieldByName('ProjectID').AsInteger;
    qrySchedules.Open;
    tvReport.DataController.Groups.FullExpand;

//    dxComponentPrinter1.Preview(True, nil);
    dxComponentPrinter1.ExportToPDF
      (FPDFPath+FormatDateTime('mm-dd-yy',Now)+
        ' - '+qryBuilderProjects.FieldByName('Builder').AsString+
         ' - '+ qryBuilderProjects.FieldByName('ProjectName').AsString +
          ' - Delivery Schedule - Week '+IntToStr(WeekOftheYear(Now)) +'.pdf',False);
    qryBuilderProjects.Next;
  end;
  qrySchedules.Close;
end;

procedure TfrmPrintingSchedules.tvReportCalcSelectionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Hold: String;
begin
  inherited;
  Hold := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(Hold, 'Hold')) then aStyle := dmProdSchedule.styRed;
  if (ContainsText(Hold, 'Complete')) then aStyle := dmProdSchedule.styGreen;
  if (ContainsText(Hold, 'Ignore')) then aStyle := dmProdSchedule.cxYellow;
end;

procedure TfrmPrintingSchedules.tvReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
const
  SortValueA: array [Boolean] of Integer = (-1, 1);
begin
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := SortValueA[ADataController.GetItemSortOrder(AItemIndex) = soAscending];
  end
  else
    if VarType(V2) = varNull then
      Compare := SortValueA[ADataController.GetItemSortOrder(AItemIndex) = soDescending]
    else
      Compare := ADataController.DefaultCompare(ARecordIndex1, ARecordIndex2, AItemIndex);

end;

procedure TfrmPrintingSchedules.tvReportDeliveryDateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  dtTemp: TDateTime;
begin
  if ARecord.IsData then
  begin
    if Length(AText) = 0 then exit;

    dtTemp := StrToDate(AText);
    if DayOfTheWeek(dtTemp) = 7 then AText := 'Sunday';
  end;
end;

end.
