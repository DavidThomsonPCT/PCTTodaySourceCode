unit ufrmAuditedFields;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxGDIPlusClasses, cxImage,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, Data.Win.ADODB,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, PCTExpandAll,
  PCTCollapseAll, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.StrUtils;

type
  TfrmAuditedFields = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExportToExcel: TToolButton;
    tvAudit: TcxGridDBTableView;
    lvAudit: TcxGridLevel;
    grdAudit: TcxGrid;
    dsAuditedFields: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    styFinalize: TcxStyle;
    styLotStatus: TcxStyle;
    stySelectionsProcess: TcxStyle;
    styDelivery: TcxStyle;
    datAuditedFields: TADODataSet;
    tvAuditID: TcxGridDBColumn;
    tvAuditAuditTab: TcxGridDBColumn;
    tvAuditResponsibility: TcxGridDBColumn;
    tvAuditAuditedField: TcxGridDBColumn;
    tvAuditOccurance: TcxGridDBColumn;
    tvAuditAuditType: TcxGridDBColumn;
    tvAuditAuditStartDate: TcxGridDBColumn;
    tvAuditAuditEnds: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvAuditCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvAuditEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FAuditTab: String;
    { Private declarations }
  public
    { Public declarations }
    property AuditTab: String read FAuditTab write FAuditTab;
  end;

var
  frmAuditedFields: TfrmAuditedFields;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmAuditedFields.FormShow(Sender: TObject);
begin
  tvAudit.DataController.Filter.BeginUpdate;
  try
    tvAudit.DataController.Filter.Root.Clear;
    tvAudit.DataController.Filter.Root.AddItem(tvAuditAuditTab, foEqual, FAuditTab,FAuditTab);
  finally
    tvAudit.DataController.Filter.Active := True;
    tvAudit.DataController.Filter.EndUpdate;
  end;

  datAuditedFields.Close;
  datAuditedFields.Open;
end;

procedure TfrmAuditedFields.tvAuditCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmAuditedFields.tvAuditEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
