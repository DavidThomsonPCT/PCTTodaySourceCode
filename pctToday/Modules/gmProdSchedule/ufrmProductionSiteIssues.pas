unit ufrmProductionSiteIssues;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.DB, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit,
  cxDBEdit, cxLabel, cxCalendar, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit,
  System.UITypes, frxClass, frxDBSet, frCoreClasses, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, frxExportBaseDialog, frxExportPDF, System.IOUtils, ComObj,
  cxBlobEdit, cxCheckBox, cxMemo, System.StrUtils, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, ShellAPI;

type
  TfrmProductionSiteIssues = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    pnlSiteIssues: TJvCaptionPanel;
    dsJobInfo: TDataSource;
    cxLabel1: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edContractor: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edJobName: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtProjectPlanName: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edElevation: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edtArchitecturalLayout: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    edtGarageLocation: TcxDBTextEdit;
    cxLabel10: TcxLabel;
    dbFinalMeasure: TcxDBDateEdit;
    dsPlanInfo: TDataSource;
    dsSiteIssue: TDataSource;
    tvIssues: TcxGridDBTableView;
    lvIssues: TcxGridLevel;
    grdIssues: TcxGrid;
    tvIssuesJobID: TcxGridDBColumn;
    tvIssuesPlanRoomID: TcxGridDBColumn;
    tvIssuesConcernType: TcxGridDBColumn;
    tvIssuesDescription: TcxGridDBColumn;
    tvIssuesSolution: TcxGridDBColumn;
    tvIssuesLoggedBy: TcxGridDBColumn;
    tvIssuesLoggedDate: TcxGridDBColumn;
    tvIssuesRoomName: TcxGridDBColumn;
    edtProjectName: TcxDBTextEdit;
    btnPrint: TToolButton;
    frxSiteReport: TfrxReport;
    frxDBJobInfo: TfrxDBDataset;
    frxDBSiteIssue: TfrxDBDataset;
    frxDBPlanInfo: TfrxDBDataset;
    ToolButton2: TToolButton;
    btnEmail: TToolButton;
    frxPDFExport1: TfrxPDFExport;
    tvIssuesID: TcxGridDBColumn;
    dsProductionInfo: TDataSource;
    ToolButton3: TToolButton;
    acNew: TAction;
    btnNew: TToolButton;
    ToolButton4: TToolButton;
    btnSavePDF: TToolButton;
    qrySiteIssue: TFDQuery;
    qryPlanInfo: TFDQuery;
    datJobInfo: TFDQuery;
    datProductionInfo: TFDQuery;
    btnFolderLink: TcxButton;
    btnCommon: TcxButton;
    cxLabel11: TcxLabel;
    edtSiteIssuesSent: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    edtSiteIssuesSentBy: TcxDBTextEdit;
    cbNoSiteIssues: TcxDBCheckBox;
    edtNoSiteIssuesDate: TcxDBDateEdit;
    cxLabel13: TcxLabel;
    edtNoSiteIssuesBy: TcxDBTextEdit;
    cxLabel14: TcxLabel;
    edtSiteConcernsApprovedDate: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    edtSiteConcernsApprovedBy: TcxDBTextEdit;
    pmDelete: TPopupMenu;
    updDeleteIssue: TFDCommand;
    Delete1: TMenuItem;
    mConcernsList: TcxDBMemo;
    qryConcernsList: TFDQuery;
    dsConcernsList: TDataSource;
    cxLabel9: TcxLabel;
    tvIssuesConcernCategory: TcxGridDBColumn;
    tvIssuesNoConcernsID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPrintClick(Sender: TObject);
    procedure btnEmailClick(Sender: TObject);
    procedure cbNoSiteIssuesClick(Sender: TObject);
    procedure datProductionInfoNewRecord(DataSet: TDataSet);
    procedure datProductionInfoAfterOpen(DataSet: TDataSet);
    procedure acNewExecute(Sender: TObject);
    procedure qrySiteIssueAfterOpen(DataSet: TDataSet);
    procedure tvIssuesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvIssuesDblClick(Sender: TObject);
    procedure datProductionInfoAfterPost(DataSet: TDataSet);
    procedure btnSavePDFClick(Sender: TObject);
    procedure btnFolderLinkClick(Sender: TObject);
    procedure btnCommonClick(Sender: TObject);
    procedure edtSiteIssuesSentExit(Sender: TObject);
    procedure Delete1Click(Sender: TObject);
  private
    FJobID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

const
  olMailItem = 0;
  olFormatHTML = 2;

var
  frmProductionSiteIssues: TfrmProductionSiteIssues;

implementation

{$R *.dfm}

uses ufrmProductionSiteIssuesDEF, udmProductionSiteIssues, ufrmProjectSiteConcerns,
  ufrmSiteIssuesNotification;

procedure TfrmProductionSiteIssues.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  datProductionInfo.Cancel;
end;

procedure TfrmProductionSiteIssues.acNewExecute(Sender: TObject);
var
  frmProductionSiteIssuesDEF : TfrmProductionSiteIssuesDEF;
begin
  Screen.Cursor := crHourGlass;
  frmProductionSiteIssuesDEF := TfrmProductionSiteIssuesDEF.Create(Self);
  try
    frmProductionSiteIssuesDEF.ID := 0;
    frmProductionSiteIssuesDEF.JobID := FJobID;
    frmProductionSiteIssuesDEF.UserID := FUserID;
    frmProductionSiteIssuesDEF.ShowModal;
  finally
    frmProductionSiteIssuesDEF.Release;
    qrySiteIssue.Close;
    qrySiteIssue.ParamByName('JobID').AsInteger := FJobID;
    qrySiteIssue.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductionSiteIssues.acSaveExecute(Sender: TObject);
begin
  if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  if datProductionInfo.State in [dsInsert, dsEdit] then datProductionInfo.Post;
end;

procedure TfrmProductionSiteIssues.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsInsert, dsEdit])) or
     (datProductionInfo.Active and (datProductionInfo.State in [dsInsert, dsEdit]));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled) and not(datProductionInfo.FieldByName('NoSiteIssues').AsBoolean);
end;

procedure TfrmProductionSiteIssues.btnCommonClick(Sender: TObject);
begin
  if frmProjectSiteConcerns = nil then
    frmProjectSiteConcerns :=  TfrmProjectSiteConcerns.Create(Application);

  frmProjectSiteConcerns.ProjectID := datJobInfo.FieldByName('ProjectID').AsInteger;
  frmProjectSiteConcerns.Plan := datJobInfo.FieldByName('Plan').AsString;
  frmProjectSiteConcerns.UserID := FUserID;
  frmProjectSiteConcerns.Show;
end;

procedure TfrmProductionSiteIssues.btnEmailClick(Sender: TObject);
var
  tempFilename: String;
//  Outlook: OLEVariant;
//  MailItem: Variant;
//  StringList : TStringList;
  frmSiteIssuesNotification : TfrmSiteIssuesNotification;
begin
  tempFilename := ChangeFileExt(TPath.GetTempPath+'SiteConcerns','.pdf');
  frxPDFExport1.FileName := tempFilename;

  qrySiteIssue.Close;
  qrySiteIssue.ParamByName('JobID').AsInteger := FJobID;
  qrySiteIssue.Open();
  if frxSiteReport.PrepareReport then frxSiteReport.Export(frxPDFExport1);
//  qrySiteIssue.Close;

  //Outlook Stuff
//  StringList := TStringList.Create;
//
//  StringList.Add('<body>');
//  StringList.Add('</body>');
//
//  try
//    try
//      Outlook := GetActiveOleObject('Outlook.Application');
//    except
//      Outlook := CreateOleObject('Outlook.Application');
//    end;
//
//    try
//      MailItem := Outlook.CreateItem(olMailItem);
//      MailItem.BodyFormat := olFormatHTML;
//      MailItem.Attachments.Add(tempFilename);
//
//      MailItem.Subject := 'Site Concerns';
//      MailItem.HTMLBody := StringList.Text;
//      MailItem.Display;
//    except
//    end;
//  finally
//    Outlook := Unassigned;
//    StringList.Free;
//    Screen.Cursor := crDefault;
//  end;

  frmSiteIssuesNotification := TfrmSiteIssuesNotification.Create(self);
  try
    frmSiteIssuesNotification.UserID := FUserID;
    frmSiteIssuesNotification.Attachment := tempFilename;

    frmSiteIssuesNotification.ShowModal;
  finally
    frmSiteIssuesNotification.Release;
  end;
end;

procedure TfrmProductionSiteIssues.btnFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(datJobInfo.FieldByName('JobFolderLink').AsString+'\1 Cabinets\1.3 Field Measures\'), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProductionSiteIssues.btnPrintClick(Sender: TObject);
begin
  if (datJobInfo.State in [dsEdit, dsinsert]) or
      (datProductionInfo.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datJobInfo.State in [dsEdit, dsinsert] then datJobInfo.Post;
      if datProductionInfo.State in [dsEdit, dsinsert] then datProductionInfo.Post;
    end
    else
    begin
      datJobInfo.Cancel;
      datProductionInfo.Cancel;
    end;
  end;

  if frxSiteReport.PrepareReport then frxSiteReport.ShowPreparedReport;
end;

procedure TfrmProductionSiteIssues.btnSavePDFClick(Sender: TObject);
var
  tempFilename: String;
  FDocsPath: string;
begin
  tempFilename :=
    TPath.GetTempPath+
      datJobInfo.FieldByName('JobNum').AsString+
        ' - Site Concerns.pdf';
  frxPDFExport1.FileName := tempFilename;

  qrySiteIssue.Close;
  qrySiteIssue.ParamByName('JobID').AsInteger := FJobID;
  qrySiteIssue.Open();
  if frxSiteReport.PrepareReport then frxSiteReport.Export(frxPDFExport1);

  FDocsPath := datJobInfo.FieldByName('JobFolderLink').AsString+'\1 Cabinets\1.3 Field Measures\';

  if not(TDirectory.Exists(FDocsPath)) then TDirectory.CreateDirectory(FDocsPath);
  if TFile.Exists(FDocsPath+ExtractFileName(tempFilename)) then
    MessageDlg('Field Measure File already Exists.', mtError, [mbOK], 0)
  else
    TFile.Move(tempFilename, FDocsPath+ExtractFileName(tempFilename));
end;

procedure TfrmProductionSiteIssues.cbNoSiteIssuesClick(Sender: TObject);
begin
  grdIssues.Enabled := not(cbNoSiteIssues.Checked);

  if datProductionInfo.State in [dsEdit, dsInsert] then
  begin
    if cbNoSiteIssues.Checked then
    begin
      datProductionInfo.FieldByName('NoSiteIssuesBy').AsString := FUserID;
      datProductionInfo.FieldByName('NoSiteIssuesDate').AsDateTime := Now;
      datProductionInfo.FieldByName('SiteConcernsApprovedBy').AsString := FUserID;
      datProductionInfo.FieldByName('SiteConcernsApprovedDate').AsDateTime := Now;

      if not(datJobInfo.State in dsEditModes) then datJobInfo.Edit;
      datJobInfo.FieldByName('Site_Issues_Sent').Clear;
      datJobInfo.FieldByName('Site_Issues_Sent_By').Clear;
    end
    else
    begin
      datProductionInfo.FieldByName('NoSiteIssuesBy').Clear;
      datProductionInfo.FieldByName('NoSiteIssuesDate').Clear;
      datProductionInfo.FieldByName('SiteConcernsApprovedBy').Clear;
      datProductionInfo.FieldByName('SiteConcernsApprovedDate').Clear;
    end;
  end;
end;

procedure TfrmProductionSiteIssues.datProductionInfoAfterOpen(
  DataSet: TDataSet);
begin
  grdIssues.Enabled := not(DataSet.FieldByName('NoSiteIssues').AsBoolean);
end;

procedure TfrmProductionSiteIssues.datProductionInfoAfterPost(
  DataSet: TDataSet);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').Asinteger := FJobID;
  datJobInfo.Open();
end;

procedure TfrmProductionSiteIssues.datProductionInfoNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProductionSiteIssues.Delete1Click(Sender: TObject);
var
  iRecordID : Integer;
  sID: string;
begin
  if tvIssues.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvIssues.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvIssues.DataController.GetValue(iRecordID, tvIssuesID.Index));

  if (MessageDlg('Are you sure you want to delete this?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    updDeleteIssue.ParamByName('ID').AsInteger := StrToIntDef(sID,-1);
    updDeleteIssue.Execute();

    qrySiteIssue.Close;
    qrySiteIssue.ParamByName('JobID').AsInteger := FJobID;
    qrySiteIssue.Open();
  end;
end;

procedure TfrmProductionSiteIssues.edtSiteIssuesSentExit(Sender: TObject);
begin
  if datJobInfo.State in [dsEdit, dsInsert] then
  begin
    if Length(edtSiteIssuesSent.Text) = 0 then
      datJobInfo.FieldByName('Site_Issues_Sent_By').Clear
    else
      datJobInfo.FieldByName('Site_Issues_Sent_By').AsString := FUserID;
  end;
end;

procedure TfrmProductionSiteIssues.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datJobInfo.State in [dsEdit, dsinsert]) or
      (datProductionInfo.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datJobInfo.State in [dsEdit, dsinsert] then datJobInfo.Post;
      if datProductionInfo.State in [dsEdit, dsinsert] then datProductionInfo.Post;
    end
    else
    begin
      datJobInfo.Cancel;
      datProductionInfo.Cancel;
    end;
  end;
end;

procedure TfrmProductionSiteIssues.FormShow(Sender: TObject);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := FJobID;
  datJobInfo.Open();

  datProductionInfo.Close;
  datProductionInfo.ParamByName('JobID').AsInteger := FJobID;
  datProductionInfo.Open();

  qryPlanInfo.Close;
  qryPlanInfo.ParamByName('PlanID').AsInteger := datJobInfo.FieldByName('PlanID').AsInteger;
  qryPlanInfo.Open();

  qrySiteIssue.Close;
  qrySiteIssue.ParamByName('JobID').AsInteger := FJobID;
  qrySiteIssue.Open();

  qryConcernsList.Close;
  qryConcernsList.ParamByName('ProjectID').AsInteger := datJobInfo.FieldByName('ProjectID').AsInteger;
  qryConcernsList.Open();


  tvIssues.DataController.Filter.BeginUpdate;
  try
    tvIssues.DataController.Filter.Root.Clear;
//    tvReport.DataController.Filter.Root.AddItem(tvReportPlan, foEqual, FPlan, FPlan);
    tvIssues.DataController.Filter.Root.AddItem(tvIssuesNoConcernsID, foEqual, NULL ,'Blank');
  finally
    tvIssues.DataController.Filter.Active := True;
    tvIssues.DataController.Filter.EndUpdate;
  end;

  ToolBar1.SetFocus;
end;

procedure TfrmProductionSiteIssues.qrySiteIssueAfterOpen(DataSet: TDataSet);
begin
  cbNoSiteIssues.Enabled := DataSet.RecordCount = 0;
end;

procedure TfrmProductionSiteIssues.tvIssuesDblClick(Sender: TObject);
var
  frmProductionSiteIssuesDEF : TfrmProductionSiteIssuesDEF;
  iRecordID : Integer;
  sID, sJobID: string;
begin
  if tvIssues.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvIssues.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvIssues.DataController.GetValue(iRecordID, tvIssuesID.Index));
  sJobID := VarToStr(tvIssues.DataController.GetValue(iRecordID, tvIssuesJobID.Index));

  Screen.Cursor := crHourGlass;
  frmProductionSiteIssuesDEF := TfrmProductionSiteIssuesDEF.Create(Self);
  try
    frmProductionSiteIssuesDEF.ID := StrTointDef(sID,0);
    frmProductionSiteIssuesDEF.JobID := StrTointDef(sJobID,0);
    frmProductionSiteIssuesDEF.UserID := FUserID;
    frmProductionSiteIssuesDEF.ShowModal;
  finally
    frmProductionSiteIssuesDEF.Release;
    qrySiteIssue.Close;
    qrySiteIssue.ParamByName('JobID').AsInteger := FJobID;
    qrySiteIssue.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductionSiteIssues.tvIssuesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
