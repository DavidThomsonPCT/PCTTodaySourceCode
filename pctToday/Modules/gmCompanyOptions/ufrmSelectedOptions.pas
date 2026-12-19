unit ufrmSelectedOptions;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, Vcl.ExtCtrls, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridExportLink, cxCalendar;

type
  TfrmSelectedOptions = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    qrySelectedOptions: TFDQuery;
    dsSelectedOptions: TDataSource;
    tvSelected: TcxGridDBTableView;
    lvSelected: TcxGridLevel;
    grdSelected: TcxGrid;
    tvSelectedJobID: TcxGridDBColumn;
    tvSelectedProjectOptionsPricingProgramID: TcxGridDBColumn;
    tvSelectedPlanID: TcxGridDBColumn;
    tvSelectedProjectOptionsID: TcxGridDBColumn;
    tvSelectedProjectName: TcxGridDBColumn;
    tvSelectedBuilder: TcxGridDBColumn;
    tvSelectedJobNumPart: TcxGridDBColumn;
    tvSelectedLot_Num: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    tvSelectedFinalVersionDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
  private
    FOptionsID: integer;
    { Private declarations }
  public
    { Public declarations }
    property OptionsID: integer read FOptionsID write FOptionsID;
  end;

var
  frmSelectedOptions: TfrmSelectedOptions;

implementation

{$R *.dfm}

uses udmCompanyOptions, uGridOperations;

procedure TfrmSelectedOptions.btnExcelClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdSelected, False, True, True, 'xls');
  end;
end;

procedure TfrmSelectedOptions.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmSelectedOptions.FormShow(Sender: TObject);
begin
  tvSelected.DataController.Filter.BeginUpdate;
  try
    tvSelected.DataController.Filter.Root.Clear;
    tvSelected.DataController.Filter.Root.AddItem
          (tvSelectedFinalVersionDate, foNotEqual, NULL,'Finalized');
  finally
    tvSelected.DataController.Filter.Active := True;
    tvSelected.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvSelected);

  qrySelectedOptions.Close;
  qrySelectedOptions.ParamByName('OptionsID').AsInteger := FOptionsID;
  qrySelectedOptions.Open();
end;

end.
