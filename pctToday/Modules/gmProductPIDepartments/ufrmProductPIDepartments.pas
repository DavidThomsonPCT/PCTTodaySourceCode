unit ufrmProductPIDepartments;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmProductPIDepartments = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvProductPIDepartments: TcxGridDBTableView;
    lvProductPIDepartments: TcxGridLevel;
    grdProductPIDepartments: TcxGrid;
    dsProductPIDepartments: TDataSource;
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
    qryProductPIDepartments: TFDQuery;
    tvProductPIDepartmentsDeptID: TcxGridDBColumn;
    tvProductPIDepartmentsMainDepartment: TcxGridDBColumn;
    tvProductPIDepartmentsSubDeptID: TcxGridDBColumn;
    tvProductPIDepartmentsSubDepartment: TcxGridDBColumn;
    tvProductPIDepartmentsKeyField: TcxGridDBColumn;
    tvProductPIDepartmentsUsed: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvProductPIDepartmentsDblClick(Sender: TObject);
    procedure tvProductPIDepartmentsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductPIDepartmentsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetProductPIDepartments;
  public
    { Public declarations }
  end;

var
  frmProductPIDepartments: TfrmProductPIDepartments;

implementation

uses uGasBinder, udmProductPIDepartments, ufrmProductPIDepartmentsDEF, uGridOperations;

{$R *.dfm}

procedure TfrmProductPIDepartments.btnNewClick(Sender: TObject);
var
  frmProductPIDepartmentsDEF : TfrmProductPIDepartmentsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProductPIDepartmentsDEF := TfrmProductPIDepartmentsDEF.Create(self);
  try
    frmProductPIDepartmentsDEF.ShowModal;
  finally
    frmProductPIDepartmentsDEF.Release;
    GetProductPIDepartments;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductPIDepartments.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;
end;

procedure TfrmProductPIDepartments.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvProductPIDepartments);
  GetProductPIDepartments;
end;

procedure TfrmProductPIDepartments.GetProductPIDepartments;
begin
  qryProductPIDepartments.Close;
  qryProductPIDepartments.Open;
end;

procedure TfrmProductPIDepartments.tvProductPIDepartmentsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductPIDepartments.tvProductPIDepartmentsDblClick(Sender: TObject);
var
  frmProductPIDepartmentsDEF : TfrmProductPIDepartmentsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProductPIDepartmentsDEF := TfrmProductPIDepartmentsDEF.Create(self);
  try
    frmProductPIDepartmentsDEF.ShowModal;
  finally
    frmProductPIDepartmentsDEF.Release;
    GetProductPIDepartments;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductPIDepartments.tvProductPIDepartmentsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


