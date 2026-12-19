unit ufrmTaskTracking;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxGraphics, cxStyles, System.UITypes,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxDropDownEdit, cxMaskEdit,
  cxDBEdit, cxContainer, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ToolWin, uGridOperations,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, uGASBinder, Math,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, System.Actions, Vcl.ActnList, Data.Win.ADODB,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon;

type
  TfrmTaskTracking = class(TForm)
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
    pnlJobInfo: TJvCaptionPanel;
    lblBidDate: TLabel;
    lblBidAmount: TLabel;
    lblBidLF: TLabel;
    lblSalesDate: TLabel;
    lblSalesAmount: TLabel;
    lblSalesLF: TLabel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblFinalLF: TLabel;
    lblJobnum: TcxLabel;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edBidAmount: TcxDBCurrencyEdit;
    edBidDate: TcxDBDateEdit;
    edSalesDate: TcxDBDateEdit;
    edSalesAmount: TcxDBCurrencyEdit;
    edBidLF: TcxDBTextEdit;
    edFinalizedDate: TcxDBDateEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    edSalesLF: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edFinalizedLF: TcxDBTextEdit;
    pnlTaskInform: TJvCaptionPanel;
    grdSchedule: TcxGrid;
    tvSchedule: TcxGridDBTableView;
    tvScheduleScheduleID: TcxGridDBColumn;
    tvScheduleJobID: TcxGridDBColumn;
    tvScheduleJobNum: TcxGridDBColumn;
    tvSchedulePart: TcxGridDBColumn;
    tvSchedulebidsubmitted: TcxGridDBColumn;
    tvSchedulebidamount: TcxGridDBColumn;
    tvScheduleLFbid: TcxGridDBColumn;
    tvScheduleApproved_Sales: TcxGridDBColumn;
    tvScheduleSales_Amount: TcxGridDBColumn;
    tvScheduleLF_SIZE: TcxGridDBColumn;
    tvScheduleFinalized_Sales: TcxGridDBColumn;
    tvScheduleFinalized_Sales_Amount: TcxGridDBColumn;
    tvScheduleLF_Size_Final: TcxGridDBColumn;
    tvSchedulebidresultdate: TcxGridDBColumn;
    tvSchedulebidresult: TcxGridDBColumn;
    tvScheduleLost_Sales_Date: TcxGridDBColumn;
    tvScheduleTaskPriority: TcxGridDBColumn;
    tvScheduleDepartmentID: TcxGridDBColumn;
    tvScheduleTaskID: TcxGridDBColumn;
    tvScheduleSchedulePriority: TcxGridDBColumn;
    tvScheduleRequest_Date: TcxGridDBColumn;
    tvScheduleRequest_By: TcxGridDBColumn;
    tvScheduleGroupName: TcxGridDBColumn;
    tvScheduleNeeded_Date: TcxGridDBColumn;
    tvScheduleRequest_Comments: TcxGridDBColumn;
    tvScheduleAssigned_Eng: TcxGridDBColumn;
    tvScheduleActual_Start_Date: TcxGridDBColumn;
    tvScheduleActual_Complete_Date: TcxGridDBColumn;
    tvScheduleTask_Cancelled_Date: TcxGridDBColumn;
    tvScheduleCloseReason: TcxGridDBColumn;
    tvScheduleRework_Hours: TcxGridDBColumn;
    tvScheduleRework_Comments: TcxGridDBColumn;
    lvSchedule: TcxGridLevel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnPost: TToolButton;
    ToolButton6: TToolButton;
    btnCancel: TToolButton;
    tvScheduleTotalTimeOnTask: TcxGridDBColumn;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datSchedule: TADODataSet;
    dsSchedule: TDataSource;
    qryDepartments: TADODataSet;
    qryTasks: TADODataSet;
    dsDepartments: TDataSource;
    dsTasks: TDataSource;
    qryEngineers: TADODataSet;
    dsEngineers: TDataSource;
    qryCancelReasons: TADODataSet;
    dsCancelReasons: TDataSource;
    qryJobNum: TADODataSet;
    edtJobNum: TcxTextEdit;
    edtPart: TcxDBTextEdit;
    cbPart: TcxComboBox;
    procedure FormShow(Sender: TObject);
    procedure tvScheduleCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvScheduleCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvScheduleColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvScheduleEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvScheduleEst_TimeOnTaskGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvScheduleDepartmentPropertiesEditValueChanged(
      Sender: TObject);
    procedure tvScheduleEst_TimeOnTaskPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvScheduleDblClick(Sender: TObject);
    procedure datScheduleBeforePost(DataSet: TDataSet);
    procedure datScheduleNewRecord(DataSet: TDataSet);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtJobNumEnter(Sender: TObject);
    procedure edtJobNumExit(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartPropertiesCloseUp(Sender: TObject);
  private
    { Private declarations }
    sEstTime, sAvgTime: String;
    FJobID: integer;
    FDepartmentID: integer;
    procedure FindJob(const aJobNum : String); overload;
    procedure FindJob(const aJobNum, aPart : String); overload;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetSchedule(const aJobID: integer);
    procedure OpenLookupData;
    procedure SetJobID(const Value: integer);
    procedure SetDepartmentID(const Value: integer);
  public
    { Public declarations }
    property DepartmentID: integer read FDepartmentID write SetDepartmentID;
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmTaskTracking: TfrmTaskTracking;

implementation

uses udmTaskTracking, ufrmTaskTrackingDEF;

{$R *.dfm}

procedure TfrmTaskTracking.acCancelExecute(Sender: TObject);
begin
  datSchedule.Cancel;
end;

procedure TfrmTaskTracking.acSaveExecute(Sender: TObject);
begin
  if datSchedule.State in [dsInsert, dsEdit] then datSchedule.Post;
end;

procedure TfrmTaskTracking.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSchedule.Active and (datSchedule.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTaskTracking.cbPartPropertiesCloseUp(Sender: TObject);
begin
  FindJob(edtJobNum.Text, cbPart.Text);
end;

procedure TfrmTaskTracking.OpenLookupData;
begin
  qryEngineers.Close;
  qryEngineers.Parameters.ParamByName('DepartmentID').Value := FDepartmentID;
  qryEngineers.Open;

  qryDepartments.Close;
  qryDepartments.Parameters.ParamByName('DepartmentID').Value := FDepartmentID;
  qryDepartments.Open;

  qryTasks.Close;
  qryTasks.Open;

  qryCancelReasons.Close;
  qryCancelReasons.Open;
end;

procedure TfrmTaskTracking.SetDepartmentID(const Value: integer);
begin
  FDepartmentID := Value;
end;

procedure TfrmTaskTracking.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmTaskTracking.FindJob(const aJobNum, aPart: String);
var
  sJobNumPart: String;
begin
  if Length(aPart) > 0 then
    sJobNumPart := aJobNum+'-'+aPart
  else
    sJobNumPart := aJobNum;

  qryJobNum.Close;
  qryJobNum.Parameters.ParamByName('JobNum').Value := sJobNumPart;
  qryJobNum.Open;
  if qryJobNum.RecordCount = 1 then
      GetJobInfo(qryJobNum.FieldByName('ID').AsInteger);
  qryJobNum.Close;
end;

procedure TfrmTaskTracking.FindJob(const aJobNum: String);
begin
  qryJobNum.Close;
  qryJobNum.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobNum.Open;
  if qryJobNum.RecordCount = 0 then
  begin
    MessageDlg('No Job Found.', mtError, [mbOK], 0);
    edtJobNum.SetFocus;
  end
  else
  if qryJobNum.RecordCount = 1 then
  begin
    GetJobInfo(qryJobNum.FieldByName('ID').AsInteger);
    edtPart.Visible := True;
    cbPart.Visible  := False;
  end
  else
  if qryJobNum.RecordCount > 1 then
  begin
    edtPart.Visible := False;
    cbPart.Visible  := True;
    cbPart.Properties.Items.Clear;
    while not qryJobNum.eof do
    begin
      cbPart.Properties.Items.Append(qryJobNum.FieldByName('Part').AsString);
      qryJobNum.Next;
    end;
    cbPart.ItemIndex := 0;
  end;
  qryJobNum.Close;
end;

procedure TfrmTaskTracking.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datSchedule.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datSchedule.Post
    else
      datSchedule.Cancel;
  end;
end;

procedure TfrmTaskTracking.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  OpenLookupData;

  if FJobID = 0 then
  begin
    with tvSchedule.DataController.Filter do
    begin
      Root.Clear;
      AItemList := Root.AddItemList(fboAnd);
      AItemList.AddItem(tvScheduleActual_Complete_Date, foLike, NULL, 'Blank');
      Active := True;
    end;
    edtJobnum.Enabled := True;
    cbPart.Enabled := True;
    edtJobnum.SetFocus;
  end
  else
  begin
    GetJobInfo(FJobID);
    edtJobnum.Enabled := False;
    cbPart.Enabled := False;
    edtJobnum.Text := qryJobInfo.FieldByName('JobNum').AsString;
    cbPart.Properties.Items.Add(QryJobInfo.FieldByName('Part').AsString);
    cbPart.ItemIndex := 0;
  end;

  tvSchedule.DataController.Filter.BeginUpdate;
  try
    tvSchedule.DataController.Filter.Root.Clear;
    tvSchedule.DataController.Filter.Root.AddItem
          (tvScheduleDepartmentID, foEqual,
            FDepartmentID,
            qryDepartments.FieldByName('Department').AsString);
  finally
    tvSchedule.DataController.Filter.Active := True;
    tvSchedule.DataController.Filter.EndUpdate;
  end;

  Self.Caption := 'Task Information - '+qryDepartments.FieldByName('Department').AsString;
  pnlTaskInform.Caption := 'Task Information - '+qryDepartments.FieldByName('Department').AsString;

  SaveGridToRegistry(tvSchedule);
end;

procedure TfrmTaskTracking.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
  if qryJobInfo.RecordCount = 1 then
  begin
    FJobID := aJobID;

    GetSchedule(aJobID);

    sAvgTime := '';
    Caption := 'Task Tracking for Job # ' + qryJobInfo.FieldByName('JobNumPart').AsString; ;
  end;
end;

procedure TfrmTaskTracking.GetSchedule(const aJobID: integer);
begin
  datSchedule.Close;
  datSchedule.Parameters.ParamByName('JobID').Value := FJobID;
  datSchedule.Open;
end;

procedure TfrmTaskTracking.tvScheduleCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmTaskTracking.tvScheduleColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmTaskTracking.tvScheduleCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTaskTracking.tvScheduleDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sScheduleID, sDepartmentID, sJobID: String;
  frmTaskTrackingDEF: TfrmTaskTrackingDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      try
        iRecordID := tvSchedule.Controller.SelectedRecords[0].RecordIndex;
        sJobID := VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleJobID.Index));
        sScheduleID := VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleScheduleID.Index));
        sDepartmentID := VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleDepartmentID.Index));

        frmTaskTrackingDEF := TfrmTaskTrackingDEF.Create(Self);
        frmTaskTrackingDEF.JobID := StrToIntDef(sJobID,0);
        frmTaskTrackingDEF.ScheduleID := StrTointDef(sScheduleID,0);
        frmTaskTrackingDEF.DepartmentID := StrTointDef(sDepartmentID,0);
        frmTaskTrackingDEF.Action := 'EDIT';
        frmTaskTrackingDEF.UserID := gasBinder.UserID;
        frmTaskTrackingDEF.ShowModal;
      finally
        frmTaskTrackingDEF.Release;
        PCTRefreshButton1.Click;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTaskTracking.tvScheduleDepartmentPropertiesEditValueChanged(
  Sender: TObject);
begin
  sAvgTime := '';
end;

procedure TfrmTaskTracking.tvScheduleEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if Sender.Controller.SelectedRecordCount <> 0 then AAllow := False;
end;

procedure TfrmTaskTracking.tvScheduleEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmTaskTracking.tvScheduleEst_TimeOnTaskGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText = '' then AText := sAvgTime;
end;

procedure TfrmTaskTracking.tvScheduleEst_TimeOnTaskPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  sEstTime := DisplayValue;
end;

procedure TfrmTaskTracking.datScheduleBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('TaskID').IsNull then
  begin
    MessageDlg('Please enter a Task.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmTaskTracking.datScheduleNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobNum').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
  DataSet.FieldByName('Part').AsString := qryJobInfo.FieldByName('Part').AsString;
  DataSet.FieldByName('JobID').AsInteger := qryJobInfo.FieldByName('ID').AsInteger;
  DataSet.FieldByName('Request_Date').AsDateTime := Now;
  DataSet.FieldByName('Request_By').AsString := gasBinder.UserID;
  DataSet.FieldByName('DepartmentID').AsInteger := FDepartmentID;
  DataSet.FieldByName('Department').AsString := qryDepartments.FieldByName('Department').AsString;
  DataSet.FieldByName('TaskName').AsString := qryTasks.FieldByName('Name').AsString;
end;

procedure TfrmTaskTracking.edtJobNumEnter(Sender: TObject);
begin
  qryJobInfo.Close;
  cbPart.Properties.Items.Clear;
  edtPart.Visible := True;
  cbPart.Visible := False;

  sAvgTime := '';
  sEstTime := '';
end;

procedure TfrmTaskTracking.edtJobNumExit(Sender: TObject);
begin
  if (Length(edtJobNum.Text) > 0) then FindJob(edtJobNum.Text);

  sAvgTime := '';
  sEstTime := '';
end;

procedure TfrmTaskTracking.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtJobNum.Text) > 0) then FindJob(edtJobNum.Text);
end;

end.
