unit ufrmTagURIT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, cxDBLookupComboBox, System.Actions, Vcl.ActnList, cxBlobEdit,
  cxHyperLinkEdit, cxContainer, Vcl.Buttons, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxMaskEdit, cxDBEdit, cxMemo, cxPC, dxPScxExtDBEditorLnks,
  cxRichEdit, System.Notification, dxPSRichEditControlLnk, dxmdaset, Vcl.Grids,
  Vcl.DBGrids, ShellAPI, dxSpellCheckerCore, dxSpellChecker, JvCreateProcess,
  dxUIAClasses, JvExStdCtrls, JvRichEdit, AdvScrollControl, AdvRichEditorBase,
  AdvRichEditor;

type
  TfrmTagURIT = class(TPCTSecureForm)
    tvOpen: TcxGridDBTableView;
    lvOpen: TcxGridLevel;
    grdTag: TcxGrid;
    dsOpen: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryOpen: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Change1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvOpenID: TcxGridDBColumn;
    tvOpenAppName: TcxGridDBColumn;
    tvOpenChange: TcxGridDBColumn;
    tvOpenIT: TcxGridDBColumn;
    tvOpenTagIn: TcxGridDBColumn;
    tvOpenTagOut: TcxGridDBColumn;
    tvOpenStatus: TcxGridDBColumn;
    tvOpenNotes: TcxGridDBColumn;
    tvOpenKillBy: TcxGridDBColumn;
    tvOpenKillDate: TcxGridDBColumn;
    tvOpenStatusID: TcxGridDBColumn;
    tvOpenPriorityID: TcxGridDBColumn;
    tvOpenPriority: TcxGridDBColumn;
    tvOpenTotalHoursWorked: TcxGridDBColumn;
    tvOpenDepartment: TcxGridDBColumn;
    tvOpenNumberOfChanges: TcxGridDBColumn;
    Status1: TMenuItem;
    ToolButton4: TToolButton;
    btnNew: TToolButton;
    Timer1: TTimer;
    ApplicationEvents1: TApplicationEvents;
    TrayIcon1: TTrayIcon;
    mCompare: TdxMemData;
    mCompareID: TIntegerField;
    mCompareStatusID: TIntegerField;
    mCompareStatusChanged: TBooleanField;
    NotificationCenter1: TNotificationCenter;
    Priority1: TMenuItem;
    dxSpellChecker1: TdxSpellChecker;
    Reports1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    ProgramReleaseReport1: TMenuItem;
    askTrackingReport1: TMenuItem;
    lvReleased: TcxGridLevel;
    tvReleased: TcxGridDBTableView;
    qryReleased: TFDQuery;
    dsReleased: TDataSource;
    tvReleasedID: TcxGridDBColumn;
    tvReleasedAppName: TcxGridDBColumn;
    tvReleasedChange: TcxGridDBColumn;
    tvReleasedIT: TcxGridDBColumn;
    tvReleasedTagIn: TcxGridDBColumn;
    tvReleasedTagOut: TcxGridDBColumn;
    tvReleasedStatus: TcxGridDBColumn;
    tvReleasedNotes: TcxGridDBColumn;
    tvReleasedKillBy: TcxGridDBColumn;
    tvReleasedKillDate: TcxGridDBColumn;
    tvReleasedStatusID: TcxGridDBColumn;
    tvReleasedPriorityID: TcxGridDBColumn;
    tvReleasedPriority: TcxGridDBColumn;
    tvReleasedTotalHoursWorked: TcxGridDBColumn;
    tvReleasedDepartment: TcxGridDBColumn;
    tvReleasedNumberOfChanges: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvOpenEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOpenCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure Change1Click(Sender: TObject);
    procedure Status1Click(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvOpenDblClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure TrayIcon1Click(Sender: TObject);
    procedure ApplicationEvents1Minimize(Sender: TObject);
    procedure tvTagStatusStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure Priority1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvTagNotesPropertiesURLClick(Sender: TcxCustomRichEdit;
      const URLText: string; Button: TMouseButton);
    procedure ProgramReleaseReport1Click(Sender: TObject);
    procedure askTrackingReport1Click(Sender: TObject);
    procedure tvReleasedDblClick(Sender: TObject);
    procedure tvReleasedEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    procedure GetData;
    procedure GetDataRefresh;
    procedure UpdateCompare;
    procedure CheckCompare;
    procedure SendNotification;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure LaunchReports(const sFile: string);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTagURIT: TfrmTagURIT;

implementation

uses uGasBinder, uGridOperations, udmTagURIT, ufrmtagChange, ufrmtagStatus,
  ufrmTagURITDEF, ufrmTagURITINOUT, ufrmtagPriority, ufrmProgress,
  ufrmProgrammingReleaseReport;

{$R *.dfm}

procedure TfrmTagURIT.ApplicationEvents1Minimize(Sender: TObject);
begin
  inherited;
  ShowWindow(Application.Handle, SW_HIDE);
  TrayIcon1.Visible := True;
end;

procedure TfrmTagURIT.askTrackingReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmTagUTIRTaskTrackingReport.exe');
end;

procedure TfrmTagURIT.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdTag, False, True, True, 'xls');
  end;
end;

procedure TfrmTagURIT.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Timer1.Enabled := False;
  inherited;
end;

procedure TfrmTagURIT.FormCreate(Sender: TObject);
begin
  FormRev:= '1.1v';
  inherited;
  TdxVisualRefinements.Reset;
  Timer1.Enabled := False;
end;

procedure TfrmTagURIT.FormShow(Sender: TObject);
begin
  inherited;
  tvOpen.DataController.Filter.BeginUpdate;
  try
    tvOpen.DataController.Filter.Root.Clear;
    if gasBinder.UserID = 'DavidT' then
    begin
      tvOpen.DataController.Filter.Root.AddItem(tvOpenIT, foEqual, gasBinder.UserID, gasBinder.UserID);
      tvOpen.DataController.Filter.Root.AddItem(tvOpenStatus, foNotEqual, 'Recurring', 'Recurring');
      tvOpen.DataController.Filter.Root.AddItem(tvOpenStatus, foNotEqual, 'On Hold', 'On Hold');
    end;
  finally
    tvOpen.DataController.Filter.Active := True;
    tvOpen.DataController.Filter.EndUpdate;
  end;

  tvReleased.DataController.Filter.BeginUpdate;
  try
    tvReleased.DataController.Filter.Root.Clear;
    tvReleased.DataController.Filter.Root.AddItem(tvReleasedStatus, foNotEqual, 'Killed', 'Killed');
    if gasBinder.UserID = 'DavidT' then
    begin
      tvReleased.DataController.Filter.Root.AddItem(tvReleasedIT, foEqual, gasBinder.UserID, gasBinder.UserID);
      tvReleased.DataController.Filter.Root.AddItem(tvReleasedStatus, foNotEqual, 'Recurring', 'Recurring');
      tvReleased.DataController.Filter.Root.AddItem(tvReleasedStatus, foNotEqual, 'On Hold', 'On Hold');
    end;
  finally
    tvReleased.DataController.Filter.Active := True;
    tvReleased.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvOpen);
  SaveGridToRegistry(tvReleased);
  GetData;
  Timer1.Enabled := True;
end;

procedure TfrmTagURIT.GetData;
begin
  qryOpen.Close;
  qryOpen.Open;
  qryReleased.Close;
  qryReleased.Open;
  pctSecureStatusBar.Panels[1].Text := 'Grid Loaded at ' + FormatDateTime('H:MM AM/PM', Time) + ' ';
  UpdateCompare;
end;

procedure TfrmTagURIT.GetDataRefresh;
begin
  qryOpen.Close;
  qryOpen.Open;
  qryReleased.Close;
  qryReleased.Open;

  pctSecureStatusBar.Panels[1].Text := 'Last Grid Refresh at ' + FormatDateTime('H:MM AM/PM', Time) + ' ';
  CheckCompare;
end;

procedure TfrmTagURIT.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmTagURIT.Priority1Click(Sender: TObject);
var
  frmtagPriority: TfrmtagPriority;
begin
  inherited;
  frmtagPriority := TfrmtagPriority.Create(Self);
  try
    frmtagPriority.ShowModal;
  finally
    frmtagPriority.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmTagURIT.ProgramReleaseReport1Click(Sender: TObject);
var
  frmProgrammingReleaseReport: TfrmProgrammingReleaseReport;
begin
  inherited;
  frmProgrammingReleaseReport := TfrmProgrammingReleaseReport.Create(Self);
  try
    frmProgrammingReleaseReport.ShowModal;
  finally
    frmProgrammingReleaseReport.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmTagURIT.SendNotification;
var
  MyNotification: TNotification;
begin
  MyNotification := NotificationCenter1.CreateNotification;
  try
    MyNotification.Name := 'tagURUTNotification';
    MyNotification.Title := 'Notification';
    MyNotification.AlertBody := 'tag UT IT';

    NotificationCenter1.PresentNotification(MyNotification);
  finally
    MyNotification.Free;
  end;
end;

procedure TfrmTagURIT.Status1Click(Sender: TObject);
var
  frmtagStatus: TfrmtagStatus;
begin
  inherited;
  frmtagStatus := TfrmtagStatus.Create(Self);
  try
    frmtagStatus.ShowModal;
  finally
    frmtagStatus.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmTagURIT.Timer1Timer(Sender: TObject);
begin
  inherited;
  GetDataRefresh;
  pctSecureStatusBar.Panels[1].Text := 'Last Grid Refresh at ' + FormatDateTime('H:MM AM/PM', Time) + ' ';
end;

procedure TfrmTagURIT.TrayIcon1Click(Sender: TObject);
begin
  inherited;
  TrayIcon1.Visible := False;
  WindowState := wsNormal;
  SetWindowPos(Handle, HWND_TOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
  SetWindowPos(Handle, HWND_NOTOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
  ShowWindow(Application.Handle, SW_SHOWNORMAL);
end;

procedure TfrmTagURIT.btnNewClick(Sender: TObject);
var
  frmTagURITDEF: TfrmTagURITDEF;
begin
  inherited;
  Timer1.Enabled := False;
  frmTagURITDEF := TfrmTagURITDEF.Create(self);
  try
    frmTagURITDEF.ID := 0;
    frmTagURITDEF.UserID := gasBinder.UserID;
    frmTagURITDEF.ShowModal;
  finally
    frmTagURITDEF.Release;
  end;
  btnRefreshGrid.Click;
  Timer1.Enabled := True;
end;

procedure TfrmTagURIT.Change1Click(Sender: TObject);
var
  frmtagChange: TfrmtagChange;
begin
  inherited;
  frmtagChange := TfrmtagChange.Create(Self);
  try
    frmtagChange.ShowModal;
  finally
    frmtagChange.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmTagURIT.CheckCompare;
begin
  qryOpen.DisableControls;
  qryOpen.First;
  while not qryOpen.eof do
  begin
    if mCompare.Locate('ID',qryOpen.FieldByName('ID').AsInteger,[]) then
    begin
      if mCompare.FieldByName('StatusID').AsInteger <> qryOpen.FieldByName('StatusID').AsInteger then
      begin
        mCompare.Edit;
        mCompare.FieldByName('StatusChanged').AsBoolean := True;
        mCompare.Post;
        SendNotification;
      end;
    end;
    qryOpen.Next;
  end;
  qryOpen.First;
  qryOpen.EnableControls;
end;

procedure TfrmTagURIT.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1, sCurrDir: String;
begin
  try
    AppLog.Msg := '  Enter Execute App: [' + sAppName+', '+ sPath + ']';

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
      AppLog.Msg := 'Executing: ' + sAppName;
    end;
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    ShowStatusMsg(sCurrDir);
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName);
      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with jvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
      Commandline  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end;

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
    AppLog.Msg := '  EXIT ExecuteApp';
  end;
end;

procedure TfrmTagURIT.tvOpenCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTagURIT.tvOpenDblClick(Sender: TObject);
var
  frmTagURITINOUT: TfrmTagURITINOUT;
  iRecordID : Integer;
  sID: String;
begin
  inherited;
  if tvOpen.Controller.SelectedRecordCount < 1 then exit;
  Timer1.Enabled := False;
  iRecordID :=  tvOpen.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvOpen.DataController.GetValue(iRecordID, tvOpenID.Index));

  frmTagURITINOUT := TfrmTagURITINOUT.Create(self);
  try
    frmTagURITINOUT.tagMainID := StrToIntDef(sID,0);
    frmTagURITINOUT.UserID := gasBinder.UserID;
    frmTagURITINOUT.ShowModal;
  finally
    frmTagURITINOUT.Release;
    GetData;
    tvOpen.DataController.Search.Locate(tvOpenID.Index, sID);
  end;
  Timer1.Enabled := True;
end;

procedure TfrmTagURIT.tvOpenEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvOpenNotes then AAllow := True;
end;

procedure TfrmTagURIT.tvReleasedDblClick(Sender: TObject);
var
  frmTagURITINOUT: TfrmTagURITINOUT;
  iRecordID : Integer;
  sID: String;
begin
  inherited;
  if tvReleased.Controller.SelectedRecordCount < 1 then exit;
  Timer1.Enabled := False;
  iRecordID :=  tvReleased.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvReleased.DataController.GetValue(iRecordID, tvReleasedID.Index));

  frmTagURITINOUT := TfrmTagURITINOUT.Create(self);
  try
    frmTagURITINOUT.tagMainID := StrToIntDef(sID,0);
    frmTagURITINOUT.UserID := gasBinder.UserID;
    frmTagURITINOUT.ShowModal;
  finally
    frmTagURITINOUT.Release;
    GetData;
    tvReleased.DataController.Search.Locate(tvReleasedID.Index, sID);
  end;
  Timer1.Enabled := True;
end;

procedure TfrmTagURIT.tvReleasedEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvReleasedNotes then AAllow := True;
end;

procedure TfrmTagURIT.tvTagNotesPropertiesURLClick(Sender: TcxCustomRichEdit;
  const URLText: string; Button: TMouseButton);
begin
  inherited;
  ShellExecute(Handle,'open', PChar(URLText), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmTagURIT.tvTagStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ID: TcxCustomGridTableItem;
  IDValue: integer;
  cellValue: String;
begin
  inherited;
  if not(mCompare.Active) then exit;

  ID := (Sender as TcxGridDBTableView).GetColumnByFieldName('ID');
  IDValue := StrToIntDef(VarToStr(ARecord.Values[ID.Index]),0);

  if mCompare.Locate('ID',IDValue,[]) then
  begin
    if mCompare.FieldByName('StatusChanged').AsBoolean then aStyle := dmTagURIT.styChanged;
  end
  else
    aStyle := dmTagURIT.styChanged;

  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'Releas'))  then aStyle := dmTagURIT.styRelease
end;

procedure TfrmTagURIT.UpdateCompare;
begin
  mCompare.Close;
  mCompare.Open;
  qryOpen.DisableControls;
  qryOpen.First;
  while not qryOpen.eof do
  begin
    mCompare.Insert;
    mCompare.FieldByName('ID').AsInteger := qryOpen.FieldByName('ID').AsInteger;
    mCompare.FieldByName('StatusID').AsInteger := qryOpen.FieldByName('StatusID').AsInteger;
    mCompare.FieldByName('StatusChanged').AsBoolean := False;
    mCompare.Post;
    qryOpen.Next;
  end;
  qryOpen.First;
  qryOpen.EnableControls;
end;

end.


