unit ufrmInstallEmployees;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, Vcl.AppEvnts, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit, cxCheckBox,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Data.Win.ADODB, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon;

type
  TfrmInstallEmployees = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPaeSetup: TPCTPageSetup;
    qryInstallers: TADODataSet;
    dsInstallers: TDataSource;
    tvInstallers: TcxGridDBTableView;
    lvInstallers: TcxGridLevel;
    grdInstallers: TcxGrid;
    tvInstallersEmployeeName: TcxGridDBColumn;
    tvInstallersSubDept: TcxGridDBColumn;
    tvInstallersHelper: TcxGridDBColumn;
    tvInstallersDriver: TcxGridDBColumn;
    tvInstallersHelperRemoved: TcxGridDBColumn;
    tvInstallersDriverRemoved: TcxGridDBColumn;
    ToolButton3: TToolButton;
    btnNewInstaller: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvInstallersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvInstallersDblClick(Sender: TObject);
    procedure btnNewInstallerClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInstallEmployees: TfrmInstallEmployees;

implementation

uses uGasBinder, udmInstallEmployees, uGridOperations, ufrmInstallEmployeesDEF;

{$R *.dfm}

procedure TfrmInstallEmployees.btnNewInstallerClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmInstallEmployeesDEF := TfrmInstallEmployeesDEF.Create(Self);
  try
    frmInstallEmployeesDEF.EmployeeName := '';
    frmInstallEmployeesDEF.ShowModal;
  finally
    frmInstallEmployeesDEF.Release;
    qryInstallers.Close;
    qryInstallers.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallEmployees.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;
end;

procedure TfrmInstallEmployees.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  inherited;
  tvInstallers.DataController.Filter.BeginUpdate;
  try
    tvInstallers.DataController.Filter.Root.Clear;
    AItemList := tvInstallers.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvInstallersHelper, foEqual, '1','yes');
    AItemList.AddItem(tvInstallersDriver, foEqual, '1','Yes');
  finally
    tvInstallers.DataController.Filter.Active := True;
    tvInstallers.DataController.Filter.EndUpdate;
  end;
  SaveGridToRegistry(tvInstallers);
  qryInstallers.Close;
  qryInstallers.Open;
end;

procedure TfrmInstallEmployees.tvInstallersDblClick(Sender: TObject);
var
  iRecordID : integer;
  sEmployeeName: String;
  frmInstallEmployeesDEF: TfrmInstallEmployeesDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvInstallers.Controller.SelectedRecords[0].RecordIndex;
  sEmployeeName := VarToStr(tvInstallers.DataController.GetValue(iRecordID, tvInstallersEmployeeName.Index));

  frmInstallEmployeesDEF := TfrmInstallEmployeesDEF.Create(Self);
  try
    frmInstallEmployeesDEF.EmployeeName := sEmployeeName;
    frmInstallEmployeesDEF.ShowModal;
  finally
    frmInstallEmployeesDEF.Release;
    qryInstallers.Close;
    qryInstallers.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallEmployees.tvInstallersEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.

