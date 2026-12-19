unit ufrmTrainingDeptsTasks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.AppEvnts, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxCurrencyEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxClasses, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxGridCustomView, cxGrid, dxSpellCheckerCore, dxSpellChecker,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, dxScreenTip,
  dxCustomHint, cxHint, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmTrainingDeptsTasks = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    qryDepartmentsTasks: TADODataSet;
    dsDepartmentsTasks: TDataSource;
    tvDeptsTasks: TcxGridDBTableView;
    lvDeptsTasks: TcxGridLevel;
    grdDeptsTasks: TcxGrid;
    tvDeptsTasksDepartmentID: TcxGridDBColumn;
    tvDeptsTasksDepartment: TcxGridDBColumn;
    tvDeptsTasksTaskID: TcxGridDBColumn;
    tvDeptsTasksTask: TcxGridDBColumn;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnAddNew: TToolButton;
    ToolButton5: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnDepartments: TToolButton;
    tvDeptsTasksTotalTimeTrained: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxSpellChecker1: TdxSpellChecker;
    tvDeptsTasksQualifiedTrainers: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxHintStyleController1: TcxHintStyleController;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvDeptsTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnDepartmentsClick(Sender: TObject);
    procedure tvDeptsTasksCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnAddNewClick(Sender: TObject);
    procedure tvDeptsTasksMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTrainingDeptsTasks: TfrmTrainingDeptsTasks;

implementation

uses uGasBinder, udmTrainingDeptsTasks, uGridOperations, ufrmTrainingTasks,
    ufrmTrainingDepartments, ufrmTrainedSummary, ufrmTrainingQualified;

{$R *.dfm}

procedure TfrmTrainingDeptsTasks.btnAddNewClick(Sender: TObject);
var
  frmTrainingTasks : TfrmTrainingTasks;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmTrainingTasks := TfrmTrainingTasks.Create(Self);
  try
    frmTrainingTasks.TaskID := 0;
    frmTrainingTasks.ShowModal;
  finally
    frmTrainingTasks.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingDeptsTasks.btnDepartmentsClick(Sender: TObject);
var
  frmTrainingDepartments : TfrmTrainingDepartments;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmTrainingDepartments := TfrmTrainingDepartments.Create(Self);
  try
    frmTrainingDepartments.ShowModal;
  finally
    frmTrainingDepartments.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingDeptsTasks.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;
end;

procedure TfrmTrainingDeptsTasks.FormShow(Sender: TObject);
begin
  inherited;
  qryDepartmentsTasks.Close;
  qryDepartmentsTasks.Open;
  btnExpandAll.Click;

  SaveGridToRegistry(tvDeptsTasks);
end;

procedure TfrmTrainingDeptsTasks.tvDeptsTasksCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmTrainedSummary: TfrmTrainedSummary;
  frmTrainingTasks: TfrmTrainingTasks;
  frmTrainingQualified: TfrmTrainingQualified;
  iRecordID : integer;
  sTaskID: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    iRecordID := tvDeptsTasks.Controller.SelectedRecords[0].RecordIndex;
    sTaskID := VarToStr(tvDeptsTasks.DataController.GetValue(iRecordID, tvDeptsTasksTaskID.Index));
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'TotalTimeTrained' then
    begin
      frmTrainedSummary := TfrmTrainedSummary.Create(Self);
      begin
        try
          frmTrainedSummary.TaskID := StrToIntDef(sTaskID,0);
          frmTrainedSummary.ShowModal;
        finally
          frmTrainedSummary.Release;
        end;
      end;
    end
    else
    if AColumn.DataBinding.FieldName = 'QualifiedTrainers' then
    begin
      frmTrainingQualified := TfrmTrainingQualified.Create(Self);
      try
        frmTrainingQualified.TaskID := StrToIntDef(sTaskID,0);
        frmTrainingQualified.ShowModal;
      finally
        frmTrainingQualified.Release;
        btnRefreshGrid.Click;
      end;
    end
    else
    begin
      frmTrainingTasks := TfrmTrainingTasks.Create(Self);
      try
        frmTrainingTasks.TaskID := StrToIntDef(sTaskID,0);
        frmTrainingTasks.ShowModal;
      finally
        frmTrainingTasks.Release;
      end;
    end;

  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingDeptsTasks.tvDeptsTasksEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmTrainingDeptsTasks.tvDeptsTasksMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var
  AHitTest: TcxCustomGridHitTest;
  AHint: string;
  AColumn: TcxGridColumn;
begin
  inherited;
  if not Assigned(Sender) then exit;
  if not (Sender is TcxGridSite) then exit;

  //determine the current mouse position
  AHitTest := TcxGridSite(Sender).ViewInfo.GetHitTest(X, Y);

  //hide displayed hint if mouse is not over a grid header
  if AHitTest.HitTestCode <> htColumnHeader then
  begin
    TcxCustomHintStyleController(cxHintStyleController1).HideHint;
    Exit;
  end;

  if AHitTest.HitTestCode = htColumnHeader then
  with TcxGridColumnHeaderHitTest(AHitTest) do
  begin
    {check the current column over which the mouse is placed}
    AColumn := Column;
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'QualifiedTrainers' then
    begin
      AHint := 'Double click cell'
       +#13#10+'to assign Trainer'
       +#13#10+'to Task';
      with tvDeptsTasks.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
      cxHintStyleController1.HideHint;
  end;
end;

end.

