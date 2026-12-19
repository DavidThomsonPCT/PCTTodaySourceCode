unit ufrmAppRelease;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxPC, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxDBEdit, cxMaskEdit, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, System.Actions, Vcl.ActnList, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Menus, JvMenus, JvComponentBase, JvSystemPopup,
  dxBarBuiltInMenu, dxScrollbarAnnotations, Vcl.PlatformDefaultStyleActnCtrls,
  Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmAppRelease = class(TForm)
    pmTask: TPopupMenu;
    Enable1: TMenuItem;
    qryCurrentVersion: TFDQuery;
    SaveDialog1: TSaveDialog;
    datAppRelease: TFDQuery;
    dsAppRelease: TDataSource;
    qryExeName: TFDQuery;
    dsExeName: TDataSource;
    qryTask: TFDQuery;
    dsTask: TDataSource;
    qryUser: TFDQuery;
    dsUser: TDataSource;
    qryAppReleases: TFDQuery;
    dsAppReleases: TDataSource;
    pnlMain: TPanel;
    gbRelease: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    btnCreateReleaseTxt: TButton;
    btnSaveReleaseTxt: TButton;
    cxPageControl1: TcxPageControl;
    tsReleases: TcxTabSheet;
    grdReleases: TcxGrid;
    tvReleases: TcxGridDBTableView;
    tvReleasesAppReleaseID: TcxGridDBColumn;
    tvReleasesTaskID: TcxGridDBColumn;
    tvReleasesexeName: TcxGridDBColumn;
    tvReleasesAppName: TcxGridDBColumn;
    tvReleasesReleaseDate: TcxGridDBColumn;
    tvReleasesReleaseVersion: TcxGridDBColumn;
    tvReleasesReleaseBy: TcxGridDBColumn;
    tvReleasesReleaseByName: TcxGridDBColumn;
    lvReleases: TcxGridLevel;
    tsReleaseTxt: TcxTabSheet;
    mNewTxt: TMemo;
    gbApplication: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    clkExeName: TcxDBLookupComboBox;
    cxDBTextEdit1: TcxDBTextEdit;
    Panel1: TPanel;
    Label2: TLabel;
    clkTask: TcxDBLookupComboBox;
    cmdProjectRelease: TFDCommand;
    pmApplications: TPopupMenu;
    Application1: TMenuItem;
    ActionManager1: TActionManager;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    cbProject: TCheckBox;
    acSave: TAction;
    acNew: TAction;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure Enable1Click(Sender: TObject);
    procedure btnCreateReleaseTxtClick(Sender: TObject);
    procedure btnSaveReleaseTxtClick(Sender: TObject);
    procedure clkExeNameExit(Sender: TObject);
    procedure clkExeNamePropertiesChange(Sender: TObject);
    procedure clkExeNamePropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure cxPageControl1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure datAppReleaseNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Application1Click(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
  private
    FTaskID: Integer;
    FTaskDescription: String;
    fOldReleaseTxt: TStringList;
    FAppName, FAppVersion: String;
    FProjectID: Integer;
    procedure GetAppVersion(const aexeName: String);
    procedure LoadReleaseTxt(const aexeName: string);
    procedure SetTaskDescription(const Value: String);
    procedure SetTaskID(const Value: Integer);
    procedure SetProjectID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: Integer read FProjectID write SetProjectID;
    property TaskID: Integer read FTaskID write SetTaskID;
    property TaskDescription: String read FTaskDescription write SetTaskDescription;
  end;

var
  frmAppRelease: TfrmAppRelease;

implementation

{$R *.dfm}

uses udmProgrammingTasks, ufrmApplications, ufrmITAssetApplications;

procedure TfrmAppRelease.acCancelExecute(Sender: TObject);
begin
  if datAppRelease.State in [dsEdit, dsInsert] then datAppRelease.Post;
  if datAppRelease.UpdatesPending then datAppRelease.CancelUpdates;

  qryAppReleases.Close;
  qryAppReleases.ParamByName('TaskID').AsInteger := FTaskID;
  qryAppReleases.Open();
end;

procedure TfrmAppRelease.acNewExecute(Sender: TObject);
begin
  if datAppRelease.State in [dsEdit, dsInsert] then datAppRelease.Post;
  datAppRelease.Insert;
end;

procedure TfrmAppRelease.acSaveExecute(Sender: TObject);
var
  iErrors : integer;
begin
  if datAppRelease.State in [dsEdit, dsInsert] then datAppRelease.Post;
  if datAppRelease.UpdatesPending then
  begin
    dmProgrammingTasks.conITAssests.StartTransaction;
    iErrors := datAppRelease.ApplyUpdates;
    if iErrors = 0 then
    begin
      datAppRelease.CommitUpdates;
      dmProgrammingTasks.conITAssests.Commit;
    end
    else
    dmProgrammingTasks.conITAssests.Rollback;
  end;

  if cbProject.Checked then
  begin
    cmdProjectRelease.ParamByName('TaskID').AsInteger := FTaskID;
    cmdProjectRelease.Execute();
  end;

  qryAppReleases.Close;
  qryAppReleases.ParamByName('TaskID').AsInteger := FTaskID;
  qryAppReleases.Open();
end;

procedure TfrmAppRelease.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  if datAppRelease.Active then
  begin
    acSave.Enabled := ((datAppRelease.UpdatesPending) or (datAppRelease.State in [dsEdit, dsInsert]));
    acCancel.Enabled := acSave.Enabled;
  end;
end;

procedure TfrmAppRelease.Application1Click(Sender: TObject);
var
  frmITAssetApplications: TfrmITAssetApplications;
begin
  Screen.Cursor := crHourGlass;
  frmITAssetApplications := TfrmITAssetApplications.Create(Self);
  try
    frmITAssetApplications.ShowModal;
  finally
    frmITAssetApplications.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAppRelease.btnCreateReleaseTxtClick(Sender: TObject);
var
  I: Integer;
  qry: TFDQuery;
begin
  LoadReleaseTxt(datAppRelease.FieldByName('exeName').AsString);

  mNewTxt.Lines.Clear;
  mNewTxt.Lines.Append(datAppRelease.FieldByName('AppName').AsString +
    '                                Application: ' +
    datAppRelease.FieldByName('exeName').AsString);
  mNewTxt.Lines.Append('------------------------------------------------------------------------------------');
  mNewTxt.Lines.Append
    ('Version: '+datAppRelease.FieldByName('ReleaseVersion').AsString +
     ' - '+ datAppRelease.FieldByName('ReleaseDate').AsString);
  mNewTxt.Lines.Append('Release Notes:');


  if cbProject.Checked then
  begin
    qry := TFDQuery.Create(nil);
    qry.Connection := dmProgrammingTasks.conITAssests;
    qry.SQL.Append(' SELECT '' - '' + Description AS Description FROM Task T ');
    qry.SQL.Append(' WHERE ProjectID = '+IntToStr(FProjectID)+' AND StatusID = 2');
    qry.Open();
    while not qry.eof do
    begin
      mNewTxt.Lines.Append(qry.FieldByName('Description').AsString);
      qry.Next;
    end;
    qry.Close;
    qry.Free;
  end
  else
  begin
    mNewTxt.Lines.Append(' - '+FTaskDescription);
  end;

  for I := 1 to fOldReleaseTxt.Count - 1 do
  begin
    mNewTxt.Lines.Append(fOldReleaseTxt.Strings[I]);
  end;

  mNewTxt.SetFocus;
  mNewTxt.SelStart := 0;
  mNewTxt.Perform(EM_SCROLLCARET, 0, 0);
end;

procedure TfrmAppRelease.btnSaveReleaseTxtClick(Sender: TObject);
begin
  SaveDialog1.InitialDir := ExtractFilePath(Application.ExeName);
  SaveDialog1.FileName := ChangeFileExt(datAppRelease.FieldByName('exeName').AsString,'.txt');
  if SaveDialog1.Execute then
  begin
    mNewTxt.Lines.SaveToFile(SaveDialog1.FileName);
  end;
end;

procedure TfrmAppRelease.clkExeNameExit(Sender: TObject);
begin
  GetAppVersion(clkExeName.Text);
  if datAppRelease.State in [dsEdit, dsInsert] then
  begin
    if datAppRelease.FieldByName('AppName').AsString <> FAppName then
      datAppRelease.FieldByName('AppName').AsString := FAppName;

    if datAppRelease.FieldByName('ReleaseVersion').AsString <> FAppVersion then
      datAppRelease.FieldByName('ReleaseVersion').AsString := FAppVersion;
  end;
end;

procedure TfrmAppRelease.clkExeNamePropertiesChange(Sender: TObject);
begin
  mNewTxt.Clear;
end;

procedure TfrmAppRelease.clkExeNamePropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
var
  frmApplications: TfrmApplications;
  NewApplicationName: String;
begin
  with TfrmApplications.Create(Self) do
  begin
    try
      ApplicationName := AText;
      ShowModal;
    finally
      NewApplicationName := ApplicationName;
      Free;
    end;
  end;
  qryExeName.Close;
  qryExeName.Open();

  qryExeName.Locate('AppID',NewApplicationName,[]);
end;

procedure TfrmAppRelease.cxPageControl1Change(Sender: TObject);
begin
  btnCreateReleaseTxt.Visible := cxPageControl1.ActivePage = tsReleaseTxt;
  btnSaveReleaseTxt.Visible := cxPageControl1.ActivePage = tsReleaseTxt;
end;

procedure TfrmAppRelease.datAppReleaseNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('TaskID').AsInteger := FTaskID;
end;

procedure TfrmAppRelease.Enable1Click(Sender: TObject);
begin
  clkTask.Enabled := True;
end;

procedure TfrmAppRelease.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datAppRelease.State in [dsEdit, dsInsert] then datAppRelease.Post;
  if datAppRelease.UpdatesPending then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datAppRelease.ApplyUpdates(0)
    else
      datAppRelease.CancelUpdates;
  end;
  datAppRelease.Close;
end;

procedure TfrmAppRelease.FormCreate(Sender: TObject);
begin
  fOldReleaseTxt := TStringList.Create;
end;

procedure TfrmAppRelease.FormDestroy(Sender: TObject);
begin
  fOldReleaseTxt.Free;
end;

procedure TfrmAppRelease.FormShow(Sender: TObject);
begin
  datAppRelease.Close;
  datAppRelease.ParamByName('TaskID').AsInteger := FTaskID;
  datAppRelease.Open();

  if datAppRelease.RecordCount = 0 then
  begin
    datAppRelease.Insert;
  end;

  qryUser.Close;
  qryUser.Open();

  qryTask.Close;
  qryTask.Open();

  qryExeName.Close;
  qryExeName.Open();

  qryAppReleases.Close;
  qryAppReleases.ParamByName('TaskID').AsInteger := FTaskID;
  qryAppReleases.Open();

  cbProject.Visible := FProjectID <> 1;
end;

procedure TfrmAppRelease.GetAppVersion(const aexeName: String);
begin
  FAppName := '';
  FAppVersion := '';

  qryCurrentVersion.Close;
  qryCurrentVersion.ParamByName('AppID').AsString := aexeName;
  qryCurrentVersion.Open();
  if qryCurrentVersion.RecordCount = 1 then
  begin
    FAppName := qryCurrentVersion.FieldByName('Application').AsString;
    FAppVersion := qryCurrentVersion.FieldByName('CurrentVersion').AsString;
  end;
  qryCurrentVersion.Close;
end;

procedure TfrmAppRelease.LoadReleaseTxt(const aexeName: string);
var
  ReleaseName: String;
begin
  ReleaseName := ChangeFileExt(aexeName,'.txt');
  fOldReleaseTxt.Clear;
  if FileExists('\\pct-fs1\pcti$\Applications\pctToday\Modules\'+ReleaseName) then
    fOldReleaseTxt.LoadFromFile('\\pct-fs1\pcti$\Applications\pctToday\Modules\'+ReleaseName);
end;

procedure TfrmAppRelease.SetProjectID(const Value: Integer);
begin
  FProjectID := Value;
end;

procedure TfrmAppRelease.SetTaskDescription(const Value: String);
begin
  FTaskDescription := Value;
end;

procedure TfrmAppRelease.SetTaskID(const Value: Integer);
begin
  FTaskID := Value;
end;

end.
