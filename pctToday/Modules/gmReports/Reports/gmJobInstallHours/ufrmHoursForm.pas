unit ufrmHoursForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCurrencyEdit,
  cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, cxMaskEdit, cxDropDownEdit, cxDBEdit, cxLabel,
  cxContainer, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers;

type
  TfrmHoursForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton6: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    pnlJobInfo: TJvCaptionPanel;
    edContractor: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    lblPlannedShipDate: TcxLabel;
    edPlannedShipDate: TcxDBDateEdit;
    lblPlannedInstallDate: TcxLabel;
    edPlannedInstallDate: TcxDBDateEdit;
    edConstructionType: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    pnlOS: TJvCaptionPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    ToolBar2: TToolBar;
    ToolButton3: TToolButton;
    PCTRefreshButton2: TPCTRefreshButton;
    PCTResetGrid2: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint2: TPCTPrint;
    PCTPrintPreview2: TPCTPrintPreview;
    PCTPageSetup2: TPCTPageSetup;
    ToolButton7: TToolButton;
    PCTCollapseAll2: TPCTCollapseAll;
    PCTExpandAll2: TPCTExpandAll;
    ToolButton8: TToolButton;
    cxGrid1: TcxGrid;
    gvHoursForm: TcxGridDBTableView;
    gvHoursFormID: TcxGridDBColumn;
    gvHoursFormJobNum: TcxGridDBColumn;
    gvHoursFormPart: TcxGridDBColumn;
    gvHoursFormTrainee: TcxGridDBColumn;
    gvHoursFormTaskName: TcxGridDBColumn;
    gvHoursFormHours: TcxGridDBColumn;
    gvHoursFormDate: TcxGridDBColumn;
    gvExceptions: TcxGridDBTableView;
    gvExceptionsID: TcxGridDBColumn;
    gvExceptionsEmpDepartment: TcxGridDBColumn;
    gvExceptionsTrainee: TcxGridDBColumn;
    gvExceptionsPosition: TcxGridDBColumn;
    gvExceptionsTrainingDate: TcxGridDBColumn;
    gvExceptionsTotalHours: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    gvEstHours: TcxGridDBTableView;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    gvEstHoursID: TcxGridDBColumn;
    gvEstHoursJobID: TcxGridDBColumn;
    gvEstHoursJobNum: TcxGridDBColumn;
    gvEstHoursPart: TcxGridDBColumn;
    gvEstHoursEnvironment: TcxGridDBColumn;
    gvEstHoursTotal_Install_Hours: TcxGridDBColumn;
    gvEstHoursConst_Hours: TcxGridDBColumn;
    gvEstHoursTrim_Hours: TcxGridDBColumn;
    gvEstHoursScribe_Hours: TcxGridDBColumn;
    gvEstHoursWoodTop_Hours: TcxGridDBColumn;
    gvEstHoursMisc_Hours: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvHoursFormCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobNum, sPart, sJobID : String;
  end;

var
  frmHoursForm: TfrmHoursForm;

implementation

uses udmJobInstallHours, ufrmJobInstallHours;

{$R *.dfm}

procedure TfrmHoursForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.1a';
  inherited;

end;

procedure TfrmHoursForm.FormShow(Sender: TObject);
begin
  inherited;
    Toolbar1.SetFocus;

    with dmJobInstallHours.qryInstall do begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM InstView WHERE JobID = ''' + sJobID + '''');
    Open;
    end;

    with dmJobInstallHours.qryHours do begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM Install_Task_Hours WHERE JobNum = ''' + sJobNum + ''' ORDER BY JobNum, Part');
    Open;
    end;


  with dmJobInstallHours.qryEstHours do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TaskName, EmployeeName, [Hours], TrainingDate, JobNum, Part, TaskDepartment = ''01 - Install'' FROM ');
    sql.Add('(SELECT ID, Install, Punchlist, Prewalk, Travel, Safety, Absent, Other AS Other_Install, EmployeeName, TrainingDate, JobNum, Part, TaskDepartment FROM Install_Hours ) AS E ');
    sql.Add(' UNPIVOT ([Hours] FOR TaskName IN (Install, Punchlist, Prewalk, Travel, Safety, Absent, Other_Install )) AS U ');
    sql.Add(' WHERE JobNum = '''+ sJobNum +''' ORDER BY TrainingDate ');
//    sql.Add(' WHERE JobNum = '''+sJobNum+''' AND Part = '''+sPart+''' ORDER BY TrainingDate ');
    Open;
  end;

  with gvHoursForm.DataController.Filter do begin
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvHoursFormTaskName, foEqual, 'Install', 'Install');
      Active := True;
    end;
  PCTExpandAll1.Click;
end;

procedure TfrmHoursForm.gvHoursFormCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.

