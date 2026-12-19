unit ufrmJobTimeline;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ToolWin, ComCtrls, ExtCtrls,
  Menus, JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient,
  cxTextEdit, cxCurrencyEdit, cxCalendar, cxGridBandedTableView,
  cxGridDBBandedTableView, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, PCTPrintPreview, PCTPrint, cxGridExportLink,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmJobTimeline = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    cxGrid1: TcxGrid;
    gvJobTimeline: TcxGridDBBandedTableView;
    cxGrid1Level1: TcxGridLevel;
    gvJobTimelinectJobID: TcxGridDBBandedColumn;
    gvJobTimelineJobNum: TcxGridDBBandedColumn;
    gvJobTimelinePart: TcxGridDBBandedColumn;
    gvJobTimelineContractor: TcxGridDBBandedColumn;
    gvJobTimelineOwner: TcxGridDBBandedColumn;
    gvJobTimelineSales_Initial: TcxGridDBBandedColumn;
    gvJobTimelineBid_Amount: TcxGridDBBandedColumn;
    gvJobTimelineDesEng_SalesPerHour: TcxGridDBBandedColumn;
    gvJobTimelineloggedin: TcxGridDBBandedColumn;
    gvJobTimelineCustomer_Expected_Delivery: TcxGridDBBandedColumn;
    gvJobTimelineBid_LF: TcxGridDBBandedColumn;
    gvJobTimelineBid_Drawn: TcxGridDBBandedColumn;
    gvJobTimelineApproved_Sales: TcxGridDBBandedColumn;
    gvJobTimelineDeposit_Received: TcxGridDBBandedColumn;
    gvJobTimelineSales_Field_Measure: TcxGridDBBandedColumn;
    gvJobTimelineSold_Appliance: TcxGridDBBandedColumn;
    gvJobTimelineSold_RevDrawings: TcxGridDBBandedColumn;
    gvJobTimelineSold_RevContract: TcxGridDBBandedColumn;
    gvJobTimelineGreen_Folder_Completed: TcxGridDBBandedColumn;
    gvJobTimelineFinalized_Sales: TcxGridDBBandedColumn;
    gvJobTimelineTotalTimeOnJob: TcxGridDBBandedColumn;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvJobTimelineDesignAgreementDate: TcxGridDBBandedColumn;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    ToolButton3: TToolButton;
    qryJobTimeline: TFDQuery;
    dsJobTimeline: TDataSource;
    qryJobTimelinebySalesRep: TFDQuery;
    cxStyleRepository1: TcxStyleRepository;
    styComplete: TcxStyle;
    styOdd: TcxStyle;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvJobTimelineBid_LFStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvJobTimelinebidsubmittedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvJobTimelineBid_DrawnStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvJobTimelineApproved_SalesStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvJobTimelineDeposit_ReceivedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvJobTimelineSales_Field_MeasureStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvJobTimelineSold_ApplianceStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvJobTimelineSold_RevDrawingsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvJobTimelineSold_RevContractStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvJobTimelineGreen_Folder_CompletedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvJobTimelineFinalized_SalesStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnExportClick(Sender: TObject);
  private
    FSalesRep: String;
    { Private declarations }
  public
    { Public declarations }
    property SalesRep: String read FSalesRep write FSalesRep;
  end;

var
  frmJobTimeline: TfrmJobTimeline;

implementation

uses udmSalesDashBoard;

{$R *.dfm}

procedure TfrmJobTimeline.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmJobTimeline.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;
end;

procedure TfrmJobTimeline.FormShow(Sender: TObject);
begin
  inherited;
  gvJobTimeline.DataController.DataSource := dsJobTimeline;
  if FSalesRep = '' then
  begin
    dsJobTimeline.DataSet := qryJobTimeline;
    qryJobTimeline.Close;
    qryJobTimeline.Open();
    Caption := 'Job Timeline for Sales Department';
    dxComponentPrinter1Link1.ReportTitle.Text :=  'Job Timeline for Sales Department';
  end
  else
  begin
    qryJobTimelineBySalesRep.Close;
    qryJobTimelineBySalesRep.ParamByName('SalesRep').AsString := FSalesRep;
    qryJobTimelineBySalesRep.Open();
    Caption := 'Job Timeline for '''+FSalesRep+''' ';
    dxComponentPrinter1Link1.ReportTitle.Text :=  'Job Timeline for '''+FSalesRep+''' ';
  end;
end;

procedure TfrmJobTimeline.gvJobTimelineApproved_SalesStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineApproved_Sales.Index]) <> NULL) then AStyle := styComplete;
end;

procedure TfrmJobTimeline.gvJobTimelinebidsubmittedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineDesignAgreementDate.Index]) <> NULL) then AStyle := styComplete;
end;

procedure TfrmJobTimeline.gvJobTimelineBid_DrawnStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineBid_Drawn.Index]) <> NULL) then AStyle := styComplete;
end;

procedure TfrmJobTimeline.gvJobTimelineBid_LFStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineBid_LF.Index]) <> NULL) then AStyle := styComplete;
end;

procedure TfrmJobTimeline.gvJobTimelineDeposit_ReceivedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineDeposit_Received.Index]) <> NULL) then AStyle := styComplete;
end;

procedure TfrmJobTimeline.gvJobTimelineFinalized_SalesStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineFinalized_Sales.Index]) <> NULL) then AStyle := styComplete;
end;

procedure TfrmJobTimeline.gvJobTimelineGreen_Folder_CompletedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineGreen_Folder_Completed.Index]) <> NULL) then AStyle := styComplete;
end;

procedure TfrmJobTimeline.gvJobTimelineSales_Field_MeasureStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineSales_Field_Measure.Index]) <> NULL) then AStyle := styComplete;
end;

procedure TfrmJobTimeline.gvJobTimelineSold_ApplianceStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineSold_Appliance.Index]) <> NULL) then AStyle := styComplete;
end;

procedure TfrmJobTimeline.gvJobTimelineSold_RevContractStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineSold_RevContract.Index]) <> NULL) then AStyle := styComplete;
end;

procedure TfrmJobTimeline.gvJobTimelineSold_RevDrawingsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[gvJobTimelineSold_RevDrawings.Index]) <> NULL) then AStyle := styComplete;
end;

end.
