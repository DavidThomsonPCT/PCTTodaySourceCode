unit ufrmPOSplitReasons;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxDropDownEdit;

type
  TfrmPOSplitReasons = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvPOSplitReasons: TcxGridDBTableView;
    lvPOSplitReasons: TcxGridLevel;
    grdPOSplitReasons: TcxGrid;
    qrySplitReason: TADODataSet;
    dsSplitReason: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    tvPOSplitReasonsID: TcxGridDBColumn;
    tvPOSplitReasonsMaterialLabor: TcxGridDBColumn;
    tvPOSplitReasonsSplitReason: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPOSplitReasonsDblClick(Sender: TObject);
    procedure tvPOSplitReasonsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPOSplitReasonsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetSplitReasonData;
  public
    { Public declarations }
  end;

var
  frmPOSplitReasons: TfrmPOSplitReasons;

implementation

uses uGasBinder, udmPOSplitReasons, ufrmPOSplitReasonDEF, uGridOperations;

{$R *.dfm}

procedure TfrmPOSplitReasons.btnNewClick(Sender: TObject);
var
  frmPOSplitReasonDEF : TfrmPOSplitReasonDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmPOSplitReasonDEF := TfrmPOSplitReasonDEF.Create(self);
  try
    frmPOSplitReasonDEF.ID := 0;
    frmPOSplitReasonDEF.UserID := gasBinder.UserID;
    frmPOSplitReasonDEF.ShowModal;
  finally
    frmPOSplitReasonDEF.Release;
    GetSplitReasonData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPOSplitReasons.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmPOSplitReasons.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvPOSplitReasons);
  GetSplitReasonData;
end;

procedure TfrmPOSplitReasons.GetSplitReasonData;
begin
  qrySplitReason.Close;
  qrySplitReason.Open;
end;

procedure TfrmPOSplitReasons.tvPOSplitReasonsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPOSplitReasons.tvPOSplitReasonsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmPOSplitReasonDEF : TfrmPOSplitReasonDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvPOSplitReasons.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPOSplitReasons.DataController.GetValue(iRecordID, tvPOSplitReasonsID.Index));

  frmPOSplitReasonDEF := TfrmPOSplitReasonDEF.Create(self);
  try
    frmPOSplitReasonDEF.ID := StrToIntDef(sID,0);
    frmPOSplitReasonDEF.UserID := gasBinder.UserID;
    frmPOSplitReasonDEF.ShowModal;
  finally
    frmPOSplitReasonDEF.Release;
    GetSplitReasonData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPOSplitReasons.tvPOSplitReasonsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


