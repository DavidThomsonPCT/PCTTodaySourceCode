unit ufrmChangelogEmployeeAutoInsurance;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxContainer, cxCurrencyEdit,
  cxCalendar, cxTextEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxDBEdit, Vcl.StdCtrls, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxDBLookupComboBox, dxUIAClasses, cxHyperLinkEdit,
  Winapi.ShellAPI, System.IOUtils;

type
  TfrmChangelogEmployeeAutoInsurance = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datChangelog: TFDQuery;
    qryEmployee: TFDQuery;
    dsChangelog: TDataSource;
    dsEmployee: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvChangelog: TcxGridDBTableView;
    lvChangelog: TcxGridLevel;
    grdChangelog: TcxGrid;
    Label1: TLabel;
    edtFullName: TcxDBTextEdit;
    Label2: TLabel;
    edtJobTitle: TcxDBTextEdit;
    Label3: TLabel;
    edtMainDepartment: TcxDBTextEdit;
    Label4: TLabel;
    edtDepartment: TcxDBTextEdit;
    Label5: TLabel;
    edtManager: TcxDBTextEdit;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogEmployeeID: TcxGridDBColumn;
    tvChangelogExpireDate: TcxGridDBColumn;
    tvChangelogLoggedBy: TcxGridDBColumn;
    tvChangelogLoggedDate: TcxGridDBColumn;
    updAutoInsuranceExpires: TFDCommand;
    tvChangelogPolicyNumber: TcxGridDBColumn;
    tvChangelogLinkToPolicy: TcxGridDBColumn;
    qryGetInsurancePath: TFDQuery;
    procedure tvChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure datChangelogNewRecord(DataSet: TDataSet);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangelogAfterPost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    FEmployeeID: integer;
    FUserID, FInsurancePath: String;
    { Private declarations }
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmChangelogEmployeeAutoInsurance: TfrmChangelogEmployeeAutoInsurance;

implementation

{$R *.dfm}

uses udmEmployees;

procedure TfrmChangelogEmployeeAutoInsurance.acCancelExecute(Sender: TObject);
begin
  datChangelog.Cancel;
  datChangelog.Close;
  datChangelog.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  datChangelog.Open;
end;

procedure TfrmChangelogEmployeeAutoInsurance.acNewExecute(Sender: TObject);
begin
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
  datChangelog.Insert;
end;

procedure TfrmChangelogEmployeeAutoInsurance.acSaveExecute(Sender: TObject);
begin
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
end;

procedure TfrmChangelogEmployeeAutoInsurance.ActionManager1Update(
  Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datChangelog.Active and (datChangelog.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmChangelogEmployeeAutoInsurance.datChangelogAfterPost(
  DataSet: TDataSet);
begin
  updAutoInsuranceExpires.ParamByName('AutoInsuranceExpireDate').AsDateTime := DataSet.FieldByName('ExpireDate').AsDateTime;
  updAutoInsuranceExpires.ParamByName('EmployeeID').AsInteger := DataSet.FieldByName('EmployeeID').AsInteger;
  updAutoInsuranceExpires.Execute();
end;

procedure TfrmChangelogEmployeeAutoInsurance.datChangelogNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangelogEmployeeAutoInsurance.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datChangelog.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangelog.Post
    else
      datChangelog.Cancel;
  end;
end;

procedure TfrmChangelogEmployeeAutoInsurance.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
end;

procedure TfrmChangelogEmployeeAutoInsurance.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
end;

procedure TfrmChangelogEmployeeAutoInsurance.FormShow(Sender: TObject);
begin
  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qryEmployee.Open;

  datChangelog.Close;
  datChangelog.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  datChangelog.Open;

  qryGetInsurancePath.Close;
  qryGetInsurancePath.Open();
  if qryGetInsurancePath.RecordCount = 1 then
  begin
    FInsurancePath := qryGetInsurancePath.FieldByName('InsurancePolicyPath').AsString;
  end;
  qryGetInsurancePath.Close;
end;

procedure TfrmChangelogEmployeeAutoInsurance.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvChangelogExpireDate) or
      (AItem = tvChangelogPolicyNumber) or
      (AItem = tvChangelogLinkToPolicy) then AAllow := True;

end;

procedure TfrmChangelogEmployeeAutoInsurance.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  I, FileCount, NameLen: Integer;
  S, FileName: string;
  ctrl: TWinControl;
begin
  if Length(FInsurancePath) = 0 then exit;

  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do
  begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

    ctrl := FindVCLWindow(Mouse.CursorPos);
    FileName := Trim(ExtractFileName(s));

    if not(datChangelog.State in [dsEdit,dsinsert]) then datChangelog.Edit;
    datChangelog.FieldByName('LinkToPolicy').AsString := FInsurancePath+'\'+FileName;
    if not(TDirectory.Exists(FInsurancePath)) then TDirectory.CreateDirectory(FInsurancePath);
    TFile.Copy(Trim(s),FInsurancePath+'\'+FileName,True);
  end;
  DragFinish(hDrop);
end;

end.
