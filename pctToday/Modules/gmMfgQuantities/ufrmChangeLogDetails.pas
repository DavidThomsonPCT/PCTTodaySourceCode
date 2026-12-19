unit ufrmChangeLogDetails;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ComCtrls,
  ToolWin, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, dxSkinsCore, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxSkinscxPCPainter,
  Grids, cxPC, cxCurrencyEdit, uGridOperations, ADODB, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers;

type
  TfrmChangeLogDetails = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    lv: TcxGridLevel;
    grd: TcxGrid;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxTabControl1: TcxTabControl;
    StringGrid1: TStringGrid;
    tv: TcxGridDBTableView;
    adoChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvJobID: TcxGridDBColumn;
    tvDepartment: TcxGridDBColumn;
    tvWorkcell: TcxGridDBColumn;
    tvTask: TcxGridDBColumn;
    tvDescription: TcxGridDBColumn;
    tvOldValue: TcxGridDBColumn;
    tvNewValue: TcxGridDBColumn;
    tvDifference: TcxGridDBColumn;
    tvLoggedInBy: TcxGridDBColumn;
    tvLoggedInDate: TcxGridDBColumn;
    tvStaticLaborRate: TcxGridDBColumn;
    tvTaskCompleteDate: TcxGridDBColumn;
    tvProdBaseline: TcxGridDBColumn;
    tvProdBaselineHrs: TcxGridDBColumn;
    tvLaborID: TcxGridDBColumn;
    tvManufID: TcxGridDBColumn;
    tvID: TcxGridDBColumn;
    tvSchedule: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FLaborID: integer;
    FJobID: integer;
    procedure SetLaborID(const Value: integer);
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property LaborID: integer read FLaborID write SetLaborID;
  end;

var
  frmChangeLogDetails: TfrmChangeLogDetails;

implementation

uses udmManufQuantities;

{$R *.dfm}

procedure TfrmChangeLogDetails.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmChangeLogDetails.FormShow(Sender: TObject);
begin
  inherited;
  adoChangeLog.Close;
  adoChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
  adoChangeLog.Open;
  SaveGridToRegistry(tv);
//
//  if FLaborID <> 0 then
//  begin
//    tv.DataController.Filter.BeginUpdate;
//    try
//      tv.DataController.Filter.Root.Clear;
//      tv.DataController.Filter.Root.AddItem
//        (tvLaborID, foEqual, IntToStr(FLaborID), IntToStr(FLaborID));
//    finally
//      tv.DataController.Filter.Active := True;
//      tv.DataController.Filter.EndUpdate;
//    end;
//  end;
end;

procedure TfrmChangeLogDetails.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmChangeLogDetails.SetLaborID(const Value: integer);
begin
  FLaborID := Value;
end;

procedure TfrmChangeLogDetails.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
