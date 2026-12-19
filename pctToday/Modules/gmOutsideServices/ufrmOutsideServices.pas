unit ufrmOutsideServices;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ADODB, cxTextEdit, cxCalendar,
  cxCheckBox, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxLookAndFeels, cxLookAndFeelPainters, cxGridExportLink, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmOutsideServices = class(TPCTSecureForm)
    pnlTop: TPanel;
    pnlMain: TPanel;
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
    btnAddEmp: TToolButton;
    ToolButton5: TToolButton;
    btnCrews: TToolButton;
    qryOutsideServices: TADODataSet;
    dsOutsideServices: TDataSource;
    tvInstallers: TcxGridDBTableView;
    lvInstallers: TcxGridLevel;
    grd: TcxGrid;
    tvInstallersID: TcxGridDBColumn;
    tvInstallersLegalFirstName: TcxGridDBColumn;
    tvInstallersLegalLastName: TcxGridDBColumn;
    tvInstallersContactName: TcxGridDBColumn;
    tvInstallersMainDept: TcxGridDBColumn;
    tvInstallersSubDept: TcxGridDBColumn;
    tvInstallersPosition: TcxGridDBColumn;
    tvInstallersHireDate: TcxGridDBColumn;
    tvInstallersFullName: TcxGridDBColumn;
    tvInstallersEmployeeBadgeNum: TcxGridDBColumn;
    tvInstallersStatus: TcxGridDBColumn;
    tvInstallersIsCrew: TcxGridDBColumn;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link2: TdxGridReportLink;
    ToolButton8: TToolButton;
    btnExporttoExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    tvInstallersTermDate: TcxGridDBColumn;
    tvInstallersEmail: TcxGridDBColumn;
    tvInstallersPhoneNumber: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure btnCrewsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvInstallersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvInstallersDblClick(Sender: TObject);
    procedure ToolButton7Click(Sender: TObject);
    procedure btnAddEmpClick(Sender: TObject);
    procedure btnExporttoExcelClick(Sender: TObject);
    procedure tvInstallersStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);

  private
    { Private declarations }
    procedure GetData;
  public
    { Public declarations }
  end;

var
  frmOutsideServices: TfrmOutsideServices;

implementation

uses
  uGasBinder, udmOutsideServices, ufrmInstallCrew, ufrmTrainingDEF,
  ufrmEmployeePTO, uGridOperations;

{$R *.dfm}

procedure TfrmOutsideServices.btnAddEmpClick(Sender: TObject);
var
  frmTrainingDEF: TfrmTrainingDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmTrainingDEF := TfrmTrainingDEF.Create(Self);
  try
    frmTrainingDEF.sEmployeeID := '0';
    frmTrainingDEF.sCaller := 'Employee';
    frmTrainingDEF.ShowModal;
  finally
    frmTrainingDEF.Release;
    GetData();
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmOutsideServices.btnCrewsClick(Sender: TObject);
var
  frmInstallCrews : TfrmInstallCrews;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmInstallCrews := TfrmInstallCrews.Create(Self);
  try
    frmInstallCrews.ShowModal;
  finally
    frmInstallCrews.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOutsideServices.btnExporttoExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grd, False, True, True, 'xls');
  end;
end;

procedure TfrmOutsideServices.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;
end;

procedure TfrmOutsideServices.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  inherited;
  GetData;

  tvInstallers.DataController.Filter.BeginUpdate;
  try
    tvInstallers.DataController.Filter.Root.Clear;
    AItemList := tvInstallers.DataController.Filter.Root.AddItemList(fboAnd);
    AItemList.AddItem(tvInstallersTermDate, foEqual, NULL, 'Active');
    AItemList.AddItem(tvInstallersMainDept, foEqual, 'Outside Services','Outside Services');
  finally
    tvInstallers.DataController.Filter.Active := True;
    tvInstallers.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvInstallers);
end;

procedure TfrmOutsideServices.GetData;
begin
  qryOutsideServices.Close;
  qryOutsideServices.Open;
end;

procedure TfrmOutsideServices.ToolButton7Click(Sender: TObject);
//var
//  frmEmployeePTO: TfrmEmployeePTO;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmEmployeePTO := TfrmEmployeePTO.Create(Self);
    frmEmployeePTO.MainDept := 'Outside Services';
    frmEmployeePTO.Show;
  finally
//    frmEmployeePTO.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOutsideServices.tvInstallersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmOutsideServices.tvInstallersDblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmTrainingDEF : TfrmTrainingDEF;
  sEmployeeID : String;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  frmTrainingDEF := TfrmTrainingDEF.Create(self);
  try
    iRecordID := tvInstallers.Controller.SelectedRecords[0].RecordIndex;
    sEmployeeID := tvInstallers.DataController.GetValue(iRecordID, tvInstallersID.Index);
    frmTrainingDEF.sEmployeeID := sEmployeeID;
//    frmTrainingDEF.sTitle := self.sTitle;
    frmTrainingDEF.sCaller := 'Employee';
    frmTrainingDEF.ShowModal;
  finally
    frmTrainingDEF.Release;
    GetData;
    with tvInstallers.DataController.DataSet do
    begin
      Locate('ID', sEmployeeID, []);
    end;
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmOutsideServices.tvInstallersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  isCrew: TcxCustomGridTableItem;
begin
  inherited;
  isCrew := (Sender as TcxGridDBTableView).GetColumnByFieldName('IsCrew');

  if (isCrew <> nil) and
     (Length(VarToStr(ARecord.Values[isCrew.Index])) <> 0) then
    aStyle := dmOutsideServices.styCrew;
end;

end.
