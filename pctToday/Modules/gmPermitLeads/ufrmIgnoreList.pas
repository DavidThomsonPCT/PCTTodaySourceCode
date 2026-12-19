unit ufrmIgnoreList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, Data.Win.ADODB,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls, cxTextEdit,
  cxCalendar, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTResetGrid,
  Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, PCTPrintPreview, PCTPrint, dxPSCore, dxPScxCommon,
  dxPScxDBEditorLnks, dxPSTextLnk, Vcl.Menus, cxCurrencyEdit;

type
  TfrmIgnoreList = class(TForm)
    pnlToolBar: TPanel;
    pnlIgnoreList: TJvCaptionPanel;
    qryIgnoreList: TADODataSet;
    dsIgnoreList: TDataSource;
    tvIgnore: TcxGridDBTableView;
    lvIgnore: TcxGridLevel;
    grdIgnore: TcxGrid;
    tvIgnorePermitContactorName: TcxGridDBColumn;
    tvIgnoreLoggedBy: TcxGridDBColumn;
    tvIgnoreLoggedDate: TcxGridDBColumn;
    tvIgnoreReason: TcxGridDBColumn;
    tlbrButtons: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    Separator1: TToolButton;
    Separator2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    PCTPrint1: TPCTPrint;
    PCTPageSetup1: TPCTPageSetup;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton1: TToolButton;
    btnAdd: TToolButton;
    PopupMenu1: TPopupMenu;
    ViewPermits1: TMenuItem;
    tvIgnorePermitCount: TcxGridDBColumn;
    procedure tvIgnoreCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvIgnoreEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvIgnoreDblClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure ViewPermits1Click(Sender: TObject);
  private
    FUserID: String;
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmIgnoreList: TfrmIgnoreList;

implementation

{$R *.dfm}

uses udmJobLeads, ufrmIgnoreListDEF, ufrmIgnoreListAdd, ufrmContractorPermits;

procedure TfrmIgnoreList.btnAddClick(Sender: TObject);
var
  frmIgnoreListAdd: TfrmIgnoreListAdd;
begin
  Screen.Cursor := crSQLWait;
  frmIgnoreListAdd := TfrmIgnoreListAdd.Create(Self);
  try
    frmIgnoreListAdd.UserID := FUserID;
    frmIgnoreListAdd.ShowModal;
  finally
    frmIgnoreListAdd.Release;
    qryIgnoreList.Close;
    qryIgnoreList.Open;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmIgnoreList.FormShow(Sender: TObject);
begin
  qryIgnoreList.Close;
  qryIgnoreList.Open;
end;

procedure TfrmIgnoreList.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmIgnoreList.tvIgnoreCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmIgnoreList.tvIgnoreDblClick(Sender: TObject);
var
  frmIgnoreListDEF: TfrmIgnoreListDEF;
  sName : String;
  iRecordID : integer;
begin
  iRecordID := tvIgnore.Controller.SelectedRecords[0].RecordIndex;
  sName := VarToStr(tvIgnore.DataController.GetValue(iRecordID, tvIgnorePermitContactorName.Index));

  frmIgnoreListDEF := TfrmIgnoreListDEF.Create(Self);
  try
    frmIgnoreListDEF.PermitContractorName := sName;
    frmIgnoreListDEF.ShowModal;
  finally
    frmIgnoreListDEF.Release;
    qryIgnoreList.Close;
    qryIgnoreList.Open;
  end;
end;

procedure TfrmIgnoreList.tvIgnoreEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmIgnoreList.ViewPermits1Click(Sender: TObject);
var
  iRecordID : integer;
  frmContractorPermits: TfrmContractorPermits;
  sContractorName: String;
begin
  inherited;

  iRecordID := tvIgnore.Controller.SelectedRecords[0].RecordIndex;
  sContractorName := VarToStr(tvIgnore.DataController.GetValue(iRecordID, tvIgnorePermitContactorName.Index));

  Screen.Cursor := crSQLWait;
  frmContractorPermits := TfrmContractorPermits.Create(Self);
  try
    frmContractorPermits.UserID := FUserID;
    frmContractorPermits.ContractorName := sContractorName;
    frmContractorPermits.ShowModal;
  finally
  end;
  Screen.Cursor := crDefault;
end;

end.
