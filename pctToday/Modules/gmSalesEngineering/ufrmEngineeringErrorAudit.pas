unit ufrmEngineeringErrorAudit;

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
  TfrmEngineeringErrorAudit = class(TForm)
    qryErrorAudit: TADODataSet;
    dsErrorAudit: TDataSource;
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
    tvAuditErrorID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEngineeringErrorAudit: TfrmEngineeringErrorAudit;

implementation

{$R *.dfm}

uses udmSalesEngineering;

procedure TfrmEngineeringErrorAudit.FormShow(Sender: TObject);
begin
  qryErrorAudit.Close;
  qryErrorAudit.Open;
  btnExpandAll.Click;
end;

end.
