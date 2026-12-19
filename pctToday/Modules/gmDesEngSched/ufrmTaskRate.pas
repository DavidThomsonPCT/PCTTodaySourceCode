unit ufrmTaskRate;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxGraphics, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxDBLookupComboBox, cxCalendar, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGrid, StdCtrls, cxDBEdit, cxContainer, cxMaskEdit, cxDropDownEdit,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin, cxLookupEdit,
  cxDBLookupEdit, uGasBinder, dxSkinscxPCPainter, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Vcl.AppEvnts;

type
  TfrmTaskRate = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    edRate: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    gvTaskRate: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvTaskRateID: TcxGridDBColumn;
    gvTaskRateTaskNameID: TcxGridDBColumn;
    gvTaskRateTaskRate: TcxGridDBColumn;
    gvTaskRateLoggedIn: TcxGridDBColumn;
    gvTaskRateLoggedInBy: TcxGridDBColumn;
    cbDept: TcxComboBox;
    cbTask: TcxLookupComboBox;
    procedure gvTaskRateEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvTaskRateKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvTaskRateCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvTaskRateColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvTaskRateEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure LoadData;
    procedure cbTaskEnter(Sender: TObject);
    procedure cbTaskPropertiesChange(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbDeptEnter(Sender: TObject);
  private
    { Private declarations }
    sTask : string;
  public
    { Public declarations }
  end;

var
  frmTaskRate: TfrmTaskRate;

implementation
uses udmDesEngSched;

{$R *.dfm}



procedure TfrmTaskRate.btnCancelClick(Sender: TObject);
begin
  inherited;
  with dmDesEngSched do begin
    qryTaskName.Cancel;
    qryTaskIDLookup.Cancel;
    qryTaskRates.Cancel;
    qryTaskNameLookup.Cancel;
    qryCurrentRate.Cancel;
  end;
end;

procedure TfrmTaskRate.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
   if dmDesEngSched.qryTaskRates.State in [dsInsert, dsEdit] then
    with dmDesEngSched.qryTaskRates do begin
      FieldValues['LoggedIn'] := Now;
      FieldValues['LoggedInBy'] := GasBinder.UserID;
      FieldValues['TaskNameID'] := sTask;
      Post;
    end;
end;

procedure TfrmTaskRate.cbDeptEnter(Sender: TObject);
begin
  inherited;
  cbTask.Text := '';
end;

procedure TfrmTaskRate.cbTaskEnter(Sender: TObject);
begin
  inherited;
  with dmDesEngSched.qryTaskName do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM DesEngTasks WHERE Dept LIKE ''' + cbDept.Text + ''' ');
    Open;
  end;
end;

procedure TfrmTaskRate.cbTaskPropertiesChange(Sender: TObject);
begin
  inherited;
  if (cbDept.Text = '') or (cbTask.Text = '') then exit;
  
  with dmDesEngSched.qryTaskIDLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT TaskID FROM DesEngTasks WHERE Dept = ''' + cbDept.Text + ''' AND Name = ''' + cbTask.Text + ''' ');
    Open;
    sTask := FieldValues['TaskID'];
   end;
   LoadData;
end;

procedure TfrmTaskRate.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  btnCancel.Click;
end;

procedure TfrmTaskRate.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;

end;

procedure TfrmTaskRate.FormShow(Sender: TObject);
begin
  inherited;
  cbDept.SetFocus;
end;

procedure TfrmTaskRate.gvTaskRateCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmTaskRate.gvTaskRateColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmTaskRate.gvTaskRateEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
       if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := false;
end;

procedure TfrmTaskRate.gvTaskRateEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmTaskRate.gvTaskRateKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
    if gvTaskRate.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmTaskRate.LoadData;
begin
  inherited;
  with dmDesEngSched.qryTaskRates do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM DesEngTaskRates WHERE TaskNameID = ''' + sTask + ''' ');
    Open;
  end;

  //with dmDesEngSched.qryTaskNameLookup do begin
//    Close;
//    Sql.Clear;
//    Sql.Add('SELECT * FROM DesEngTasks WHERE TaskID = ''' + sTask + ''' ');
//    Open;
//  end;

  with dmDesEngSched.qryCurrentRate do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM DesEngRates_Current WHERE TaskNameID = ''' + sTask + ''' ');
    Open;
  end;
end;

end.
