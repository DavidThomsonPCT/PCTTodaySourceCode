unit ufrmPermitHistory;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  ExtCtrls, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxMemo, cxCalendar, cxCurrencyEdit,
  strUtils, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmPermitHistory = class(TPCTSecureForm)
    tvPermitHistory: TcxGridDBTableView;
    lvPermitHistory: TcxGridLevel;
    grdPermitHistory: TcxGrid;
    tvPermitHistoryID: TcxGridDBColumn;
    tvPermitHistoryLoginDate: TcxGridDBColumn;
    tvPermitHistoryLoginBy: TcxGridDBColumn;
    tvPermitHistoryOriginalFileName: TcxGridDBColumn;
    tvPermitHistoryReportDate: TcxGridDBColumn;
    tvPermitHistoryCounty: TcxGridDBColumn;
    tvPermitHistoryBuildingDept: TcxGridDBColumn;
    tvPermitHistoryProposedWork: TcxGridDBColumn;
    tvPermitHistoryWorkIncludes: TcxGridDBColumn;
    tvPermitHistoryWorkValuation: TcxGridDBColumn;
    tvPermitHistoryPermitStatus: TcxGridDBColumn;
    tvPermitHistoryDateApplied: TcxGridDBColumn;
    tvPermitHistoryDatePermitIssued: TcxGridDBColumn;
    tvPermitHistorySiteStreetNumber: TcxGridDBColumn;
    tvPermitHistorySiteStreetName: TcxGridDBColumn;
    tvPermitHistorySiteCity: TcxGridDBColumn;
    tvPermitHistorySiteState: TcxGridDBColumn;
    tvPermitHistorySiteZip: TcxGridDBColumn;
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
    tvPermitHistoryArchitectStreetName: TcxGridDBColumn;
    tvPermitHistoryArchitectCity: TcxGridDBColumn;
    tvPermitHistoryArchitectState: TcxGridDBColumn;
    tvPermitHistoryArchitectZip: TcxGridDBColumn;
    tvPermitHistoryArchitectPhone: TcxGridDBColumn;
    tvPermitHistoryLastChangeDate: TcxGridDBColumn;
    tvPermitHistoryLastChangeBy: TcxGridDBColumn;
    tvPermitHistoryComments: TcxGridDBColumn;
    tvPermitHistorySalesRep: TcxGridDBColumn;
    tvPermitHistoryNextFollowupDate: TcxGridDBColumn;
    tvPermitHistoryClosedDate: TcxGridDBColumn;
    tvPermitHistoryJobNumPart: TcxGridDBColumn;
    tvPermitHistoryClosedComments: TcxGridDBColumn;
    tvPermitHistoryContractorID: TcxGridDBColumn;
    tvPermitHistoryLinkedJobID: TcxGridDBColumn;
    tvPermitHistoryPermitRanking: TcxGridDBColumn;
    tvPermitHistoryClosedReason: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPermitHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPermitHistoryOwnerPhoneGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure mitmAboutClick(Sender: TObject);
    procedure tvPermitHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPermitHistoryDblClick(Sender: TObject);
  private
    FContractorID: integer;
    procedure SetContractorID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    sContractorName: String;
    property ContractorID: integer read FContractorID write SetContractorID;
  end;

var
  frmPermitHistory: TfrmPermitHistory;

implementation
uses ufrmLeadsMgt, udmJobLeads, ufrmAbout, ufrmPermitClosed;
{$R *.dfm}

procedure TfrmPermitHistory.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
end;

procedure TfrmPermitHistory.FormShow(Sender: TObject);
begin
  inherited;
  Caption := 'Permit History for ' + sContractorName;
  
  with dmJobLeads.qryPermitHistory do
  begin
    sql.clear;
    if FContractorID > 0 then
    sql.add(
      'SELECT '+
      '  P.* '+
      '  ,CASE '+
      '    WHEN LEN(Part) > 0 THEN CAST(JD.JobNum AS VARCHAR(20)) + ''-'' + CAST(JD.Part AS VARCHAR(10)) '+
      '   ELSE CAST(JD.JobNum AS VARCHAR(20)) '+
      '   END AS JobNumPart '+
      '  ,CASE '+
      '    WHEN (NewRemodel = ''New'') AND ISNULL(WorkValuation, 0) > 2000000 THEN ''1'' '+
      '    WHEN (NewRemodel = ''New'') AND ISNULL(WorkValuation, 0) BETWEEN 1500000 AND 2000000 THEN ''2'' '+
      '    WHEN (NewRemodel = ''New'') AND ISNULL(WorkValuation, 0) BETWEEN 600000 AND 1499999 THEN ''3'' '+
      '    WHEN (NewRemodel = ''New'') AND ISNULL(WorkValuation, 0) < 600000 THEN ''4'' '+
      '    WHEN (NewRemodel = ''Remodel'') AND ISNULL(WorkValuation, 0) > 1000000 THEN ''1'' '+
      '    WHEN (NewRemodel = ''Remodel'') AND ISNULL(WorkValuation, 0) BETWEEN 600000 AND 1000000 THEN ''2'' '+
      '    WHEN (NewRemodel = ''Remodel'') AND ISNULL(WorkValuation, 0) BETWEEN 200000 AND 599999 THEN ''3'' '+
      '    WHEN (NewRemodel = ''Remodel'') AND ISNULL(WorkValuation, 0) < 200000 THEN ''4'' '+
      '    END AS PermitRanking '+
      '	,PCR.Description AS ClosedReason '+
      'FROM Permits P '+
      '  LEFT OUTER JOIN mpcs.dbo.PCJobData JD ON JD.ID = P.LinkedJobID '+
      '	 LEFT OUTER JOIN PermitClosedReason PCR ON PCR.PermitClosedReasonID = ClosedReasonID '+
      'WHERE P.ContractorID = '+ IntToStr(ContractorID)
      )
    else
      sql.add('SELECT * from Permits where ContractorName = ''' + sContractorName + '''');

    sql.add('ORDER BY ReportDate DESC');
    Open;
  end;
end;

procedure TfrmPermitHistory.tvPermitHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
      ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPermitHistory.tvPermitHistoryDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmPermitClosed: TfrmPermitClosed;
begin
  inherited;
  if tvPermitHistory.Controller.SelectedRecordCount < 1 then exit;

  frmPermitClosed := TfrmPermitClosed.Create(Self);

  iRecordID := tvPermitHistory.Controller.SelectedRecords[0].RecordIndex;

  frmPermitClosed.ContractorID := Self.FContractorID;
  frmPermitClosed.PermitID := tvPermitHistory.DataController.GetValue(iRecordID, tvPermitHistoryID.Index);
  frmPermitClosed.ShowModal;
  frmPermitClosed.Free;
  dmJobLeads.qryPermitHistory.Close;
  dmJobLeads.qryPermitHistory.Open;
end;

procedure TfrmPermitHistory.tvPermitHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmPermitHistory.tvPermitHistoryOwnerPhoneGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  sOrigText: String;
begin
  inherited;
  sOrigText:= AText;
  if sOrigText = '' then
    exit;

  Atext:= ('(' + LeftStr(sOrigText, 3) + ') ' + MidStr(sOrigText, 4, 3) + '-' +
          MidStr(sOrigText, 7, 4) + ' ' + RightStr(sOrigText, Length(sOrigText) - 10));  
end;

procedure TfrmPermitHistory.mitmAboutClick(Sender: TObject);
begin
  inherited;
  frmLeadsMgt.mitmAboutClick(Self);
end;

procedure TfrmPermitHistory.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

end.
