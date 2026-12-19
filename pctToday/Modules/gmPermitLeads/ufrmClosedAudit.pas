unit ufrmClosedAudit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, Data.Win.ADODB, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, cxCurrencyEdit,
  cxTextEdit, cxCalendar, Vcl.StdCtrls, dxBarBuiltInMenu, cxGridCustomPopupMenu,
  cxGridPopupMenu;

type
  TfrmClosedAudit = class(TForm)
    Panel1: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    qryClosed: TADODataSet;
    dsClosed: TDataSource;
    tlbrButtons: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    Separator1: TToolButton;
    btnPrint: TToolButton;
    btnPrintPreview: TToolButton;
    btnPageSetup: TPCTPageSetup;
    Separator2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton1: TToolButton;
    btnExportToExcel: TToolButton;
    btnDateRange: TToolButton;
    ToolButton2: TToolButton;
    lblDateRange: TLabel;
    cxGrid1DBTableView1ID: TcxGridDBColumn;
    cxGrid1DBTableView1ContractorID: TcxGridDBColumn;
    cxGrid1DBTableView1PermitContractor: TcxGridDBColumn;
    cxGrid1DBTableView1ProposedWork: TcxGridDBColumn;
    cxGrid1DBTableView1WorkIncludes: TcxGridDBColumn;
    cxGrid1DBTableView1ClosedBy: TcxGridDBColumn;
    cxGrid1DBTableView1AccountManagerID: TcxGridDBColumn;
    cxGrid1DBTableView1ClosedDate: TcxGridDBColumn;
    cxGrid1DBTableView1PCTContractor: TcxGridDBColumn;
    cxGrid1DBTableView1Description: TcxGridDBColumn;
    cxGrid1DBTableView1JobNum: TcxGridDBColumn;
    cxGrid1DBTableView1CabinetJobStage: TcxGridDBColumn;
    cxGrid1DBTableView1Last3YearsFinalized: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    procedure cxGrid1DBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
  private
    { Private declarations }
    DateBeginning, DateEnding: TDateTime;
    procedure GetPermits;
  public
    { Public declarations }
  end;

var
  frmClosedAudit: TfrmClosedAudit;

implementation

{$R *.dfm}

uses udmJobLeads, ufrmPermitsDateRange;

procedure TfrmClosedAudit.btnDateRangeClick(Sender: TObject);
var
  frmPermitsDateRange : TfrmPermitsDateRange;
begin
  inherited;
  DateEnding := Date;
  DateBeginning := DateEnding - 365;
  frmPermitsDateRange := TfrmPermitsDateRange.Create(Self);
  try
    frmPermitsDateRange.Top:= btnDateRange.Top + 20;
    frmPermitsDateRange.Left:= btnDateRange.Left + btnDateRange.Width;
    frmPermitsDateRange.StartDate := DateBeginning;
    frmPermitsDateRange.EndDate := DateEnding;

    if frmPermitsDateRange.ShowModal = mrOK then
    begin
      DateBeginning := frmPermitsDateRange.StartDate;
      DateEnding    := frmPermitsDateRange.EndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    end;
  finally
    frmPermitsDateRange.Release;
  end;
  GetPermits;
end;

procedure TfrmClosedAudit.cxGrid1DBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmClosedAudit.FormShow(Sender: TObject);
begin
  DateEnding := Date;
  DateBeginning := DateEnding - 365;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
  GetPermits;
end;

procedure TfrmClosedAudit.GetPermits;
begin
  qryClosed.Close;
  qryClosed.Parameters.ParamByName('StartDate').Value := DateBeginning;
  qryClosed.Parameters.ParamByName('EndDate').Value := DateEnding;
  qryClosed.Open;
end;

end.
