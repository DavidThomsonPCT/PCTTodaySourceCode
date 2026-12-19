unit ufrmLaborReference;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StdCtrls, ToolWin,
  ActnList, DB, DBClient, Provider, ADODB, dxSkinsCore, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, DBCtrls, cxGraphics, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCalendar, cxMemo,
  dxSkinscxPCPainter, cxPC, cxImageComboBox, cxLookAndFeels,
  cxLookAndFeelPainters, System.Actions, System.UITypes, dxBarBuiltInMenu,
  Vcl.AppEvnts;

type
  TfrmLaborReference = class(TForm)
    Panel1: TPanel;
    dsManufReferenceLabor: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    btnProductivityDept: TToolButton;
    ToolButton2: TToolButton;
    Panel2: TPanel;
    qryTaskDepartment: TADODataSet;
    dsTaskDepartment: TDataSource;
    qryMasterSchedule: TADODataSet;
    dsMasterSchedule: TDataSource;
    cxPageControl1: TcxPageControl;
    tsEssential: TcxTabSheet;
    tsNonEssential: TcxTabSheet;
    Label1: TLabel;
    edLaborID: TcxDBTextEdit;
    Label8: TLabel;
    edTaskType: TcxDBTextEdit;
    Label29: TLabel;
    lkTaskDepartment: TcxDBLookupComboBox;
    Label4: TLabel;
    edDepartment: TcxDBTextEdit;
    Label2: TLabel;
    Label33: TLabel;
    lkMasterSchedule: TcxDBLookupComboBox;
    Label13: TLabel;
    edTaskTimeUnitsPerHour: TcxDBTextEdit;
    Label15: TLabel;
    edBaselineUnitsPerHour: TcxDBTextEdit;
    Label16: TLabel;
    edLaborRateDate: TcxDBDateEdit;
    Label6: TLabel;
    edWorkcell: TcxDBTextEdit;
    Label7: TLabel;
    edTaskGroup: TcxDBTextEdit;
    Label30: TLabel;
    edCalcField: TcxDBTextEdit;
    Label31: TLabel;
    edCalcVariable: TcxDBTextEdit;
    Label23: TLabel;
    edStartRange0: TcxDBTextEdit;
    Label27: TLabel;
    Label3: TLabel;
    edSortTask: TcxDBTextEdit;
    Label5: TLabel;
    edWorkGroup: TcxDBTextEdit;
    Label10: TLabel;
    edTaskCaption: TcxDBTextEdit;
    Label9: TLabel;
    edTaskCode: TcxDBTextEdit;
    Label11: TLabel;
    edTaskSplit: TcxDBTextEdit;
    Label12: TLabel;
    edTaskTimeMinsPerunit: TcxDBTextEdit;
    Label14: TLabel;
    edBaselineMinsPerUnit: TcxDBTextEdit;
    Label18: TLabel;
    edQuantityType: TcxDBTextEdit;
    Label19: TLabel;
    edQuantityID: TcxDBTextEdit;
    Label20: TLabel;
    edJobQuantity: TcxDBTextEdit;
    Label21: TLabel;
    edFinishQuantity: TcxDBTextEdit;
    Label22: TLabel;
    edFinishComplete: TcxDBTextEdit;
    Label24: TLabel;
    edEndRange0: TcxDBTextEdit;
    Label25: TLabel;
    edLateRange0: TcxDBTextEdit;
    Label26: TLabel;
    DBEdit26: TcxDBTextEdit;
    Label28: TLabel;
    edCompletedType: TcxDBTextEdit;
    Label32: TLabel;
    edwlWeight: TcxDBTextEdit;
    Label35: TLabel;
    edLastChangedBy: TcxDBTextEdit;
    Label36: TLabel;
    edLastChangedDate: TcxDBDateEdit;
    Label17: TLabel;
    edConstructionType: TcxDBTextEdit;
    datChangeLog: TADODataSet;
    datManufReferenceLabor: TADODataSet;
    dspManufReferenceLabor: TDataSetProvider;
    cdsManufReferenceLabor: TClientDataSet;
    qryLKTaskDept: TADODataSet;
    dsLKTaskDept: TDataSource;
    dspLKTaskDept: TDataSetProvider;
    cdsLKTaskDept: TClientDataSet;
    qryUnitType: TADODataSet;
    dsUnitType: TDataSource;
    lkUnitType: TcxDBLookupComboBox;
    lkSortDept: TcxDBLookupComboBox;
    qrySortDept: TADODataSet;
    dsSortDept: TDataSource;
    edSortDept: TcxDBTextEdit;
    qryDept: TADODataSet;
    dsDept: TDataSource;
    lkDept: TcxDBLookupComboBox;
    pmLookUps: TPopupMenu;
    ShowEdit1: TMenuItem;
    ShowLookup1: TMenuItem;
    edUnitType: TcxDBTextEdit;
    DBCheckBox2: TDBCheckBox;
    edtActive: TcxDBImageComboBox;
    Label34: TLabel;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnProductivityDeptClick(Sender: TObject);
    procedure cdsManufReferenceLaborAfterPost(DataSet: TDataSet);
    procedure cdsManufReferenceLaborBeforePost(DataSet: TDataSet);
    procedure datManufReferenceLaborAfterOpen(DataSet: TDataSet);
    procedure lkTaskDepartmentPropertiesCloseUp(Sender: TObject);
    procedure ShowEdit1Click(Sender: TObject);
    procedure ShowLookup1Click(Sender: TObject);
  private
    FLaborID: Integer;
    { Private declarations }
    procedure PostChanges;
    procedure SetLaborID(const Value: Integer);
  public
    { Public declarations }
    property LaborID: Integer read FLaborID write SetLaborID;
  end;

var
  frmLaborReference: TfrmLaborReference;

implementation

uses udmMfgQuantities, ufrmTaskDepartment, ugasBinder;

{$R *.dfm}

procedure TfrmLaborReference.acCancelExecute(Sender: TObject);
begin
//  inherited;
  if cdsManufReferenceLabor.State in [dsEdit, dsInsert] then cdsManufReferenceLabor.Post;
  cdsManufReferenceLabor.CancelUpdates;
end;

procedure TfrmLaborReference.acSaveExecute(Sender: TObject);
begin
//  inherited;
  if cdsManufReferenceLabor.State in [dsEdit, dsInsert] then cdsManufReferenceLabor.Post;
  if cdsManufReferenceLabor.ChangeCount > 0 then cdsManufReferenceLabor.ApplyUpdates(0);
//  cdsManufReferenceLabor.Refresh;
end;

procedure TfrmLaborReference.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
//  inherited;
  if (cdsManufReferenceLabor.Active)  then
  begin
    acCancel.Enabled := ((cdsManufReferenceLabor.ChangeCount > 0) or (cdsManufReferenceLabor.State in [dsEdit, dsInsert]));

    acSave.Enabled := ((cdsManufReferenceLabor.ChangeCount > 0) or (cdsManufReferenceLabor.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmLaborReference.btnProductivityDeptClick(Sender: TObject);
begin
//  inherited;
  try
    if frmTaskDepartment = nil then Application.CreateForm(TfrmTaskDepartment, frmTaskDepartment);
    with frmTaskDepartment do
    begin
      frmTaskDepartment.ShowModal;
    end;
  finally
    FreeAndNil(frmTaskDepartment);
  end;
end;

procedure TfrmLaborReference.cdsManufReferenceLaborAfterPost(DataSet: TDataSet);
begin
//  inherited;
  datChangelog.Open;
  datChangeLog.Insert;
	datChangeLog.FieldByName('LaborID').AsString := cdsManufReferenceLabor.FieldByName('LaborID').AsString;
	datChangeLog.FieldByName('Sort_Dept').AsString := cdsManufReferenceLabor.FieldByName('Sort_Dept').AsString;
	datChangeLog.FieldByName('Sort_Task').AsString := cdsManufReferenceLabor.FieldByName('Sort_Task').AsString;
	datChangeLog.FieldByName('Department').AsString := cdsManufReferenceLabor.FieldByName('Department').AsString;
	datChangeLog.FieldByName('WorkGroup').AsString := cdsManufReferenceLabor.FieldByName('WorkGroup').AsString;
	datChangeLog.FieldByName('WorkCell').AsString := cdsManufReferenceLabor.FieldByName('WorkCell').AsString;
	datChangeLog.FieldByName('Task_Caption').AsString := cdsManufReferenceLabor.FieldByName('Task_Group').AsString;
	datChangeLog.FieldByName('Task_Group').AsString := cdsManufReferenceLabor.FieldByName('Task_Type').AsString;
	datChangeLog.FieldByName('Task_Code').AsString := cdsManufReferenceLabor.FieldByName('Task_Code').AsString;
	datChangeLog.FieldByName('Task_Type').AsString := cdsManufReferenceLabor.FieldByName('Task_Caption').AsString;
	datChangeLog.FieldByName('Task_Split').AsString := cdsManufReferenceLabor.FieldByName('Task_Split').AsString;
	datChangeLog.FieldByName('Task_Time_MinsPerUnit').AsString := cdsManufReferenceLabor.FieldByName('Task_Time_MinsPerUnit').AsString;
	datChangeLog.FieldByName('Task_Time_UnitsPerHour').AsString := cdsManufReferenceLabor.FieldByName('Task_Time_UnitsPerHour').AsString;
	datChangeLog.FieldByName('Baseline_MinsPerUnit').AsString := cdsManufReferenceLabor.FieldByName('Baseline_MinsPerUnit').AsString;
	datChangeLog.FieldByName('Baseline_UnitsPerHour').AsString := cdsManufReferenceLabor.FieldByName('Baseline_UnitsPerHour').AsString;
	datChangeLog.FieldByName('LaborRateDate').AsString := cdsManufReferenceLabor.FieldByName('LaborRateDate').AsString;
	datChangeLog.FieldByName('Construction_Type').AsString := cdsManufReferenceLabor.FieldByName('Construction_Type').AsString;
	datChangeLog.FieldByName('Quantity_Type').AsString := cdsManufReferenceLabor.FieldByName('Quantity_Type').AsString;
	datChangeLog.FieldByName('Quantity_ID').AsString := cdsManufReferenceLabor.FieldByName('QuantityID').AsString;
	datChangeLog.FieldByName('Job_Quantity').AsString := cdsManufReferenceLabor.FieldByName('Job_Quantity').AsString;
	datChangeLog.FieldByName('Finish_Quantity').AsString := cdsManufReferenceLabor.FieldByName('Finish_Quantity').AsString;
	datChangeLog.FieldByName('Finish_Complete').AsString := cdsManufReferenceLabor.FieldByName('Finish_Complete').AsString;
	datChangeLog.FieldByName('StartRange').AsString := cdsManufReferenceLabor.FieldByName('StartRange0').AsString;
	datChangeLog.FieldByName('EndRange').AsString := cdsManufReferenceLabor.FieldByName('EndRange0').AsString;
	datChangeLog.FieldByName('LateRange').AsString := cdsManufReferenceLabor.FieldByName('LateRange0').AsString;
	datChangeLog.FieldByName('UnitType').AsString := cdsManufReferenceLabor.FieldByName('UnitType').AsString;
	datChangeLog.FieldByName('CompletedType').AsString := cdsManufReferenceLabor.FieldByName('CompletedType').AsString;
	datChangeLog.FieldByName('Schedule_Field').AsString := cdsManufReferenceLabor.FieldByName('Calc_Field').AsString;
	datChangeLog.FieldByName('Schedule_Var').AsString := cdsManufReferenceLabor.FieldByName('Calc_Variable').AsString;
	datChangeLog.FieldByName('Master_Schedule_ID').AsString := cdsManufReferenceLabor.FieldByName('Master_Schedule_ID').AsString;
	datChangeLog.FieldByName('Active').AsString := cdsManufReferenceLabor.FieldByName('Active').AsString;
//	datChangeLog.FieldByName('Labor_Ref_Comment').AsString := cdsManufReferenceLabor.FieldByName('Labor_Ref_Comment').AsString;
	datChangeLog.FieldByName('Critical').AsString := cdsManufReferenceLabor.FieldByName('Critical').AsString;
	datChangeLog.FieldByName('Last_Changed_By').AsString := cdsManufReferenceLabor.FieldByName('LastChangedBy').AsString;
	datChangeLog.FieldByName('Last_Changed_Date').AsString := cdsManufReferenceLabor.FieldByName('LastChangedDate').AsString;
	datChangeLog.FieldByName('TaskDepartmentID').AsString := cdsManufReferenceLabor.FieldByName('TaskDepartmentID').AsString;
  datChangeLog.Post;
end;

procedure TfrmLaborReference.cdsManufReferenceLaborBeforePost(
  DataSet: TDataSet);
begin
//  inherited;
  DataSet.FieldByName('LaborRateDate').AsDateTime := Now;
  DataSet.FieldByName('LastChangedBy').AsString := gasBinder.UserID;
  DataSet.FieldByName('LastChangedDate').AsDateTime := Now;
end;

procedure TfrmLaborReference.datManufReferenceLaborAfterOpen(DataSet: TDataSet);
begin
//  inherited;
  DataSet.FieldByName('LaborID').ProviderFlags := [pfInKey];
end;

procedure TfrmLaborReference.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
//  inherited;
  if cdsManufReferenceLabor.State in [dsEdit, dsInsert] then cdsManufReferenceLabor.Post;
  if cdsManufReferenceLabor.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsManufReferenceLabor.ApplyUpdates(0)
    else
      cdsManufReferenceLabor.CancelUpdates;
  end;

  cdsManufReferenceLabor.Close;
  qryMasterSchedule.Close;
  qryTaskDepartment.Close;
  qryUnitType.Close;
  qryDept.Close;
  qrySortDept.Close;
end;

procedure TfrmLaborReference.FormShow(Sender: TObject);
begin
  qryMasterSchedule.Open;
  qryTaskDepartment.Open;
  qryUnitType.Open;
  qryDept.Open;
  qrySortDept.Open;

  cdsLKTaskDept.Open;

  if FLaborID = -1 then
  begin
    cdsManufReferenceLabor.Close;
    cdsManufReferenceLabor.Open;
    cdsManufReferenceLabor.Insert;
    edTaskType.SetFocus;
  end
  else
  begin
    cdsManufReferenceLabor.Close;
    datManufReferenceLabor.Parameters.ParamByName('LaborID').Value := FLaborID;
    cdsManufReferenceLabor.Open;
  end;
end;

procedure TfrmLaborReference.lkTaskDepartmentPropertiesCloseUp(Sender: TObject);
begin
//  inherited;
  if cdsManufReferenceLabor.State in [dsInsert] then
  begin
    if cdsLKTaskDept.Locate('DeptProductivity',lkTaskDepartment.Text,[]) then
    begin
      cdsManufReferenceLabor.FieldByName('Department').AsString := cdsLKTaskDept.FieldByName('TaskDepartment').AsString;
      cdsManufReferenceLabor.FieldByName('Sort_Dept').AsString := cdsLKTaskDept.FieldByName('SortDepartment').AsString;
    end;
  end;
end;

procedure TfrmLaborReference.PostChanges;
begin
  if cdsManufReferenceLabor.State in [dsEdit, dsInsert] then cdsManufReferenceLabor.Post;
  if cdsManufReferenceLabor.ChangeCount > 0 then cdsManufReferenceLabor.ApplyUpdates(0)
end;

procedure TfrmLaborReference.SetLaborID(const Value: Integer);
begin
  FLaborID := Value;
end;

procedure TfrmLaborReference.ShowEdit1Click(Sender: TObject);
begin
//  inherited;
  lkDept.Visible := False;
  lkSortDept.Visible := False;
  lkUnitType.Visible := False;
  edDepartment.Visible := True;
  edSortDept.Visible := True;
  edUnitType.Visible := True;
end;

procedure TfrmLaborReference.ShowLookup1Click(Sender: TObject);
begin
//  inherited;
  lkDept.Visible := True;
  lkSortDept.Visible := True;
  lkUnitType.Visible := True;
  edDepartment.Visible := False;
  edSortDept.Visible := False;
  edUnitType.Visible := False;
end;

end.
