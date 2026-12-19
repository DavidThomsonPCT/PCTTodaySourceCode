unit ufrmActiveSales;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, cxContainer, cxLabel, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ToolWin,
  JvCreateProcess, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPScxDBEditorLnks,
  dxPSTextLnk, dxScrollbarAnnotations, dxPScxExtDBEditorLnks, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxPSImgLnk;

type
  TfrmActiveSales = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    lblDateRange: TcxLabel;
    grdActiveSales: TcxGrid;
    gvActiveSales: TcxGridDBTableView;
    gvActiveSalesJobNum: TcxGridDBColumn;
    gvActiveSalesPart: TcxGridDBColumn;
    gvActiveSalesTotalTimeOnJob: TcxGridDBColumn;
    gvActiveSalesTotalTimeOnJobEng: TcxGridDBColumn;
    gvActiveSalesSales_Class: TcxGridDBColumn;
    gvActiveSalesBidtype: TcxGridDBColumn;
    gvActiveSalesContractor: TcxGridDBColumn;
    gvActiveSalesBuyer: TcxGridDBColumn;
    gvActiveSalesOwner: TcxGridDBColumn;
    gvActiveSalesJob_Name: TcxGridDBColumn;
    gvActiveSalesstreet_num: TcxGridDBColumn;
    gvActiveSalesstreet_name: TcxGridDBColumn;
    gvActiveSalesJob_Location: TcxGridDBColumn;
    gvActiveSalesSales_Initial: TcxGridDBColumn;
    gvActiveSalesDepartment: TcxGridDBColumn;
    gvActiveSalesteam: TcxGridDBColumn;
    gvActiveSalesbidsubmitted: TcxGridDBColumn;
    gvActiveSalesbidamount: TcxGridDBColumn;
    gvActiveSalesLFbid: TcxGridDBColumn;
    gvActiveSalesNumber_Of_Units: TcxGridDBColumn;
    gvActiveSalesbidlogtype: TcxGridDBColumn;
    gvActiveSalesctJobID: TcxGridDBColumn;
    gvActiveSalesbidresultdate: TcxGridDBColumn;
    gvActiveSalesbidresult: TcxGridDBColumn;
    gvActiveSalesawardedto: TcxGridDBColumn;
    gvActiveSalesawardreason: TcxGridDBColumn;
    gvActiveSalesApproved_Sales: TcxGridDBColumn;
    gvActiveSalesLost_Sales_Date: TcxGridDBColumn;
    gvActiveSalesSales_Amount: TcxGridDBColumn;
    gvActiveSalesLF_SIZE: TcxGridDBColumn;
    gvActiveSalesFinalized_Sales: TcxGridDBColumn;
    gvActiveSalesFinalized_Sales_Amount: TcxGridDBColumn;
    gvActiveSalesLF_Size_Final: TcxGridDBColumn;
    gvActiveSalesJobStage: TcxGridDBColumn;
    grdActiveSalesLevel1: TcxGridLevel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    btnDateRange: TToolButton;
    JvCreateProcess: TJvCreateProcess;
    gvActiveSalesDeposit_Received: TcxGridDBColumn;
    gvActiveSalesDeposit_Invoiced: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure gvActiveSalesDblClick(Sender: TObject);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure gvActiveSalesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    iWeekNumber, iYear: Integer;
    dtDate : TDateTime;
    procedure LoadData;
  end;

var
  frmActiveSales: TfrmActiveSales;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation
// mitchell
uses
  udmActiveSales, DateUtils, uGridOperations, cxGridExportLink, ufrmDayPicker,
  pctUserClass, uAssocExec, ufrmProgress, udmGasBinder, uGasBinder, StrUtils;

{$R *.dfm}

procedure TfrmActiveSales.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDayPicker = nil then
      Application.CreateForm(TfrmDayPicker, frmDayPicker);

    with frmDayPicker do begin
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;

    if frmDayPicker.ShowModal = mrOK then begin
      dtDate := frmDayPicker.dtDate;
      lblDateRange.Caption:= 'Date: ' + DateToStr(dtDate) ;
      LoadData;
      PCTRefreshButton1.Click;
    end;
  finally
  	// free resources
    FreeAndNil(frmDayPicker);
  end;  // try/finally
end;

procedure TfrmActiveSales.btnExportClick(Sender: TObject);
begin
  inherited;
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdActiveSales, False, True, True, 'xls');
  end;
end;

procedure TfrmActiveSales.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
//  FreeAndNil(frmActiveSales);
end;

procedure TfrmActiveSales.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
  dtDate:= Today;
  WindowState := wsMaximized;

  // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
  TdxVisualRefinements.Reset;
end;

procedure TfrmActiveSales.FormShow(Sender: TObject);
begin
  inherited;

  LoadData;
  PCTCollapseAll1.Click;
  SaveGridToRegistry(gvActiveSales);
end;

procedure TfrmActiveSales.gvActiveSalesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmActiveSales.gvActiveSalesDblClick(Sender: TObject);
var oldCurs: TCursor;  iRecordID : Integer; sJobID, sFile : String;
begin
  inherited;

  iRecordID   := gvActiveSales.Controller.SelectedRecords[0].RecordIndex;
  sJobID      := gvActiveSales.DataController.GetValue(iRecordID, gvActiveSalesctJobID.Index);

  oldCurs := screen.Cursor;
  screen.Cursor := crHourGlass;
  sFile := 'gmBidSalesForm.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True sCaller=VIEW sJobID=' + sJobID,
     ExtractFilePath(Application.exename));
  screen.Cursor := oldCurs;
end;


//-----------------------------------------------------------------------------
// execute an application... note sAppName must have full path if sPath is empty or null
// if sPath is empty, then application comes from the MyApps location.
// if sPath contains a value, then the application is a pctToday module.
//-----------------------------------------------------------------------------
procedure TfrmActiveSales.ExecuteApp(sAppName, sPath: String);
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

//GET LASTEST APP VERSION
procedure TfrmActiveSales.GetLatestAppVersion(sSentAppName: String);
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
  with dmGASBinder.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then
    begin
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



procedure TfrmActiveSales.LoadData;
var
  sStartDate, sEndDate, sColumns: String;
  fciAddress: TcxFilterCriteriaItemList;
  dTomorrow, dOneYear : TDateTime;
begin
  inherited;
  dTomorrow := dtDate + 1;
  dOneYear  := dtDate - 365;

  with dmActiveSales.qryReport do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM SalesReports_View ');
    SQL.Add('WHERE (Approved_Sales <= ''' + DateToStr(dtDate) + ''' AND Approved_Sales IS NOT NULL)');
    Sql.Add('  AND (Finalized_Sales > ''' + DateToStr(dtDate) + ''' OR Finalized_Sales IS NULL)');
    Sql.Add('  AND ((NOT Lost_Sales_Date <= ''' + DateToStr(dtDate) + ''') OR Lost_Sales_Date IS NULL)');
    sql.Add(' AND ((NOT BidResultDate <= ''' + DateToStr(dtDate) + ''') OR BidResultDate IS NULL) ');
    Sql.Add('   AND (Qualifying_Close_Date IS NULL) ');
    Sql.Add(' ORDER BY Approved_Sales');
    Open;
  end;    // with
  lblDateRange.Caption:= 'Date Ending: ' + DateToStr(dtDate);
  dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Active Sales for Date Ending: ' + DateToStr(dtDate);

  gvActiveSales.DataController.Filter.BeginUpdate;
  try
    gvActiveSales.DataController.Filter.Root.Clear;
    gvActiveSales.DataController.Filter.Root.AddItem
          (gvActiveSalesApproved_Sales, foGreaterEqual, DateToStr(dOneYear), DateToStr(dOneYear));
  finally
    gvActiveSales.DataController.Filter.Active := True;
    gvActiveSales.DataController.Filter.EndUpdate;
  end;

end;


end.
