unit ufrmMTODetails;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, ADODB, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, ComCtrls, JvExControls, JvGradient,
  cxCurrencyEdit, cxGridExportLink, PCTExpandAll, PCTCollapseAll, PCTResetGrid,
  ToolWin, StdCtrls, cxDBEdit, cxContainer, cxLabel, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPScxCommon, dxPSCore,
  dxPSContainerLnk, PCTPrintPreview, cxLookAndFeels, cxLookAndFeelPainters,
  PCTPrint, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, cxCheckBox,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxCalendar, dxPScxDBEditorLnks,
  dxPSTextLnk, dxUIAClasses;

type
  TfrmMTODetailForm = class(TForm)
    tvMTO: TcxGridDBTableView;
    lvMTO: TcxGridLevel;
    grdMTO: TcxGrid;
    qryMTODetails: TADODataSet;
    dsMTODetails: TDataSource;
    tvMTOManuf: TcxGridDBColumn;
    tvMTODist: TcxGridDBColumn;
    tvMTOMaterial: TcxGridDBColumn;
    tvMTOPartNum: TcxGridDBColumn;
    tvMTOPartDescription: TcxGridDBColumn;
    tvMTOUOM: TcxGridDBColumn;
    tvMTOQty: TcxGridDBColumn;
    tvMTOOrder_Date: TcxGridDBColumn;
    tvMTOOrder_By: TcxGridDBColumn;
    tvMTOExpected_Date: TcxGridDBColumn;
    tvMTOReceived_Date: TcxGridDBColumn;
    tvMTOReceived_By: TcxGridDBColumn;
    tvMTOJobID: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExportToExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    pnlJobInfo: TPanel;
    lblJobnum: TcxLabel;
    edJobNum: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    Label1: TLabel;
    edMfgStartDate: TcxDBTextEdit;
    qryJobData: TADODataSet;
    dsJobData: TDataSource;
    edPart: TcxDBTextEdit;
    prtMtoDetails: TdxComponentPrinter;
    prtpMTODetails: TPCTPrintPreview;
    ToolButton3: TToolButton;
    prtMtoDetailsLink1: TdxGridReportLink;
    tvMTOPONum: TcxGridDBColumn;
    tvMTOItemSourceID: TcxGridDBColumn;
    PCTPrint1: TPCTPrint;
    tvMTOWONum: TcxGridDBColumn;
    tvMTORoom_Cabinets: TcxGridDBColumn;
    tvMTOBarcode: TcxGridDBColumn;
    tvMTOJobNum: TcxGridDBColumn;
    tvMTOPart: TcxGridDBColumn;
    tvMTOJobNumPart: TcxGridDBColumn;
    datMTO: TADODataSet;
    cxDBCheckBox1: TcxDBCheckBox;
    dsMTO: TDataSource;
    tvMTOPONotes: TcxGridDBColumn;
    tvMTOLocationCode: TcxGridDBColumn;
    Button1: TButton;
    tvMTOAcctNotes: TcxGridDBColumn;
    tvMTOReceivedDateTime: TcxGridDBColumn;
    tvMTOReceivedQty: TcxGridDBColumn;
    tvMTOGetDateTime: TcxGridDBColumn;
    tvMTOGetQty: TcxGridDBColumn;
    tvMTOReceivedLocationCode: TcxGridDBColumn;
    tvMTOGetLocationCode: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvMTOStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button1Click(Sender: TObject);
    procedure tvMTOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMTOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FJobID: Integer;
    procedure SetJobID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
  end;

var
  frmMTODetailForm: TfrmMTODetailForm;

implementation

uses udmMfgQuantities, ufrmMTOGetItemsV2;

{$R *.dfm}

{ TPCTSecureForm1 }

procedure TfrmMTODetailForm.btnExportToExcelClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdMTO, False, True, True, 'xls');
  end;
end;

procedure TfrmMTODetailForm.Button1Click(Sender: TObject);
var
  frmMTOGetItemsV2: TfrmMTOGetItemsV2;
begin
  inherited;
  frmMTOGetItemsV2 := TfrmMTOGetItemsV2.Create(Self);
  try
    frmMTOGetItemsV2.JobID := FJobID;
    frmMTOGetItemsV2.ShowModal;
  finally
    frmMTOGetItemsV2.Release;
  end;
end;

procedure TfrmMTODetailForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datMTO.State in [dsEdit] then datMTO.Post;
end;

procedure TfrmMTODetailForm.FormShow(Sender: TObject);
begin
  qryMTODetails.Close;
  qryMTODetails.Parameters.ParamByName('JobID').Value := FJobID;
  qryMTODetails.Open;

  qryJobData.Close;
  qryJobData.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobData.Open;

  prtMtoDetailsLink1.PrinterPage.PageHeader.LeftTitle.Text :=
    '  Job#: '+qryJobData.FieldByName('JobNum').AsString+'   Part: '+qryJobData.FieldByName('Part').AsString;

  datMTO.Close;
  datMTO.Parameters.ParamByName('ID').Value := qryMTODetails.FieldByName('ID').AsInteger;
  datMTO.Open;
end;

procedure TfrmMTODetailForm.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmMTODetailForm.tvMTOCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmMTODetailForm.tvMTOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
//  AAllow := False;
end;

procedure TfrmMTODetailForm.tvMTOStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  PreOrderItem: TcxCustomGridTableItem;
begin
  PreOrderItem := (Sender as TcxGridDBTableView).GetColumnByFieldName('ItemSourceID');

  if (PreOrderItem <> nil) and
     (UpperCase(VarToStr(ARecord.Values[PreOrderItem.Index])) = 'Y') then
    aStyle := dmMfgQuantities.styPreOrder;
end;

end.
