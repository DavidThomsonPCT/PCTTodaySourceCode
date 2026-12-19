unit ufrmIgnoreListAdd;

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
  Vcl.StdCtrls, cxCurrencyEdit, dxPScxDBEditorLnks, dxPSTextLnk, System.UITypes;

type
  TfrmIgnoreListAdd = class(TForm)
    pnlToolBar: TPanel;
    pnlIgnoreList: TJvCaptionPanel;
    qryIgnoreList: TADODataSet;
    dsIgnoreList: TDataSource;
    tvIgnore: TcxGridDBTableView;
    lvIgnore: TcxGridLevel;
    grdIgnore: TcxGrid;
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
    btnAdd: TButton;
    tvIgnoreContractorName: TcxGridDBColumn;
    tvIgnorePermitCount: TcxGridDBColumn;
    tvIgnoreFirstPemitDate: TcxGridDBColumn;
    tvIgnoreLatestPermitDate: TcxGridDBColumn;
    tvIgnoreTotalValue: TcxGridDBColumn;
    tvIgnoreAverageValue: TcxGridDBColumn;
    cmdInsertIgnoreList: TADOCommand;
    procedure tvIgnoreCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvIgnoreEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure tvIgnoreSelectionChanged(Sender: TcxCustomGridTableView);
  private
    FUserID: String;
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmIgnoreListAdd: TfrmIgnoreListAdd;

implementation

{$R *.dfm}

uses udmJobLeads, ufrmIgnoreReason;

procedure TfrmIgnoreListAdd.btnAddClick(Sender: TObject);
var
  I, iRecordIdx: integer;
  sName, sReason : String;
  frmIgnoreReason : TfrmIgnoreReason;
begin
  if tvIgnore.Controller.SelectedRecordCount = 0 then
  begin
    MessageDlg('No Contractors selected.', mtError, [mbOK], 0);
    exit;
  end;

  Screen.Cursor := crSQLWait;
  frmIgnoreReason := TfrmIgnoreReason.Create(Self);
  try
    if frmIgnoreReason.ShowModal = mrOk then
    begin
      sReason := frmIgnoreReason.Reason;
    end;
  finally
    frmIgnoreReason.Release;
    for i := 0 to tvIgnore.Controller.SelectedRecordCount - 1 do
    begin
      iRecordIdx := tvIgnore.Controller.SelectedRecords[i].RecordIndex;
      sName := VarToStr(tvIgnore.DataController.GetValue(iRecordIdx, tvIgnoreContractorName.Index));

      cmdInsertIgnoreList.Parameters.ParamByName('PermitContractorName').Value := sName;
      cmdInsertIgnoreList.Parameters.ParamByName('UserID').Value := FUserID;
      cmdInsertIgnoreList.Parameters.ParamByName('Reason').Value := sReason;
      cmdInsertIgnoreList.Execute;
    end;
    qryIgnoreList.Close;
    qryIgnoreList.Open;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmIgnoreListAdd.FormShow(Sender: TObject);
begin
  qryIgnoreList.Close;
  qryIgnoreList.Open;
end;

procedure TfrmIgnoreListAdd.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmIgnoreListAdd.tvIgnoreCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmIgnoreListAdd.tvIgnoreEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmIgnoreListAdd.tvIgnoreSelectionChanged(
  Sender: TcxCustomGridTableView);
begin
  btnAdd.Enabled := tvIgnore.Controller.SelectedRecordCount > 0;
end;

end.

