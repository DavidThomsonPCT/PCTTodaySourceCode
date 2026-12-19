unit ufrmErrors;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxPScxDBEditorLnks, dxPSTextLnk,
  dxUIAClasses, System.UITypes;

type
  TfrmErrors = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvErrors: TcxGridDBTableView;
    lvErrors: TcxGridLevel;
    grdErrors: TcxGrid;
    dsErrors: TDataSource;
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
    qryErrors: TFDQuery;
    tvErrorsDeptID: TcxGridDBColumn;
    tvErrorsMainDepartment: TcxGridDBColumn;
    tvErrorsSubDeptID: TcxGridDBColumn;
    tvErrorsSubDepartment: TcxGridDBColumn;
    tvErrorsManager: TcxGridDBColumn;
    tvErrorsMainErrorID: TcxGridDBColumn;
    tvErrorsErrorMain: TcxGridDBColumn;
    tvErrorsKeyField: TcxGridDBColumn;
    tvErrorsUsed: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnMainDepartments: TButton;
    btnSubDepartments: TButton;
    btnProcessSteps: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvErrorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvErrorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnMainDepartmentsClick(Sender: TObject);
    procedure btnSubDepartmentsClick(Sender: TObject);
    procedure btnProcessStepsClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetErrors;
  public
    { Public declarations }
  end;

var
  frmErrors: TfrmErrors;

implementation

uses uGasBinder, udmErrors, ufrmErrorsDEF, uGridOperations, ufrmErrorsMainDepartments,
  ufrmErrorsSubDepartments, ufrmErrorsProcessSteps;

{$R *.dfm}

procedure TfrmErrors.btnMainDepartmentsClick(Sender: TObject);
var
  frmErrorsMainDepartments: TfrmErrorsMainDepartments;
begin
  inherited;
  frmErrorsMainDepartments := TfrmErrorsMainDepartments.Create(Self);
  try
    frmErrorsMainDepartments.UserID := gasBinder.UserID;
    frmErrorsMainDepartments.ShowModal;
  finally
    frmErrorsMainDepartments.Release;
    GetErrors;
  end;
end;

procedure TfrmErrors.btnProcessStepsClick(Sender: TObject);
var
  frmErrorsProcessSteps: TfrmErrorsProcessSteps;
begin
  inherited;
  frmErrorsProcessSteps := TfrmErrorsProcessSteps.Create(Self);
  try
    frmErrorsProcessSteps.UserID := gasBinder.UserID;
    frmErrorsProcessSteps.ShowModal;
  finally
    frmErrorsProcessSteps.Release;
    GetErrors;
  end;
end;

procedure TfrmErrors.btnSubDepartmentsClick(Sender: TObject);
var
  frmErrorsSubDepartments: TfrmErrorsSubDepartments;
begin
  inherited;
  frmErrorsSubDepartments := TfrmErrorsSubDepartments.Create(Self);
  try
    frmErrorsSubDepartments.UserID := gasBinder.UserID;
    frmErrorsSubDepartments.ShowModal;
  finally
    frmErrorsSubDepartments.Release;
    GetErrors;
  end;
end;

procedure TfrmErrors.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;
end;

procedure TfrmErrors.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvErrors);
  GetErrors;
end;

procedure TfrmErrors.GetErrors;
begin
  qryErrors.Close;
  qryErrors.Open;
end;

procedure TfrmErrors.tvErrorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmErrors.tvErrorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


