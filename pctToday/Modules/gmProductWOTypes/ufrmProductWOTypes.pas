unit ufrmProductWOTypes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxDropDownEdit;

type
  TfrmProductWOTypes = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvProductWOTypes: TcxGridDBTableView;
    lvProductWOTypes: TcxGridLevel;
    grdProductWOTypes: TcxGrid;
    qryWOTypes: TADODataSet;
    dsWOTypes: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    tvProductWOTypesID: TcxGridDBColumn;
    tvProductWOTypesDescription: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvProductWOTypesDblClick(Sender: TObject);
    procedure tvProductWOTypesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductWOTypesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetSplitReasonData;
  public
    { Public declarations }
  end;

var
  frmProductWOTypes: TfrmProductWOTypes;

implementation

uses uGasBinder, udmProductWOTypes, ufrmProductWOTypeDEF, uGridOperations;

{$R *.dfm}

procedure TfrmProductWOTypes.btnNewClick(Sender: TObject);
var
  frmProductWOTypeDEF : TfrmProductWOTypeDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProductWOTypeDEF := TfrmProductWOTypeDEF.Create(self);
  try
    frmProductWOTypeDEF.ID := 0;
    frmProductWOTypeDEF.UserID := gasBinder.UserID;
    frmProductWOTypeDEF.ShowModal;
  finally
    frmProductWOTypeDEF.Release;
    GetSplitReasonData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductWOTypes.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmProductWOTypes.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvProductWOTypes);
  GetSplitReasonData;
end;

procedure TfrmProductWOTypes.GetSplitReasonData;
begin
  qryWOTypes.Close;
  qryWOTypes.Open;
end;

procedure TfrmProductWOTypes.tvProductWOTypesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductWOTypes.tvProductWOTypesDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmProductWOTypeDEF : TfrmProductWOTypeDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvProductWOTypes.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvProductWOTypes.DataController.GetValue(iRecordID, tvProductWOTypesID.Index));

  frmProductWOTypeDEF := TfrmProductWOTypeDEF.Create(self);
  try
    frmProductWOTypeDEF.ID := StrToIntDef(sID,0);
    frmProductWOTypeDEF.UserID := gasBinder.UserID;
    frmProductWOTypeDEF.ShowModal;
  finally
    frmProductWOTypeDEF.Release;
    GetSplitReasonData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductWOTypes.tvProductWOTypesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


