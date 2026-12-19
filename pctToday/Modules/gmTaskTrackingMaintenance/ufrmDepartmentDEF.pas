unit ufrmDepartmentDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ToolWin, ActnList, DBClient, Provider,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, cxTextEdit, cxButtonEdit;

type
  TfrmDepartmentDEF = class(TForm)
    datDept: TADODataSet;
    dspDept: TDataSetProvider;
    cdsDept: TClientDataSet;
    dsDept: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlMain: TPanel;
    grdDept: TcxGrid;
    tvDept: TcxGridDBTableView;
    tvDeptID: TcxGridDBColumn;
    tvDeptDepartment: TcxGridDBColumn;
    lvDept: TcxGridLevel;
    tvDeptAssignedEmployees: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure tvDeptAssignedEmployeesPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);

  private
    { Private declarations }
    procedure OpenDataSets;
  public
    { Public declarations }
  end;

var
  frmDepartmentDEF: TfrmDepartmentDEF;

implementation

uses uGasBinder, udmTaskTrackingMaintenance, ufrmAssignedEmployee;

{$R *.dfm}

procedure TfrmDepartmentDEF.acCancelExecute(Sender: TObject);
begin
  if cdsDept.State in [dsEdit, dsInsert] then cdsDept.Post;
  if cdsDept.ChangeCount > 0 then cdsDept.CancelUpdates;
end;

procedure TfrmDepartmentDEF.acSaveExecute(Sender: TObject);
begin
  if cdsDept.State in [dsEdit, dsInsert] then cdsDept.Post;
  if cdsDept.ChangeCount > 0 then cdsDept.ApplyUpdates(0);
end;

procedure TfrmDepartmentDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  if (cdsDept.Active)  then
  begin
    acCancel.Enabled :=
      ((cdsDept.ChangeCount > 0) or (cdsDept.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsDept.ChangeCount > 0) or (cdsDept.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmDepartmentDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsDept.State in [dsEdit, dsInsert] then cdsDept.Post;
  if cdsDept.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsDept.ApplyUpdates(0)
    else
      cdsDept.CancelUpdates;
  end;
end;

procedure TfrmDepartmentDEF.FormShow(Sender: TObject);
begin
  OpenDataSets;
end;

procedure TfrmDepartmentDEF.OpenDataSets;
begin
  cdsDept.Close;
  cdsDept.Open;
end;

procedure TfrmDepartmentDEF.tvDeptAssignedEmployeesPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  frmAssignedEmployee: TfrmAssignedEmployee;
  iRecordID, iDepartmentID: integer;
begin
  if tvDept.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvDept.Controller.SelectedRecords[0].RecordIndex;
  iDepartmentID := StrToIntDef(VarToStr(tvDept.DataController.GetValue(iRecordID, tvDeptID.Index)),0);

  frmAssignedEmployee := TfrmAssignedEmployee.Create(Self);
  try
    frmAssignedEmployee.DepartmentID := iDepartmentID;
    frmAssignedEmployee.ShowModal;
  finally
    frmAssignedEmployee.Release;
  end;
  Screen.Cursor := crDefault;
end;

end.
