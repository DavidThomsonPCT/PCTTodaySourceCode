unit ufrmSelectionsProcessed;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPrint, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, System.Actions, Vcl.ActnList, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPSContainerLnk,
  cxClasses, JvExExtCtrls, JvExtComponent, JvCaptionPanel, PCTExpandAll,
  PCTCollapseAll, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxDBEdit, cxTextEdit, cxLabel, Data.DB, Data.Win.ADODB, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, dxmdaset, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxGridExportLink,
  cxCurrencyEdit, cxCheckBox, cxDBLookupComboBox, System.UITypes,
  cxDBEditRepository, System.StrUtils, cxMemo, Vcl.StdCtrls, frxClass,
  frCoreClasses, frxDBSet, cxHyperLinkEdit;

type
  TfrmSelectionsProcessed = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton4: TToolButton;
    btnPrint: TPCTPrint;
    ToolButton2: TToolButton;
    ToolButton6: TToolButton;
    btnExcel: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryJobInfo: TADODataSet;
    qryProductionData: TADODataSet;
    dsJobInfo: TDataSource;
    dsProductionData: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtPart: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtBuildingNumber: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtLotNum: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edtPlanName: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    edtSelectionsReceived: TcxDBDateEdit;
    edtSelectionsComplete: TcxDBDateEdit;
    edtPCONumber: TcxDBTextEdit;
    tvSelections: TcxGridDBTableView;
    lvSelections: TcxGridLevel;
    grdSelections: TcxGrid;
    dsSelections: TDataSource;
    qrySelections: TADODataSet;
    SaveDialog1: TSaveDialog;
    tvSelectionsOptionID: TcxGridDBColumn;
    tvSelectionsOptionDescription: TcxGridDBColumn;
    tvSelectionsChoice1: TcxGridDBColumn;
    tvSelectionsChoice2: TcxGridDBColumn;
    tvSelectionsPrice: TcxGridDBColumn;
    tvSelectionsJobID: TcxGridDBColumn;
    tvSelectionsQty: TcxGridDBColumn;
    tvSelectionsOptionCode: TcxGridDBColumn;
    qryLocations: TADODataSet;
    dsLocations: TDataSource;
    cxLabel11: TcxLabel;
    edtBaseHouseAmount: TcxDBCurrencyEdit;
    cxLabel12: TcxLabel;
    cmdSaveLotOptions: TADOCommand;
    tvSelectionsHasQty: TcxGridDBColumn;
    tvSelectionsHasLocation: TcxGridDBColumn;
    cxLabel13: TcxLabel;
    AllSelectionsCompleteDate: TcxDBDateEdit;
    cxLabel14: TcxLabel;
    edtAllSelectionsCompleteBy: TcxDBTextEdit;
    tvSelectionsHasChoice1: TcxGridDBColumn;
    tvSelectionsHasChoice2: TcxGridDBColumn;
    tvSelectionsSortOrder: TcxGridDBColumn;
    tvSelectionsComments: TcxGridDBColumn;
    tvSelectionsOptionSubCategory: TcxGridDBColumn;
    cxLabel15: TcxLabel;
    edtAddress: TcxDBTextEdit;
    cxLabel16: TcxLabel;
    lblOCIPAmount: TcxLabel;
    btnPrintSelections: TButton;
    frxDBJobInfo: TfrxDBDataset;
    frxDBProductionData: TfrxDBDataset;
    edtUpgradeAmount: TcxDBCurrencyEdit;
    edtOCIPAmount: TcxDBCurrencyEdit;
    edtBuilderContractAmount: TcxDBCurrencyEdit;
    tvSelectionsRowID: TcxGridDBColumn;
    tvSelectionsLocationID: TcxGridDBColumn;
    tvSelectionsSortedMainCategory: TcxGridDBColumn;
    tvSelectionsVersionNumber: TcxGridDBColumn;
    cxLabel18: TcxLabel;
    edtVersionNumber: TcxDBCurrencyEdit;
    edtFinalVersionDate: TcxDBDateEdit;
    cxLabel19: TcxLabel;
    btnBillingSheet: TButton;
    qryShowOCIP: TADODataSet;
    btnPrintPORequest: TButton;
    tvSelectionsSpecSheet: TcxGridDBColumn;
    tvSelectionsGeneralSort: TcxGridDBColumn;
    tvSelectionsMainSort: TcxGridDBColumn;
    tvSelectionsSortedGeneralCategory: TcxGridDBColumn;
    tvSelectionsSelectionComments: TcxGridDBColumn;
    cxLabel17: TcxLabel;
    edtAdjustment: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure tvSelectionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvSelectionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSelectionsQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSelectionsLocationIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSelectionsPriceGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure mSelectionsBeforePost(DataSet: TDataSet);
    procedure btnPrintSelectionsClick(Sender: TObject);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
    procedure btnBillingSheetClick(Sender: TObject);
    procedure btnPrintPORequestClick(Sender: TObject);
    procedure tvSelectionsSortedGeneralCategoryGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvSelectionsSortedMainCategoryGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    FJobID, FVersionID: integer;
    FUserID: String;
    procedure LoadSelections;
    function ShowOCIP(const aProjectID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSelectionsProcessed: TfrmSelectionsProcessed;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmPrintSelections, ufrmBillingSheet, ufrmPrintPORequest;

procedure TfrmSelectionsProcessed.btnExcelClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdSelections, False, True, True, 'xls');
  end;
end;

procedure TfrmSelectionsProcessed.btnPrintSelectionsClick(Sender: TObject);
var
  frmPrintSelections: TfrmPrintSelections;
begin
  frmPrintSelections := TfrmPrintSelections.Create(self);
  try
    frmPrintSelections.JobID := FJobID;
    frmPrintSelections.VersionID := FVersionID;
    frmPrintSelections.ShowModal;
  finally
    frmPrintSelections.Release;
  end;
end;

procedure TfrmSelectionsProcessed.btnPrintPORequestClick(Sender: TObject);
var
  frmPrintPORequest: TfrmPrintPORequest;
begin
  Screen.Cursor := crHourGlass;
  frmPrintPORequest := TfrmPrintPORequest.Create(self);
  try
    frmPrintPORequest.JobID := FJobID;
    frmPrintPORequest.VersionID := FVersionID;
    frmPrintPORequest.ShowModal;
  finally
    frmPrintPORequest.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSelectionsProcessed.btnBillingSheetClick(Sender: TObject);
var
  frmBillingSheet: TfrmBillingSheet;
begin
  frmBillingSheet := TfrmBillingSheet.Create(self);
  try
    frmBillingSheet.JobID := FJobID;
    frmBillingSheet.UserID := FUserID;
    frmBillingSheet.Version := qryJobInfo.FieldByName('BillingSheetVersion').AsInteger;
    frmBillingSheet.VersionID := FVersionID;
    frmBillingSheet.ShowModal;
  finally
    frmBillingSheet.Release;
  end;
end;

procedure TfrmSelectionsProcessed.FormShow(Sender: TObject);
begin
  FVersionID := 0;
  qryLocations.Close;
  qryLocations.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryProductionData.Close;
  qryProductionData.Parameters.ParamByName('JobID').Value := FJobID;
  qryProductionData.Open;

  lblOCIPAmount.Visible := ShowOCIP(qryJobInfo.FieldByName('ProjectID').AsInteger);
  edtOCIPAmount.Visible := ShowOCIP(qryJobInfo.FieldByName('ProjectID').AsInteger);

  LoadSelections;
  ToolBar1.SetFocus;
end;

procedure TfrmSelectionsProcessed.LoadSelections;
begin
  qrySelections.Close;
  qrySelections.Parameters.ParamByName('JobID').Value := FJobID;
  qrySelections.Parameters.ParamByName('ProjectOptionsPricingProgramID').Value := qryJobInfo.FieldByName('OptionsPricingID').AsInteger;
  qrySelections.Parameters.ParamByName('PlanID').Value := qryJobInfo.FieldByName('PlanID').AsInteger;
  qrySelections.Open;
end;

procedure TfrmSelectionsProcessed.mSelectionsBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Selected').AsBoolean) then
  begin
    DataSet.FieldByName('Qty').Clear;
    DataSet.FieldByName('LocationID').Clear;
  end;
end;

procedure TfrmSelectionsProcessed.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  FVersionID := DataSet.FieldByName('VersionID').AsInteger;
  btnBillingSheet.Enabled := not(DataSet.FieldByName('FinalVersionDate').IsNull);
  btnPrintSelections.Enabled := not(DataSet.FieldByName('FinalVersionDate').IsNull);
  btnPrintPORequest.Enabled := not(DataSet.FieldByName('FinalVersionDate').IsNull);
end;

function TfrmSelectionsProcessed.ShowOCIP(const aProjectID: integer): boolean;
begin
  Result := False;
  qryShowOCIP.Close;
  qryShowOCIP.Parameters.ParamByName('ProjectID').Value := aProjectID;
  qryShowOCIP.Open();
  if qryShowOCIP.RecordCount = 1 then
    Result := qryShowOCIP.FieldByName('OCIPRequired').AsBoolean;
  qryShowOCIP.Close;
end;

procedure TfrmSelectionsProcessed.tvSelectionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmSelectionsProcessed.tvSelectionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
//  AAllow := False;
end;

procedure TfrmSelectionsProcessed.tvSelectionsLocationIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  sHasLocation: String;
  sLocation: String;
begin
  inherited;
  sLocation := VarToStr(ARecord.Values[Aitem.Index]);

  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('HasLocation');
  sHasLocation := VarToStr(ARecord.Values[Column.Index]);

  if not(sHasLocation = 'True') then aStyle := dmProdSchedule.styNotRequired;
end;

procedure TfrmSelectionsProcessed.tvSelectionsPriceGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  fPrice: Double;
begin
  if TryStrToFloat(AText, fPrice) then
    AText := FormatCurr('$,0',fPrice);
end;

procedure TfrmSelectionsProcessed.tvSelectionsQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  sHasQty: String;
  sQty: String;
begin
  inherited;
  sQty := VarToStr(ARecord.Values[Aitem.Index]);

  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('HasQty');
  sHasQty := VarToStr(ARecord.Values[Column.Index]);

  if not(sHasQty = 'True') then aStyle := dmProdSchedule.styNotRequired;
end;

procedure TfrmSelectionsProcessed.tvSelectionsSortedGeneralCategoryGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  {$region 'General Cate. Sort'}
  if ContainsText(AText,'1 - ') then AText := StringReplace(AText,'1 - ','',[])
  else
  if ContainsText(AText,'2 - ') then AText := StringReplace(AText,'2 - ','',[])
  else
  if ContainsText(AText,'3 - ') then AText := StringReplace(AText,'3 - ','',[])
  else
  if ContainsText(AText,'4 - ') then AText := StringReplace(AText,'4 - ','',[])
  else
  if ContainsText(AText,'5 - ') then AText := StringReplace(AText,'5 - ','',[])
  else
  if ContainsText(AText,'6 - ') then AText := StringReplace(AText,'5 - ','',[])
  else
  if ContainsText(AText,'7 - ') then AText := StringReplace(AText,'5 - ','',[]);
  {$endregion}
end;

procedure TfrmSelectionsProcessed.tvSelectionsSortedMainCategoryGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  {$region 'Main Cate. Sort'}
  if ContainsText(AText,'01 - ') then AText := StringReplace(AText,'01 - ','',[])
  else
  if ContainsText(AText,'02 - ') then AText := StringReplace(AText,'02 - ','',[])
  else
  if ContainsText(AText,'03 - ') then AText := StringReplace(AText,'03 - ','',[])
  else
  if ContainsText(AText,'04 - ') then AText := StringReplace(AText,'04 - ','',[])
  else
  if ContainsText(AText,'05 - ') then AText := StringReplace(AText,'05 - ','',[])
  else
  if ContainsText(AText,'06 - ') then AText := StringReplace(AText,'06 - ','',[])
  else
  if ContainsText(AText,'07 - ') then AText := StringReplace(AText,'07 - ','',[])
  else
  if ContainsText(AText,'08 - ') then AText := StringReplace(AText,'08 - ','',[])
  else
  if ContainsText(AText,'09 - ') then AText := StringReplace(AText,'09 - ','',[])
  else
  if ContainsText(AText,'10 - ') then AText := StringReplace(AText,'10 - ','',[])
  else
  if ContainsText(AText,'11 - ') then AText := StringReplace(AText,'11 - ','',[])
  else
  if ContainsText(AText,'12 - ') then AText := StringReplace(AText,'12 - ','',[])
  else
  if ContainsText(AText,'13 - ') then AText := StringReplace(AText,'13 - ','',[])
  else
  if ContainsText(AText,'14 - ') then AText := StringReplace(AText,'14 - ','',[])
  else
  if ContainsText(AText,'15 - ') then AText := StringReplace(AText,'15 - ','',[])
  else
  if ContainsText(AText,'16 - ') then AText := StringReplace(AText,'16 - ','',[])
  else
  if ContainsText(AText,'17 - ') then AText := StringReplace(AText,'17 - ','',[])
  else
  if ContainsText(AText,'18 - ') then AText := StringReplace(AText,'18 - ','',[])
  else
  if ContainsText(AText,'19 - ') then AText := StringReplace(AText,'19 - ','',[])
  else
  if ContainsText(AText,'20 - ') then AText := StringReplace(AText,'20 - ','',[]);
  {$endregion}
end;

end.
