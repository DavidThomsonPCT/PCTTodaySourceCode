unit ufrmTaskDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCheckBox,
  cxDBEdit, cxDropDownEdit, cxCalc, cxTextEdit, cxMaskEdit, cxSpinEdit,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCurrencyEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxImageComboBox, cxHyperLinkEdit, cxMemo, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxCalendar, Vcl.Buttons, System.UITypes,
  Datasnap.DBClient, Datasnap.Provider, dxUIAClasses;

type
  TfrmTaskDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datTask: TADODataSet;
    dsTask: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlTask: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtName: TcxDBTextEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtTaskID: TcxDBCurrencyEdit;
    edtTaskNum: TcxDBCurrencyEdit;
    edtPriority: TcxDBCurrencyEdit;
    qryDepts: TADODataSet;
    dsDepts: TDataSource;
    edtDepartmentID: TcxDBLookupComboBox;
    edtDescription: TcxDBMemo;
    edtAvgTimeOnTask: TcxDBCurrencyEdit;
    edtDocumentLink: TcxDBHyperLinkEdit;
    edtTaskActive: TcxDBImageComboBox;
    Label9: TLabel;
    datRates: TADODataSet;
    dsRates: TDataSource;
    btnPDF: TButton;
    btnClearPDF: TSpeedButton;
    OpenDialog1: TOpenDialog;
    ToolButton2: TToolButton;
    btnDepartments: TToolButton;
    qryDocLinkPath: TADODataSet;
    pnlRates: TJvCaptionPanel;
    grdRates: TcxGrid;
    tvRates: TcxGridDBTableView;
    tvRatesID: TcxGridDBColumn;
    tvRatesTaskNameID: TcxGridDBColumn;
    tvRatesTaskRate: TcxGridDBColumn;
    tvRatesLoggedIn: TcxGridDBColumn;
    tvRatesLoggedInBy: TcxGridDBColumn;
    lvRates: TcxGridLevel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnClearPDFClick(Sender: TObject);
    procedure btnPDFClick(Sender: TObject);
    procedure datTaskBeforePost(DataSet: TDataSet);
    procedure datTaskAfterPost(DataSet: TDataSet);
    procedure btnDepartmentsClick(Sender: TObject);
    procedure datRatesNewRecord(DataSet: TDataSet);
    procedure tvRatesCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvRatesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvRatesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRatesEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);

  private
    FTaskID: integer;
    FUserID: String;
    procedure SetTaskID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    function GetDocumentLinkPath(): String;
    property TaskID: integer read FTaskID write SetTaskID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmTaskDEF: TfrmTaskDEF;

implementation

uses uGasBinder, udmTaskTrackingMaintenance, ufrmDepartmentDEF;

{$R *.dfm}

procedure TfrmTaskDEF.acCancelExecute(Sender: TObject);
begin
  datTask.Cancel;
  datRates.Cancel;
end;

procedure TfrmTaskDEF.acNewExecute(Sender: TObject);
begin
  if datTask.State in [dsEdit, dsInsert] then datTask.Post;
  if datRates.State in [dsEdit, dsInsert] then datRates.Post;
  datTask.Insert;
end;

procedure TfrmTaskDEF.acSaveExecute(Sender: TObject);
begin
  if datTask.State in [dsEdit, dsInsert] then datTask.Post;
  if datRates.State in [dsEdit, dsInsert] then datRates.Post;
end;

procedure TfrmTaskDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datTask.Active and (datTask.State in [dsEdit, dsInsert])) or
     (datRates.Active and (datRates.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);

  edtDepartmentID.Enabled := (datTask.State in [dsInsert]);

  grdRates.Enabled := not(datTask.State = dsInsert);
end;

procedure TfrmTaskDEF.btnClearPDFClick(Sender: TObject);
begin
  if not(datTask.State in [dsEdit, dsInsert]) then datTask.Edit;
  datTask.FieldByName('DocumentLink').Clear;
end;

procedure TfrmTaskDEF.btnPDFClick(Sender: TObject);
begin
  OpenDialog1.InitialDir := GetDocumentLinkPath();
  if OpenDialog1.Execute then
  begin
    if not(datTask.State in [dsEdit, dsInsert]) then datTask.Edit;
    datTask.FieldByName('DocumentLink').AsString := OpenDialog1.FileName;
  end;
end;

procedure TfrmTaskDEF.datRatesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('TaskNameID').AsString := IntToStr(FTaskID);
  DataSet.FieldByName('LoggedIn').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
end;

procedure TfrmTaskDEF.datTaskAfterPost(DataSet: TDataSet);
begin
  FTaskID := DataSet.FieldByName('TaskID').AsInteger;
end;

procedure TfrmTaskDEF.datTaskBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('TaskNum').IsNull then
  begin
    MessageDlg('Please enter a Task #.', mtError, [mbOK], 0);
    edtTaskNum.SetFocus;
    Abort;
  end;
end;

procedure TfrmTaskDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datTask.State in [dsEdit, dsinsert]) or (datRates.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datTask.State in [dsEdit, dsinsert] then datTask.Post;
      if datRates.State in [dsEdit, dsInsert] then datRates.Post;
    end
    else
    begin
      datTask.Cancel;
      datRates.Cancel;
    end;
  end;
end;

procedure TfrmTaskDEF.FormShow(Sender: TObject);
begin
  qryDepts.Close;
  qryDepts.Open;

  datTask.Close;
  datTask.Parameters.ParamByName('TaskID').Value := FTaskID;
  datTask.Open;

  datRates.Close;
  datRates.Open;
end;

function TfrmTaskDEF.GetDocumentLinkPath: String;
begin
  Result := '';
  qryDocLinkPath.Close;
  qryDocLinkPath.Open;
  if qryDocLinkPath.RecordCount = 1 then
    Result := qryDocLinkPath.Fields[0].AsString;
  qryDocLinkPath.Close;
end;

procedure TfrmTaskDEF.SetTaskID(const Value: integer);
begin
  FTaskID := Value;
end;

procedure TfrmTaskDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmTaskDEF.tvRatesCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmTaskDEF.tvRatesColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmTaskDEF.tvRatesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvRates.Controller.FocusedRowIndex = -1) and
      (AItem <> tvRatesLoggedIn) and
        (AItem <> tvRatesLoggedInBy)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmTaskDEF.tvRatesEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmTaskDEF.btnDepartmentsClick(Sender: TObject);
var
  frmDepartmentDEF: TfrmDepartmentDEF;
begin
  Screen.Cursor := crSQLWait;
  if datTask.State in [dsEdit, dsInsert] then datTask.Post;
  if datRates.State in [dsEdit, dsInsert] then datRates.Post;

  frmDepartmentDEF := TfrmDepartmentDEF.Create(Self);
  try
    frmDepartmentDEF.ShowModal;
  finally
    frmDepartmentDEF.Release;
    qryDepts.Close;
    qryDepts.Open;
  end;
  Screen.Cursor := crDefault;
end;

end.


