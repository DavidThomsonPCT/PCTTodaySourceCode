unit ufrmTrainingHistory;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, ComCtrls, ToolWin, Menus,
  JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient,
  cxDropDownEdit, cxDBLookupComboBox, cxTimeEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmTrainingHistory = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlFollowup: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvEmployeeTraining: TcxGridDBTableView;
    gvEmployeeTrainingID: TcxGridDBColumn;
    gvEmployeeTrainingEmployeeID: TcxGridDBColumn;
    gvEmployeeTrainingLogInDate: TcxGridDBColumn;
    gvEmployeeTrainingLoggedInBy: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    gvEmployeeTrainingTraining_Dept: TcxGridDBColumn;
    gvEmployeeTrainingTraining_Task: TcxGridDBColumn;
    gvEmployeeTrainingTraining_Start: TcxGridDBColumn;
    gvEmployeeTrainingTraining_Skill: TcxGridDBColumn;
    gvEmployeeTrainingTraining_Status: TcxGridDBColumn;
    gvEmployeeTrainingTraining_Comments: TcxGridDBColumn;
    procedure gvEmployeeTrainingKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvEmployeeTrainingCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvEmployeeTrainingColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvEmployeeTrainingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvEmployeeTrainingEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnPostClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure gvEmployeeTrainingTraining_TaskPropertiesPopup(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sEmployeeID, sNextFollowup, sType, sOldDept, sDate, sTrainingDept, sTrainingTask, sTrainingStart, sTrainingSkill, sTrainingStatus, sCAller : String;
  end;

var
  frmTrainingHistory: TfrmTrainingHistory;

implementation
uses udmTrainingMain, ufrmTrainingDEF, uGasBinder, ufrmTrainingMain;

{$R *.dfm}

procedure TfrmTrainingHistory.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmTrainingMain.qryTrainingHours.Cancel;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;

end;

procedure TfrmTrainingHistory.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.Setfocus;

//CHECK REQUIRED FIELDS
  with dmTrainingMain.qryTrainingHours do begin
    if (State = dsInsert) or (State = dsEdit) then begin
    //TASK
    if sCaller = 'TASK' then begin
     with gvEmployeeTraining.DataController do begin
      if VarToStr(GetValue(-1, gvEmployeeTrainingTraining_Task.Index)) = '' then begin
        MessageDlg('Please fill in the ''Task Name'' before saving the record.', mtError, [mbOK],0);
        exit;
      end else
      if VarToStr(GetValue(-1, gvEmployeeTrainingTraining_Start.Index)) = '' then begin
        MessageDlg('Please fill in the ''Start Date'' before saving the record.', mtError, [mbOK],0);
        exit;
      end;
      end;    // with
    //POST
    Edit;
    FieldValues['LogInDate']      := Now;
    FieldValues['LoggedInBy']     := gasBinder.UserID;
    FieldValues['EmployeeID']     := sEmployeeID;
    FieldValues['Training_Dept']  := sTrainingDept;
    sTrainingTask                 := frmTrainingMain.VarNullToString(gvEmployeeTrainingTraining_Task.DataBinding.Field.Value);
    FieldValues['Training_Task']  := gvEmployeeTrainingTraining_Task.DataBinding.Field.Value;
    sTrainingStart                := frmTrainingMain.VarNullToString(gvEmployeeTrainingTraining_Start.DataBinding.Field.Value);
    FieldValues['Training_Start'] := gvEmployeeTrainingTraining_Start.DataBinding.Field.Value;
    Post;
    Refresh;
    end;

    //SKILL
    if sCaller = 'SKILL' then begin
     with gvEmployeeTraining.DataController do begin
          if VarToStr(GetValue(-1, gvEmployeeTrainingTraining_Skill.Index)) = '' then begin
        MessageDlg('Please fill in the ''Current Skill Level'' before saving the record.', mtError, [mbOK],0);
        exit;
      end
      else if VarToStr(GetValue(-1, gvEmployeeTrainingTraining_Status.Index)) = '' then begin
        MessageDlg('Please fill in the ''Status'' before saving the record.', mtError, [mbOK],0);
        exit;
      end;
      end;    // with
    //POST
    Edit;
    FieldValues['LogInDate']      := Now;
    FieldValues['LoggedInBy']     := gasBinder.UserID;
    FieldValues['EmployeeID']     := sEmployeeID;
    FieldValues['Training_Dept']  := sTrainingDept;
    FieldValues['Training_Task']  := sTrainingTask;
    FieldValues['Training_Start'] := sTrainingStart;
    sTrainingSkill                := frmTrainingMain.VarNullToString(gvEmployeeTrainingTraining_Skill.DataBinding.Field.Value);
    FieldValues['Training_Skill'] := gvEmployeeTrainingTraining_Skill.DataBinding.Field.Value;
    sTrainingStatus               := frmTrainingMain.VarNullToString(gvEmployeeTrainingTraining_Status.DataBinding.Field.Value);
    FieldValues['Training_Status']:= gvEmployeeTrainingTraining_Status.DataBinding.Field.Value;
    Post;
    Refresh;
    end;
  end;
 end;
  
  with dmTrainingMain.qryTrainingDEF do begin
    Edit;
    if sTrainingTask <> '' then FieldValues['Training_Task']  := sTrainingTask;
    if sTrainingStart <> '' then FieldValues['Training_Start'] := sTrainingStart;
    if sTrainingSkill <> '' then FieldValues['Task_Level']    := sTrainingSkill;
    if sTrainingStatus <> '' then FieldValues['Skill_Status']   := sTrainingStatus;
    Post;
    end;

  sTrainingTask   := '';
  sTrainingStart  := '';
  sTrainingSkill  := '';
  sTrainingStatus := '';

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmTrainingHistory.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;

end;

procedure TfrmTrainingHistory.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  if sCaller = 'TASK' then begin
    gvEmployeeTrainingTraining_Skill.Visible := False;
    gvEmployeeTrainingTraining_Status.Visible := False;
    gvEmployeeTrainingTraining_Comments.Visible := False;
    with dmTrainingMain.qryTrainingHours do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM ChangeLog_Training WHERE EmployeeID = '''+sEmployeeID+''' AND Training_Skill IS NULL ORDER BY LogInDate DESC');
      Open;
      end;
  end;

  if sCaller = 'SKILL' then begin
    gvEmployeeTrainingTraining_Task.Visible := False;
    gvEmployeeTrainingTraining_Start.Visible := False;
    with dmTrainingMain.qryTrainingHours do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM ChangeLog_Training WHERE EmployeeID = '''+sEmployeeID+''' AND Training_Skill IS NOT NULL ORDER BY LogInDate DESC');
      Open;
      end;
  end;

  with dmTrainingMain.qryTrainingDEF do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Training_Employees WHERE ID = '''+sEmployeeID+''' ');
    Open;
  end;

  dmTrainingMain.qryTrainingTaskSearch.Open;
  dmTrainingMain.qryTransferList.Open;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmTrainingHistory.gvEmployeeTrainingCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmTrainingHistory.gvEmployeeTrainingColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmTrainingHistory.gvEmployeeTrainingEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((gvEmployeeTraining.Controller.FocusedRowIndex = -1) AND ((AItem <> gvEmployeeTrainingLogInDate) AND (AItem <> gvEmployeeTrainingLoggedInBy) ))
    then AAllow := True else AAllow := False;
end;

procedure TfrmTrainingHistory.gvEmployeeTrainingEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmTrainingHistory.gvEmployeeTrainingKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvEmployeeTraining.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmTrainingHistory.gvEmployeeTrainingTraining_TaskPropertiesPopup(
  Sender: TObject);
begin
  inherited;
//
//  with dmTrainingMain.qryTrainingTaskSearch do begin
//    Close;
//    sql.Clear;
//    sql.Add('SELECT SubDept,TaskName FROM Training_Tasks WHERE ((SubDept = '''+sOldDept+''') OR (SubDept = '''+sTrainingDept+''')) ORDER BY SubDept, TaskName DESC');
//    Open;
//    First;
//    while not Eof do begin
////        TcxComboBoxProperties(gvEmployeeTrainingTraining_Task.Properties).Items.Add('SubDept');
//        TcxComboBoxProperties(gvEmployeeTrainingTraining_Task.Properties).Items.Add('TaskName');
//        Next;
//      end;
//  end;
end;

end.
