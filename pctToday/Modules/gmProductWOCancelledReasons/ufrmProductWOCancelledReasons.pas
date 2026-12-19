unit ufrmProductWOCancelledReasons;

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
  TfrmProductWOCancelledReasons = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvProductWOCancelledReasons: TcxGridDBTableView;
    lvProductWOCancelledReasons: TcxGridLevel;
    grdProductWOCancelledReasons: TcxGrid;
    qryWOReasons: TADODataSet;
    dsWOReasons: TDataSource;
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
    tvProductWOCancelledReasonsID: TcxGridDBColumn;
    tvProductWOCancelledReasonsDescription: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvProductWOCancelledReasonsDblClick(Sender: TObject);
    procedure tvProductWOCancelledReasonsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductWOCancelledReasonsCustomDrawColumnHeader(Sender: TcxGridTableView;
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
  frmProductWOCancelledReasons: TfrmProductWOCancelledReasons;

implementation

uses uGasBinder, udmProductWOCancelledReasons, ufrmProductWOCancelledReasonDEF, uGridOperations;

{$R *.dfm}

procedure TfrmProductWOCancelledReasons.btnNewClick(Sender: TObject);
var
  frmProductWOCancelledReasonDEF : TfrmProductWOCancelledReasonDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProductWOCancelledReasonDEF := TfrmProductWOCancelledReasonDEF.Create(self);
  try
    frmProductWOCancelledReasonDEF.ID := 0;
    frmProductWOCancelledReasonDEF.UserID := gasBinder.UserID;
    frmProductWOCancelledReasonDEF.ShowModal;
  finally
    frmProductWOCancelledReasonDEF.Release;
    GetSplitReasonData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductWOCancelledReasons.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmProductWOCancelledReasons.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvProductWOCancelledReasons);
  GetSplitReasonData;
end;

procedure TfrmProductWOCancelledReasons.GetSplitReasonData;
begin
  qryWOReasons.Close;
  qryWOReasons.Open;
end;

procedure TfrmProductWOCancelledReasons.tvProductWOCancelledReasonsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductWOCancelledReasons.tvProductWOCancelledReasonsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmProductWOCancelledReasonDEF : TfrmProductWOCancelledReasonDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvProductWOCancelledReasons.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvProductWOCancelledReasons.DataController.GetValue(iRecordID, tvProductWOCancelledReasonsID.Index));

  frmProductWOCancelledReasonDEF := TfrmProductWOCancelledReasonDEF.Create(self);
  try
    frmProductWOCancelledReasonDEF.ID := StrToIntDef(sID,0);
    frmProductWOCancelledReasonDEF.UserID := gasBinder.UserID;
    frmProductWOCancelledReasonDEF.ShowModal;
  finally
    frmProductWOCancelledReasonDEF.Release;
    GetSplitReasonData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductWOCancelledReasons.tvProductWOCancelledReasonsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


