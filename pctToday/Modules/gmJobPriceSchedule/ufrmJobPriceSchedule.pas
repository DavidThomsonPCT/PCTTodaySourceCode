unit ufrmJobPriceSchedule;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk, uPCTSecureForm,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxClasses, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls,
  Vcl.ToolWin, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Data.Win.ADODB, cxTextEdit,
  cxCurrencyEdit, cxCalendar, cxContainer, Vcl.StdCtrls, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxHyperLinkEdit, cxMemo,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxExtDBEditorLnks, dxPSPrVwAdv,
  dxPSPrVwRibbon, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmJobPriceSchedule = class(TPCTSecureForm)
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
    qryPriceSchedule: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure tvPSCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPSDblClick(Sender: TObject);
    procedure btnAddPSClick(Sender: TObject);
    procedure tvPSEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmJobPriceSchedule: TfrmJobPriceSchedule;

implementation

{$R *.dfm}

uses uGridOperations, ufrmJobPriceScheduleDEF, udmJobPriceSchedule, ugasBinder;

procedure TfrmJobPriceSchedule.btnAddPSClick(Sender: TObject);
var
  frmJobPriceScheduleDEF: TfrmJobPriceScheduleDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmJobPriceScheduleDEF := TfrmJobPriceScheduleDEF.Create(Self);
    frmJobPriceScheduleDEF.PriceScheduleID := -1;
    frmJobPriceScheduleDEF.UserID := gasBinder.UserID;;
    frmJobPriceScheduleDEF.ShowModal;
  finally
    frmJobPriceScheduleDEF.Release;
    btnGridRefresh.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobPriceSchedule.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmJobPriceSchedule.FormShow(Sender: TObject);
begin
  inherited;
  qryPriceSchedule.Close;
  qryPriceSchedule.Open;

  SaveGridToRegistry(tvPS);
end;

procedure TfrmJobPriceSchedule.tvPSCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobPriceSchedule.tvPSDblClick(Sender: TObject);
var
  Site: TcxGridSite;
  p: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID, FPriceScheduleID : integer;
  frmJobPriceScheduleDEF: TfrmJobPriceScheduleDEF;
begin
  inherited;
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
        frmJobPriceScheduleDEF := TfrmJobPriceScheduleDEF.Create(Self);
        frmJobPriceScheduleDEF.PriceScheduleID := FPriceScheduleID;
        frmJobPriceScheduleDEF.UserID := gasBinder.UserID;
        frmJobPriceScheduleDEF.ShowModal;
      finally
        frmJobPriceScheduleDEF.Release;
        btnGridRefresh.click;
      end;
    end
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobPriceSchedule.tvPSEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.
