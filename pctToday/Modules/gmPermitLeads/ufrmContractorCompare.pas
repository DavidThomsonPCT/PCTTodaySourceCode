unit ufrmContractorCompare;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxTextEdit, cxDBEdit, Data.Win.ADODB, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ExtCtrls, Vcl.StdCtrls, cxButtonEdit, System.UITypes,
  cxCalendar, ShellAPI;

type
  TfrmContractorCompare = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryPCTContractor: TADODataSet;
    qryPermitHistory: TADODataSet;
    dsPCTContractor: TDataSource;
    dsPermitHistory: TDataSource;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit11: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    Label11: TLabel;
    cmdResetContractorID: TADOCommand;
    btnUnassign: TButton;
    btnSearchlicense: TButton;
    qryCSLB: TADODataSet;
    grdPermitHistory: TcxGrid;
    tvPermitHistory: TcxGridDBTableView;
    tvPermitHistoryID: TcxGridDBColumn;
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
    tvPermitHistoryPossibleJobMatches: TcxGridDBColumn;
    tvPermitHistoryLinkedCount: TcxGridDBColumn;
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
    tvPermitHistoryLoginDate: TcxGridDBColumn;
    tvPermitHistoryLoginBy: TcxGridDBColumn;
    tvPermitHistoryOriginalFileName: TcxGridDBColumn;
    lvPermitsHistory: TcxGridLevel;
    tvPermitHistoryLicense: TcxGridDBColumn;
    procedure tvPermitHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPermitHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnUnassignClick(Sender: TObject);
    procedure btnSearchlicenseClick(Sender: TObject);
  private
    { Private declarations }
    FContractorID: integer;
    FPermitContractor: String;
    procedure SetContractID(const Value: integer);
    procedure SetPermitContractor(const Value: String);
    function GetLicenseSite(): String;
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractID;
    property PermitContractor: String read FPermitContractor write SetPermitContractor;
  end;

var
  frmContractorCompare: TfrmContractorCompare;

implementation

{$R *.dfm}

uses udmJobLeads;

procedure TfrmContractorCompare.btnSearchlicenseClick(Sender: TObject);
var
  WebSiteUrl: String;
begin
  WebSiteURL  := GetLicenseSite;
  ShellExecute(self.WindowHandle, 'open',
    PChar(WebSiteURL), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmContractorCompare.btnUnassignClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdResetContractorID.Parameters.ParamByName('ContractorName').Value := FPermitContractor;
    cmdResetContractorID.Execute;

    qryPermitHistory.Close;
    qryPermitHistory.Parameters.ParamByName('PermitContractor').Value := FPermitContractor;
    qryPermitHistory.Open;
  end;
end;

procedure TfrmContractorCompare.FormShow(Sender: TObject);
begin
  qryPermitHistory.Close;
  qryPermitHistory.Parameters.ParamByName('PermitContractor').Value := FPermitContractor;
  qryPermitHistory.Open;

  qryPCTContractor.Close;
  qryPCTContractor.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryPCTContractor.Open;
end;

function TfrmContractorCompare.GetLicenseSite: String;
begin
  Result := '';
  qryCSLB.Close;
  qryCSLB.Open;
  if (qryCSLB.RecordCount = 1) and (Length(qrycslb.FieldByName('Value').AsString) > 0) then
    Result := qrycslb.FieldByName('Value').AsString;
  qryCSLB.Close;
end;

procedure TfrmContractorCompare.SetContractID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmContractorCompare.SetPermitContractor(const Value: String);
begin
  FPermitContractor := Value;
end;

procedure TfrmContractorCompare.tvPermitHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractorCompare.tvPermitHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
