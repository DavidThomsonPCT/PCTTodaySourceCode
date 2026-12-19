unit ufrmJobLeadInformation;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, System.Actions,
  Vcl.ActnList, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, System.ImageList, Vcl.ImgList, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, Vcl.Grids, Vcl.DBGrids,
  cxCalendar, cxLabel, cxDBLabel, cxStyles, cxClasses, System.StrUtils,
  System.UITypes, cxHyperLinkEdit, cxMemo, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, dxUIAClasses, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid;

type
  TfrmJobLeadInformation = class(TForm)
    pnlToolBar: TPanel;
    pnlJobData: TJvCaptionPanel;
    ActionList1: TActionList;
    dsJobInfo: TDataSource;
    dsCustomTeamLog: TDataSource;
    dsCities: TDataSource;
    dsContractors: TDataSource;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    acSave: TAction;
    acCancel: TAction;
    Label1: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtJobName: TcxDBTextEdit;
    dsProjectType: TDataSource;
    cbContractor: TcxDBLookupComboBox;
    Label9: TLabel;
    Label10: TLabel;
    edtStreetNumber: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    cbJobLocation: TcxDBLookupComboBox;
    cbBidType: TcxDBLookupComboBox;
    cbState: TcxDBComboBox;
    edtNumberOfUnits: TcxDBCurrencyEdit;
    Label15: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    cbLeadType: TcxDBLookupComboBox;
    cbLeadCategory: TcxDBLookupComboBox;
    cbLeadSource: TcxDBLookupComboBox;
    edtLeadProvider: TcxDBTextEdit;
    Label20: TLabel;
    edtLeadLoginDate: TcxDBDateEdit;
    Label21: TLabel;
    edtLeadLoginBy: TcxDBTextEdit;
    imgLstButtonGlyphs: TImageList;
    dsAccountManager: TDataSource;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    Label2: TLabel;
    cxStyleRepository1: TcxStyleRepository;
    styRequired: TcxStyle;
    dsSalesReps: TDataSource;
    gbContractor: TGroupBox;
    Label25: TLabel;
    Label26: TLabel;
    edtContAcctManager: TcxTextEdit;
    edtContSalesRep: TcxTextEdit;
    gbJob: TGroupBox;
    Label27: TLabel;
    Label28: TLabel;
    cbSalesReps: TcxDBLookupComboBox;
    cbJobAcctManager: TcxDBLookupComboBox;
    dsLeadTypes: TDataSource;
    dsLeadCategories: TDataSource;
    dsLeadSources: TDataSource;
    Label5: TLabel;
    edtJobFolderLink: TcxDBHyperLinkEdit;
    btnAssignJobNumber: TButton;
    ToolButton3: TToolButton;
    btnAdmin: TToolButton;
    Label3: TLabel;
    edtLeadCompleteDate: TcxDBDateEdit;
    Label22: TLabel;
    edtLeadCompleteBy: TcxDBTextEdit;
    Label23: TLabel;
    edtLoggedIn: TcxDBDateEdit;
    Label24: TLabel;
    edtLoggedInBy: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    mLeadComments: TcxDBMemo;
    Label29: TLabel;
    qryContractorData: TFDQuery;
    qryAccountManager: TFDQuery;
    qryContactName: TFDQuery;
    qryContactInfo: TFDQuery;
    qryContractorInfo: TFDQuery;
    qryRecipients: TFDQuery;
    qryNextJobNumber: TFDQuery;
    updExpected: TFDCommand;
    updLeadContact: TFDCommand;
    qryLeadTypes: TFDQuery;
    qryLeadCategories: TFDQuery;
    qryLeadSources: TFDQuery;
    datJobInfo: TFDQuery;
    datCustomTeamLog: TFDQuery;
    qryContractors: TFDQuery;
    qryCities: TFDQuery;
    qryProjectType: TFDQuery;
    qryAccountManagers: TFDQuery;
    qrySalesReps: TFDQuery;
    datFollowUps: TFDQuery;
    dsFollowUps: TDataSource;
    updCustomTeamLog: TFDCommand;
    pnlFollowUps: TJvCaptionPanel;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsAppID: TcxGridDBColumn;
    tvFollowUpsdatelogged: TcxGridDBColumn;
    tvFollowUpsuserlogged: TcxGridDBColumn;
    tvFollowUpsTeamCombo: TcxGridDBColumn;
    tvFollowUpsTeamText: TcxGridDBColumn;
    tvFollowUpscontact: TcxGridDBColumn;
    tvFollowUpswhy: TcxGridDBColumn;
    tvFollowUpsactiontaken: TcxGridDBColumn;
    tvFollowUpschangeto: TcxGridDBColumn;
    tvFollowUpsProductType: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    qryMethodOfContactJobs: TFDQuery;
    dsMethodOfContactJobs: TDataSource;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datJobInfoAfterPost(DataSet: TDataSet);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
    procedure datJobInfoNewRecord(DataSet: TDataSet);
    procedure cbContractorPropertiesChange(Sender: TObject);
    procedure cbLeadCategoryExit(Sender: TObject);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure cbLeadTypePropertiesChange(Sender: TObject);
    procedure cbLeadCategoryPropertiesChange(Sender: TObject);
    procedure edtJobNamePropertiesChange(Sender: TObject);
    procedure cbBidTypePropertiesChange(Sender: TObject);
    procedure edtStreetNumberPropertiesChange(Sender: TObject);
    procedure edtStreetNamePropertiesChange(Sender: TObject);
    procedure edtLeadProviderPropertiesChange(Sender: TObject);
    procedure cbLeadSourcePropertiesChange(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure btnAssignJobNumberClick(Sender: TObject);
    procedure datCustomTeamLogNewRecord(DataSet: TDataSet);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure datFollowUpsBeforePost(DataSet: TDataSet);
    procedure datFollowUpsAfterPost(DataSet: TDataSet);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FJobID: integer;
    FUserID: String;
    FAlreadyAssigned: boolean;
    FLeadComplete: boolean;
    FIsAdmin: boolean;
    FJobClosed: boolean;
    procedure SetJobID(const Value: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetCustomTeamLogData(const aJobID: integer);
    procedure GetLookupData;
    procedure SetUserID(const Value: String);
    procedure GetContractorData(const aContractorName: String;
      var aAcctManagerID: integer;
      var aAcctManager, aSalesRep: String);
    procedure SetIsAdmin(const Value: boolean);
    procedure LockDown(const aYes: boolean);
    procedure GetFollowUps(const aJobID: integer);
    function JobNumPart(const aJobNum, aPart: String): String;
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property IsAdmin: boolean read FIsAdmin write SetIsAdmin;
  end;

var
  frmJobLeadInformation: TfrmJobLeadInformation;

implementation

{$R *.dfm}

uses udmFrontDesk, udmGasBinder, ufrmAssignJobNumber;

procedure TfrmJobLeadInformation.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  datCustomTeamLog.Cancel;
  datFollowUps.Cancel;
end;

procedure TfrmJobLeadInformation.acSaveExecute(Sender: TObject);
begin
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;
  if datFollowUps.State in [dsEdit, dsInsert] then datFollowUps.Post;
end;

procedure TfrmJobLeadInformation.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
    (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert])) or
    (datFollowUps.Active and (datFollowUps.State in [dsEdit, dsInsert])));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobLeadInformation.btnAdminClick(Sender: TObject);
begin
  if not(btnAdmin.Down) then
  begin
    edtJobFolderLink.Style.Color := clBtnFace
  end
  else
  begin
    edtJobFolderLink.Style.Color := clWindow;
  end;

  edtJobFolderLink.Properties.ReadOnly := not(btnAdmin.Down);

  if FJobClosed then
  begin
    MessageDlg('This Job is Closed.', mtInformation, [mbOK], 0);
    exit;
  end;

  LockDown(not(btnAdmin.Down));
  btnAssignJobNumber.Enabled := btnAdmin.Down;
end;

procedure TfrmJobLeadInformation.btnAssignJobNumberClick(Sender: TObject);
var
  frmAssignJobNumber : TfrmAssignJobNumber;
begin
  Screen.Cursor := crSQLWait;

  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;

  if FAlreadyAssigned then
  begin
    MessageDlg('Job # Already Assigned.', mtError, [mbOK], 0);
  end
  else
  if not(FLeadComplete) then
  begin
    MessageDlg('Job Lead is not Completed', mtError, [mbOK], 0);
  end
  else
  begin
    frmAssignJobNumber := TfrmAssignJobNumber.Create(Self);
    try
      frmAssignJobNumber.JobID := FJobID;
      frmAssignJobNumber.UserID := FUserID;
      frmAssignJobNumber.ShowModal;
    finally
      frmAssignJobNumber.Release;
      LockDown(True);
      GetLookupData;
      GetJobInfo(FJobID);
      GetCustomTeamLogData(FJobID);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobLeadInformation.cbBidTypePropertiesChange(Sender: TObject);
begin
  if Length((Sender AS TcxDBLookupComboBox).Text) = 0 then
    (Sender AS TcxDBLookupComboBox).Style.Color := $00B3B3FF
  else
    (Sender AS TcxDBLookupComboBox).Style.Color := clWindow;
end;

procedure TfrmJobLeadInformation.cbContractorPropertiesChange(
  Sender: TObject);
var
  FAcctManagerID: integer;
  FAcctManager, FSalesRep : String;
begin
  if Length(cbContractor.Text) = 0 then
    cbContractor.Style.Color := $00B3B3FF
  else
    cbContractor.Style.Color := clWindow;

  GetContractorData(cbContractor.Text, FAcctManagerID, FAcctManager, FSalesRep);
  edtContAcctManager.Text := FAcctManager;
  edtContSalesRep.Text := FSalesRep;
end;

procedure TfrmJobLeadInformation.cbLeadCategoryExit(Sender: TObject);
begin
  if (cbLeadCategory.Text = 'Friend/Family') or (cbLeadCategory.Text = 'Other') then
    cbLeadSource.Properties.DropDownListStyle := lsEditList
  else
    cbLeadSource.Properties.DropDownListStyle := lsEditFixedList;
end;

procedure TfrmJobLeadInformation.cbLeadCategoryPropertiesChange(
  Sender: TObject);
begin
  if Length(cbLeadCategory.Text) = 0 then
    cbLeadCategory.Style.Color := $00B3B3FF
  else
    cbLeadCategory.Style.Color := clWindow;

  cbLeadSource.Text := '';
  qryLeadSources.Close;
  qryLeadSources.ParamByName('Category').AsString := cbLeadCategory.Text;
  qryLeadSources.Open;
end;

procedure TfrmJobLeadInformation.cbLeadSourcePropertiesChange(Sender: TObject);
begin
  if Length((Sender AS TcxDBLookupComboBox).Text) = 0 then
    (Sender AS TcxDBLookupComboBox).Style.Color := $00B3B3FF
  else
    (Sender AS TcxDBLookupComboBox).Style.Color := clWindow;
end;

procedure TfrmJobLeadInformation.cbLeadTypePropertiesChange(
  Sender: TObject);
begin
  if Length(cbLeadType.Text) = 0 then
    cbLeadType.Style.Color := $00B3B3FF
  else
    cbLeadType.Style.Color := clWindow;

  cbLeadSource.Text := '';

  qryLeadCategories.Close;
  qryLeadCategories.ParamByName('TypeName').AsString := cbLeadType.Text;
  qryLeadCategories.Open;
end;

procedure TfrmJobLeadInformation.datCustomTeamLogBeforePost(
  DataSet: TDataSet);
begin
  if (Length(DataSet.FieldByName('Street_Num').AsString) = 0) or
      (Length(DataSet.FieldByName('Street_Name').AsString) = 0) or
       (Length(DataSet.FieldByName('bidtype').AsString) = 0) or
        (Length(DataSet.FieldByName('Lead_Provider').AsString) = 0) or
         (Length(DataSet.FieldByName('Lead_Type').AsString) = 0) or
          (Length(DataSet.FieldByName('Lead_Category').AsString) = 0) or
           (Length(DataSet.FieldByName('Lead_Source').AsString) = 0) then
  begin
    MessageDlg('Please Fill out Required Fields.', mtWarning, [mbOK], 0);
    Abort;
  end;

  DataSet.FieldByName('jobnum').AsInteger := FJobID;
end;

procedure TfrmJobLeadInformation.datCustomTeamLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('loggedin').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
end;

procedure TfrmJobLeadInformation.datFollowUpsAfterPost(DataSet: TDataSet);
begin
  updCustomTeamLog.ParamByName('JobID').AsInteger := DataSet.FieldByName('JobID_New').AsInteger;
  updCustomTeamLog.ParamByName('Date').AsDateTime := DataSet.FieldByName('changeto').AsDateTime;
  updCustomTeamLog.Execute;
end;

procedure TfrmJobLeadInformation.datFollowUpsBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('FollowUpSource').AsString) = 0 then
  begin
    MessageDlg('Please select a Team.', mtWarning, [mbOK], 0);
    abort;
  end;

  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg
      ('Please fill in the ''Contact'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if Length(DataSet.FieldByName('Why').AsString) = 0 then
  begin
    MessageDlg
      ('Please fill in the ''Why'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if DataSet.FieldByName('changeto').IsNull then
  begin
    MessageDlg
      ('Please fill in the ''Follow-up Date'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if DataSet.FieldByName('ActionTaken').IsNull then
  begin
    MessageDlg
      ('Please fill in the ''Contact Method'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;
end;

procedure TfrmJobLeadInformation.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('datelogged').AsDateTime := Now;
  DataSet.FieldByName('userlogged').AsString := FUserID;
  DataSet.FieldByName('FollowUpSource').AsString := 'Cab';
  DataSet.FieldByName('JobID_New').AsInteger := FJobID;
  DataSet.FieldByName('JobID').AsString :=
    JobNumPart(datJobInfo.FieldByName('JobNum').AsString,datJobInfo.FieldByName('Part').AsString);
  DataSet.FieldByName('fielda').Value := 'FollowUp';
  DataSet.FieldByName('ProductType').Value := 'General Bid';
end;

procedure TfrmJobLeadInformation.datJobInfoAfterPost(DataSet: TDataSet);
begin
  FJobID := DataSet.FieldByName('ID').AsInteger;
  if not(DataSet.FieldByName('Customer_Expected_Delivery').IsNull) then
  begin
    updExpected.ParamByName('JobID').AsInteger := FJobID;
    updExpected.ParamByName('Expected').AsDateTime := DataSet.FieldByName('Customer_Expected_Delivery').AsDateTime;
    updExpected.ParamByName('UserID').AsString := FUserID;
    updExpected.Execute;
  end;

  updLeadContact.ParamByName('JobID').AsInteger := FJobID;
  updLeadContact.ParamByName('JobNum').AsInteger := DataSet.FieldByName('JobNum').AsInteger;
  updLeadContact.Execute;
end;

procedure TfrmJobLeadInformation.datJobInfoBeforePost(DataSet: TDataSet);
begin
  if (Length(DataSet.FieldByName('Job_Name').AsString) = 0) or
      (Length(DataSet.FieldByName('Job_Location').AsString) = 0) or
       (DataSet.FieldByName('ContractorID').IsNull) then
  begin
    MessageDlg('Please Fill out Required Fields.', mtWarning, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('JobFolderLink').AsString) > 0 then
  begin
    DataSet.FieldByName('JobFolderLink').AsString :=
      StringReplace(DataSet.FieldByName('JobFolderLink').AsString,'J:\','\\PCT-FS1\Job Folders\',[]);
  end;
end;

procedure TfrmJobLeadInformation.datJobInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobNum').AsInteger := 4;
  DataSet.FieldByName('Part').AsString := '';
  if not(datCustomTeamLog.State in [dsInsert]) then datCustomTeamLog.Insert;
end;

procedure TfrmJobLeadInformation.edtJobNamePropertiesChange(Sender: TObject);
begin
  if Length(edtJobName.Text) = 0 then
    edtJobName.Style.Color := $00B3B3FF
  else
    edtJobName.Style.Color := clWindow;
end;

procedure TfrmJobLeadInformation.edtLeadProviderPropertiesChange(Sender: TObject);
begin
  if Length(edtLeadProvider.Text) = 0 then
    edtLeadProvider.Style.Color := $00B3B3FF
  else
    edtLeadProvider.Style.Color := clWindow;
end;

procedure TfrmJobLeadInformation.edtStreetNamePropertiesChange(Sender: TObject);
begin
  if Length(edtStreetName.Text) = 0 then
    edtStreetName.Style.Color := $00B3B3FF
  else
    edtStreetName.Style.Color := clWindow;
end;

procedure TfrmJobLeadInformation.edtStreetNumberPropertiesChange(Sender: TObject);
begin
  if Length(edtStreetNumber.Text) = 0 then
    edtStreetNumber.Style.Color := $00B3B3FF
  else
    edtStreetNumber.Style.Color := clWindow;
end;

procedure TfrmJobLeadInformation.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datJobInfo.State in [dsEdit, dsInsert]) or
      (datCustomTeamLog.State in [dsEdit, dsInsert]) or
       (datFollowUps.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
      if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;
      if datFollowUps.State in [dsEdit, dsInsert] then datFollowUps.Post;
    end
    else
    begin
      datJobInfo.Cancel;
      datCustomTeamLog.Cancel;
      datFollowUps.Cancel;
    end;
  end;
end;

procedure TfrmJobLeadInformation.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;
  btnAdmin.Enabled := FIsAdmin;
  LockDown(True);

  tvFollowUpsTeamCombo.Visible := (FUserID = 'JakeS') or (FUserID = 'MichellG')
    or (FUserID = 'Paul');

  tvFollowUpsTeamText.Visible :=
    not((FUserID = 'JakeS') or (FUserID = 'MichellG') or (FUserID = 'Paul'));

  GetLookupData;
  GetJobInfo(FJobID);
  GetCustomTeamLogData(FJobID);
  GetFollowUps(FJobID);
end;

procedure TfrmJobLeadInformation.GetContractorData(const aContractorName: String;
  var aAcctManagerID: integer; var aAcctManager, aSalesRep: String);
begin
  aAcctManager := '';
  aSalesRep := '';

  qryContractorData.Close;
  qryContractorData.ParamByName('ContractorName').Value := aContractorName;
  qryContractorData.Open;
  if qryContractorData.RecordCount = 1 then
  begin
    aAcctManagerID := qryContractorData.FieldByName('AccountManagerID').Asinteger;
    aAcctManager := qryContractorData.FieldByName('UserID').AsString;
    aSalesRep := qryContractorData.FieldByName('Sales_Person').AsString;
  end;
  qryContractorData.Close;
end;

procedure TfrmJobLeadInformation.GetCustomTeamLogData(
  const aJobID: integer);
begin
  datCustomTeamLog.Close;
  datCustomTeamLog.ParamByName('JobID').Value := aJobID;
  datCustomTeamLog.Open;
  FAlreadyAssigned := not(datCustomTeamLog.FieldByName('loggedin').IsNull);
  FLeadComplete := not(datCustomTeamLog.FieldByName('LeadCompleteDate').IsNull);
  FJobClosed := not(datCustomTeamLog.FieldByName('BidResultDate').IsNull);
end;

procedure TfrmJobLeadInformation.GetFollowUps(const aJobID: integer);
begin
  datFollowUps.Close;
  datFollowUps.ParamByName('JobID').AsInteger := aJobID;
  datFollowUps.Open();
end;

procedure TfrmJobLeadInformation.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;
end;

procedure TfrmJobLeadInformation.GetLookupData;
begin
  qryContractors.Close;
  qryCities.Close;
  qryProjectType.Close;
  qryAccountManagers.Close;
  qrySalesReps.Close;
  qryLeadTypes.Close;
  qryLeadCategories.Close;
  qryLeadSources.Close;
  qryMethodOfContactJobs.Close;

  qryContractors.Open();
  qryCities.Open();
  qryProjectType.Open();
  qryAccountManagers.Open();
  qrySalesReps.Open();
  qryLeadTypes.Open();
  qryLeadCategories.Open();
  qryLeadSources.Open();
  qryMethodOfContactJobs.Open();
end;

function TfrmJobLeadInformation.JobNumPart(const aJobNum,
  aPart: String): String;
begin
  Result := '';
  if Length(aPart) > 0 then
    Result := aJobNum + '-' + aPart
  else
    Result := aJobNum;
end;

procedure TfrmJobLeadInformation.LockDown(const aYes: boolean);
begin
  edtJobName.Enabled := not(aYes);
  cbBidType.Enabled := not(aYes);
  edtNumberOfUnits.Enabled := not(aYes);
  cbContractor.Enabled := not(aYes);
  cbJobAcctManager.Enabled := not(aYes);
  cbSalesReps.Enabled := not(aYes);
  cbJobLocation.Enabled := not(aYes);
  edtStreetNumber.Enabled := not(aYes);
  edtSuitePOBox.Enabled := not(aYes);
  edtStreetName.Enabled := not(aYes);
  cbState.Enabled := not(aYes);
  edtZip.Enabled := not(aYes);
  edtCustomerExpectedDelivery.Enabled := not(aYes);
  edtLeadProvider.Enabled := not(aYes);
  cbLeadType.Enabled := not(aYes);
  cbLeadCategory.Enabled := not(aYes);
  cbLeadSource.Enabled := not(aYes);

  if aYes then
  begin
    edtJobFolderLink.Style.Color := clBtnFace
  end
  else
  begin
    edtJobFolderLink.Style.Color := clWindow;
  end;

  edtJobFolderLink.Properties.ReadOnly := aYes;
end;

procedure TfrmJobLeadInformation.SetIsAdmin(const Value: boolean);
begin
  FIsAdmin := Value;
end;

procedure TfrmJobLeadInformation.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmJobLeadInformation.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmJobLeadInformation.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (FUserID = 'JakeS') or (FUserID = 'MichellG') or (FUserID = 'Paul') then
  begin
    AAllow := True;
  end
  else
  begin
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
        (ARecord.RecordIndex <> -1) then
      AAllow := False;
  end;
end;

procedure TfrmJobLeadInformation.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmJobLeadInformation.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobLeadInformation.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if ((tvFollowUps.Controller.FocusedRowIndex = -1) and
       (AItem <> tvFollowUpsdatelogged) and
        (AItem <> tvFollowUpsuserlogged)) then
    AAllow := True
  else
    AAllow := False;

  if (tvFollowUps.Controller.SelectedRecordCount = 0) and
      (AItem = tvFollowUpswhy) then
  begin
    tvFollowUps.OptionsView.DataRowHeight := 75;
  end;
end;

procedure TfrmJobLeadInformation.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_DOWN) or (Key = VK_UP) then abort;
end;

end.
