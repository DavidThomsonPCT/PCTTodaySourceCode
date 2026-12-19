unit ufrmNRT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, PCTPrintPreview,
  PCTPrint, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmNRT = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    gvNRT: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvNRTID: TcxGridDBColumn;
    gvNRTStage: TcxGridDBColumn;
    gvNRTStep: TcxGridDBColumn;
    gvNRTName: TcxGridDBColumn;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmNRT: TfrmNRT;

implementation
uses udmProdSchedule, ufrmProdSchedule;

{$R *.dfm}

procedure TfrmNRT.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;

end;

procedure TfrmNRT.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmProdSchedule.qryNRT do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Production_Reference ');
    Open;
  end;
end;

end.
