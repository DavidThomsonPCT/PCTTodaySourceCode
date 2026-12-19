unit ufrmProductProjectSchedule;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProductProjectSchedule = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvJobSchedule: TcxGridDBTableView;
    lvJobSchedule: TcxGridLevel;
    grdJobSchedule: TcxGrid;
    dsJobSchedules: TDataSource;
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
    qryJobSchedules: TFDQuery;
    tvJobScheduleID: TcxGridDBColumn;
    tvJobScheduleProjectID: TcxGridDBColumn;
    tvJobScheduleBuilderID: TcxGridDBColumn;
    tvJobScheduleProjectName: TcxGridDBColumn;
    tvJobScheduleCommitted_Delivery_Date: TcxGridDBColumn;
    tvJobScheduleJobName: TcxGridDBColumn;
    tvJobScheduleJobLocation: TcxGridDBColumn;
    tvJobScheduleProjectTasks: TcxGridDBColumn;
    tvJobScheduleJobSchedules: TcxGridDBColumn;
    tvJobScheduleJobID: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Projects1: TMenuItem;
    asks1: TMenuItem;
    tvJobScheduleJobNum: TcxGridDBColumn;
    tvJobSchedulePart: TcxGridDBColumn;
    lvTasks: TcxGridLevel;
    tvTasks: TcxGridDBTableView;
    qryJobTasks: TFDQuery;
    dsJobTasks: TDataSource;
    tvTasksProjectID: TcxGridDBColumn;
    tvTasksTaskID: TcxGridDBColumn;
    tvTasksBuilderID: TcxGridDBColumn;
    tvTasksBuilderName: TcxGridDBColumn;
    tvTasksProjectName: TcxGridDBColumn;
    tvTasksProductLineID: TcxGridDBColumn;
    tvTasksTaskName: TcxGridDBColumn;
    tvTasksTaskReferenceStart: TcxGridDBColumn;
    tvTasksTaskStart: TcxGridDBColumn;
    tvTasksTaskDuration: TcxGridDBColumn;
    tvTasksProductLine: TcxGridDBColumn;
    tvTasksJobNumPart: TcxGridDBColumn;
    tvTasksJobID: TcxGridDBColumn;
    tvTasksAdjustment: TcxGridDBColumn;
    tvTasksCommitted_Delivery_Date: TcxGridDBColumn;
    tvTasksJobScheduleDate: TcxGridDBColumn;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvJobScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobScheduleCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure Projects1Click(Sender: TObject);
    procedure asks1Click(Sender: TObject);
    procedure tvTasksProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobScheduleDblClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProductProjectSchedule: TfrmProductProjectSchedule;

implementation

uses uGasBinder, udmProductProjectSchedule, ufrmJobSchedule,
     uGridOperations, ufrmProjects, ufrmTasks;

{$R *.dfm}

procedure TfrmProductProjectSchedule.asks1Click(Sender: TObject);
var
  frmTasks: TfrmTasks;
begin
  inherited;
  frmTasks := TfrmTasks.Create(Self);
  try
    frmTasks.ShowModal;
  finally
    frmTasks.Release;
  end;
  qryJobSchedules.Close;
  qryJobSchedules.Open();
  qryJobTasks.Close;
  qryJobTasks.Open();
end;

procedure TfrmProductProjectSchedule.FormCreate(Sender: TObject);
begin
  FormRev := '0.0i';
  inherited;
end;

procedure TfrmProductProjectSchedule.FormShow(Sender: TObject);
begin
  inherited;

  tvJobSchedule.DataController.Filter.BeginUpdate;
  try
    tvJobSchedule.DataController.Filter.Root.Clear;
    tvJobSchedule.DataController.Filter.Root.AddItem(tvJobScheduleJobSchedules, foGreater, '0', '0');
  finally
    tvJobSchedule.DataController.Filter.Active := True;
    tvJobSchedule.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvJobSchedule);
  SaveGridToRegistry(tvTasks);

  qryJobSchedules.Close;
  qryJobSchedules.Open;

  qryJobTasks.Close;
  qryJobTasks.Open();
end;

procedure TfrmProductProjectSchedule.Projects1Click(Sender: TObject);
var
  frmProjects: TfrmProjects;
begin
  inherited;
  frmProjects := TfrmProjects.Create(Self);
  try
    frmProjects.ShowModal;
  finally
    frmProjects.Release;
  end;
  qryJobSchedules.Close;
  qryJobSchedules.Open();

  qryJobTasks.Close;
  qryJobTasks.Open();
end;

procedure TfrmProductProjectSchedule.tvJobScheduleCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductProjectSchedule.tvJobScheduleDblClick(Sender: TObject);
var
  iRecordID : integer;
  sProjectID, sJobID: String;
  frmJobSchedule : TfrmJobSchedule;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvJobSchedule.Controller.SelectedRecords[0].RecordIndex;
  sProjectID := VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleProjectID.Index));
  sJobID := VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleJobID.Index));

  frmJobSchedule := TfrmJobSchedule.Create(self);
  try
    frmJobSchedule.ProjectID := StrToIntDef(sProjectID,0);
    frmJobSchedule.JobID := StrToIntDef(sJobID,0);
    frmJobSchedule.UserID := gasBinder.UserID;
    frmJobSchedule.ShowModal;
  finally
    frmJobSchedule.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductProjectSchedule.tvJobScheduleEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmProductProjectSchedule.tvTasksProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := dmProductProjectSchedule.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := dmProductProjectSchedule.styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := dmProductProjectSchedule.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := dmProductProjectSchedule.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := dmProductProjectSchedule.styFloor;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := dmProductProjectSchedule.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := dmProductProjectSchedule.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := dmProductProjectSchedule.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := dmProductProjectSchedule.styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := dmProductProjectSchedule.styWindow;
end;

end.




