unit ufrmWorkorderReportComplete;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
   dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxPC, JvCreateProcess,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxContainer, cxLabel, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, ToolWin, cxGridExportLink,
  DateUtils, cxVariants, cxDateUtils, uGridOperations, StrUtils, cxTextEdit,
  cxCalendar, cxRichEdit, cxHyperLinkEdit, cxCurrencyEdit, cxMemo, PCTResetGrid,
  PCTRefreshButton, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmWorkorderReportComplete = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton5: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton2: TToolButton;
    lblDateRange: TcxLabel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    JvCreateProcess: TJvCreateProcess;
    cxTabControl1: TcxTabControl;
    cxGrid1: TcxGrid;
    gvWorkorderReport: TcxGridDBTableView;
    gvWorkorderReportSort: TcxGridDBColumn;
    gvWorkorderReportID: TcxGridDBColumn;
    gvWorkorderReportwoJobID: TcxGridDBColumn;
    gvWorkorderReportwonum: TcxGridDBColumn;
    gvWorkorderReportjobnum: TcxGridDBColumn;
    gvWorkorderReportpart: TcxGridDBColumn;
    gvWorkorderReportSales_Class: TcxGridDBColumn;
    gvWorkorderReportContractor: TcxGridDBColumn;
    gvWorkorderReportJob_Name: TcxGridDBColumn;
    gvWorkorderReportJob_Location: TcxGridDBColumn;
    gvWorkorderReportSales_Initial: TcxGridDBColumn;
    gvWorkorderReportStreet_Num: TcxGridDBColumn;
    gvWorkorderReportStreet_Name: TcxGridDBColumn;
    gvWorkorderReportSuitePOBox: TcxGridDBColumn;
    gvWorkorderReportLot_Num: TcxGridDBColumn;
    gvWorkorderReportQuantityParts: TcxGridDBColumn;
    gvWorkorderReportwoclass: TcxGridDBColumn;
    gvWorkorderReportwoRegion: TcxGridDBColumn;
    gvWorkorderReportwologgedin: TcxGridDBColumn;
    gvWorkorderReportwoNextFollowupDate: TcxGridDBColumn;
    gvWorkorderReportFUCount: TcxGridDBColumn;
    gvWorkorderReportworeinstateddate: TcxGridDBColumn;
    gvWorkorderReportMTO_Started_Date: TcxGridDBColumn;
    gvWorkorderReportMTO_Checked_Date: TcxGridDBColumn;
    gvWorkorderReportMTO_Expected_Date: TcxGridDBColumn;
    gvWorkorderReportwoTargetedShopComplete: TcxGridDBColumn;
    gvWorkorderReportwoReceived: TcxGridDBColumn;
    gvWorkorderReportwoEngineered: TcxGridDBColumn;
    gvWorkorderReportwoManufactured: TcxGridDBColumn;
    gvWorkorderReportwoFinished: TcxGridDBColumn;
    gvWorkorderReportwoappt_completedate: TcxGridDBColumn;
    gvWorkorderReportwobinnum: TcxGridDBColumn;
    gvWorkorderReportwoshippedby: TcxGridDBColumn;
    gvWorkorderReportwoappt_commitdate: TcxGridDBColumn;
    gvWorkorderReportwoapptdate: TcxGridDBColumn;
    gvWorkorderReportwoby: TcxGridDBColumn;
    gvWorkorderReportStop_Num: TcxGridDBColumn;
    gvWorkorderReportArrival_Time: TcxGridDBColumn;
    gvWorkorderReportLength_Appt: TcxGridDBColumn;
    gvWorkorderReportwoContactName2: TcxGridDBColumn;
    gvWorkorderReportwoContactPhone2: TcxGridDBColumn;
    gvWorkorderReportwocomments: TcxGridDBColumn;
    gvWorkorderReportwoLinktoPDF: TcxGridDBColumn;
    gvWorkorderReportGreenFolderLink: TcxGridDBColumn;
    gvWorkorderReportwoLinktoRFA: TcxGridDBColumn;
    gvWorkorderReportwoErrorsComplete: TcxGridDBColumn;
    gvWorkorderReportwoErrorCount: TcxGridDBColumn;
    gvWorkorderReportwoErrorCost: TcxGridDBColumn;
    gvWorkorderReportWho_Requested: TcxGridDBColumn;
    gvWorkorderReportProblem_Arrises: TcxGridDBColumn;
    gvWorkorderReportRequest_Turned_In: TcxGridDBColumn;
    gvWorkorderReportDocs_Complete: TcxGridDBColumn;
    gvWorkorderReportStage: TcxGridDBColumn;
    gvWorkorderReportwoCreatedBy: TcxGridDBColumn;
    gvWorkorderReportShipped: TcxGridDBColumn;
    gvWorkorderReportwoCancel: TcxGridDBColumn;
    gvWorkorderReportwoFinalizedDate: TcxGridDBColumn;
    gvWorkorderReportwoFinalizedAmount: TcxGridDBColumn;
    gvWorkorderReportwoPaymentReceived: TcxGridDBColumn;
    Level1: TcxGridLevel;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton6: TToolButton;
    gvWorkorderReportwoappt_loggedindate: TcxGridDBColumn;
    gvWorkorderReportwoappt_loggedinby: TcxGridDBColumn;
    gvWorkorderReportwoCompleteDate: TcxGridDBColumn;
    gvWorkorderReportdaysbetween_logged_Appt: TcxGridDBColumn;
    gvWorkorderReportTotalWOs: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure gvWorkorderReportCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvWorkorderReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvReleaseHistoryReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure mitmAboutClick(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure gvWorkorderReportGreenFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvWorkorderReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
  end;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;

var
  frmWorkorderReportComplete: TfrmWorkorderReportComplete;

  LOCAL_APP_FOLDER:   ShortString;
  SHARED_APP_FOLDER:  ShortString;
  SHARED_ROOT_FOLDER: ShortString;

implementation
uses udmWorkorderReportComplete, ufrmDateRange, ufrmAbout, uGasBinder,
     ufrmProgress, udmGasBinder, uAssocExec, pctUserClass;
{$R *.dfm}

procedure TfrmWorkorderReportComplete.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then begin //will set yearbeginning and yearending variables.
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;      
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);

    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmWorkorderReportComplete.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmWorkorderReportComplete.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sSQL2: String;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;

    // set grouping based on tab
   if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then begin
      // current week
      if cxTabControl1.TabIndex = 0 then
        gvWorkorderReportwoCompleteDate.Tag := 0;
        gvWorkorderReportwoCompleteDate.GroupIndex := 0;
        gvWorkorderReportwoCompleteDate.DateTimeGrouping := dtgbyDate;
      // last week
      if cxTabControl1.TabIndex = 1 then
        gvWorkorderReportwoCompleteDate.Tag := 0;
        gvWorkorderReportwoCompleteDate.GroupIndex := 0;
        gvWorkorderReportwoCompleteDate.DateTimeGrouping := dtgbyDate;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        gvWorkorderReportwoCompleteDate.Tag := cRangeByWeek;
        gvWorkorderReportwoCompleteDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
        gvWorkorderReportwoCompleteDate.DateTimeGrouping := dtgbyDateAndTime;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        gvWorkorderReportwoCompleteDate.Tag := cRangeByMonth;
        gvWorkorderReportwoCompleteDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
        gvWorkorderReportwoCompleteDate.DateTimeGrouping := dtgbyDateAndTime;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        gvWorkorderReportwoCompleteDate.Tag := cRangeByQuarter;
        gvWorkorderReportwoCompleteDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
        gvWorkorderReportwoCompleteDate.DateTimeGrouping := dtgbyDateAndTime;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        gvWorkorderReportwoCompleteDate.Tag := cRangeByYear;
        gvWorkorderReportwoCompleteDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
        gvWorkorderReportwoCompleteDate.DateTimeGrouping := dtgbyDateAndTime;
      end;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      Level1.GridView:= gvWorkorderReport;
      with dmWorkorderReportComplete.qryWorkorderReportComplete do begin
        Close;
        SQL.Clear;
        sSql := 'SELECT * FROM Workorder_View ';
        //CANCELLED
//        'SELECT wonum, wologgedin, woCancel AS woComplete, Stage_5_Complete_DT, woappt_loggedindate FROM Workorders_Cancelled ' +
//        'SELECT Sort,ID, w//oJobID, wonum, jobnum, part, Sales_Class, Contractor, Job_Name, Job_Location, Sales_Initial, Street_Num, Street_Name, Stage_5_Complete_DT, ' +
//        'SuitePOBox, Lot_Num, wodescription, woclass, woRegion, wologgedin, woNextFollowupDate, FUCount, woreinstateddate, MTO_Started_Date, MTO_Checked_Date, ' +
//        'MTO_Expected_Date, woTargetedShopComplete, woReceived, woEngineered, woManufactured, woFinished, woappt_completedate, wobinnum, woshippedby, ' +
//        'woappt_commitdate, woapptdate, woby, Stop_Num, Arrival_Time, Length_Appt, woContactName, woContactOfficePhone, wocomments, woLinktoPDF, GreenFolderLink, ' +
//        'woLinktoRFA, woErrorsComplete, woErrorCount, woErrorCost, Who_Requested, Problem_Arrises, Request_Turned_In, Docs_Complete, ''CANCELLED'' AS Stage,  ' +
//        'woCreatedBy, Shipped, woCancel AS woComplete, woFinalizedDate, woFinalizedAmount, woPaymentReceived, pd_FieldManager, woappt_loggedindate, woappt_loggedinby FROM Workorders_Cancelled ' +
//        'UNION ALL ' +
        //SCORED
//        'SELECT wonum, wologgedin, woCancel, Stage_5_Complete_DT, woappt_loggedindate AS woComplete FROM Workorders_Scored ' +
//        'SELECT Sort,ID, woJobID, wonum, jobnum, part, Sales_Class, Contractor, Job_Name, Job_Location, Sales_Initial, Street_Num, Street_Name, Stage_5_Complete_DT, ' +
//        'SuitePOBox, Lot_Num, wodescription, woclass, woRegion, wologgedin, woNextFollowupDate, FUCount, woreinstateddate, MTO_Started_Date, MTO_Checked_Date, ' +
//        'MTO_Expected_Date, woTargetedShopComplete, woReceived, woEngineered, woManufactured, woFinished, woappt_completedate, wobinnum, woshippedby, ' +
//        'woappt_commitdate, woapptdate, woby, Stop_Num, Arrival_Time, Length_Appt, woContactName, woContactOfficePhone, wocomments, woLinktoPDF, GreenFolderLink, ' +
//        'woLinktoRFA, woErrorsComplete, woErrorCount, woErrorCost, Who_Requested, Problem_Arrises, Request_Turned_In, Docs_Complete, ''SCORED'' AS Stage,  ' +
//        'woCreatedBy, Shipped, woCancel, woFinalizedDate, woFinalizedAmount, woPaymentReceived, pd_FieldManager, woappt_loggedindate AS woComplete, woappt_loggedinby FROM Workorders_Scored ' +
//        'UNION ALL ' +
        //COMPLETED (PRIOR TO SCORING)
//        'SELECT wonum, wologgedin, woCancel, Stage_5_Complete_DT AS woComplete, woappt_loggedindate FROM Workorders_Complete5 ';
//        'SELECT Sort,ID, woJobID, wonum, jobnum, part, Sales_Class, Contractor, Job_Name, Job_Location, Sales_Initial, Street_Num, Street_Name, Stage_5_Complete_DT AS woComplete, ' +
//        'SuitePOBox, Lot_Num, wodescription, woclass, woRegion, wologgedin, woNextFollowupDate, FUCount, woreinstateddate, MTO_Started_Date, MTO_Checked_Date, ' +
//        'MTO_Expected_Date, woTargetedShopComplete, woReceived, woEngineered, woManufactured, woFinished, woappt_completedate, wobinnum, woshippedby, ' +
//        'woappt_commitdate, woapptdate, woby, Stop_Num, Arrival_Time, Length_Appt, woContactName, woContactOfficePhone, wocomments, woLinktoPDF, GreenFolderLink, ' +
//        'woLinktoRFA, woErrorsComplete, woErrorCount, woErrorCost, Who_Requested, Problem_Arrises, Request_Turned_In, Docs_Complete, ''COMPLETED'' AS Stage,  ' +
//        'woCreatedBy, Shipped, woCancel, woFinalizedDate, woFinalizedAmount, woPaymentReceived, pd_FieldManager, woappt_loggedindate, woappt_loggedinby FROM Workorders_Complete5 ';

        if (cxtabControl1.TabIndex = 0) then begin
          WeekBeginning := StartOfTheWeek(DateOf(Now));
          WeekEnding    := EndOfTheWeek(DateOf(Now));

          sSql := sSql + ' WHERE (woCompleteDate >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (woCompleteDate <= ''' + DateToStr(WeekEnding) + ''') ';

          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(gvWorkorderReport);
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then begin
          WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
          WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);

          sSql := sSql + ' WHERE (woCompleteDate >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (woCompleteDate <= ''' + DateToStr(WeekEnding) + ''') ';

          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          SaveGridToRegistry(gvWorkorderReport);
        end
        //other views
        else begin
          sSql := sSql + ' WHERE (woCompleteDate >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + ' AND (woCompleteDate <= ''' + DateToStr(YearEnding) + ''') ';

          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          SaveGridToRegistry(gvWorkorderReport);
        end;
        sSql := sSql + 'ORDER BY woCompleteDate';
        Sql.Add(sSql);
        Open;
//      end;    // with
    end;
   end;

  finally
  	// free resources
    PCTCollapseAll1.Click;
    Screen.Cursor:= crArrow;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;

procedure TfrmWorkorderReportComplete.FormCreate(Sender: TObject);
begin
  FormRev := '1.2c';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmWorkorderReportComplete.FormShow(Sender: TObject);
begin
  inherited;

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(Self);
end;

//-----------------------------------------------------------------------------
// execute an application... note sAppName must have full path if sPath is empty or null
// if sPath is empty, then application comes from the MyApps location.
// if sPath contains a value, then the application is a pctToday module.
//-----------------------------------------------------------------------------
procedure TfrmWorkorderReportComplete.ExecuteApp(sAppName, sPath: String);
var sPswrd, sColSec, sCommandLine, sAppName1, sDir: String;
    AssExc: TAssocExec;
    sAppType,sCurrDir: String;
begin
  try

    with frmProgress do begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
//      frmProgress.Show;
//      frmProgress.Update;
//      AppLog.Msg := 'Executing: ' + sAppName;
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
//    sCurrDir := RemoveLastPart(sCurrDir);
    ShowStatusMsg(sCurrDir);
//    sAppName1 := ExtractFileName(sAppName);
    if (not FileExists(sAppName1)) then begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
//      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with JvCreateProcess do begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
//      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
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
//    AppLog.Msg := '  EXIT ExecuteApp';
  end;  // try/except

end;

procedure TfrmWorkorderReportComplete.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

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
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch3 do begin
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

  with JvCreateProcess do begin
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

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;


procedure TfrmWorkorderReportComplete.gvWorkorderReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkorderReportComplete.gvWorkorderReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word; 
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Level1.GridView).ItemCount - 1 do begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then 
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag=2
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cRangeByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cRangeByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end 
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end     
  end;    // for
end;

procedure TfrmWorkorderReportComplete.gvWorkorderReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((AItem = gvWorkorderReportwoLinktoPDF) OR (AItem = gvWorkorderReportGreenFolderLink)) then AAllow := True else AAllow := False;
  
end;

procedure TfrmWorkorderReportComplete.gvWorkorderReportGreenFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmWorkorderReportComplete.gvReleaseHistoryReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := AYear - AYear2;
    end
    // default compare
    else if VarType(V1) = varNull then begin
      if VarType(V2) = varNull then
        Compare := 0
      else
        Compare := 1
      end else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

procedure TfrmWorkorderReportComplete.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do begin

    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
  end;
end;

function TfrmWorkorderReportComplete.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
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

function TfrmWorkorderReportComplete.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

//procedure TfrmBidReport.ToolButton6Click(Sender: TObject);
//begin
//  inherited;
//  TcxGridDBTableView(grdBidReportLevel1.GridView).ViewData.Collapse(True);
//end;

function TfrmWorkorderReportComplete.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmWorkorderReportComplete.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

end.
