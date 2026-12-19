unit ufrmContractorOpenClosedReason;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, dxSpellCheckerCore,
  dxSpellChecker, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmContractorOpenClosedReason = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvOpenClose: TcxGridDBTableView;
    lvOpenClose: TcxGridLevel;
    grdOpenClose: TcxGrid;
    qryOpenClose: TADODataSet;
    dsOpenClose: TDataSource;
    tvOpenCloseID: TcxGridDBColumn;
    tvOpenCloseDescription: TcxGridDBColumn;
    tvOpenCloseRequirement: TcxGridDBColumn;
    tvOpenCloseUsed: TcxGridDBColumn;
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
    tvOpenCloseClosedBy: TcxGridDBColumn;
    tvOpenCloseClosedDate: TcxGridDBColumn;
    ToolButton2: TToolButton;
    tvOpenCloseStatus: TcxGridDBColumn;
    tvOpenCloseComments: TcxGridDBColumn;
    dxSpellChecker1: TdxSpellChecker;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvOpenCloseDblClick(Sender: TObject);
    procedure tvOpenCloseEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOpenCloseCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetopenClosedData;
  public
    { Public declarations }
  end;

var
  frmContractorOpenClosedReason: TfrmContractorOpenClosedReason;

implementation

uses uGasBinder, udmContractorOpenClosedReason, ufrmContractorOpenClosedReasonDEF,
    uGridOperations, ufrmDateRangeDlg;

{$R *.dfm}

procedure TfrmContractorOpenClosedReason.btnNewClick(Sender: TObject);
var
  frmContractorOpenClosedReasonDEF : TfrmContractorOpenClosedReasonDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmContractorOpenClosedReasonDEF := TfrmContractorOpenClosedReasonDEF.Create(self);
  try
    frmContractorOpenClosedReasonDEF.ID := 0;
    frmContractorOpenClosedReasonDEF.UserID := gasBinder.UserID;
    frmContractorOpenClosedReasonDEF.ShowModal;
  finally
    frmContractorOpenClosedReasonDEF.Release;
    GetopenClosedData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmContractorOpenClosedReason.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmContractorOpenClosedReason.FormShow(Sender: TObject);
begin
  inherited;

  tvOpenClose.DataController.Filter.BeginUpdate;
  try
    tvOpenClose.DataController.Filter.Root.Clear;
    tvOpenClose.DataController.Filter.Root.AddItem(tvOpenCloseClosedDate, foLike, '', 'blank');
  finally
    tvOpenClose.DataController.Filter.Active := True;
    tvOpenClose.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvOpenClose);
  GetopenClosedData;
end;

procedure TfrmContractorOpenClosedReason.GetopenClosedData;
begin
  qryOpenClose.Close;
  qryOpenClose.Open;
end;

procedure TfrmContractorOpenClosedReason.tvOpenCloseCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractorOpenClosedReason.tvOpenCloseDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmContractorOpenClosedReasonDEF : TfrmContractorOpenClosedReasonDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvOpenClose.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvOpenClose.DataController.GetValue(iRecordID, tvOpenCloseID.Index));

  frmContractorOpenClosedReasonDEF := TfrmContractorOpenClosedReasonDEF.Create(self);
  try
    frmContractorOpenClosedReasonDEF.ID := StrToIntDef(sID,0);
    frmContractorOpenClosedReasonDEF.UserID := gasBinder.UserID;
    frmContractorOpenClosedReasonDEF.ShowModal;
  finally
    frmContractorOpenClosedReasonDEF.Release;
    GetopenClosedData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmContractorOpenClosedReason.tvOpenCloseEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


