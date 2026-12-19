unit ufrmAffectedLots;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, cxButtons, cxContainer, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxLabel;

type
  TfrmAffectedLots = class(TForm)
    tvLots: TcxGridDBTableView;
    lvLots: TcxGridLevel;
    grdLots: TcxGrid;
    dsLots: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryLots: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvLotsEditID: TcxGridDBColumn;
    tvLotsPlanID: TcxGridDBColumn;
    tvLotsJobNum: TcxGridDBColumn;
    tvLotsPart: TcxGridDBColumn;
    tvLotsLot_Num: TcxGridDBColumn;
    tvLotsPlan: TcxGridDBColumn;
    tvLotsPCONumber: TcxGridDBColumn;
    tvLotsStage: TcxGridDBColumn;
    tvLotsArchitecturalLayout: TcxGridDBColumn;
    tvLotsJobID: TcxGridDBColumn;
    datEdit: TFDQuery;
    dsEdit: TDataSource;
    cxLabel1: TcxLabel;
    edtReviewedDate: TcxDBDateEdit;
    cxLabel2: TcxLabel;
    edtReviewedBy: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure tvLotsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLotsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtReviewedDatePropertiesChange(Sender: TObject);
  private
    FEditID: integer;
    FLayout: string;
    FUserID: string;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
    property EditID: integer read FEditID write FEditID;
    property Layout: string read FLayout write FLayout;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmAffectedLots: TfrmAffectedLots;

implementation

uses uGasBinder, uGridOperations, udmMasterCabinetFileEdits;

{$R *.dfm}

procedure TfrmAffectedLots.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdLots, False, True, True, 'xls');
  end;
end;

procedure TfrmAffectedLots.edtReviewedDatePropertiesChange(Sender: TObject);
begin
  if datEdit.State in dsEditModes then
  begin
    if Length(VarToStr(edtReviewedDate.EditingValue)) <> 0 then
    begin
      edtReviewedBy.Text := FUserID;
    end
    else
    begin
      edtReviewedBy.Clear;
    end;
  end;
end;

procedure TfrmAffectedLots.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datEdit.State in dsEditModes then datEdit.Post;
end;

procedure TfrmAffectedLots.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmAffectedLots.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvLots);
  GetData;
  ToolBar1.Setfocus;
end;

procedure TfrmAffectedLots.GetData;
begin
  qryLots.Close;
  qryLots.ParamByName('EditID').AsInteger := FEditID;
  qryLots.ParamByName('Layout').AsString := FLayout;
  qryLots.Open();

  datEdit.Close;
  datEdit.ParamByName('ID').AsInteger := FEditID;
  datEdit.Open();

  btnExpandAll.Click;
end;

procedure TfrmAffectedLots.tvLotsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAffectedLots.tvLotsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.


