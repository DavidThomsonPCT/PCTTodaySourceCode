unit ufrmEmployeeTrainingSkill;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, ToolWin, cxGridChartView,
  cxGridDBChartView, dxSkinscxPCPainter, cxContainer, cxLabel, cxPC,
  cxTextEdit, cxCalendar, JvCreateProcess, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxDateUtils, uGridOperations, cxGridExportLink,
  DateUtils, uGASBinder, cxVariants, StrUtils, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, cxCurrencyEdit,
  cxMemo, StdCtrls, cxMaskEdit, cxDropDownEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, System.UITypes;

type
  TfrmEmployeeTrainingSkill = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnReset: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    gvSkillsMatrix: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    ToolButton6: TToolButton;
    btnExport: TToolButton;
    ToolButton9: TToolButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    JvCreateProcess: TJvCreateProcess;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvSkillsMatrixFullName: TcxGridDBColumn;
    gvSkillsMatrixCustomItems: TcxGridDBColumn;
    gvSkillsMatrixSandingCustomItems: TcxGridDBColumn;
    gvSkillsMatrixDoorReceiving: TcxGridDBColumn;
    gvSkillsMatrixDoorBoring: TcxGridDBColumn;
    gvSkillsMatrixDoorSanding: TcxGridDBColumn;
    gvSkillsMatrixDoorOrders: TcxGridDBColumn;
    gvSkillsMatrixJobPrep: TcxGridDBColumn;
    gvSkillsMatrixProdJobEng: TcxGridDBColumn;
    gvSkillsMatrixCustomJobEng: TcxGridDBColumn;
    gvSkillsMatrixFramelessJobEng: TcxGridDBColumn;
    gvSkillsMatrixJobCheck: TcxGridDBColumn;
    gvSkillsMatrixJobReview: TcxGridDBColumn;
    gvSkillsMatrixCutting: TcxGridDBColumn;
    gvSkillsMatrixKitting: TcxGridDBColumn;
    gvSkillsMatrixFFAssembly: TcxGridDBColumn;
    gvSkillsMatrixShakerPanels: TcxGridDBColumn;
    gvSkillsMatrixBeadedOpenings: TcxGridDBColumn;
    gvSkillsMatrixRaisedPanels: TcxGridDBColumn;
    gvSkillsMatrixPanelFrames: TcxGridDBColumn;
    gvSkillsMatrixFlutesCorbels: TcxGridDBColumn;
    gvSkillsMatrixDrawerBox: TcxGridDBColumn;
    gvSkillsMatrixDrawerFaceSlide: TcxGridDBColumn;
    gvSkillsMatrixDrawerInstall: TcxGridDBColumn;
    gvSkillsMatrixShelfDoorInstall: TcxGridDBColumn;
    gvSkillsMatrixSpecialHardware: TcxGridDBColumn;
    gvSkillsMatrixFinalInspection: TcxGridDBColumn;
    gvSkillsMatrixEuroBox: TcxGridDBColumn;
    gvSkillsMatrixCabinetMasking: TcxGridDBColumn;
    gvSkillsMatrixLoadingTowline: TcxGridDBColumn;
    gvSkillsMatrixSandingStainWiping: TcxGridDBColumn;
    gvSkillsMatrixUnloadingTowline: TcxGridDBColumn;
    gvSkillsMatrixCabinetCleaning: TcxGridDBColumn;
    gvSkillsMatrixDoorQA: TcxGridDBColumn;
    gvSkillsMatrixMoldingQA: TcxGridDBColumn;
    gvSkillsMatrixCabinetQA: TcxGridDBColumn;
    gvSkillsMatrixStainSpray: TcxGridDBColumn;
    gvSkillsMatrixSealerPrimerSpray: TcxGridDBColumn;
    gvSkillsMatrixClearTonerSpray: TcxGridDBColumn;
    gvSkillsMatrixPaintSpray: TcxGridDBColumn;
    gvSkillsMatrixGlazing: TcxGridDBColumn;
    gvSkillsMatrixFinishTouchup: TcxGridDBColumn;
    gvSkillsMatrixSanding: TcxGridDBColumn;
    gvSkillsMatrixPanelInstall: TcxGridDBColumn;
    gvSkillsMatrixSandingQA: TcxGridDBColumn;
    gvSkillsMatrixBeamSaw_380: TcxGridDBColumn;
    gvSkillsMatrixGreenBrown_BookCutting: TcxGridDBColumn;
    gvSkillsMatrixEdgeBanding: TcxGridDBColumn;
    gvSkillsMatrixPointToPoint: TcxGridDBColumn;
    gvSkillsMatrixDoweling: TcxGridDBColumn;
    gvSkillsMatrixFeedGangRip: TcxGridDBColumn;
    gvSkillsMatrixTailingGangRip: TcxGridDBColumn;
    gvSkillsMatrixFeedMolding: TcxGridDBColumn;
    gvSkillsMatrixPullMolding: TcxGridDBColumn;
    gvSkillsMatrixTooling: TcxGridDBColumn;
    gvSkillsMatrixSetupMolder: TcxGridDBColumn;
    gvSkillsMatrixStacking: TcxGridDBColumn;
    gvSkillsMatrixNailingCabinet: TcxGridDBColumn;
    gvSkillsMatrixNailingIsland: TcxGridDBColumn;
    gvSkillsMatrixLoadingTrucks: TcxGridDBColumn;
    gvSkillsMatrixReceivingSupplies: TcxGridDBColumn;
    gvSkillsMatrixStoringCabinets: TcxGridDBColumn;
    gvSkillsMatrixSubDept: TcxGridDBColumn;
    cxTabControl1: TcxTabControl;
    gvDaysPerDept: TcxGridDBTableView;
    gvDaysPerDeptFullName: TcxGridDBColumn;
    gvDaysPerDeptTrainingDate: TcxGridDBColumn;
    gvDaysPerDeptTotal_FaceFrame: TcxGridDBColumn;
    gvDaysPerDeptTotal_Eng: TcxGridDBColumn;
    gvDaysPerDeptTotal_Nailing: TcxGridDBColumn;
    gvDaysPerDeptTotal_Molding: TcxGridDBColumn;
    gvDaysPerDeptTotal_Door: TcxGridDBColumn;
    gvDaysPerDeptTotal_Milling: TcxGridDBColumn;
    gvDaysPerDeptTotal_CDR: TcxGridDBColumn;
    gvDaysPerDeptTotal_LineSanding: TcxGridDBColumn;
    gvDaysPerDeptTotal_FinalAssembly: TcxGridDBColumn;
    gvDaysPerDeptTotal_Finishing: TcxGridDBColumn;
    gvDaysPerDeptTotal_Storage: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure gvSkillsMatrixCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvSkillsMatrixEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure gvSkillsMatrixEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure gvSkillsMatrixKeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure gvSkillsMatrixCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure gvSkillsMatrixColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure gvTrainingEngDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvSkillsMatrixDoorOrdersGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cbSubDeptPropertiesCloseUp(Sender: TObject);
    procedure gvDaysPerDeptTotal_EngGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sSubDept : String;
  end;

var
  frmEmployeeTrainingSkill: TfrmEmployeeTrainingSkill;

  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;  

implementation

uses
  udmEmployeeTrainingSkill, ufrmDateRange, ufrmAbout, uAssocExec, pctUserClass,
  udmGasBinder, ufrmProgress ;

{$R *.dfm}

procedure TfrmEmployeeTrainingSkill.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmEmployeeTrainingSkill.cbSubDeptPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmEmployeeTrainingSkill.cxTabControl1Change(Sender: TObject);
begin
  inherited;
  //QUERIES
  if cxTabControl1.TabIndex = 0 then
  begin
    cxGrid1Level1.GridView := gvSkillsMatrix;
    with dmEmployeeTrainingSkill.qrySkills do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Total_Hours ORDER BY FullName ');
      Open;
    end;
  end;

  if cxTabControl1.TabIndex = 1 then
  begin
    cxGrid1Level1.GridView := gvDaysPerDept;
    with dmEmployeeTrainingSkill.qryDays do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT	TrainingDate, Trainee, ISNULL(Milling, 0) AS Milling, ISNULL(Nailing, 0) AS Nailing, ISNULL(Door, 0) AS Door, ISNULL(FinalAssembly, 0) AS FinalAssembly, ');
      sql.Add(' ISNULL(Eng, 0) AS Eng, ISNULL(FaceFrame, 0) AS FaceFrame, ISNULL(LineSanding, 0) AS LineSanding, ISNULL(CDR, 0) AS CDR, ISNULL(Molding, 0) AS Molding, ISNULL(Finishing, 0) AS Finishing, ISNULL(Storage, 0) AS Storage ');
      sql.Add(' FROM (SELECT	TrainingDate, Trainee, TotalHours, SubDept FROM Training_Total_Days) AS P ');
      sql.Add(' PIVOT (SUM(TotalHours) FOR SubDept IN (Milling, Nailing, Door, FinalAssembly, Eng, FaceFrame, LineSanding, CDR, Molding, Finishing, Storage )) AS V ');
      sql.Add(' ORDER BY TrainingDate, Trainee ');
      Open;
    end;

    with gvDaysPerDept.DataController.Filter do
    begin
      Clear;
      Root.AddItem(gvDaysPerDeptTrainingDate, foGreaterEqual, '1/1/2014', '1/1/2014');
      Active := True;
    end;
  end;
end;

procedure TfrmEmployeeTrainingSkill.FormCreate(Sender: TObject);
begin
  FormRev := '1.4g';
  inherited;
  WindowState := wsMaximized;

  // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmEmployeeTrainingSkill.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(gvSkillsMatrix);
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  cxTabControl1Change(self);
end;

procedure TfrmEmployeeTrainingSkill.gvDaysPerDeptTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems11GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
var
  FText : Extended;
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    fText := (StrToFloatDef(AText,0) / 7.5 );
    AText := FormatFloat('0.##', FText);
    AText := AText + ' Days';
  end;
end;

procedure TfrmEmployeeTrainingSkill.gvDaysPerDeptTotal_EngGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := AText + ' Hours';
  end;
end;

procedure TfrmEmployeeTrainingSkill.gvSkillsMatrixCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) then AAllow:= False;
end;

procedure TfrmEmployeeTrainingSkill.gvSkillsMatrixColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmEmployeeTrainingSkill.gvSkillsMatrixCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmEmployeeTrainingSkill.gvTrainingEngDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
begin
  inherited;
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := 1
    end
    else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmEmployeeTrainingSkill.gvSkillsMatrixDoorOrdersGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmEmployeeTrainingSkill.gvSkillsMatrixEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow:= False;
end;

procedure TfrmEmployeeTrainingSkill.gvSkillsMatrixEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmEmployeeTrainingSkill.gvSkillsMatrixKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmEmployeeTrainingSkill.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(Self);
end;

procedure TfrmEmployeeTrainingSkill.btnResetClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  LoadGridFromRegistry(TcxGridDBTableView(cxGrid1Level1.GridView));
  btnRefresh.Click;
end;

procedure TfrmEmployeeTrainingSkill.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do
  begin
    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
  end;
end;

function TfrmEmployeeTrainingSkill.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

function TfrmEmployeeTrainingSkill.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
begin
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

function TfrmEmployeeTrainingSkill.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmEmployeeTrainingSkill.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmEmployeeTrainingSkill.ExecuteApp(sAppName, sPath: String);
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
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    ShowStatusMsg(sCurrDir);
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

    with JvCreateProcess do
    begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
      CommandLine  := sCommandLine;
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

//GET LASTEST APP VERSION
procedure TfrmEmployeeTrainingSkill.GetLatestAppVersion(sSentAppName: String);
var
  sAppName, sAppParams, sWorkingDirectory, sAppVer, sDBServer, sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then
  begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch3 do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess do
  begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do
    begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;

procedure TfrmEmployeeTrainingSkill.Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
var
  DateVal: TDateTime;
  sDate: String;
begin
  inherited;
  if Pos(':',AText) > 0 then
  begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText <> '' then
  begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then
    begin
      sDate[1] := #0;//sDate[3];
      sDate[2] := #0;//sDate[4];
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;

end.
