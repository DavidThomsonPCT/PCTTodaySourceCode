unit ufrmContractAmendments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, PCTExpandAll,
  PCTCollapseAll, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCurrencyEdit, cxTextEdit, Data.Win.ADODB,
  cxCalendar;

type
  TfrmContractAmendments = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    tvSummary: TcxGridDBTableView;
    lvSummary: TcxGridLevel;
    grdContractAmendments: TcxGrid;
    qrySummary: TADODataSet;
    dsSummary: TDataSource;
    tvSummaryID: TcxGridDBColumn;
    tvSummaryProjectName: TcxGridDBColumn;
    tvSummaryBuilderName: TcxGridDBColumn;
    tvSummaryCACount: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnAddAmendment: TToolButton;
    tvSummaryStatus: TcxGridDBColumn;
    tvSummaryProjectType: TcxGridDBColumn;
    lvDetails: TcxGridLevel;
    tvDetails: TcxGridDBTableView;
    qryDetails: TADODataSet;
    dsDetails: TDataSource;
    tvDetailsID: TcxGridDBColumn;
    tvDetailsProjectID: TcxGridDBColumn;
    tvDetailsCode: TcxGridDBColumn;
    tvDetailsComments: TcxGridDBColumn;
    tvDetailsLoggedBy: TcxGridDBColumn;
    tvDetailsLoggedDate: TcxGridDBColumn;
    tvDetailsProjectName: TcxGridDBColumn;
    tvDetailsProjectType: TcxGridDBColumn;
    tvDetailsBuilderName: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvSummaryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSummaryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnAddAmendmentClick(Sender: TObject);
    procedure tvSummaryDblClick(Sender: TObject);
    procedure tvDetailsDblClick(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmContractAmendments: TfrmContractAmendments;

implementation

{$R *.dfm}

uses udmProdSchedule, uGridOperations, ufrmPickProject, ufrmContractAmendmentDEF;

procedure TfrmContractAmendments.btnAddAmendmentClick(Sender: TObject);
var
  frmPickProject: TfrmPickProject;
begin
  frmPickProject := TfrmPickProject.Create(Self);
  try
    frmPickProject.UserID := FUserID;
    frmPickProject.ShowModal;
  finally
    frmPickProject.Release;
    qrySummary.Close;
    qrySummary.Open;
    qryDetails.Close;
    qryDetails.Open;
  end;
end;

procedure TfrmContractAmendments.FormShow(Sender: TObject);
begin
  tvSummary.DataController.Filter.BeginUpdate;
  try
    tvSummary.DataController.Filter.Root.Clear;
    tvSummary.DataController.Filter.Root.AddItem(tvSummaryStatus, foEqual, 'Active','Active');
    tvSummary.DataController.Filter.Root.AddItem(tvSummaryProjectType, foEqual, 'Prod.','Prod.');
  finally
    tvSummary.DataController.Filter.Active := True;
    tvSummary.DataController.Filter.EndUpdate;
  end;

  SaveGridtoRegistry(tvSummary);
  SaveGridtoRegistry(tvDetails);

  qrySummary.Close;
  qrySummary.Open;

  qryDetails.Close;
  qryDetails.Open;
end;

procedure TfrmContractAmendments.tvDetailsDblClick(Sender: TObject);
var
  frmContractAmendmentDEF: TfrmContractAmendmentDEF;
  iRecordID: integer;
  sProjectID: String;
begin
  if tvDetails.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvDetails.Controller.SelectedRecords[0].RecordIndex;
  sProjectID := VarToStr(tvDetails.DataController.GetValue(iRecordID, tvDetailsProjectID.Index));

  frmContractAmendmentDEF := TfrmContractAmendmentDEF.Create(self);
  try
    frmContractAmendmentDEF.ProjectID := StrToIntDef(sProjectID,0);
    frmContractAmendmentDEF.UserID := FUserID;
    frmContractAmendmentDEF.ShowModal;
  finally
    frmContractAmendmentDEF.Release;
    qrySummary.Close;
    qrySummary.Open;
    qryDetails.Close;
    qryDetails.Open;
  end;
end;

procedure TfrmContractAmendments.tvSummaryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmContractAmendments.tvSummaryDblClick(Sender: TObject);
var
  frmContractAmendmentDEF: TfrmContractAmendmentDEF;
  iRecordID: integer;
  sProjectID: String;
begin
  if tvSummary.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvSummary.Controller.SelectedRecords[0].RecordIndex;
  sProjectID := VarToStr(tvSummary.DataController.GetValue(iRecordID, tvSummaryID.Index));

  frmContractAmendmentDEF := TfrmContractAmendmentDEF.Create(self);
  try
    frmContractAmendmentDEF.ProjectID := StrToIntDef(sProjectID,0);
    frmContractAmendmentDEF.UserID := FUserID;
    frmContractAmendmentDEF.ShowModal;
  finally
    frmContractAmendmentDEF.Release;
    qrySummary.Close;
    qrySummary.Open;
    qryDetails.Close;
    qryDetails.Open;
  end;
end;

procedure TfrmContractAmendments.tvSummaryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
