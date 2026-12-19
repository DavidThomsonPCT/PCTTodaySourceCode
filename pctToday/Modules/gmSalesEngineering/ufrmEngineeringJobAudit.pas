unit ufrmEngineeringJobAudit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxCalendar, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, Vcl.ExtCtrls, Data.Win.ADODB, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmEngineeringJobAudit = class(TForm)
    qryJobAudit: TADODataSet;
    dsJobAudit: TDataSource;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    tvAudit: TcxGridDBTableView;
    lvAudit: TcxGridLevel;
    grdAudit: TcxGrid;
    tvAuditJobID: TcxGridDBColumn;
    tvAuditJobNum: TcxGridDBColumn;
    tvAuditPart: TcxGridDBColumn;
    tvAuditContractor: TcxGridDBColumn;
    tvAuditJob_Name: TcxGridDBColumn;
    tvAuditSales_Initial: TcxGridDBColumn;
    tvAuditFinalized_Sales: TcxGridDBColumn;
    tvAuditAudit: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvAuditCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvAuditEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEngineeringJobAudit: TfrmEngineeringJobAudit;

implementation

{$R *.dfm}

uses udmSalesEngineering;

procedure TfrmEngineeringJobAudit.FormShow(Sender: TObject);
begin
  qryJobAudit.Close;
  qryJobAudit.Open;
  btnExpandAll.Click;
end;

procedure TfrmEngineeringJobAudit.tvAuditCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmEngineeringJobAudit.tvAuditEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
