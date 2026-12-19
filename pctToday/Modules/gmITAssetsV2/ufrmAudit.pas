unit ufrmAudit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxContainer, Vcl.ComCtrls, dxCore,
  cxDateUtils, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.StdCtrls,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, Vcl.ToolWin, System.ImageList, Vcl.ImgList,
  Vcl.ExtCtrls, DateUtils, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxUIAClasses;

type
  TfrmAudit = class(TForm)
    pnlToolbar: TPanel;
    imgList: TImageList;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton3: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnSetup: TPCTPageSetup;
    ToolButton4: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    ToolButton2: TToolButton;
    tvAudit: TcxGridDBTableView;
    lvAudit: TcxGridLevel;
    grdAudit: TcxGrid;
    qryAudit: TFDQuery;
    dsAudit: TDataSource;
    Label1: TLabel;
    dtFrom: TcxDateEdit;
    dtTo: TcxDateEdit;
    tvAuditTransType: TcxGridDBColumn;
    tvAuditTableName: TcxGridDBColumn;
    tvAuditPK: TcxGridDBColumn;
    tvAuditFieldName: TcxGridDBColumn;
    tvAuditOldValue: TcxGridDBColumn;
    tvAuditNewValue: TcxGridDBColumn;
    tvAuditUpdateDate: TcxGridDBColumn;
    tvAuditUserName: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure dtFromPropertiesCloseUp(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure GetAuditData();
  public
    { Public declarations }
  end;

var
  frmAudit: TfrmAudit;

implementation

{$R *.dfm}

uses udmAssets, uGridOperations;

procedure TfrmAudit.dtFromPropertiesCloseUp(Sender: TObject);
begin
  if dtFrom.Date > dtTo.Date then
  else
    GetAuditData;
end;

procedure TfrmAudit.FormShow(Sender: TObject);
begin
  dtFrom.Date := StartOfTheMonth(Now);
  dtTo.Date := EndOfTheMonth(Now);
  GetAuditData;
  SaveGridToRegistry(tvAudit);
end;

procedure TfrmAudit.GetAuditData;
begin
  qryAudit.Close;
  qryAudit.ParamByName('DateFrom').AsDateTime := dtFrom.Date;
  qryAudit.ParamByName('DateTo').AsDateTime := dtTo.Date;
  qryAudit.Open;
end;

end.
