unit ufrmTrainingEvals;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, ComCtrls, ToolWin, Menus,
  JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient,
  cxDropDownEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmTrainingEvals = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlFollowup: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvEmployeeEvals: TcxGridDBTableView;
    gvEmployeeEvalsID: TcxGridDBColumn;
    gvEmployeeEvalsEmployeeID: TcxGridDBColumn;
    gvEmployeeEvalsLogInDate: TcxGridDBColumn;
    gvEmployeeEvalsLoggedInBy: TcxGridDBColumn;
    gvEmployeeEvalsType: TcxGridDBColumn;
    gvEmployeeEvalsComments: TcxGridDBColumn;
    gvEmployeeEvalsFollowUpDate: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    procedure gvEmployeeEvalsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvEmployeeEvalsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvEmployeeEvalsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvEmployeeEvalsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvEmployeeEvalsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnPostClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sEmployeeID, sNextFollowup, sType : String;
  end;

var
  frmTrainingEvals: TfrmTrainingEvals;

implementation
uses udmTrainingMain, ufrmTrainingDEF, uGasBinder;

{$R *.dfm}

procedure TfrmTrainingEvals.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmTrainingMain.qryEvals.Cancel;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;

end;

procedure TfrmTrainingEvals.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.Setfocus;

  //CHECK REQUIRED FIELDS
  with dmTrainingMain.qryEvals do begin
    if (State = dsInsert) or (State = dsEdit) then begin
    with gvEmployeeEvals.DataController do begin
      if VarToStr(GetValue(-1, gvEmployeeEvalsFollowUpDate.Index)) = '' then begin
        MessageDlg('Please fill in the ''Next Evaluation Date'' field before saving the record.', mtError, [mbOK],0);
        exit;
      end else
      if VarToStr(GetValue(-1, gvEmployeeEvalsType.Index)) = '' then begin
        MessageDlg('Please fill in the ''Evaluation Type'' field before saving the record.', mtError, [mbOK],0);
        exit;
      end
//      else if VarToStr(GetValue(-1, gvEmployeeEvalsComments.Index)) = '' then begin
//        MessageDlg('Please fill in the ''Contact'' field before saving the record.', mtError, [mbOK],0);
//        exit;
//      end;
    end;    // with

  //POST
    Edit;
    FieldValues['LoggedInDate']   := Now;
    FieldValues['LoggedInBy']     := gasBinder.UserID;
    FieldValues['EmployeeID']     := sEmployeeID;
    FieldValues['EvalType']       := gvEmployeeEvalsType.DataBinding.Field.Value;
    sType                         := gvEmployeeEvalsType.DataBinding.Field.Value;
    FieldValues['EvalComments']   := gvEmployeeEvalsComments.DataBinding.Field.Value;
    FieldValues['EvalDate']       := gvEmployeeEvalsFollowUpDate.DataBinding.Field.Value;
    sNextFollowup                 := gvEmployeeEvalsFollowUpDate.DataBinding.Field.Value;
    Post;
    end;
  end;
  
  with dmTrainingMain.qryTrainingDEF do begin
    Edit;
    if sNextFollowup <> '' then begin
    FieldValues['EvalDate']   := sNextFollowup;
    FieldValues['EvalType']   := sType;
    Post;
    end;
  end;

  sNextFollowup     := '';
  sType             := '';
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmTrainingEvals.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmTrainingEvals.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmTrainingMain.qryTrainingDEF do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Training_Employees WHERE ID = '''+sEmployeeID+''' ');
    Open;
  end;

  with dmTrainingMain.qryEvals do begin
    Close;
    sql.Clear;                        
    sql.Add('SELECT * FROM Training_Evals WHERE EmployeeID = '''+sEmployeeID+''' ORDER BY LoggedInDate DESC');
    Open;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmTrainingEvals.gvEmployeeEvalsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmTrainingEvals.gvEmployeeEvalsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmTrainingEvals.gvEmployeeEvalsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((gvEmployeeEvals.Controller.FocusedRowIndex = -1) AND ((AItem <> gvEmployeeEvalsLogInDate) AND (AItem <> gvEmployeeEvalsLoggedInBy)))
    then AAllow := True else AAllow := False;
end;

procedure TfrmTrainingEvals.gvEmployeeEvalsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmTrainingEvals.gvEmployeeEvalsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvEmployeeEvals.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

end.
