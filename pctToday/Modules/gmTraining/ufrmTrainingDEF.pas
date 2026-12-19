unit ufrmTrainingDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxDBEdit, cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxCheckBox, cxCurrencyEdit,
  cxImage, cxMemo, cxDBLookupComboBox, cxPC, PCTExpandAll, System.UITypes,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  PCTResetGrid, PCTRefreshButton, dxPSContainerLnk, ADODB,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxCore, cxDateUtils,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorLnks, dxPSTextLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts,
  System.Actions, Vcl.ActnList, cxImageComboBox, dxUIAClasses;

type
  TfrmTrainingDEF = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlEmployee: TJvCaptionPanel;
    pnlFollowup: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvEmployeeFollowup: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    gvEmployeeFollowupID: TcxGridDBColumn;
    gvEmployeeFollowupEmployeeID: TcxGridDBColumn;
    gvEmployeeFollowupLogInDate: TcxGridDBColumn;
    gvEmployeeFollowupLoggedInBy: TcxGridDBColumn;
    gvEmployeeFollowupContact: TcxGridDBColumn;
    gvEmployeeFollowupComments: TcxGridDBColumn;
    gvEmployeeFollowupFollowUpDate: TcxGridDBColumn;
    gbCurrentPosition: TGroupBox;
    Label3: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    cbStatus: TcxDBComboBox;
    cbMainDept: TcxDBComboBox;
    Label14: TLabel;
    cbMonthsInDept: TcxDBCurrencyEdit;
    cbSubDept: TcxDBComboBox;
    Label22: TLabel;
    cbWageGroup: TcxDBComboBox;
    Label12: TLabel;
    edCommitmentNotes: TcxDBTextEdit;
    gbGeneralInfo: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label13: TLabel;
    edYearswithpct: TcxDBCurrencyEdit;
    Label10: TLabel;
    imgEmployee: TcxImage;
    pnlEmployeePerformance: TJvCaptionPanel;
    cxGrid2: TcxGrid;
    gvPerformance: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    gvPerformanceID: TcxGridDBColumn;
    gvPerformanceEmployeeID: TcxGridDBColumn;
    gvPerformanceLogInDate: TcxGridDBColumn;
    gvPerformanceLoggedInBy: TcxGridDBColumn;
    gvPerformanceDate: TcxGridDBColumn;
    gvPerformanceComments: TcxGridDBColumn;
    gvPerformanceMainCategory: TcxGridDBColumn;
    gvPerformanceSubCategory: TcxGridDBColumn;
    pnlEmployeeTask: TJvCaptionPanel;
    cxGrid3: TcxGrid;
    gvEmpTaskHours: TcxGridDBTableView;
    gvEmpTaskHoursEmpDept: TcxGridDBColumn;
    gvEmpTaskHoursTrainee: TcxGridDBColumn;
    gvEmpTaskHoursTaskDept: TcxGridDBColumn;
    gvEmpTaskHoursTaskName: TcxGridDBColumn;
    gvEmpTaskHoursHours: TcxGridDBColumn;
    gvEmpTaskHoursDate: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolBar3: TToolBar;
    ToolButton3: TToolButton;
    ToolButton5: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton7: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton8: TToolButton;
    btnReset2: TToolButton;
    btnRefresh2: TToolButton;
    btnOvertime: TToolButton;
    PCTPrint2: TPCTPrint;
    ToolButton9: TToolButton;
    dxComponentPrinter2: TdxComponentPrinter;
    dxComponentPrinter2Link1: TdxCustomContainerReportLink;
    btnAdmin: TToolButton;
    cbSubDeptAddEmployee: TcxDBComboBox;
    edName: TcxDBTextEdit;
    edLegalFirstName: TcxDBTextEdit;
    edLegalLastName: TcxDBTextEdit;
    dbHireDate: TcxDBDateEdit;
    dbTermDate: TcxDBDateEdit;
    qryValidFieldandTable: TADODataSet;
    Label26: TLabel;
    edEmail: TcxDBTextEdit;
    Label27: TLabel;
    edPhone: TcxDBTextEdit;
    Panel1: TPanel;
    cxDate: TcxDateEdit;
    cxMemo: TcxMemo;
    cxEdit: TcxTextEdit;
    ToolBar2: TToolBar;
    ToolButton2: TToolButton;
    btnPost2: TToolButton;
    btnCancel2: TToolButton;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    Label25: TLabel;
    edBadgeNum: TcxDBTextEdit;
    Label17: TLabel;
    cbTrainingDept: TcxDBComboBox;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    Label9: TLabel;
    qryHREmployee: TADODataSet;
    dsHREmployee: TDataSource;
    edtJobTitle: TcxDBTextEdit;
    Label8: TLabel;
    cbGroup: TcxDBImageComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure gvEmployeeFollowupKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvEmployeeFollowupColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvEmployeeFollowupEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvEmployeeFollowupEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbStatusPropertiesInitPopup(Sender: TObject);
    procedure edSubDeptEditing(Sender: TObject; var CanEdit: Boolean);
    procedure edSubDeptEnter(Sender: TObject);
    procedure cbSubDeptEnter(Sender: TObject);
    procedure cbTrainingDeptEnter(Sender: TObject);
    procedure cbTrainingDeptPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnCancel2Click(Sender: TObject);
    procedure btnPost2Click(Sender: TObject);
    procedure cxEditPropertiesEditValueChanged(Sender: TObject);
    procedure LoadTrainingData;
    procedure gvPerformanceMainCategoryPropertiesInitPopup(Sender: TObject);
    procedure gvPerformanceSubCategoryPropertiesInitPopup(Sender: TObject);
    procedure gvPerformanceKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvPerformanceEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvPerformanceMainCategoryPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnRefresh2Click(Sender: TObject);
    procedure btnReset2Click(Sender: TObject);
    procedure btnOvertimeClick(Sender: TObject);
    procedure gvEmpTaskHoursEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnAdminClick(Sender: TObject);
    procedure cbSubDeptAddEmployeeEnter(Sender: TObject);
    procedure edEmailPropertiesEditValueChanged(Sender: TObject);
    procedure cbGroupPropertiesEditValueChanged(Sender: TObject);
    procedure edtJobTitleEnter(Sender: TObject);

  private
    { Private declarations }
    function FieldTableValid(const aFieldName, aTableName: String): boolean;
    function VarNullToString(varValue: Variant): string;
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sEmployeeID, sExceptionsID, sEmpDept, sCaller, sOldDept, sNextFollowup,
      sTrainingDept, sTrainingTask, sTrainingStart, sTitle, sMainCat : String;
    bWages, bEdit, bGoldenKey : Boolean;
  end;

var
  frmTrainingDEF: TfrmTrainingDEF;

implementation

uses
  udmTrainingMain, ufrmEmployeeTraining, ufrmTrainingOT, uGasBinder,
  ufrmTrainingEvals, ufrmTrainingTransfers, ufrmTrainingHistory, uHandleQuotes,
  uGridOperations, ufrmChangelogEmployeeJobTitle;

{$R *.dfm}

procedure TfrmTrainingDEF.btnAdminClick(Sender: TObject);
begin
  inherited;
  bEdit := True;
  btnAdmin.Down := True;
  frmTrainingDEF.Caption := 'Employee Date Entry Form - Admin Mode';
end;

procedure TfrmTrainingDEF.btnCancel2Click(Sender: TObject);
begin
  inherited;
  cxEdit.Clear;
  cxMemo.Clear;
  cxDate.Clear;

  btnPost2.Enabled := False;
  btnCancel2.Enabled := False;
end;

procedure TfrmTrainingDEF.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmTrainingMain.qryTrainingDEF.Cancel;
//  dmTrainingMain.qryFollowup.Cancel;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmTrainingDEF.btnOvertimeClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
//  if sTitle = 'HR' then begin;

 Screen.Cursor := crSQLWait;
  try
    if frmOvertimeHours = nil then
      Application.CreateForm(TfrmOvertimeHours, frmOvertimeHours);

      iRecordID     := gvEmpTaskHours.Controller.SelectedRecords[0].RecordIndex;
      sEmployeeID   := gvEmpTaskHours.DataController.GetValue(iRecordID, gvEmpTaskHoursTrainee.Index);
      //sExceptionsID := gvEmpTaskHours.DataController.GetValue(iRecordID, gvEmpTaskHoursID.Index);
      sEmpDept      := gvEmpTaskHours.DataController.GetValue(iRecordID,gvEmpTaskHoursEmpDept.Index);

    with frmOvertimeHours do begin

      sEmployeeID   := self.sEmployeeID;
      sExceptionsID := self.sExceptionsID;
      sEmpDept      := self.sEmpDept;
      ShowModal;
      end;
  finally
    FreeAndNil(frmOvertimeHours);
    dmTrainingMain.qryEmpTraining.Close;
    dmTrainingMain.qryEmpTraining.Open;
//    PCTExpandAll1.Click;
//    PCTRefreshButton1.Click;
    with gvEmpTaskHours.DataController.DataSet do begin
      Locate('ID', sEmployeeID,[]);
          end;
      end;
  Screen.Cursor := crArrow;
end;

procedure TfrmTrainingDEF.btnPost2Click(Sender: TObject);
var sToday, sFollowup : String;
begin
  inherited;

  sToday    := DateTimeToStr(Now);
  sFollowup := cxDate.Text;
  if ((cxEdit.Text = '') OR (cxMemo.Text = '')) then begin
    MessageDlg('Please fill out the Contact and Comments fields.', mtWarning, [mbOK], 0);
    cxEdit.SetFocus;
    exit;
    end;

  if cxDate.Text = '' then begin
    with dmTrainingMain.ADOCommand1 do begin
      CommandText := 'INSERT into ChangeLog_Employee (EmployeeID, LogInDate, LoggedInBy, Contact, Comments)' +
                   'VALUES ('''+sEmployeeID+''', '''+sToday+''', '''+gasBinder.UserID+''', '''+cxEdit.Text+''', '''+HandleQuotes(cxMemo.Text)+''') ';
      Execute;
      end;
    with dmTrainingMain.qryTrainingDEF do begin
      Edit;
      FieldValues['NextFollowup']   := '1/1/1900';
      Post;
      end;
  end
  else begin
    with dmTrainingMain.ADOCommand1 do begin
      CommandText := 'INSERT into ChangeLog_Employee (EmployeeID, LogInDate, LoggedInBy, Contact, Comments, FollowUpDate)' +
                   'VALUES ('''+sEmployeeID+''', '''+sToday+''', '''+gasBinder.UserID+''', '''+cxEdit.Text+''', '''+HandleQuotes(cxMemo.Text)+''', '''+sFollowup+''') ';
      Execute;
    end;
    with dmTrainingMain.qryTrainingDEF do begin
        Edit;
        FieldValues['NextFollowup']   := sFollowup;
        Post;
        end;
  end;
  dmTrainingMain.qryFollowup.Close;
  dmTrainingMain.qryFollowup.Open;
  cxEdit.Clear;
  cxMemo.Clear;
  cxDate.Clear;
  btnPost2.Enabled := False;
  btnCancel2.Enabled := False;
  Toolbar2.SetFocus;
end;

procedure TfrmTrainingDEF.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.Setfocus;

  //CHECK REQUIRED FIELDS
  with dmTrainingMain.qryPerformance do
  begin
    if (State = dsInsert) then
    begin
    with gvPerformance.DataController do
    begin
      if VarToStr(GetValue(-1, gvPerformanceMainCategory.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Main Category'' field before saving the record.', mtError, [mbOK],0);
        exit;
      end
      else
      if VarToStr(GetValue(-1, gvPerformanceSubCategory.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Sub Category'' field before saving the record.', mtError, [mbOK],0);
        exit;
      end
      else
      if VarToStr(GetValue(-1, gvPerformanceComments.Index)) = '' then
      begin
        MessageDlg('Please fill in the ''Comments'' field before saving the record.', mtError, [mbOK],0);
        exit;
        end;
      end;    // with
    end;
  end;

  if edBadgeNum.Text = '' then
  begin
    MessageDlg('Please enter employee badge number'+#13+#10+'         before saving the record.', mtWarning, [mbOK], 0);
    edBadgeNum.SetFocus;
    Abort;
  end;


  with dmTrainingMain.qryTrainingDEF do
  begin
    Edit;
    Post;
  end;


 with dmTrainingMain.qryPerformance do
 begin
  if (State = dsInsert) then
    with gvPerformance.DataController do
    begin
      Edit;
      Post;
    end;
  end;    // with

//POST EDIT COMMENTS ONLY
  //CHECK REQUIRED FIELDS
  with dmTrainingMain.qryFollowup do
  begin
    if (State = dsEdit) then
    with gvEmployeeFollowup.DataController do
    begin
      Edit;
      Post;
    end;
  end;    // with

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmTrainingDEF.btnRefresh2Click(Sender: TObject);
begin
  inherited;
  dmTrainingMain.qryEmpTraining.Close;
  dmTrainingMain.qryEmpTraining.Open;
end;

procedure TfrmTrainingDEF.btnReset2Click(Sender: TObject);
begin
  inherited;
  LoadGridFromRegistry(TcxGridDBTableView(cxGridLevel2.GridView));
  btnRefresh2.Click;
end;

procedure TfrmTrainingDEF.cbGroupPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmTrainingDEF.cbStatusPropertiesInitPopup(Sender: TObject);
begin
  inherited;
  cbStatus.Properties.Items.Clear;
  with dmTrainingMain.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT DISTINCT(Status) FROM Training_Employees WHERE LEN(Status) <> 0 OR Status IS NULL ORDER BY Status');
    Open;
    First;
    while not eof do
    begin
      cbStatus.Properties.Items.Add(FieldByName('Status').AsString);
      Next;
    end;
  end;
end;

procedure TfrmTrainingDEF.cbSubDeptAddEmployeeEnter(Sender: TObject);
begin
  inherited;
  cbSubDeptAddEmployee.Properties.Items.Clear;
  with dmTrainingMain.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT DISTINCT(SubDept) FROM Training_Employees ORDER BY SubDept ');
    Open;
    First;
    while not Eof do
    begin
      cbSubDeptAddEmployee.Properties.Items.Add(FieldByName('SubDept').AsString);
      Next;
    end;    // while
  end;
end;

procedure TfrmTrainingDEF.cbSubDeptEnter(Sender: TObject);
begin
  inherited;

  if btnPost.Enabled then
  begin
    MessageDlg('Please save your changes.', mtWarning, [mbOK], 0);
    exit;
  end;

  Screen.Cursor := crSQLWait;
  try
    if frmTrainingTransfers = nil then
      Application.CreateForm(TfrmTrainingTransfers, frmTrainingTransfers);

      with frmTrainingTransfers do
      begin
        sEmployeeID  := self.sEmployeeID;
        sOldDept     := self.cbSubDept.Text;
        ShowModal;
      end;
  finally
    FreeAndNil(frmTrainingTransfers);

    dmTrainingMain.qryTrainingDEF.Close;
    dmTrainingMain.qryTrainingDEF.Open;

    btnPost.Enabled   := False;
    btnCancel.Enabled := False;
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmTrainingDEF.cbTrainingDeptEnter(Sender: TObject);
begin
  inherited;
  cbTrainingDept.Properties.Items.Clear;
  with dmTrainingMain.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT DISTINCT(SubDept) FROM Training_Employees ORDER BY SubDept ');
    Open;
    First;
    while not Eof do
    begin
      cbTrainingDept.Properties.Items.Add(FieldByName('SubDept').AsString);
      Next;
    end;    // while
  end;
end;


procedure TfrmTrainingDEF.cbTrainingDeptPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  sTrainingDept := DisplayValue;
end;

procedure TfrmTrainingDEF.cxEditPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;

  btnPost2.Enabled := True;
  btnCancel2.Enabled := True;
end;

procedure TfrmTrainingDEF.edEmailPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmTrainingDEF.edSubDeptEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmTrainingDEF.edSubDeptEnter(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmTrainingTransfers = nil then
      Application.CreateForm(TfrmTrainingTransfers, frmTrainingTransfers);

    with frmTrainingTransfers do
    begin
      sEmployeeID  := self.sEmployeeID;
      sOldDept     := self.cbSubDept.Text;
      ShowModal;
    end;
  finally
    FreeAndNil(frmTrainingTransfers);
    dmTrainingMain.qryTrainingDEF.Close;
    dmTrainingMain.qryTrainingDEF.Open;
    btnPost.Enabled   := False;
    btnCancel.Enabled := False;
  end;
  Screen.Cursor := crArrow;
end;

procedure TfrmTrainingDEF.edtJobTitleEnter(Sender: TObject);
var
  frmChangelogEmployeeJobTitle: TfrmChangelogEmployeeJobTitle;
begin
  inherited;
  if StrToIntDef(edBadgeNum.Text,-1) = -1 then
  begin
    MessageDlg('You need a valid Badge #.', mtInformation, [mbOK], 0);
  end
  else
  begin
    frmChangelogEmployeeJobTitle := TfrmChangelogEmployeeJobTitle.Create(Self);
    try
      frmChangelogEmployeeJobTitle.BadgeNumber :=  StrToIntDef(edBadgeNum.Text,-1);
      frmChangelogEmployeeJobTitle.ShowModal;
    finally
      frmChangelogEmployeeJobTitle.Release;
    end;
  end;
  ToolBar1.SetFocus;
end;

function TfrmTrainingDEF.FieldTableValid(const aFieldName,
  aTableName: String): boolean;
begin
  Result := False;
  qryValidFieldandTable.Close;
  qryValidFieldandTable.Parameters.ParamByName('TableName').Value := aTableName;
  qryValidFieldandTable.Parameters.ParamByName('FieldName').Value := aFieldName;
  qryValidFieldandTable.Open;
  if (qryValidFieldandTable.RecordCount = 1) and
    (qryValidFieldandTable.Fields[0].AsInteger <> 0) then
      Result := True;
  qryValidFieldandTable.Close;
end;

procedure TfrmTrainingDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if btnPost.Enabled then
  begin
    if MessageDlg('You have new data that has not been posted to the database.'
        + #10 + #13 + 'Do you want to post this data now?',
        mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      btnPost.Click
    else
      btnCancel.Click;
  end;
end;

procedure TfrmTrainingDEF.FormCreate(Sender: TObject);
begin
  FormRev := '1.2u';
  inherited;
end;

procedure TfrmTrainingDEF.FormShow(Sender: TObject);
var
  sFilePath, sBadgeNum, sTrainingDept, sTable, sField, sFullName, sSql: String;
begin
  inherited;

  SaveGridToRegistry(gvEmpTaskHours);
  Toolbar1.SetFocus;

  //Enable golden key based on whether access was allowed in main form
  if bGoldenKey = True then  btnAdmin.Enabled := True;
  bEdit := False;

  if sCaller = 'Employee' then
  begin
    pnlEmployeePerformance.Visible := True;
    pnlEmployeeTask.Visible := False;
    Splitter2.Visible := False;

    with dmTrainingMain.qryTrainingDEF do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Employees WHERE ID = '''+sEmployeeID+''' ');
      Open;
      sBadgeNum := VarNullToString(FieldValues['EmployeeBadgeNum']);
    end;

    if ((sTitle = 'HR') OR (sTitle = 'MGR')) then
    begin
    with dmTrainingMain.qryFollowup do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM ChangeLog_Employee WHERE EmployeeID = '''+sEmployeeID+''' ORDER BY LogInDate DESC');
      Open;
    end;
  end
  else
  begin
    with dmTrainingMain.qryFollowup do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM ChangeLog_Employee WHERE EmployeeID = '''+sEmployeeID+''' AND LoggedInBy = '''+gasBinder.UserID+''' ORDER BY LogInDate DESC');
      Open;
    end;
  end;

  with dmTrainingMain.qryPerformance do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ChangeLog_Performance WHERE EmployeeID = '''+sEmployeeID+''' ');
    Open;
  end;

  //LOAD BADGE PICTURE
  sFilePath := dmTrainingMain.EmployeePhotoPath+edLegalFirstName.Text+' '+edLegalLastName.Text+' '+sBadgeNum+'.jpg';
  if not(FileExists(sFilePath)) then
    sFilePath := dmTrainingMain.EmployeePhotoPath+edLegalFirstName.Text+' '+edLegalLastName.Text+' '+sBadgeNum+'.png';

  if FileExists(sFilePath) then imgEmployee.Picture.LoadFromFile(sFilePath);

//  LoadTrainingData;
  sTrainingDept := cbTrainingDept.Text;
  if sTrainingDept = '01 - Engineering'     then sTable := 'Training_Eng';
  if sTrainingDept = '02 - Milling'         then sTable := 'Training_Milling';
  if sTrainingDept = '03 - Face Frame'      then sTable := 'Training_FaceFrame';
  if sTrainingDept = '04 - Door'            then sTable := 'Training_Door';
  if sTrainingDept = '05 - Nailing'         then sTable := 'Training_Nailing';
  if sTrainingDept = '05 - Line Sanding'    then sTable := 'Training_LineSanding';
  if sTrainingDept = '06 - Custom'          then sTable := 'Training_CDR';
  if sTrainingDept = '07 - Finish Dept.'    then sTable := 'Training_Finishing';
  if sTrainingDept = '07 - Finish Dept.  Swing Shift'    then sTable := 'Training_Finishing';
  if sTrainingDept = '08 - Final Assembly'  then sTable := 'Training_FinalAssembly';
  if sTrainingDept = '09 - Moulding & Maintenance'  then sTable := 'Training_Molding';
  if sTrainingDept = '10 - Storage'         then sTable := 'Training_Storage';
  if sTrainingDept = '12 - Work Order'      then sTable := 'Training_WorkOrder';

    //open combo box datasets
    dmTrainingMain.qryMainCat.Open;
    dmTrainingMain.qrySubCat.Open;

    btnPost.Enabled := False;
    btnCancel.Enabled := False;
  end;

  if sCaller = 'Exceptions' then
  begin
    pnlEmployeePerformance.Visible := False;
    pnlEmployeeTask.Visible := True;
    Splitter2.Visible := True;

    with dmTrainingMain.qryEmpTraining do
    begin   //qryTrainingDEF
      Close;
      SQL.Clear;

      //UNPIVOT
      //LONG ASS QUERY THAT WORKS REALLY GOOD!
      sSql :=        'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''01 - Engineering'' FROM ';
      sSql := sSql + '(SELECT ID, DoorOrders, JobPrep, ProdJobEng, CustomJobEng, FramelessJobEng, JobCheck, JobReview, Other AS Other_Engineering , NonWorked, Safety, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Eng WHERE Trainee = '''+sEmployeeID+''' ) AS E ';
      sSql := sSql + 'UNPIVOT ([Hours] FOR TaskName IN (DoorOrders, JobPrep, ProdJobEng, CustomJobEng, FramelessJobEng, JobCheck, JobReview, Other_Engineering, NonWorked, Safety )) AS U ';
      sSql := sSql + 'UNION ALL ';
      sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''02 - Milling'' FROM ';
      sSql := sSql + '(SELECT ID, BeamSaw_380, GreenBrown_BookCutting, EdgeBanding, PointToPoint, Doweling, Other AS Other_Milling, NonWorked, Safety,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Milling WHERE Trainee = '''+sEmployeeID+''' ) AS F ';
      sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (BeamSaw_380, GreenBrown_BookCutting, EdgeBanding, PointToPoint, Doweling, Other_Milling, NonWorked, Safety)) AS U ';
      sSql := sSql + 'UNION ALL ';
      sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''03 - Face Frame'' FROM ';
      sSql := sSql + '(SELECT ID, Cutting, Kitting, FFAssembly, ShakerPanels, BeadedOpenings, RaisedPanels, PanelFrames, FlutesCorbels, Other AS Other_FaceFrame, NonWorked, Safety,Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_FaceFrame WHERE Trainee = '''+sEmployeeID+''' ) AS G ';
      sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (Cutting, Kitting, FFAssembly, ShakerPanels, BeadedOpenings, RaisedPanels, PanelFrames, FlutesCorbels, Other_FaceFrame, NonWorked, Safety)) AS U ';
      sSql := sSql + 'UNION ALL ';
      sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''05 - Line Sanding'' FROM ';
      sSql := sSql + '(SELECT ID, Sanding, PanelInstall, SandingQA, Other AS Other_LineSanding, NonWorked, Safety, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_LineSanding WHERE Trainee = '''+sEmployeeID+''') AS H ';
      sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (Sanding, PanelInstall, SandingQA, Other_LineSanding, NonWorked, Safety)) AS U ';
      sSql := sSql + 'UNION ALL ';
      sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''05 - Nailing'' FROM ';
      sSql := sSql + '(SELECT ID, Stacking, NailingCabinet, NailingIsland, Other AS Other_Nailing, NonWorked, Safety, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Nailing WHERE Trainee = '''+sEmployeeID+''' ) AS I ';
      sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (Stacking, NailingCabinet, NailingIsland, Other_Nailing, NonWorked, Safety)) AS U ';
      sSql := sSql + 'UNION ALL ';
      sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''04 - Door'' FROM ';
      sSql := sSql + '(SELECT ID, DoorReceiving, DoorBoring, DoorSanding, Other AS Other_Door, NonWorked, Safety, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Door WHERE Trainee = '''+sEmployeeID+''') AS J ';
      sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (DoorReceiving, DoorBoring, DoorSanding, Other_Door, NonWorked, Safety)) AS U ';
      sSql := sSql + 'UNION ALL ';
      sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''06 - Custom'' FROM ';
      sSql := sSql + '(SELECT ID, CustomItems, SandingCustomItems, Other AS Other_Custom, NonWorked, Safety, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_CDR WHERE Trainee = '''+sEmployeeID+''') AS J ';
      sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (CustomItems, SandingCustomItems, Other_Custom, NonWorked, Safety)) AS U ';
      sSql := sSql + 'UNION ALL ';
      sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''09 - Moulding & Maintenance'' FROM ';
      sSql := sSql + '(SELECT ID, FeedGangRip, TailingGangRip, FeedMolding, PullMolding, Tooling, SetupMolder, Other AS Other_Molding, NonWorked, Safety, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Molding WHERE Trainee = '''+sEmployeeID+''') AS K ';
      sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (FeedGangRip, TailingGangRip, FeedMolding, PullMolding, Tooling, SetupMolder, Other_Molding, NonWorked, Safety)) AS U ';
      sSql := sSql + 'UNION ALL ';
      sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''10 - Storage'' FROM ';
      sSql := sSql + '(SELECT ID, LoadingTrucks, ReceivingSupplies, StoringCabinets, Other AS Other_Storage, NonWorked, Safety, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Storage WHERE Trainee = '''+sEmployeeID+''') AS N ';
      sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (LoadingTrucks, ReceivingSupplies, StoringCabinets, Other_Storage, NonWorked, Safety)) AS U ';
      sSql := sSql + 'UNION ALL ';
      sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''07 - Finish Dept.'' FROM ';
      sSql := sSql + '(SELECT ID, CabinetMasking, LoadingTowline, SandingStainWiping, UnloadingTowline, CabinetCleaning, DoorQA, MoldingQA, CabinetQA, StainSpray, SealerPrimerSpray, ';
      sSql := sSql + 'ClearTonerSpray, PaintSpray, Glazing, FinishTouchup, Other AS Other_Finishing, NonWorked, Safety, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Finishing WHERE Trainee = '''+sEmployeeID+''') AS L ';
      sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (CabinetMasking, LoadingTowline, SandingStainWiping, UnloadingTowline, CabinetCleaning, DoorQA, MoldingQA, CabinetQA, StainSpray, SealerPrimerSpray, ';
      sSql := sSql + 'ClearTonerSpray, PaintSpray, Glazing, FinishTouchup, Other_Finishing, NonWorked, Safety)) AS U ';
      sSql := sSql + 'UNION ALL ';
      sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''08 - Final Assembly'' FROM ';
      sSql := sSql + '(SELECT ID, DrawerBox, DrawerFaceSlide, DrawerInstall, ShelfDoorInstall, SpecialHardware, FinalInspection, EuroBox,  ';
      sSql := sSql + 'Other AS Other_FinalAssembly, NonWorked, Safety, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_FinalAssembly WHERE Trainee = '''+sEmployeeID+''') AS M ';
      sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (DrawerBox, DrawerFaceSlide, DrawerInstall, ShelfDoorInstall, SpecialHardware, FinalInspection, EuroBox, Other_FinalAssembly, NonWorked, Safety)) AS U ';
//UNPIVOT
      Sql.Add(sSql);
      Open;
    end;

    with dmTrainingMain.qryTrainingDEF do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Employees WHERE ID = '''+sExceptionsID+''' ');
      Open;
      sBadgeNum := VarNullToString(FieldValues['EmployeeBadgeNum']);
    end;

    gvEmpTaskHoursEmpDept.Visible := False;
    gvEmpTaskHoursTrainee.Visible := False;
    gvEmpTaskHoursTaskDept.Visible := True;

    if ((sTitle = 'HR') OR (sTitle = 'MGR')) then
    begin
      btnOvertime.Visible := True;
      with dmTrainingMain.qryFollowup do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * FROM ChangeLog_Employee WHERE EmployeeID = '''+sExceptionsID+''' ORDER BY LogInDate DESC');
        Open;
      end;
    end
    else
    begin
      btnOvertime.Visible := False;
      with dmTrainingMain.qryFollowup do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * FROM ChangeLog_Employee WHERE EmployeeID = '''+sExceptionsID+''' AND LoggedInBy = '''+gasBinder.UserID+''' ORDER BY LogInDate DESC');   //I added this. OG is sEmployeeID
        Open;
      end;
    end;

  //LOAD BADGE PICTURE
    sFilePath := 'P:\\HR Info\Employee Pictures\'+edLegalFirstName.Text+' '+edLegalLastName.Text+' '+sBadgeNum+'.jpg';
    if FileExists(sFilePath) then imgEmployee.Picture.LoadFromFile(sFilePath);

//  LoadTrainingData;
  sTrainingDept := cbTrainingDept.Text;
    if sTrainingDept = '01 - Engineering'     then sTable := 'Training_Eng';
    if sTrainingDept = '02 - Milling'         then sTable := 'Training_Milling';
    if sTrainingDept = '03 - Face Frame'      then sTable := 'Training_FaceFrame';
    if sTrainingDept = '04 - Door'            then sTable := 'Training_Door';
    if sTrainingDept = '05 - Nailing'         then sTable := 'Training_Nailing';
    if sTrainingDept = '05 - Line Sanding'    then sTable := 'Training_LineSanding';
    if sTrainingDept = '06 - Custom'          then sTable := 'Training_CDR';
    if sTrainingDept = '07 - Finish Dept.'    then sTable := 'Training_Finishing';
    if sTrainingDept = '07 - Finish Dept.  Swing Shift'    then sTable := 'Training_Finishing';
    if sTrainingDept = '08 - Final Assembly'  then sTable := 'Training_FinalAssembly';
    if sTrainingDept = '09 - Moulding & Maintenance'  then sTable := 'Training_Molding';
    if sTrainingDept = '10 - Storage'         then sTable := 'Training_Storage';

    //open combo box datasets
    dmTrainingMain.qryMainCat.Open;
    dmTrainingMain.qrySubCat.Open;

    btnPost.Enabled := False;
    btnCancel.Enabled := False;
  end;

  cbSubDeptAddEmployee.Visible := False;
  cbSubDept.Visible := False;

  if sEmployeeID = '0' then
  begin
    pnlEmployeePerformance.Visible := False;
    pnlEmployeeTask.Visible := False;
    Splitter2.Visible := False;
    pnlFollowup.Visible := False;

    cbSubDeptAddEmployee.Left := cbSubDept.Left;
    cbSubDeptAddEmployee.Top := cbSubDept.Top;
    cbSubDeptAddEmployee.Width := cbSubDept.Width;

    cbSubDeptAddEmployee.Visible := True;
    cbSubDept.Visible := False;

    Self.Height :=
      pnlEmployee.Height + pctSecureStatusBar.Height + ToolBar1.Height + 40;

    dmTrainingMain.qryTrainingDEF.Close;
    dmTrainingMain.qryTrainingDEF.Open;
    dmTrainingMain.qryTrainingDEF.Insert;
  end
  else
  begin
    cbSubDeptAddEmployee.Visible := False;
    cbSubDept.Visible := True;
  end;

  qryHREmployee.Close;
  qryHREmployee.Parameters.ParamByName('BadgeNumber').Value := dmTrainingMain.qryTrainingDEF.FieldByName('BadgeNumber').AsInteger;
  qryHREmployee.Open;

end;

procedure TfrmTrainingDEF.LoadTrainingData;
var
  sSql : String;
begin
  with dmTrainingMain.qrySearch do
  begin
  Close;
  sql.Clear;
  //UNPIVOT
    //LONG ASS QUERY THAT WORKS REALLY GOOD!
    sSql :=        'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''Engineering'' FROM ';
    sSql := sSql + '(SELECT ID, DoorOrders, JobPrep, JobEng, ProdJobEng, CustomJobEng, FramelessJobEng, Other AS Other_Engineering , Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Eng ) AS E ';
    sSql := sSql + 'UNPIVOT ([Hours] FOR TaskName IN (DoorOrders, JobPrep, JobEng, ProdJobEng, CustomJobEng, FramelessJobEng, Other_Engineering)) AS U ';
//    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''Milling'' FROM ';
    sSql := sSql + '(SELECT ID, BeamSaw_380, GreenBrown_BookCutting, EdgeBanding, PointToPoint, Doweling, Other AS Other_Milling, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Milling ) AS F ';
    sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (BeamSaw_380, GreenBrown_BookCutting, EdgeBanding, PointToPoint, Doweling, Other_Milling)) AS U ';
//    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''FaceFrame'' FROM ';
    sSql := sSql + '(SELECT ID, Cutting, Kitting, FFAssembly, ShakerPanels, BeadedOpenings, RaisedPanels, PanelFrames, FlutesCorbels, Other AS Other_FaceFrame, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_FaceFrame ) AS G ';
    sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (Cutting, Kitting, FFAssembly, ShakerPanels, BeadedOpenings, RaisedPanels, PanelFrames, FlutesCorbels, Other_FaceFrame)) AS U ';
//    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''LineSanding'' FROM ';
    sSql := sSql + '(SELECT ID, Sanding, PanelInstall, SandingQA, Other AS Other_LineSanding, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_LineSanding) AS H ';
    sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (Sanding, PanelInstall, SandingQA, Other_LineSanding)) AS U ';
//    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''Nailing'' FROM ';
    sSql := sSql + '(SELECT ID, Stacking, NailingCabinet, NailingIsland, Other AS Other_Nailing, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Nailing ) AS I ';
    sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (Stacking, NailingCabinet, NailingIsland, Other_Nailing)) AS U ';
//    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''Door'' FROM ';
    sSql := sSql + '(SELECT ID, DoorReceiving, DoorBoring, DoorSanding, Other AS Other_Door, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Door) AS J ';
    sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (DoorReceiving, DoorBoring, DoorSanding, Other_Door)) AS U ';
//    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''Custom'' FROM ';
    sSql := sSql + '(SELECT ID, CustomItems, SandingCustomItems, Other AS Other_Custom, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_CDR) AS J ';
    sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (CustomItems, SandingCustomItems, Other_Custom)) AS U ';
//    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''Molding'' FROM ';
    sSql := sSql + '(SELECT ID, FeedGangRip, TailingGangRip, FeedMolding, PullMolding, Tooling, SetupMolder, Other AS Other_Molding, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Molding) AS K ';
    sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (FeedGangRip, TailingGangRip, FeedMolding, PullMolding, Tooling, SetupMolder, Other_Molding)) AS U ';
//    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''Finishing'' FROM ';
    sSql := sSql + '(SELECT ID, CabinetMasking, LoadingTowline, SandingStainWiping, UnloadingTowline, CabinetCleaning, DoorQA, MoldingQA, CabinetQA, StainSpray, SealerPrimerSpray, ';
    sSql := sSql + 'ClearTonerSpray, PaintSpray, Glazing, FinishTouchup, Other AS Other_Finishing, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_Finishing) AS L ';
    sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (CabinetMasking, LoadingTowline, SandingStainWiping, UnloadingTowline, CabinetCleaning, DoorQA, MoldingQA, CabinetQA, StainSpray, SealerPrimerSpray, ';
    sSql := sSql + 'ClearTonerSpray, PaintSpray, Glazing, FinishTouchup, Other_Finishing)) AS U ';
//    sSql := sSql + sCriteria;
    sSql := sSql + 'UNION ALL ';
    sSql := sSql + 'SELECT TaskName, Trainee, [Hours], TrainingDate, EmpDepartment, TaskDepartment = ''FinalAssembly'' FROM ';
    sSql := sSql + '(SELECT ID, DrawerBox, DrawerFaceSlide, DrawerInstall, ShelfDoorInstall, SpecialHardware, FinalInspection, EuroBox, Other AS Other_FinalAssembly, Trainee, TrainingDate, EmpDepartment, TaskDepartment FROM Training_FinalAssembly) AS M ';
    sSql := sSql + 'UNPIVOT([Hours] FOR TaskName IN (DrawerBox, DrawerFaceSlide, DrawerInstall, ShelfDoorInstall, SpecialHardware, FinalInspection, EuroBox, Other_FinalAssembly)) AS U ';
//    sSql := sSql + sCriteria;
//UNPIVOT
    Sql.Add(sSql);
    Open;
    end;    // with
end;

function TfrmTrainingDEF.VarNullToString(varValue: Variant): string;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmTrainingDEF.gvEmployeeFollowupColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmTrainingDEF.gvEmployeeFollowupEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((gvEmployeeFollowup.Controller.FocusedRowIndex = -1) AND ((AItem <> gvEmployeeFollowupLogInDate) AND (AItem <> gvEmployeeFollowupLoggedInBy)))
    then AAllow := True else AAllow := False;

  if ((gvEmployeeFollowup.Controller.FocusedRowIndex > -1) AND (AItem = gvEmployeeFollowupComments) AND (gvEmployeeFollowupLoggedInBy.DataBinding.Field.Value = gasBinder.UserID))
    then AAllow := True;

  if ((gvEmployeeFollowup.Controller.FocusedRowIndex > -1) AND (AItem = gvEmployeeFollowupComments) AND (bedit = True))
    then AAllow := True;

   //allow editing on select fields when golden key pressed
  if (gvEmployeeFollowup.Controller.FocusedRowIndex <> -1) AND  (bEdit = True) AND (AItem <> gvEmployeeFollowupLogInDate) and (AItem <> gvEmployeeFollowupLoggedInBy) then AAllow := True else
  if (gvEmployeeFollowup.Controller.FocusedRowIndex <> -1) then  AAllow := False;
end;

procedure TfrmTrainingDEF.gvEmployeeFollowupEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmTrainingDEF.gvEmployeeFollowupKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvEmployeeFollowup.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmTrainingDEF.gvEmpTaskHoursEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;

end;

procedure TfrmTrainingDEF.gvPerformanceEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  //AAllow := False;
  if ((gvPerformance.Controller.FocusedRowIndex = -1) AND ((AItem <> gvPerformanceLogInDate) AND (AItem <> gvPerformanceLoggedInBy)))
    then AAllow := True else AAllow := False;
  //allow editing on select fields when golden key pressed
  if (gvPerformance.Controller.FocusedRowIndex <> -1) AND  (bEdit = True) AND (AItem <> gvPerformanceLogInDate) and (AItem <> gvPerformanceLoggedInBy) then AAllow := True else
  if (gvPerformance.Controller.FocusedRowIndex <> -1) then  AAllow := False;

end;

procedure TfrmTrainingDEF.gvPerformanceKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvPerformance.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmTrainingDEF.gvPerformanceMainCategoryPropertiesInitPopup(
  Sender: TObject);
begin
  inherited;
  with dmTrainingMain.qryMainCat do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT DISTINCT(Main_Category) FROM Training_Categories ORDER BY Main_Category ');
    Open;
  end;
end;

procedure TfrmTrainingDEF.gvPerformanceMainCategoryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sMainCat := DisplayValue;
end;

procedure TfrmTrainingDEF.gvPerformanceSubCategoryPropertiesInitPopup(
  Sender: TObject);
var iRecordID : Integer;
begin
  inherited;

  if bedit = True then
  begin
   iRecordID := gvPerformance.Controller.SelectedRecords[0].RecordIndex;
   sMainCat  := gvPerformance.DataController.GetValue(iRecordID, gvPerformanceMainCategory.Index);
  end;

  with dmTrainingMain.qrySubCat do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT Sub_Category FROM Training_Categories WHERE ((Main_Category like '''+sMainCat+''')) ORDER BY Sub_Category ');
    Open;
  end;
end;

end.
