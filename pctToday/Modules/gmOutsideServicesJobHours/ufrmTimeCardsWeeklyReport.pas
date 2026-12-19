unit ufrmTimeCardsWeeklyReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  DateUtils, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxCore, cxDateUtils, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, Vcl.StdCtrls, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, IniFiles,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit, frxClass, frxDBSet, frxExportBaseDialog, frxExportPDF,
  System.UITypes, Datasnap.DBClient, Datasnap.Provider, cxGridExportLink,
  PCTExpandAll, PCTCollapseAll, cxCheckBox, dxScrollbarAnnotations, Vcl.AppEvnts,
  frCoreClasses;

type
  TfrmTimeCardsWeeklyReport = class(TPCTSecureForm)
    Panel1: TPanel;
    tvWeekly: TcxGridDBTableView;
    lvWeekly: TcxGridLevel;
    grdWeekly: TcxGrid;
    qryWeeklyPDF: TADODataSet;
    dsWeeklyPDF: TDataSource;
    qryInstallers: TADODataSet;
    dsInstallers: TDataSource;
    frxWeekly: TfrxReport;
    frxDBWeekly: TfrxDBDataset;
    pnlTop: TPanel;
    Label1: TLabel;
    deWeek: TcxDateEdit;
    ToolBar1: TToolBar;
    btnPrint: TToolButton;
    frxWeeklyExportPDF: TfrxPDFExport;
    btnCreatePDF: TButton;
    spSendSQLEmail: TADOStoredProc;
    Label3: TLabel;
    lbCutOffDate: TLabel;
    datCutOffDate: TADODataSet;
    qryWeeklyAll: TADODataSet;
    dsWeeklyAll: TDataSource;
    dspWeeklyAll: TDataSetProvider;
    cdsWeeklyAll: TClientDataSet;
    tvWeeklyInstallerName: TcxGridDBColumn;
    tvWeeklyEmployeeBadgeNum: TcxGridDBColumn;
    tvWeeklyEmail: TcxGridDBColumn;
    tvWeeklyWorkDate: TcxGridDBColumn;
    tvWeeklyWeekDay: TcxGridDBColumn;
    tvWeeklyStartTime: TcxGridDBColumn;
    tvWeeklyDBColumn1stBreak: TcxGridDBColumn;
    tvWeeklyMealBreak: TcxGridDBColumn;
    tvWeeklyDBColumn2ndBreak: TcxGridDBColumn;
    tvWeeklyDBColumn3rdBreak: TcxGridDBColumn;
    tvWeeklyTotalHours: TcxGridDBColumn;
    tvWeeklyEndTime: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    SaveDialogCSV: TSaveDialog;
    tvWeeklyComments: TcxGridDBColumn;
    lvWeeklyXLS: TcxGridLevel;
    tvWeeklyXLS: TcxGridDBTableView;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    qryWeeklyXLS: TADODataSet;
    dspWeeklyXLS: TDataSetProvider;
    cdsWeeklyXLS: TClientDataSet;
    dsWeeklyXLS: TDataSource;
    tvWeeklyXLSInstallerName: TcxGridDBColumn;
    tvWeeklyXLSsubmittingUser: TcxGridDBColumn;
    tvWeeklyXLSBreaks: TcxGridDBColumn;
    tvWeeklyXLSJobNum: TcxGridDBColumn;
    tvWeeklyXLSEmployeeBadgeNum: TcxGridDBColumn;
    tvWeeklyXLSEmail: TcxGridDBColumn;
    tvWeeklyXLSComments: TcxGridDBColumn;
    tvWeeklyXLSWorkDate: TcxGridDBColumn;
    tvWeeklyXLSWeekDay: TcxGridDBColumn;
    tvWeeklyXLSStartTime: TcxGridDBColumn;
    tvWeeklyXLSDBColumn1stBreak: TcxGridDBColumn;
    tvWeeklyXLSMealBreak: TcxGridDBColumn;
    tvWeeklyXLSDBColumn2ndBreak: TcxGridDBColumn;
    tvWeeklyXLSDBColumn3rdBreak: TcxGridDBColumn;
    tvWeeklyXLSTotalHours: TcxGridDBColumn;
    tvWeeklyXLSEndTime: TcxGridDBColumn;
    SaveDialogXLS: TSaveDialog;
    lvWeeklyHR: TcxGridLevel;
    tvWeeklyHR: TcxGridDBTableView;
    qryWeeklyHR: TADODataSet;
    dspWeeklyHR: TDataSetProvider;
    cdsWeeklyHR: TClientDataSet;
    dsWeeklyHR: TDataSource;
    tvWeeklyHRInstallerName: TcxGridDBColumn;
    tvWeeklyHRsubmittingUser: TcxGridDBColumn;
    tvWeeklyHRBreaks: TcxGridDBColumn;
    tvWeeklyHREmployeeBadgeNum: TcxGridDBColumn;
    tvWeeklyHREmail: TcxGridDBColumn;
    tvWeeklyHRWorkDate: TcxGridDBColumn;
    tvWeeklyHRWeekDay: TcxGridDBColumn;
    tvWeeklyHRStartTime: TcxGridDBColumn;
    tvWeeklyHRDBColumn1stBreak: TcxGridDBColumn;
    tvWeeklyHRMealBreak: TcxGridDBColumn;
    tvWeeklyHRDBColumn2ndBreak: TcxGridDBColumn;
    tvWeeklyHRDBColumn3rdBreak: TcxGridDBColumn;
    tvWeeklyHRTotalHours: TcxGridDBColumn;
    tvWeeklyHREndTime: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    tvWeeklyDailyTotalHours: TcxGridDBColumn;
    tvWeeklyXLSDailyTotalHours: TcxGridDBColumn;
    tvWeeklyHRDailyTotalHours: TcxGridDBColumn;
    ToolButton3: TToolButton;
    btnCSV: TToolButton;
    qryWeeklyPDFAll: TADODataSet;
    cbInstallers: TcxComboBox;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure deWeekPropertiesCloseUp(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnCreatePDFClick(Sender: TObject);
    procedure btnCSVClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure tvWeeklyCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvWeeklyDailyTotalHoursStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWeeklyXLSDailyTotalHoursStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWeeklyHRDailyTotalHoursStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cbInstallersPropertiesCloseUp(Sender: TObject);

  private
    { Private declarations }
    FInstallerName, PDFPath: String;
    procedure CreateALLPDFs;
    procedure GetWeeklyHours(const aWeekStart: TDateTime);
    procedure GetWeeklyHoursPDF(const aWeekStart: TDateTime;
      const aInstallerName: String);
    function GetCutOffDate(): TDateTime;
    procedure SendEmail(const aInstallerName, aEmailaddress, aAttachment: String);
    procedure SendSQLEmail(lstRecipients, aAttachment: String; slBody: TStringList;
      sSubject: String);
  public
    { Public declarations }
  end;

var
  frmTimeCardsWeeklyReport: TfrmTimeCardsWeeklyReport;

implementation

uses uGasBinder, udmTimeCardsWeeklyReport;

{$R *.dfm}

procedure TfrmTimeCardsWeeklyReport.btnCSVClick(Sender: TObject);
var
  sDate: String;
begin
  inherited;
  sDate := FormatDateTime('mmddyyyy',deWeek.Date);
  SaveDialogCSV.InitialDir := PDFPath;
  SaveDialogCSV.FileName := 'WeekOf_'+sDate;
  if SaveDialogCSV.Execute then
  begin
    ExportGridToCSV(SaveDialogCSV.FileName,grdWeekly);
    MessageDlg('Export Complete.', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmTimeCardsWeeklyReport.btnExcelClick(Sender: TObject);
var
  sDate: String;
begin
  inherited;
//  grdWeekly.ActiveLevel := lvWeeklyXLS;

  sDate := FormatDateTime('mmddyyyy',deWeek.Date);
//  cbInstallers.ItemIndex := 0;
//  GetWeeklyHours(deWeek.Date, cbInstallers.Text);
  SaveDialogXLS.InitialDir := PDFPath;
  SaveDialogXLS.FileName := 'WeekOf_'+sDate;
  if SaveDialogXLS.Execute then
  begin
    ExportGridToXLSX(SaveDialogXLS.FileName,grdWeekly);
    MessageDlg('Export Complete.', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmTimeCardsWeeklyReport.btnPrintClick(Sender: TObject);
begin
  inherited;
  dsWeeklyPDF.DataSet := qryWeeklyPDFAll;

  qryWeeklyPDFAll.Close;
  qryWeeklyPDFAll.Parameters.ParamByName('WeekDate').Value := deWeek.Date;
  qryWeeklyPDFAll.Parameters.ParamByName('InstallerName').Value := FInstallerName;
  qryWeeklyPDFAll.Open;

  if frxWeekly.PrepareReport then frxWeekly.ShowPreparedReport;
  dsWeeklyPDF.DataSet := qryWeeklyPDF;
  qryWeeklyPDFAll.Close;
end;

procedure TfrmTimeCardsWeeklyReport.cbInstallersPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  if cbInstallers.ItemIndex <> 0 then
    FInstallerName := cbInstallers.Text
  else
    FInstallerName := '%';
  GetWeeklyHours(deWeek.Date);
end;

procedure TfrmTimeCardsWeeklyReport.btnCreatePDFClick(Sender: TObject);
var
  dtCutOffDate: TDateTime;
begin
  FInstallerName := '%';
  cbInstallers.ItemIndex := 0;
  GetWeeklyHours(deWeek.Date);

  if (MessageDlg('This will create ALL the PDF reports, '+
    'per Installer, showing the selected week Job Hours for approval.'+#13+#10+'Continue?',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CreateAllPDFS;
  end;

  dtCutOffDate := deWeek.Date + 7;
  if (MessageDlg('Update Submission Cut Off Date to: '+DateToStr(dtCutOffDate), mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    datCutOffDate.Open;
    datCutOffDate.Edit;
    datCutOffDate.FieldByName('Value').AsString := DateToStr(dtCutOffDate);
    datCutOffDate.Post;
    datCutOffDate.Close;
    lbCutOffDate.Caption := DateToStr(GetCutOffDate);
  end;
end;

procedure TfrmTimeCardsWeeklyReport.CreateALLPDFs;
var
  sFileName, sDate: String;
begin
  sDate := FormatDateTime('mmddyyyy',deWeek.Date);
  Screen.Cursor := crHourGlass;
  qryWeeklyPDF.DisableControls;
  qryInstallers.Close;
  qryInstallers.Open;

  while not qryInstallers.eof do
  begin
    sFileName := StringReplace(qryInstallers.FieldByName('FullName').AsString,' ','',[rfReplaceAll])+'_'+sDate+'.PDF';
    GetWeeklyHoursPDF(deWeek.Date, qryInstallers.FieldByName('FullName').AsString);
    frxWeeklyExportPDF.FileName := PDFPath+sFileName;
    frxWeeklyExportPDF.ShowDialog := False;

    if frxWeekly.PrepareReport then frxWeekly.Export(frxWeeklyExportPDF);

    qryInstallers.Next;
  end;
  qryWeeklyPDF.EnableControls;
  Screen.Cursor := crDefault;
end;

procedure TfrmTimeCardsWeeklyReport.deWeekPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  GetWeeklyHours(deWeek.Date);
end;

procedure TfrmTimeCardsWeeklyReport.FormCreate(Sender: TObject);
var
  iniFile : TIniFile;
  iniFileName : String;
begin
  FormRev := '1.0t';
  inherited;
  deWeek.Date := StartOfTheWeek(Date);

  iniFileName := ChangeFileExt(Application.ExeName,'.ini');
  if FileExists(iniFileName) then
  begin
    iniFile := TiniFile.Create(iniFileName);
    PDFPath := iniFile.ReadString('WeeklyReport','AttachDir','Error');
    iniFile.Free;
  end;

  if not(DirectoryExists(PDFPath)) then
    if not(ForceDirectories(PDFPath)) then btnCreatePDF.Enabled := False;

  if ParamStr(3) = 'autoPDF=yes' then
  begin
    if DirectoryExists(PDFPath) then
    begin
       CreateALLPDFs;
    end
    else
    begin
      pctSecureStatusBar.Panels[2].Text := 'Dir. not found: '+PDFPath;
    end;
  end;
end;

procedure TfrmTimeCardsWeeklyReport.FormShow(Sender: TObject);
begin
  inherited;
  if (ParamStr(3) = 'autoPDF=yes') and (DirectoryExists(PDFPath)) then
  begin
    Close;
  end;

  FInstallerName := '%';
  GetWeeklyHours(deWeek.Date);

  cbInstallers.Properties.Items.Clear;
  cbInstallers.Properties.Items.Append('*** All ***');
  qryInstallers.Open;
  qryInstallers.First;
  while not qryInstallers.eof do
  begin
    cbInstallers.Properties.Items.Append(qryInstallers.FieldByName('FullName').AsString);
    qryInstallers.Next;
  end;
  qryInstallers.First;
  cbInstallers.ItemIndex := 0;
  lbCutOffDate.Caption := DateToStr(GetCutOffDate);
end;

function TfrmTimeCardsWeeklyReport.GetCutOffDate: TDateTime;
var
  dt: TDateTime;
begin
  Result := dt;
  datCutOffDate.Open;
  if datCutOffDate.RecordCount = 1 then
    Result := datCutOffDate.FieldByName('Value').AsDateTime;
  datCutOffDate.Close;
end;

procedure TfrmTimeCardsWeeklyReport.GetWeeklyHours(const aWeekStart: TDateTime);
begin
  cdsWeeklyAll.Close;
  qryWeeklyAll.Parameters.ParamByName('WeekDate').Value := aWeekStart;
  qryWeeklyAll.Parameters.ParamByName('InstallerName').Value := FInstallerName;
  cdsWeeklyAll.Open;

  cdsWeeklyXLS.Close;
  qryWeeklyXLS.Parameters.ParamByName('WeekDate').Value := aWeekStart;
  cdsWeeklyXLS.Open;

  cdsWeeklyHR.Close;
  qryWeeklyHR.Parameters.ParamByName('WeekDate').Value := aWeekStart;
  cdsWeeklyHR.Open;

//  FilterByInstaller(aInstallerName);
  btnPrint.Enabled := cdsWeeklyAll.RecordCount > 0;
  btnCSV.Enabled := cdsWeeklyAll.RecordCount > 0;
end;

procedure TfrmTimeCardsWeeklyReport.GetWeeklyHoursPDF(
  const aWeekStart: TDateTime; const aInstallerName: String);
begin
  qryWeeklyPDF.Close;
  qryWeeklyPDF.Parameters.ParamByName('WeekDate').Value := aWeekStart;
  qryWeeklyPDF.Parameters.ParamByName('InstallerName').Value := aInstallerName;
  qryWeeklyPDF.Open;
end;

procedure TfrmTimeCardsWeeklyReport.SendEmail(const aInstallerName,
  aEmailAddress, aAttachment: String);
var
  slBody: TStringList;
  sRecipients, sSubject: String;
begin
  sRecipients   := '';
  slBody        := TStringList.Create;
  sSubject      := 'Approve Weekly Job Hours';

  // recipients
  sRecipients := aEmailAddress+';';

  // body
  with slBody do
  begin
    Add('Please approval your Job Hours.');
    Add('<br>');
  end;  // with Body

  SendSQLEmail(sRecipients, aAttachment, slBody, sSubject);  // send email

  FreeAndNil(slBody);
end;

procedure TfrmTimeCardsWeeklyReport.SendSQLEmail(lstRecipients, aAttachment: String; slBody: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := aAttachment;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmTimeCardsWeeklyReport.tvWeeklyCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTimeCardsWeeklyReport.tvWeeklyDailyTotalHoursStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
  sTotalHours: String;
  rTotalHours: real;
begin
  inherited;
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('DailyTotalHours');

  if (UhOhColumn <> nil) then
  begin
    sTotalHours := VarToStr(ARecord.Values[UhOhColumn.Index]);
    rTotalHours := StrToFloatDef(sTotalHours,0);
    if rTotalHours <= 4.5 then aStyle := dmTimeCardsWeeklyReport.styBold;
  end;
end;

procedure TfrmTimeCardsWeeklyReport.tvWeeklyHRDailyTotalHoursStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
  sTotalHours: String;
  rTotalHours: real;
begin
  inherited;
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('DailyTotalHours');

  if (UhOhColumn <> nil) then
  begin
    sTotalHours := VarToStr(ARecord.Values[UhOhColumn.Index]);
    rTotalHours := StrToFloatDef(sTotalHours,0);
    if rTotalHours <= 4.5 then aStyle := dmTimeCardsWeeklyReport.styBold;
  end;
end;

procedure TfrmTimeCardsWeeklyReport.tvWeeklyXLSDailyTotalHoursStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
  sTotalHours: String;
  rTotalHours: real;
begin
  inherited;
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('DailyTotalHours');

  if (UhOhColumn <> nil) then
  begin
    sTotalHours := VarToStr(ARecord.Values[UhOhColumn.Index]);
    rTotalHours := StrToFloatDef(sTotalHours,0);
    if rTotalHours <= 4.5 then aStyle := dmTimeCardsWeeklyReport.styBold;
  end;
end;

end.
