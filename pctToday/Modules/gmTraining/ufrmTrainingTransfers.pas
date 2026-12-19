unit ufrmTrainingTransfers;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, ComCtrls, ToolWin, Menus,
  JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient,
  cxDropDownEdit, cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmTrainingTransfers = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlFollowup: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvEmployeeTransfers: TcxGridDBTableView;
    gvEmployeeTransfersID: TcxGridDBColumn;
    gvEmployeeTransfersEmployeeID: TcxGridDBColumn;
    gvEmployeeTransfersLogInDate: TcxGridDBColumn;
    gvEmployeeTransfersLoggedInBy: TcxGridDBColumn;
    gvEmployeeTransfersFrom: TcxGridDBColumn;
    gvEmployeeTransfersTo: TcxGridDBColumn;
    gvEmployeeTransfersDate: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    procedure gvEmployeeTransfersKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvEmployeeTransfersCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvEmployeeTransfersColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvEmployeeTransfersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvEmployeeTransfersEditKeyDown(Sender: TcxCustomGridTableView;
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
    sEmployeeID, sNextFollowup, sType, sOldDept, sNewDept, sDate : String;
  end;

var
  frmTrainingTransfers: TfrmTrainingTransfers;

implementation
uses udmTrainingMain, ufrmTrainingDEF, uGasBinder;

{$R *.dfm}

procedure TfrmTrainingTransfers.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmTrainingMain.qryTransfers.Cancel;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;

end;

procedure TfrmTrainingTransfers.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.Setfocus;

  //CHECK REQUIRED FIELDS
  with dmTrainingMain.qryTransfers do begin
    if (State = dsInsert) or (State = dsEdit) then begin
    with gvEmployeeTransfers.DataController do begin
      if VarToStr(GetValue(-1, gvEmployeeTransfersDate.Index)) = '' then begin
        MessageDlg('Please fill in the ''Transfer Date'' field before saving the record.', mtError, [mbOK],0);
        exit;
      end else
      if VarToStr(GetValue(-1, gvEmployeeTransfersTo.Index)) = '' then begin
        MessageDlg('Please fill in the ''Transfer To'' field before saving the record.', mtError, [mbOK],0);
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
    FieldValues['Transfer_To']    := gvEmployeeTransfersTo.DataBinding.Field.Value;
    sNewDept                      := gvEmployeeTransfersTo.DataBinding.Field.Value;
    if sOldDept <> '' then FieldValues['Transfer_From']  := sOldDept else FieldValues['Transfer_From'] := sNewDept;
    FieldValues['Transfer_Date']  := gvEmployeeTransfersDate.DataBinding.Field.Value;
    sDate                         := gvEmployeeTransfersDate.DataBinding.Field.Value;
    Post;
    Refresh;
    end;
  end;
  
  with dmTrainingMain.qryTrainingDEF do begin
    Edit;
    if sNewDept <> '' then begin
    FieldValues['SubDept']   := sNewDept;
    FieldValues['LastTransferDate']   := sDate;
    Post;
    end;
  end;

  sNewDept     := '';
  sDate        := '';
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmTrainingTransfers.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmTrainingTransfers.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmTrainingMain.qryTrainingDEF do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Training_Employees WHERE ID = '''+sEmployeeID+''' ');
    Open;
  end;

  with dmTrainingMain.qryTransfers do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Training_Transfers WHERE EmployeeID = '''+sEmployeeID+''' ORDER BY LoggedInDate DESC');
    Open;
  end;

  dmTrainingMain.qryTransferList.Open;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmTrainingTransfers.gvEmployeeTransfersCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmTrainingTransfers.gvEmployeeTransfersColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmTrainingTransfers.gvEmployeeTransfersEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((gvEmployeeTransfers.Controller.FocusedRowIndex = -1) AND ((AItem <> gvEmployeeTransfersLogInDate) AND (AItem <> gvEmployeeTransfersLoggedInBy) AND (AItem <> gvEmployeeTransfersFrom)))
    then AAllow := True else AAllow := False;
end;

procedure TfrmTrainingTransfers.gvEmployeeTransfersEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmTrainingTransfers.gvEmployeeTransfersKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvEmployeeTransfers.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

end.
