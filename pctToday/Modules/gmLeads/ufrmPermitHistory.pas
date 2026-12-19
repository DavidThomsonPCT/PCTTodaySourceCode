unit ufrmPermitHistory;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.Win.ADODB;

type
  TfrmPermitHistory = class(TForm)
    pnlPermitHistory: TJvCaptionPanel;
    grdPermitHistory: TcxGrid;
    tvPermitHistory: TcxGridDBTableView;
    tvPermitHistoryReportDate: TcxGridDBColumn;
    tvPermitHistoryWorkValuation: TcxGridDBColumn;
    tvPermitHistoryProposedWork: TcxGridDBColumn;
    tvPermitHistoryWorkIncludes: TcxGridDBColumn;
    tvPermitHistoryPermitRanking: TcxGridDBColumn;
    tvPermitHistorySiteStreetNumber: TcxGridDBColumn;
    tvPermitHistorySiteStreetName: TcxGridDBColumn;
    tvPermitHistorySiteCity: TcxGridDBColumn;
    tvPermitHistorySiteZip: TcxGridDBColumn;
    tvPermitHistoryCounty: TcxGridDBColumn;
    tvPermitHistoryBuildingDept: TcxGridDBColumn;
    tvPermitHistoryPermitStatus: TcxGridDBColumn;
    tvPermitHistoryDateApplied: TcxGridDBColumn;
    tvPermitHistoryDatePermitIssued: TcxGridDBColumn;
    tvPermitHistorySiteState: TcxGridDBColumn;
    tvPermitHistoryOwnerFirstName: TcxGridDBColumn;
    tvPermitHistoryOwnerLastName: TcxGridDBColumn;
    tvPermitHistoryOwnerStreetNumber: TcxGridDBColumn;
    tvPermitHistoryOwnerStreetName: TcxGridDBColumn;
    tvPermitHistoryOwnerCity: TcxGridDBColumn;
    tvPermitHistoryOwnerState: TcxGridDBColumn;
    tvPermitHistoryOwnerZip: TcxGridDBColumn;
    tvPermitHistoryOwnerPhone: TcxGridDBColumn;
    tvPermitHistoryContractorName: TcxGridDBColumn;
    tvPermitHistoryContractorStreetNumber: TcxGridDBColumn;
    tvPermitHistoryContractorStreetName: TcxGridDBColumn;
    tvPermitHistoryContractorCity: TcxGridDBColumn;
    tvPermitHistoryContractorState: TcxGridDBColumn;
    tvPermitHistoryContractorZip: TcxGridDBColumn;
    tvPermitHistoryContractorPhone: TcxGridDBColumn;
    tvPermitHistoryArchitect: TcxGridDBColumn;
    tvPermitHistoryArchitectStreetNumber: TcxGridDBColumn;
    tvPermitHistoryArchitectCity: TcxGridDBColumn;
    tvPermitHistoryArchitectStreetName: TcxGridDBColumn;
    tvPermitHistoryArchitectState: TcxGridDBColumn;
    tvPermitHistoryArchitectZip: TcxGridDBColumn;
    tvPermitHistoryArchitectPhone: TcxGridDBColumn;
    tvPermitHistoryComments: TcxGridDBColumn;
    tvPermitHistorySalesRep: TcxGridDBColumn;
    tvPermitHistoryNextFollowupDate: TcxGridDBColumn;
    tvPermitHistoryLinkedJobID: TcxGridDBColumn;
    tvPermitHistoryJobNumPart: TcxGridDBColumn;
    tvPermitHistoryClosedDate: TcxGridDBColumn;
    tvPermitHistoryClosedReason: TcxGridDBColumn;
    tvPermitHistoryClosedComments: TcxGridDBColumn;
    tvPermitHistoryClosedBy: TcxGridDBColumn;
    tvPermitHistoryLastChangeDate: TcxGridDBColumn;
    tvPermitHistoryLastChangeBy: TcxGridDBColumn;
    tvPermitHistoryID: TcxGridDBColumn;
    tvPermitHistoryLoginDate: TcxGridDBColumn;
    tvPermitHistoryLoginBy: TcxGridDBColumn;
    tvPermitHistoryOriginalFileName: TcxGridDBColumn;
    lvPermitsHistory: TcxGridLevel;
    tvPermitHistoryPossibleJobMatches: TcxGridDBColumn;
    dsPermitHistory: TDataSource;
    qryPermitHistory: TADODataSet;
    tvPermitHistoryLinkedCount: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvPermitHistoryDblClick(Sender: TObject);
    procedure tvPermitHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPermitHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FCompanyName: String;
    FUserID: String;
    FContractorID: integer;
    procedure SetCompanyName(const Value: String);
    procedure SetUserID(const Value: String);
    procedure SetContractorID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property CompanyName: String read FCompanyName write SetCompanyName;
    property ContractorID: integer read FContractorID write SetContractorID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmPermitHistory: TfrmPermitHistory;

implementation

{$R *.dfm}

uses udmLeads, ufrmJobActivity, ufrmPossibleJobMatches;

procedure TfrmPermitHistory.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  Screen.Cursor := crSQLWait;
  qryPermitHistory.Close;
  qryPermitHistory.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryPermitHistory.Open;

  pnlPermitHistory.Caption := 'Permit History for ''' + FCompanyName + '''';

  with tvPermitHistory.DataController.Filter do
  begin
    try
      BeginUpdate;
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvPermitHistoryClosedDate, foEqual, null, 'Blanks');
      Root.AddItem(tvPermitHistoryClosedDate, foEqual, null, 'Blanks');

      tvPermitHistory.DataController.Filter.BeginUpdate;
      try
        AItemList := tvPermitHistory.DataController.Filter.Root.AddItemList(fboOr);
        AItemList.AddItem(tvPermitHistoryPermitRanking, foEqual, '1','1');
        AItemList.AddItem(tvPermitHistoryPermitRanking, foEqual, '2','2');
      finally
        tvPermitHistory.DataController.Filter.Active := True;
        tvPermitHistory.DataController.Filter.EndUpdate;
      end;
      Active := True;
    finally
      EndUpdate;
    end;

  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPermitHistory.tvPermitHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPermitHistory.tvPermitHistoryDblClick(Sender: TObject);
var
  iRecordID : Integer;
//  frmJobActivity: TfrmJobActivity;
//  frmPossibleJobMatches: TfrmPossibleJobMatches;
begin
  if tvPermitHistory.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvPermitHistory.Controller.SelectedRecords[0].RecordIndex;

//  frmPossibleJobMatches := TfrmPossibleJobMatches.Create(Self);
  if frmPossibleJobMatches = nil then
    Application.CreateForm(TfrmPossibleJobMatches, frmPossibleJobMatches);
  try
    frmPossibleJobMatches.PermitID := tvPermitHistory.DataController.GetValue(iRecordID, tvPermitHistoryID.Index);
    frmPossibleJobMatches.UserID := FUserID;
    frmPossibleJobMatches.Show;
  finally
//    frmPossibleJobMatches.Release;
  end;
  dmLeads.qryPermitHistory.Close;
  dmLeads.qryPermitHistory.Open;
end;

procedure TfrmPermitHistory.tvPermitHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPermitHistory.SetCompanyName(const Value: String);
begin
  FCompanyName := Value;
end;

procedure TfrmPermitHistory.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmPermitHistory.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
