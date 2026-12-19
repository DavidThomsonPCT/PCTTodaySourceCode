unit ufrmGroupPerformance;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxCheckBox, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Data.Win.ADODB, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, Vcl.StdCtrls, Datasnap.DBClient, Datasnap.Provider, cxContainer,
  cxMemo, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, dxCore, cxDateUtils, cxCalendar, dxUIAClasses;

type
  TfrmGroupPerformance = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlFollowUpInfo: TJvCaptionPanel;
    pnlSelectEmployees: TJvCaptionPanel;
    qryEmployees: TADODataSet;
    dsEmployees: TDataSource;
    tvEmployees: TcxGridDBTableView;
    lvEmployees: TcxGridLevel;
    grdEmployees: TcxGrid;
    tvEmployeesID: TcxGridDBColumn;
    tvEmployeesLegalLastName: TcxGridDBColumn;
    tvEmployeesLegalFirstName: TcxGridDBColumn;
    tvEmployeesPosition: TcxGridDBColumn;
    tvEmployeesMainDept: TcxGridDBColumn;
    tvEmployeesSubDept: TcxGridDBColumn;
    tvEmployeesContactName: TcxGridDBColumn;
    tvEmployeesAttendance: TcxGridDBColumn;
    dspEmployees: TDataSetProvider;
    cdsEmployees: TClientDataSet;
    cdsEmployeesID: TBCDField;
    cdsEmployeesLegalLastName: TWideStringField;
    cdsEmployeesLegalFirstName: TWideStringField;
    cdsEmployeesContactName: TWideStringField;
    cdsEmployeesMainDept: TWideStringField;
    cdsEmployeesSubDept: TWideStringField;
    cdsEmployeesAttendance: TBooleanField;
    Label1: TLabel;
    qrySubDept: TADODataSet;
    dsSubDept: TDataSource;
    cbSubDept: TcxLookupComboBox;
    qryMainCate: TADODataSet;
    qrySubCate: TADODataSet;
    dsMainCate: TDataSource;
    dsSubCate: TDataSource;
    Label2: TLabel;
    cbMainCate: TcxLookupComboBox;
    Label3: TLabel;
    cbSubCate: TcxLookupComboBox;
    Label4: TLabel;
    mComments: TcxMemo;
    datPerformance: TADODataSet;
    edtDate: TcxDateEdit;
    Label5: TLabel;
    cdsEmployeesJobTitle: TStringField;
    procedure tvEmployeesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure cbSubDeptPropertiesInitPopup(Sender: TObject);
    procedure cbMainCatePropertiesInitPopup(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
    procedure GetData;
    procedure SaveComments;
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmGroupPerformance: TfrmGroupPerformance;

implementation

{$R *.dfm}

uses udmEmployeeTraining;

procedure TfrmGroupPerformance.acCancelExecute(Sender: TObject);
begin
  mComments.Lines.Clear;
  GetData;
end;

procedure TfrmGroupPerformance.acSaveExecute(Sender: TObject);
begin
  SaveComments;
  GetData;
end;

procedure TfrmGroupPerformance.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    cdsEmployees.Active and ((cdsEmployees.State in [dsEdit, dsInsert]) or (cdsEmployees.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmGroupPerformance.cbMainCatePropertiesInitPopup(Sender: TObject);
begin
  qrySubCate.Filter := 'Main_Category = ' + QuotedStr(cbMainCate.Text);
  qrySubCate.Filtered := True;
end;

procedure TfrmGroupPerformance.cbSubDeptPropertiesInitPopup(Sender: TObject);
begin
  cdsEmployees.Filter := 'SubDept = ' + QuotedStr(cbSubDept.Text);
  cdsEmployees.Filtered := True;
end;

procedure TfrmGroupPerformance.FormShow(Sender: TObject);
begin
  GetData;
end;

procedure TfrmGroupPerformance.GetData;
begin
  qrySubDept.Close;
  qrySubDept.Open;

  qryMainCate.CLose;
  qryMainCate.Open;

  qrySubCate.Close;
  qrySubCate.Open;

  cdsEmployees.Close;
  cdsEmployees.Open;
end;

procedure TfrmGroupPerformance.SaveComments;
begin
  if cdsEmployees.State in [dsEdit, dsInsert] then cdsEmployees.Post;
  Screen.Cursor := crSQLWait;
  cdsEmployees.DisableControls;
  cdsEmployees.First;
  datPerformance.Close;
  datPerformance.Open;
  while not cdsEmployees.eof do
  begin
    if cdsEmployees.FieldByName('Attendance').AsBoolean then
    begin
      datPerformance.Insert;
      datPerformance.FieldByName('EmployeeID').Asinteger := cdsEmployees.FieldByName('ID').AsInteger;
      datPerformance.FieldByName('LogInDate').AsDateTime := Now;
      datPerformance.FieldByName('LoggedInBy').AsString := FUserID;
      datPerformance.FieldByName('PerformanceDate').AsDateTime := edtDate.Date;
      datPerformance.FieldByName('MainCategory').AsString := cbMainCate.Text;
      datPerformance.FieldByName('SubCategory').AsString := cbSubCate.Text;
      datPerformance.FieldByName('Comments').AsString := mComments.Text;
      datPerformance.Post;
    end;
    cdsEmployees.Next;
  end;
  cdsEmployees.First;
  Screen.Cursor := crDefault;
  cdsEmployees.EnableControls;
end;

procedure TfrmGroupPerformance.tvEmployeesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvEmployeesAttendance then AAllow := True;
end;

end.
