unit ufrmContractorAlias;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  Vcl.AppEvnts, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit,
  cxCurrencyEdit, PCTExpandAll, PCTCollapseAll, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, Vcl.StdCtrls,
  dxPScxDBEditorLnks, dxPSTextLnk, System.UITypes, dxPScxExtDBEditorLnks,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, cxCalendar,
  dxUIAClasses;

type
  TfrmContractorAlias = class(TForm)
    pnlToolBar: TPanel;
    ToolBar2: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    ToolButton2: TToolButton;
    grdAlias: TcxGrid;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    lvPCTPermit: TcxGridLevel;
    tvPCTPermit: TcxGridDBTableView;
    qryPCTandPermits: TADODataSet;
    dsPCTandPermits: TDataSource;
    tvPCTPermitID: TcxGridDBColumn;
    tvPCTPermitPCTContractor: TcxGridDBColumn;
    tvPCTPermitPCTLicenseNumber: TcxGridDBColumn;
    tvPCTPermitPermitContractor: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvPCTPermitAliasCount: TcxGridDBColumn;
    tvPCTPermitPermitCount: TcxGridDBColumn;
    tvPCTPermitContractorLinkedBy: TcxGridDBColumn;
    tvPCTPermitContractorLinkedDate: TcxGridDBColumn;
    tvPCTPermitContractorLinkedMethod: TcxGridDBColumn;
    tvPCTPermitLinkedToPCTCount: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvAliasCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvAliasEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPCTPermitDblClick(Sender: TObject);

  private
    FUserID: String;
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmContractorAlias: TfrmContractorAlias;

implementation

uses udmJobLeads, ufrmContractorAliases, uGridOperations, ufrmContractorCompare;

{$R *.dfm}

procedure TfrmContractorAlias.FormShow(Sender: TObject);
begin
  qryPCTandPermits.Close;
  qryPCTandPermits.Open;
  btnExpandAll.Click;
  SaveGridToRegistry(tvPCTPermit);
end;

procedure TfrmContractorAlias.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmContractorAlias.tvAliasCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractorAlias.tvAliasEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmContractorAlias.tvPCTPermitDblClick(Sender: TObject);
var
  frmContractorCompare: TfrmContractorCompare;
  iRecordID : integer;
  sID, sName: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  FBookMark : TBookmark;
begin
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      FBookMark := TcxGridDBTableView(grdAlias.ActiveView).DataController.DataSet.BookMark;
      iRecordID := tvPCTPermit.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvPCTPermit.DataController.GetValue(iRecordID, tvPCTPermitID.Index));
      sName := VarToStr(tvPCTPermit.DataController.GetValue(iRecordID, tvPCTPermitPermitContractor.Index));
      frmContractorCompare := TfrmContractorCompare.Create(self);
      try
        frmContractorCompare.ContractorID := StrToIntDef(sID, 0);
        frmContractorCompare.PermitContractor := sName;
        frmContractorCompare.ShowModal;
      finally
        frmContractorCompare.Release;
        qryPCTandPermits.Close;
        qryPCTandPermits.Open;
      end;

      TcxGridDBTableView(grdAlias.ActiveView).DataController.DataSet.BookMark := FBookMark;
      if tvPCTPermit.DataController.Search.Locate(tvPCTPermitID.Index, sID) then
      begin
        if not(tvPCTPermit.Controller.FocusedRow.IsData) then
        begin
          tvPCTPermit.Controller.FocusedRow.Expand(false);
          tvPCTPermit.Controller.GoToNext(False);
        end;
      end
      else
      begin
        tvPCTPermit.Controller.GoToNext(true);
        tvPCTPermit.Controller.FocusedRow.Expand(false);
      end;
      tvPCTPermit.Controller.MakeFocusedRecordVisible;
      btnExpandAll.Click;
    end;
  end;
  Screen.Cursor := crDefault;
end;

end.

