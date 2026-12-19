unit ufrmSearchResults;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxCurrencyEdit, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, StrUtils, cxMemo, Data.Win.ADODB, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, udmAccounting;

type
  TfrmSearchResults = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    grdResults: TcxGrid;
    tvResults: TcxGridDBTableView;
    tvResultsJobID: TcxGridDBColumn;
    tvResultsJobNum: TcxGridDBColumn;
    tvResultsPart: TcxGridDBColumn;
    tvResultsSales_Class: TcxGridDBColumn;
    tvResultsContractor: TcxGridDBColumn;
    tvResultsBuyer: TcxGridDBColumn;
    tvResultsJob_Name: TcxGridDBColumn;
    tvResultsJob_Location: TcxGridDBColumn;
    tvResultsSales_Initial: TcxGridDBColumn;
    tvResultsBidSubmitted: TcxGridDBColumn;
    tvResultsBidAmount: TcxGridDBColumn;
    tvResultsLFBid: TcxGridDBColumn;
    tvResultsApproved_Sales: TcxGridDBColumn;
    tvResultsSales_Amount: TcxGridDBColumn;
    tvResultsLF_Size: TcxGridDBColumn;
    tvResultsFinalized_Sales: TcxGridDBColumn;
    tvResultsFinalized_Sales_Amount: TcxGridDBColumn;
    tvResultsLF_Size_Final: TcxGridDBColumn;
    tvResultsFinish_Type: TcxGridDBColumn;
    tvResultsInstall: TcxGridDBColumn;
    tvResultsPercent_Complete_Of_Job: TcxGridDBColumn;
    tvResultsCommitted_Delivery_Date: TcxGridDBColumn;
    tvResultsPlanned_Shipped_Date: TcxGridDBColumn;
    tvResultsPlanned_Install_Date: TcxGridDBColumn;
    tvResultsShipped: TcxGridDBColumn;
    tvResultsDeposit_Received: TcxGridDBColumn;
    tvResultsPreBill_Sent: TcxGridDBColumn;
    tvResultsFinal_Invoice: TcxGridDBColumn;
    tvResultsClosed_By_Payment: TcxGridDBColumn;
    tvResultsComments: TcxGridDBColumn;
    tvResultsProjectSuper: TcxGridDBColumn;
    tvResultsOfficePhone: TcxGridDBColumn;
    tvResultsCellPhone: TcxGridDBColumn;
    tvResultsAcctng_Next_Followup: TcxGridDBColumn;
    lvResults: TcxGridLevel;
    tvResultsPreLien_Sent: TcxGridDBColumn;
    tvResultsIn_Collections: TcxGridDBColumn;
    tvResultsProductLine: TcxGridDBColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    tvResultsDescription: TcxGridDBColumn;
    tvResultsProductLineID: TcxGridDBColumn;
    tvResultsProductID: TcxGridDBColumn;
    tvResultsInstallCompleteDate: TcxGridDBColumn;
    tvResultsInstallStartDate: TcxGridDBColumn;
    dsSearchTable: TDataSource;
    qrySearchTable: TFDQuery;
    procedure gvSearchResultsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvResultsDblClick(Sender: TObject);
    procedure tvResultsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FJobNum: String;
    FdmAccounting: TdmAccounting;
    { Private declarations }
  public
    { Public declarations }
    property JobNum: String read FJobNum write FJobNum;
    property dmAccounting: TdmAccounting read FdmAccounting write FdmAccounting;
  end;

implementation

uses pctUserClass, ugasBinder, uGridOperations,
  ufrmAccountingDataEntry;

{$R *.dfm}

procedure TfrmSearchResults.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tvResults);

  qrySearchTable.Close;
  qrySearchTable.ParamByName('JobNum').AsString := FJobNum;
  qrySearchTable.Open;
end;

procedure TfrmSearchResults.gvSearchResultsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSearchResults.tvResultsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  iJobID, iProductID, iProductLineID: Integer;
  frmAccountingDataEntry: TfrmAccountingDataEntry;
begin

  if not ((pctuser.GroupID = 34) or (pctuser.SecLvl = 111)) then exit;

  iRecordID := tvResults.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvResults.DataController.GetValue(iRecordID, tvResultsJobID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvResults.DataController.GetValue(iRecordID, tvResultsProductLineID.Index)),0);
  iProductID := StrToIntDef(VarToStr(tvResults.DataController.GetValue(iRecordID, tvResultsProductID.Index)),0);
  try
    frmAccountingDataEntry := TfrmAccountingDataEntry.Create(Self);
    frmAccountingDataEntry.JobID := iJobID;
    frmAccountingDataEntry.ProductLineID := iProductLineID;
    frmAccountingDataEntry.ProductID := iProductID;
    frmAccountingDataEntry.dmAccounting := dmAccounting;
    frmAccountingDataEntry.ShowModal;
  finally
    frmAccountingDataEntry.Release;
    Screen.Cursor := crDefault;
  end;

  PCTRefreshButton1.Click;
end;

procedure TfrmSearchResults.tvResultsProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

end.
