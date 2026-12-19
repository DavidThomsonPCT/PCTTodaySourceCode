unit ufrmJobFollowUpHistory;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls,
  Vcl.ExtCtrls, Data.Win.ADODB, cxCurrencyEdit, cxTextEdit, cxCalendar,
  cxContainer, cxDBEdit, IOUtils, Types, ShellAPI, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, cxDBLookupComboBox, cxGridExportLink,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, cxDropDownEdit,
  cxMaskEdit, cxLabel;

type
  TfrmJobFollowUpHistory = class(TForm)
    qryFollowups: TADODataSet;
    dsFollowups: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    tvFollowUps: TcxGridDBTableView;
    lvFollowUps: TcxGridLevel;
    grdFollowUps: TcxGrid;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsdatelogged: TcxGridDBColumn;
    tvFollowUpsuserlogged: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpswhy: TcxGridDBColumn;
    tvFollowUpsActionTaken: TcxGridDBColumn;
    tvFollowUpsNextFollowUp: TcxGridDBColumn;
    tvFollowUpsJobID: TcxGridDBColumn;
    tvFollowUpsFollowUpSource: TcxGridDBColumn;
    tvFollowUpsDaysFromLastFollowUp: TcxGridDBColumn;
    tvFollowUpsDaysCount: TcxGridDBColumn;
    tvFollowUpsSchDaysBetweenFollowUp: TcxGridDBColumn;
    tvFollowUpsBetweenCount: TcxGridDBColumn;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnSetupPage: TPCTPageSetup;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnExportToExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvFollowUpsStage: TcxGridDBColumn;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edJobNum: TcxDBTextEdit;
    btnJobFolderLink: TButton;
    qryFollowupActions: TADODataSet;
    dsFollowupActions: TDataSource;
    cxDBTextEdit1: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnJobFolderLinkClick(Sender: TObject);
  private
    { Private declarations }
    FJobID: integer;
    FUserID: String;
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmJobFollowUpHistory: TfrmJobFollowUpHistory;

implementation

{$R *.dfm}

uses udmLeads ,uGridOperations;

procedure TfrmJobFollowUpHistory.btnExportToExcelClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdFollowUps, False, True, True, 'xls');
  end;
end;

procedure TfrmJobFollowUpHistory.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmJobFollowUpHistory.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  Screen.Cursor := crSQLWait;
  try
    qryFollowupActions.Close;
    qryFollowupActions.Open;

    qryJobInfo.Close;
    qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
    qryJobInfo.Open;

    qryFollowups.Close;
    qryFollowups.Parameters.ParamByName('JobID').Value := FJobID;
    qryFollowups.Open;

    tvFollowUps.DataController.Filter.BeginUpdate;
    try
      tvFollowUps.DataController.Filter.Root.Clear;
      AItemList := tvFollowUps.DataController.Filter.Root.AddItemList(fboOr);
      AItemList.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Cab','Cab');
      AItemList.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Admin','Admin');
    finally
      tvFollowUps.DataController.Filter.Active := True;
      tvFollowUps.DataController.Filter.EndUpdate;
    end;
    SaveGridToRegistry(tvFollowUps);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmJobFollowUpHistory.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmJobFollowUpHistory.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmJobFollowUpHistory.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobFollowUpHistory.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
