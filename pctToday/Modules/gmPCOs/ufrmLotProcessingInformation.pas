unit ufrmLotProcessingInformation;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxLabel, cxTextEdit, cxDBEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit,
  cxCalendar, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxHyperLinkEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, System.StrUtils,
  Vcl.StdCtrls, cxMemo, ShellAPI, JvComponentBase, JvCreateProcess, System.UITypes;

type
  TfrmLotProcessingInformation = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    edtJobNum: TcxDBTextEdit;
    edtLotNum: TcxDBTextEdit;
    edtPlan: TcxDBTextEdit;
    datProductionData: TFDQuery;
    dsProductionData: TDataSource;
    cxLabel6: TcxLabel;
    edtPCOLoggedBy: TcxDBTextEdit;
    edtPCOLoggedDate: TcxDBDateEdit;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    qryPCONumbers: TFDQuery;
    dsPCONumbers: TDataSource;
    ToolButton3: TToolButton;
    btnAdmin: TToolButton;
    cxLabel2: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtBuilderName: TcxDBTextEdit;
    qryStakeHolders: TFDQuery;
    dsStakeHolders: TDataSource;
    btnProjectFolderLink: TButton;
    btnJobFolderLink: TButton;
    btnProjectSetup: TButton;
    JvCreateProcess1: TJvCreateProcess;
    qryAllowAdmin: TFDQuery;
    cxLabel15: TcxLabel;
    mPCODescription: TcxDBMemo;
    btnProjectPCOs: TButton;
    JvCaptionPanel2: TJvCaptionPanel;
    pnlFieldMeasureScheduling: TJvCaptionPanel;
    Label23: TLabel;
    Label24: TLabel;
    edtFieldMeasureBooks: TcxDBTextEdit;
    pnlSelectionsProcessing: TJvCaptionPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label11: TLabel;
    Label32: TLabel;
    Label2: TLabel;
    Label27: TLabel;
    edtSelector: TcxDBTextEdit;
    edtBillingSheet: TcxDBTextEdit;
    edtApprovedDrawings: TcxDBTextEdit;
    pnlOrderProcessing: TJvCaptionPanel;
    Label19: TLabel;
    Label20: TLabel;
    Label18: TLabel;
    Label33: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    edtMasterContract: TcxDBTextEdit;
    edtAppliancePlumbingCounters: TcxDBTextEdit;
    edtMasterCabinetFile: TcxDBTextEdit;
    qryHasSelections: TFDQuery;
    cxLabel9: TcxLabel;
    edtFinalizedStage: TcxDBTextEdit;
    edtPCONumber: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure UpdateHeadings(const aView: TcxGridDBTableView);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnProjectFolderLinkClick(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure btnProjectSetupClick(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure btnProjectPCOsClick(Sender: TObject);
    procedure datProductionDataBeforePost(DataSet: TDataSet);
    procedure edtPCONumberEnter(Sender: TObject);
    procedure PCTRefreshButton1Click(Sender: TObject);
    procedure PCTResetGrid1Click(Sender: TObject);
    procedure PCTCollapseAll1Click(Sender: TObject);
    procedure PCTExpandAll1Click(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    procedure GetStakeHolder(const aPCOID: integer);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    function AllowAdmin(const aUserID: String): boolean;
    function HasSelections(const aJobID: integer; var aJobNum: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmLotProcessingInformation: TfrmLotProcessingInformation;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

{$R *.dfm}

uses udmPCOs, ufrmProgress, udmGASBinder,ufrmProjectPlansAmendments,
  ufrmProjectPCOs, ufrmChangeLogLotPCO;

procedure TfrmLotProcessingInformation.acCancelExecute(Sender: TObject);
begin
  datProductionData.Cancel;
end;

procedure TfrmLotProcessingInformation.acSaveExecute(Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsInsert] then datProductionData.Post;
end;

procedure TfrmLotProcessingInformation.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datProductionData.Active and (datProductionData.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmLotProcessingInformation.AllowAdmin(
  const aUserID: String): boolean;
begin
  Result := False;
  qryAllowAdmin.Close;
  qryAllowAdmin.ParamByName('UserID').AsString := aUserID;
  qryAllowAdmin.Open;
  if qryAllowAdmin.RecordCount = 1 then
  begin
    Result := qryAllowAdmin.FieldByName('AllowLotSales').AsBoolean;
  end;
  qryAllowAdmin.Close;
end;

procedure TfrmLotProcessingInformation.btnAdminClick(Sender: TObject);
begin
  edtPCONumber.Enabled := btnAdmin.Down;
end;

procedure TfrmLotProcessingInformation.btnJobFolderLinkClick(Sender: TObject);
begin
  if Length(qryJobInfo.FieldByName('JobFolderLink').AsString) = 0 then
    MessageDlg('No Job Folder Link', mtError, [mbOK],0)
  else
    ShellExecute(Handle, 'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmLotProcessingInformation.btnProjectFolderLinkClick(
  Sender: TObject);
begin
  if Length(qryJobInfo.FieldByName('ProjectFolderLink').AsString) = 0 then
    MessageDlg('No Project Folder Link', mtError, [mbOK],0)
  else
    ShellExecute(Handle, 'open', PChar(qryJobInfo.FieldByName('ProjectFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmLotProcessingInformation.btnProjectPCOsClick(Sender: TObject);
var
  frmProjectPCOs : TfrmProjectPCOs;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  frmProjectPCOs := TfrmProjectPCOs.Create(self);
  try
    frmProjectPCOs.ProjectID := qryJobInfo.FieldByName('ProjectID').AsInteger;
    frmProjectPCOs.UserID := FUserID;
    frmProjectPCOs.ShowModal;
  finally
    frmProjectPCOs.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLotProcessingInformation.btnProjectSetupClick(Sender: TObject);
var
  frmProjectPlansAmendments: TfrmProjectPlansAmendments;
begin
  frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
  try
    frmProjectPlansAmendments.ProjectID := qryJobInfo.FieldByName('ProjectID').AsInteger;
    frmProjectPlansAmendments.UserID := FUserID;
    frmProjectPlansAmendments.ShowModal;
  finally
    frmProjectPlansAmendments.Release;
  end;
end;

procedure TfrmLotProcessingInformation.datProductionDataBeforePost(
  DataSet: TDataSet);
var
  FJobNum: integer;
begin
  if HasSelections(Dataset.FieldByName('JobID').AsInteger,FJobNum) then
  begin
    MessageDlg('Job#: '+IntToStr(FJobNum)+' has Lot Selections.'+#13+#10+'Cannot assign new PCO#.', mtError, [mbOK], 0);
    DataSet.Cancel;
    Abort;
  end
end;

procedure TfrmLotProcessingInformation.edtPCONumberEnter(Sender: TObject);
var
  frmChangeLogLotPCO: TfrmChangeLogLotPCO;
begin
  if ContainsText(qryJobInfo.FieldByName('FinalizedStage').AsString,'1 - Unreleased') or
      ContainsText(qryJobInfo.FieldByName('FinalizedStage').AsString,'2 - Released') then
  begin
    if datProductionData.State in dsEditModes then datProductionData.Post;

    frmChangeLogLotPCO := TfrmChangeLogLotPCO.Create(Self);
    try
      frmChangeLogLotPCO.ProjectID := qryJobInfo.FieldByName('ProjectID').AsInteger;
      frmChangeLogLotPCO.JobID := FJobID;
      frmChangeLogLotPCO.UserID := FUserID;
      frmChangeLogLotPCO.ShowModal;
    finally
      frmChangeLogLotPCO.Release;

      datProductionData.Close;
      datProductionData.ParamByName('JobID').AsInteger := FJobID;
      datProductionData.Open();

      qryPCONumbers.Close;
      qryPCONumbers.ParamByName('PCOID').AsInteger :=  datProductionData.FieldByName('PCOID').AsInteger;
      qryPCONumbers.open();

      GetStakeHolder(datProductionData.FieldByName('PCOID').AsInteger);
      ToolBar1.SetFocus;
    end;
  end
  else
    MessageDlg('Stage has advanced too far for PCO to be changed.'+#13+#10+'Please see IT.', mtError, [mbOK], 0);
end;

procedure TfrmLotProcessingInformation.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1: String;
  sCurrDir: String;
begin
  try
    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with jvCreateProcess1 do
    begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
      Commandline  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end; // with createprocess

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
  end;  // try/except
end;

procedure TfrmLotProcessingInformation.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProductionData.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProductionData.Post
    else
      datProductionData.Cancel;
  end;
end;

procedure TfrmLotProcessingInformation.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  datProductionData.Close;
  datProductionData.ParamByName('JobID').AsInteger := FJobID;
  datProductionData.Open();

  qryPCONumbers.Close;
  qryPCONumbers.ParamByName('PCOID').AsInteger :=  datProductionData.FieldByName('PCOID').AsInteger;
  qryPCONumbers.open();

  GetStakeHolder(datProductionData.FieldByName('PCOID').AsInteger);

  btnAdmin.Enabled := AllowAdmin(FUserID);

  ToolBar1.SetFocus;
end;

procedure TfrmLotProcessingInformation.GetLatestAppVersion(
  sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  with dmGASBinder.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

  with JvCreateProcess1 do begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with
end;

procedure TfrmLotProcessingInformation.GetStakeHolder(const aPCOID: integer);
begin
  qryStakeHolders.Close;
  qryStakeHolders.ParamByName('PCOID').AsInteger := aPCOID;
  qryStakeHolders.Open()
end;

function TfrmLotProcessingInformation.HasSelections(const aJobID: integer;
  var aJobNum: integer): boolean;
begin
  Result := False;
  aJobNum := 0;
  qryHasSelections.Close;
  qryHasSelections.ParamByName('JobID').AsInteger := aJobID;
  qryHasSelections.Open();
  if qryHasSelections.RecordCount = 1 then
  begin
    Result := True;
    aJobNum := qryHasSelections.FieldByName('JobNum').AsInteger;
  end;
  qryHasSelections.Close;
end;

procedure TfrmLotProcessingInformation.PCTCollapseAll1Click(Sender: TObject);
begin
  MessageDlg('There are no grids on this form to Collapse', mtInformation, [mbOK], 0);
end;

procedure TfrmLotProcessingInformation.PCTExpandAll1Click(Sender: TObject);
begin
  MessageDlg('There are no grids on this form to Expand', mtInformation, [mbOK], 0);
end;

procedure TfrmLotProcessingInformation.PCTRefreshButton1Click(Sender: TObject);
begin
  MessageDlg('There are no grids on this form to Refresh', mtInformation, [mbOK], 0);
end;

procedure TfrmLotProcessingInformation.PCTResetGrid1Click(Sender: TObject);
begin
  MessageDlg('There are no grids on this form to Reset', mtInformation, [mbOK], 0);
end;

procedure TfrmLotProcessingInformation.UpdateHeadings(const aView: TcxGridDBTableView);
var
  I: integer;
  iCaption : integer;

  function GetCaption(const aCaption: integer): String;
  var
    DataSet: TFDQuery;
  begin
    Result := '';
    DataSet := TFDQuery.Create(Self);
    try
      DataSet.Name := 'CategoryColumns';
      DataSet.Connection := dmPCOs.conMPCS;
      DataSet.SQL.Add('SELECT Name FROM PCOCategories WHERE ID = '+IntToStr(aCaption));
      DataSet.Open;
      if DataSet.RecordCount = 1 then
      begin
        Result := DataSet.Fields[0].AsString + ' Rev';
      end;
    finally
      DataSet.Free;
    end;
  end;

begin
  for I := 0 to aView.ColumnCount - 1 do
  begin
    if ContainsText(aView.Columns[I].Caption,'Caption') then
    begin
      iCaption := StrToIntDef(StringReplace(aView.Columns[I].Caption,'Caption','',[rfIgnoreCase]),0);
      if iCaption > 0 then
      begin
        aView.Columns[I].Caption := GetCaption(iCaption);
      end;
    end;
  end;
end;

end.


