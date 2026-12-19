unit ufrmContractorPermits;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxCalendar, cxTextEdit, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxClasses, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, Data.Win.ADODB, cxGridLevel,
  cxGridCustomView, cxGrid, Vcl.ToolWin, Vcl.ExtCtrls, dxPScxDBEditorLnks,
  dxPSTextLnk;

type
  TfrmContractorPermits = class(TForm)
    pnlToolBar: TPanel;
    tlbrButtons: TToolBar;
    tvPermits: TcxGridDBTableView;
    lvPermits: TcxGridLevel;
    grd: TcxGrid;
    qryPermits: TADODataSet;
    dsPermits: TDataSource;
    tvPermitsID: TcxGridDBColumn;
    tvPermitsLoginDate: TcxGridDBColumn;
    tvPermitsLoginBy: TcxGridDBColumn;
    tvPermitsOriginalFileName: TcxGridDBColumn;
    tvPermitsReportDate: TcxGridDBColumn;
    tvPermitsCounty: TcxGridDBColumn;
    tvPermitsBuildingDept: TcxGridDBColumn;
    tvPermitsProposedWork: TcxGridDBColumn;
    tvPermitsWorkIncludes: TcxGridDBColumn;
    tvPermitsWorkValuation: TcxGridDBColumn;
    tvPermitsPermitStatus: TcxGridDBColumn;
    tvPermitsDateApplied: TcxGridDBColumn;
    tvPermitsDatePermitIssued: TcxGridDBColumn;
    tvPermitsSiteStreetNumber: TcxGridDBColumn;
    tvPermitsSiteStreetName: TcxGridDBColumn;
    tvPermitsSiteCity: TcxGridDBColumn;
    tvPermitsSiteState: TcxGridDBColumn;
    tvPermitsSiteZip: TcxGridDBColumn;
    tvPermitsOwnerFirstName: TcxGridDBColumn;
    tvPermitsOwnerLastName: TcxGridDBColumn;
    tvPermitsOwnerStreetNumber: TcxGridDBColumn;
    tvPermitsOwnerStreetName: TcxGridDBColumn;
    tvPermitsOwnerCity: TcxGridDBColumn;
    tvPermitsOwnerState: TcxGridDBColumn;
    tvPermitsOwnerZip: TcxGridDBColumn;
    tvPermitsOwnerPhone: TcxGridDBColumn;
    tvPermitsContractorName: TcxGridDBColumn;
    tvPermitsContractorStreetNumber: TcxGridDBColumn;
    tvPermitsContractorStreetName: TcxGridDBColumn;
    tvPermitsContractorCity: TcxGridDBColumn;
    tvPermitsContractorState: TcxGridDBColumn;
    tvPermitsContractorZip: TcxGridDBColumn;
    tvPermitsContractorPhone: TcxGridDBColumn;
    tvPermitsArchitect: TcxGridDBColumn;
    tvPermitsArchitectStreetNumber: TcxGridDBColumn;
    tvPermitsArchitectStreetName: TcxGridDBColumn;
    tvPermitsArchitectCity: TcxGridDBColumn;
    tvPermitsArchitectState: TcxGridDBColumn;
    tvPermitsArchitectZip: TcxGridDBColumn;
    tvPermitsArchitectPhone: TcxGridDBColumn;
    tvPermitsComments: TcxGridDBColumn;
    tvPermitsSalesRep: TcxGridDBColumn;
    tvPermitsNextFollowupDate: TcxGridDBColumn;
    tvPermitsClosedDate: TcxGridDBColumn;
    tvPermitsContractorNameOK: TcxGridDBColumn;
    tvPermitsProject_Coord: TcxGridDBColumn;
    tvPermitsRegion: TcxGridDBColumn;
    tvPermitsLicense: TcxGridDBColumn;
    tvPermitsClass: TcxGridDBColumn;
    tvPermitsLastChangeDate: TcxGridDBColumn;
    tvPermitsLastChangeBy: TcxGridDBColumn;
    tvPermitsLinkedJobID: TcxGridDBColumn;
    tvPermitsContractorID: TcxGridDBColumn;
    tvPermitsClosedComments: TcxGridDBColumn;
    tvPermitsClosedReasonID: TcxGridDBColumn;
    tvPermitsExclude: TcxGridDBColumn;
    tvPermitsNewRemodel: TcxGridDBColumn;
    tvPermitsClosedBy: TcxGridDBColumn;
    tvPermitsContractorLinkedBy: TcxGridDBColumn;
    tvPermitsContractorLinkedDate: TcxGridDBColumn;
    tvPermitsRank_Test: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid2: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    PCTPrinter: TdxComponentPrinter;
    PCTPrinterLink1: TdxGridReportLink;
    tvPermitsContractorLinkedMethod: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvPermitsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPermitsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPermitsDblClick(Sender: TObject);
  private
    FContractorName: String;
    FUserID: String;
    FContractorID: integer;
    procedure SetContractorName(const Value: String);
    procedure SetUserID(const Value: String);
    procedure SetContractorID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property ContractorName: String read FContractorName write SetContractorName;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmContractorPermits: TfrmContractorPermits;

implementation

{$R *.dfm}

uses udmJobLeads, ufrmPermitMaintenance;

procedure TfrmContractorPermits.FormShow(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  qryPermits.Close;
  qryPermits.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryPermits.Parameters.ParamByName('ContractorName').Value := FContractorName;
  qryPermits.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmContractorPermits.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmContractorPermits.SetContractorName(const Value: String);
begin
  FContractorName := Value;
end;

procedure TfrmContractorPermits.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmContractorPermits.tvPermitsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractorPermits.tvPermitsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmPermitMaint : TfrmPermitMaint;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvPermits.Controller.SelectedRecords[0].RecordIndex;
  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvPermits.DataController.GetValue(iRecordID, tvPermitsContractorName.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvPermits.DataController.GetValue(iRecordID, tvPermitsContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvPermits.DataController.GetValue(iRecordID, tvPermitsID.Index)), 0);
    frmPermitMaint.UserID := FUserID;
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
  Screen.Cursor := crDefault
end;

procedure TfrmContractorPermits.tvPermitsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
