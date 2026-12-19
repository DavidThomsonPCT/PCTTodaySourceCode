unit ufrmClosedBidReasons;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  Vcl.AppEvnts, PCTRefreshButton, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, cxCurrencyEdit, cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, dxPScxDBEditorLnks,
  dxPSTextLnk, cxCalendar;

type
  TfrmClosedBidReasons = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    btnPageSetup: TPCTPageSetup;
    ToolButton2: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    tvReasons: TcxGridDBTableView;
    lvReasons: TcxGridLevel;
    grdReasons: TcxGrid;
    qryReasons: TADODataSet;
    dsReasons: TDataSource;
    ToolButton3: TToolButton;
    btnAdd: TToolButton;
    tvReasonsID: TcxGridDBColumn;
    tvReasonsReasonID: TcxGridDBColumn;
    tvReasonsDetail: TcxGridDBColumn;
    tvReasonsReason: TcxGridDBColumn;
    tvReasonsReasonRequirement: TcxGridDBColumn;
    tvReasonsDetailRequirement: TcxGridDBColumn;
    tvReasonsAwardedTo: TcxGridDBColumn;
    tvReasonsDetailComments: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvReasonsCabCount: TcxGridDBColumn;
    tvReasonsAppCount: TcxGridDBColumn;
    tvReasonsSSCount: TcxGridDBColumn;
    tvReasonsFLCount: TcxGridDBColumn;
    tvReasonsDSCount: TcxGridDBColumn;
    tvReasonsWCCount: TcxGridDBColumn;
    qryProductLineRole: TADODataSet;
    tvReasonsClosedBy: TcxGridDBColumn;
    tvReasonsClosedDate: TcxGridDBColumn;
    tvReasonsClosedComments: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvReasonsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvReasonsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReasonsDblClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure tvReasonsStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
  private
    { Private declarations }
    IsSales, IsSupervisor, IsAdmin: Boolean;
  public
    { Public declarations }
  end;

var
  frmClosedBidReasons: TfrmClosedBidReasons;

implementation

uses uGasBinder, udmClosedBidReasons, ufrmClosedBidReasonDEF, uGridOperations;

{$R *.dfm}

procedure TfrmClosedBidReasons.btnAddClick(Sender: TObject);
var
  frmClosedBidReasonDEF : TfrmClosedBidReasonDEF;
begin
  inherited;
  frmClosedBidReasonDEF := TfrmClosedBidReasonDEF.Create(self);
  try
    frmClosedBidReasonDEF.ID := 0;
    frmClosedBidReasonDEF.ShowModal;
  finally
    frmClosedBidReasonDEF.Release;
  end;
  qryReasons.Close;
  qryReasons.Open;
end;

procedure TfrmClosedBidReasons.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmClosedBidReasons.FormShow(Sender: TObject);
begin
  inherited;

  qryProductLineRole.Close;
  qryProductLineRole.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
  qryProductLineRole.Open;
  if qryProductLineRole.RecordCount = 1 then
  begin
    IsSupervisor := qryProductLineRole.FieldByName('ProductLineRole').AsString = 'IsSupervisor';
    IsSales := qryProductLineRole.FieldByName('ProductLineRole').AsString = 'IsSales';
  end;
  qryProductLineRole.Close;

  SaveGridToRegistry(tvReasons);
  qryReasons.Close;
  qryReasons.open;
end;

procedure TfrmClosedBidReasons.tvReasonsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmClosedBidReasons.tvReasonsDblClick(Sender: TObject);
var
  iRecordID : integer;
  iID : Integer;
  frmClosedBidReasonDEF : TfrmClosedBidReasonDEF;
  FBookMark : TBookmark;
begin
  inherited;
  FBookMark := TcxGridDBTableView(grdReasons.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvReasons.Controller.SelectedRecords[0].RecordIndex;
  iID := StrTointDef(VarToStr(tvReasons.DataController.GetValue(iRecordID, tvReasonsID.Index)),0);

  frmClosedBidReasonDEF := TfrmClosedBidReasonDEF.Create(self);
  try
    frmClosedBidReasonDEF.ID := iID;
    frmClosedBidReasonDEF.UserID := gasBinder.UserID;
    frmClosedBidReasonDEF.IsAdmin := IsSupervisor;
    frmClosedBidReasonDEF.ShowModal;
  finally
    frmClosedBidReasonDEF.Release;
  end;
  qryReasons.Close;
  qryReasons.Open;

  TcxGridDBTableView(grdReasons.ActiveView).DataController.DataSet.BookMark := FBookMark;
  if tvReasons.DataController.Search.Locate(tvReasonsID.Index, IntToStr(iID)) then
  begin
    if not(tvReasons.Controller.FocusedRow.IsData) then
    begin
      tvReasons.Controller.FocusedRow.Expand(false);
      tvReasons.Controller.GoToNext(False);
    end;
  end
  else
  begin
    tvReasons.Controller.GoToNext(true);
    tvReasons.Controller.FocusedRow.Expand(false);
  end;
  tvReasons.Controller.MakeFocusedRecordVisible;
end;

procedure TfrmClosedBidReasons.tvReasonsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmClosedBidReasons.tvReasonsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ClosedColumn: TcxCustomGridTableItem;
begin
  inherited;
  ClosedColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('ClosedDate');

  if (ClosedColumn <> nil) and
     (Length(VarToStr(ARecord.Values[ClosedColumn.Index])) > 0) then
    aStyle := dmClosedBidReasons.styRed;
end;

end.

