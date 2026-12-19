unit ufrmAMBidLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  Vcl.AppEvnts, Data.DB, Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, cxTextEdit,
  cxCheckBox, cxDBLookupComboBox, cxGridBandedTableView, cxGridDBBandedTableView,
  cxImageComboBox, cxCalendar, PCTRefreshButton, PCTResetGrid, PCTExpandAll,
  PCTCollapseAll;

type
  TfrmAMBidLog = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    qryAudit: TADODataSet;
    qryAccountManagers: TADODataSet;
    dsAudit: TDataSource;
    dsAccountManagers: TDataSource;
    lvAudit: TcxGridLevel;
    grdAudit: TcxGrid;
    btvAudit: TcxGridDBBandedTableView;
    btvAuditID: TcxGridDBBandedColumn;
    btvAuditJobNum: TcxGridDBBandedColumn;
    btvAuditPart: TcxGridDBBandedColumn;
    btvAuditJob_Name: TcxGridDBBandedColumn;
    btvAuditJob_Location: TcxGridDBBandedColumn;
    btvAuditAppRequestDate: TcxGridDBBandedColumn;
    btvAuditAppBidDate: TcxGridDBBandedColumn;
    btvAuditAppBidAmount: TcxGridDBBandedColumn;
    btvAuditSSRequestDate: TcxGridDBBandedColumn;
    btvAuditSSBidAmount: TcxGridDBBandedColumn;
    btvAuditSSBidDate: TcxGridDBBandedColumn;
    btvAuditFLRequestDate: TcxGridDBBandedColumn;
    btvAuditFLBidDate: TcxGridDBBandedColumn;
    btvAuditFLBidAmount: TcxGridDBBandedColumn;
    btvAuditDSRequestDate: TcxGridDBBandedColumn;
    btvAuditDSBidDate: TcxGridDBBandedColumn;
    btvAuditDSBidAmount: TcxGridDBBandedColumn;
    btvAuditWCRequestDate: TcxGridDBBandedColumn;
    btvAuditWCBidDate: TcxGridDBBandedColumn;
    btvAuditWCBidAmount: TcxGridDBBandedColumn;
    btvAuditJobAccountManagerID: TcxGridDBBandedColumn;
    btvAuditAppAccountManagerID: TcxGridDBBandedColumn;
    btvAuditSSAccountManagerID: TcxGridDBBandedColumn;
    btvAuditFLAccountManagerID: TcxGridDBBandedColumn;
    btvAuditDSAccountManagerID: TcxGridDBBandedColumn;
    btvAuditWCAccountManagerID: TcxGridDBBandedColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btvAuditAppRep: TcxGridDBBandedColumn;
    btvAuditSSRep: TcxGridDBBandedColumn;
    btvAuditFLRep: TcxGridDBBandedColumn;
    btvAuditDSRep: TcxGridDBBandedColumn;
    btvAuditWCRep: TcxGridDBBandedColumn;
    btvAuditCabSalesRep: TcxGridDBBandedColumn;
    btvAuditApplianceStage: TcxGridDBBandedColumn;
    btvAuditContractor: TcxGridDBBandedColumn;
    btvAuditCounterTopStage: TcxGridDBBandedColumn;
    btvAuditFloorStage: TcxGridDBBandedColumn;
    btvAuditDesignStage: TcxGridDBBandedColumn;
    btvAuditWindowStage: TcxGridDBBandedColumn;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btvAuditCabBidDate: TcxGridDBBandedColumn;
    btvAuditCabBidAmount: TcxGridDBBandedColumn;
    btvAuditCabStage: TcxGridDBBandedColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btvAuditAuditCompletedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btvAuditEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btvAuditCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAMBidLog: TfrmAMBidLog;

implementation

uses uGasBinder, udmAMBidLog;

{$R *.dfm}

procedure TfrmAMBidLog.btvAuditAuditCompletedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'True')) then aStyle := dmAMBidLog.styGreen;
  if (ContainsText(cellValue, 'False')) then aStyle := dmAMBidLog.styRed;
end;

procedure TfrmAMBidLog.btvAuditCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAMBidLog.btvAuditEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmAMBidLog.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
  WindowState := wsMaximized;
end;

procedure TfrmAMBidLog.FormShow(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
	qryAccountManagers.Close;
	qryAccountManagers.Open;

  qryAudit.Close;
  qryAudit.Open;
  Screen.Cursor := crDefault;
end;

end.

