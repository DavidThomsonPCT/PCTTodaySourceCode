unit ufrmSolidSurfacePriceSchedule;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxClasses, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls,
  Vcl.ToolWin, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Data.Win.ADODB, cxTextEdit,
  cxCurrencyEdit, cxCalendar, cxContainer, Vcl.StdCtrls, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxHyperLinkEdit, cxMemo,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxExtDBEditorLnks, dxPSPrVwAdv,
  dxPSPrVwRibbon;

type
  TfrmSolidSurfacePriceSchedule = class(TForm)
    pnlToolBar: TPanel;
    tvPS: TcxGridDBTableView;
    lvPS: TcxGridLevel;
    grdPS: TcxGrid;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnGridRefresh: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryPriceSchedule: TADODataSet;
    dsPriceSchedule: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnAddPS: TButton;
    tvPSID: TcxGridDBColumn;
    tvPSLoginBy: TcxGridDBColumn;
    tvPSLoginDate: TcxGridDBColumn;
    tvPSName: TcxGridDBColumn;
    tvPSDescription: TcxGridDBColumn;
    tvPSClosedBy: TcxGridDBColumn;
    tvPSClosedDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvPSCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPSDblClick(Sender: TObject);
    procedure btnAddPSClick(Sender: TObject);
    procedure tvPSEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FUserID: String;
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmSolidSurfacePriceSchedule: TfrmSolidSurfacePriceSchedule;

implementation

{$R *.dfm}

uses udmSolidSurfaceTracking, uGridOperations, ufrmSolidSurfacePriceScheduleDEF;

procedure TfrmSolidSurfacePriceSchedule.btnAddPSClick(Sender: TObject);
var
  frmSolidSurfacePriceScheduleDEF: TfrmSolidSurfacePriceScheduleDEF;
begin
  Screen.Cursor := crSQLWait;
  try
    frmSolidSurfacePriceScheduleDEF := TfrmSolidSurfacePriceScheduleDEF.Create(Self);
    frmSolidSurfacePriceScheduleDEF.PriceScheduleID := -1;
    frmSolidSurfacePriceScheduleDEF.UserID := FUserID;
    frmSolidSurfacePriceScheduleDEF.ShowModal;
  finally
    frmSolidSurfacePriceScheduleDEF.Release;
    btnGridRefresh.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfacePriceSchedule.FormShow(Sender: TObject);
begin

  qryPriceSchedule.Close;
  qryPriceSchedule.Open;

  SaveGridToRegistry(tvPS);
end;

procedure TfrmSolidSurfacePriceSchedule.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmSolidSurfacePriceSchedule.tvPSCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSolidSurfacePriceSchedule.tvPSDblClick(Sender: TObject);
var
  Site: TcxGridSite;
  p: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID, FPriceScheduleID : integer;
  frmSolidSurfacePriceScheduleDEF: TfrmSolidSurfacePriceScheduleDEF;
begin
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  p := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(p);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvPS.Controller.SelectedRecords[0].RecordIndex;
      FPriceScheduleID := tvPS.DataController.GetValue(iRecordID, tvPSID.Index);

      try
        frmSolidSurfacePriceScheduleDEF := TfrmSolidSurfacePriceScheduleDEF.Create(Self);
        frmSolidSurfacePriceScheduleDEF.PriceScheduleID := FPriceScheduleID;
        frmSolidSurfacePriceScheduleDEF.UserID := FUserID;
        frmSolidSurfacePriceScheduleDEF.ShowModal;
      finally
        frmSolidSurfacePriceScheduleDEF.Release;
        btnGridRefresh.click;
      end;
    end
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfacePriceSchedule.tvPSEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
