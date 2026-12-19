unit ufrmShowroomJobDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxGraphics, System.UITypes, System.StrUtils,
  cxDBEdit, cxMaskEdit, cxDropDownEdit, cxTextEdit, cxMemo, cxControls,
  cxContainer, cxEdit, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxLabel, cxCalendar, cxCurrencyEdit, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeelPainters, cxButtons, cxHyperLinkEdit,
  JvExForms, JvScrollBox, cxCheckBox, ADODB, cxLookAndFeels, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.Actions, Vcl.ActnList,
  Datasnap.DBClient, Datasnap.Provider, cxSpinEdit, cxTimeEdit, Midaslib,
  System.DateUtils, ComObj, System.IOUtils, dxScrollbarAnnotations, cxDBLabel,
  cxImageComboBox, ShellAPI, cxGroupBox, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TControlProc = reference to procedure (const AControl: TControl);

type
  TfrmShowroomJobDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsJobInfo: TDataSource;
    dsMeeting: TDataSource;
    dsAttendees: TDataSource;
    dsScheduledBy: TDataSource;
    dsJobContacts: TDataSource;
    pmContacts: TPopupMenu;
    pnlJobInfo: TJvCaptionPanel;
    gbJobInfo: TGroupBox;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblJobOwner: TLabel;
    lblBuyer: TLabel;
    lblSalesRep: TLabel;
    lbljobname: TLabel;
    edOwner: TcxDBTextEdit;
    edBuyer: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    edjobname: TcxDBTextEdit;
    edtJobNum: TcxCurrencyEdit;
    cbPart: TcxComboBox;
    gbjobsiteinfo: TGroupBox;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblsuitepobox: TLabel;
    lblstreetnum: TLabel;
    edStreetNum: TcxDBTextEdit;
    edCity: TcxDBTextEdit;
    edState: TcxDBTextEdit;
    edZip: TcxDBTextEdit;
    edSuitePOBox: TcxDBTextEdit;
    edStreetName: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    Label12: TLabel;
    Label11: TLabel;
    Label7: TLabel;
    lblMarket: TLabel;
    Label20: TLabel;
    Label4: TLabel;
    Label3: TLabel;
    lblcontractor: TLabel;
    edContractor: TcxDBTextEdit;
    edtBidType: TcxDBTextEdit;
    edtJobStatus: TcxDBTextEdit;
    edtCabinetBudget: TcxDBTextEdit;
    edtShowroomLastVisit: TcxDBTextEdit;
    pnlContacts: TJvCaptionPanel;
    grdJobContacts: TcxGrid;
    tvJobContacts: TcxGridDBTableView;
    tvJobContactsJobID: TcxGridDBColumn;
    tvJobContactsID: TcxGridDBColumn;
    tvJobContactsRoleType: TcxGridDBColumn;
    tvJobContactsFirst_Name: TcxGridDBColumn;
    tvJobContactsLast_Name: TcxGridDBColumn;
    tvJobContactsPhone: TcxGridDBColumn;
    tvJobContactsCell: TcxGridDBColumn;
    tvJobContactsEmail: TcxGridDBColumn;
    tvJobContactsName: TcxGridDBColumn;
    tvJobContactsTitle: TcxGridDBColumn;
    tvJobContactsSort: TcxGridDBColumn;
    lvJobContacts: TcxGridLevel;
    pnlFollowUp: TJvCaptionPanel;
    pnlAppointAttendee: TPanel;
    pnlAppointment: TJvCaptionPanel;
    Label2: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label6: TLabel;
    Label17: TLabel;
    Label21: TLabel;
    Label1: TLabel;
    edtAppointment_StartDate: TcxDBDateEdit;
    mComments: TcxDBMemo;
    cbMeetingType: TcxDBComboBox;
    cbLocation: TcxDBComboBox;
    edtScheduledBy: TcxDBLookupComboBox;
    cbTime: TcxComboBox;
    pnlAttendees: TJvCaptionPanel;
    grdAttendees: TcxGrid;
    tvAttendees: TcxGridDBTableView;
    tvAttendeesAttendeeID: TcxGridDBColumn;
    tvAttendeesMeetingID: TcxGridDBColumn;
    tvAttendeesFullName: TcxGridDBColumn;
    tvAttendeesFirstName: TcxGridDBColumn;
    tvAttendeesLastName: TcxGridDBColumn;
    tvAttendeesTitle: TcxGridDBColumn;
    tvAttendeesEmail: TcxGridDBColumn;
    tvAttendeesTelephone: TcxGridDBColumn;
    lvAttendees: TcxGridLevel;
    Splitter1: TSplitter;
    lbLoggedInBy: TcxDBLabel;
    dsMeetingFollowup: TDataSource;
    grdFollowUp: TcxGrid;
    tvFollowUp: TcxGridDBTableView;
    tvFollowUpLogin_Date: TcxGridDBColumn;
    tvFollowUpUser_Name: TcxGridDBColumn;
    tvFollowUpFollowUpSource: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    tvFollowUpComments: TcxGridDBColumn;
    tvFollowUpActionTaken: TcxGridDBColumn;
    tvFollowUpFollowUp_Date: TcxGridDBColumn;
    lvFollowUp: TcxGridLevel;
    dsActionTaken: TDataSource;
    Label10: TLabel;
    edtLunchCount: TcxDBCurrencyEdit;
    edtLunchNeeded: TcxDBImageComboBox;
    dsBusiness: TDataSource;
    edtArchitect: TcxDBLookupComboBox;
    edtDesigner: TcxDBLookupComboBox;
    tvJobContactsCompanyName: TcxGridDBColumn;
    tvFollowUpID: TcxGridDBColumn;
    UnassignRole1: TMenuItem;
    N1: TMenuItem;
    EditContact1: TMenuItem;
    AssignRole1: TMenuItem;
    dsProductLineSummary: TDataSource;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    gbProductLines: TGroupBox;
    Label18: TLabel;
    cbCustomerJobStatus: TcxDBComboBox;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnSendInvites: TToolButton;
    ToolButton3: TToolButton;
    btnContractor: TToolButton;
    ToolButton2: TToolButton;
    btnAdmin: TToolButton;
    sep4: TToolButton;
    btnCancelMeeting: TToolButton;
    btnJobFolderLink: TButton;
    gbOffered: TcxGroupBox;
    Label22: TLabel;
    edtOfferCabinets: TcxDBImageComboBox;
    Label13: TLabel;
    edtOfferAppliances: TcxDBImageComboBox;
    Label14: TLabel;
    edtOfferCounterTops: TcxDBImageComboBox;
    Label15: TLabel;
    edtOfferFlooring: TcxDBImageComboBox;
    Label19: TLabel;
    edtOfferServices: TcxDBImageComboBox;
    Label16: TLabel;
    edtOfferWindow: TcxDBImageComboBox;
    edtLoggedInDate: TcxDBDateEdit;
    btnInputForm: TcxButton;
    grdPLSummary: TcxGrid;
    tvPLSummary: TcxGridDBTableView;
    tvPLSummaryJobID: TcxGridDBColumn;
    tvPLSummaryJobNum: TcxGridDBColumn;
    tvPLSummaryProductLine: TcxGridDBColumn;
    tvPLSummarySortOrder: TcxGridDBColumn;
    tvPLSummaryStageDate: TcxGridDBColumn;
    tvPLSummaryStage: TcxGridDBColumn;
    tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn;
    tvPLSummaryProductSalesRep: TcxGridDBColumn;
    lvPLSummary: TcxGridLevel;
    styAccountManager: TcxStyle;
    datJobInfo: TFDQuery;
    qryJobContacts: TFDQuery;
    qryJobNum: TFDQuery;
    qryPart: TFDQuery;
    qryJobID: TFDQuery;
    qrySenderEmail: TFDQuery;
    qryBusiness: TFDQuery;
    datMeeting: TFDQuery;
    qryInviteList: TFDQuery;
    qryScheduledBy: TFDQuery;
    datMeetingFollowup: TFDQuery;
    updJobRole: TFDCommand;
    qryActionTaken: TFDQuery;
    datAttendees: TFDQuery;
    spViewProductLines: TFDStoredProc;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cdsAttendeesNewRecord(DataSet: TDataSet);
    procedure btnSendInvitesClick(Sender: TObject);
    procedure cdsJobOfferingsNewRecord(DataSet: TDataSet);
    procedure cdsAttendeesBeforePost(DataSet: TDataSet);
    procedure btnAdminClick(Sender: TObject);
    procedure btnCancelMeetingClick(Sender: TObject);
    procedure datMeetingAfterOpen(DataSet: TDataSet);
    procedure cbTimePropertiesCloseUp(Sender: TObject);
    procedure datMeetingAfterScroll(DataSet: TDataSet);
    procedure datMeetingBeforePost(DataSet: TDataSet);
    procedure datMeetingNewRecord(DataSet: TDataSet);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartPropertiesCloseUp(Sender: TObject);
    procedure tvAttendeesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvAttendeesDblClick(Sender: TObject);
    procedure grdAttendeesEnter(Sender: TObject);
    procedure edtJobNumExit(Sender: TObject);
    procedure edtJobNumEnter(Sender: TObject);
    procedure datMeetingFollowupNewRecord(DataSet: TDataSet);
    procedure tvFollowUpCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure datMeetingFollowupBeforePost(DataSet: TDataSet);
    procedure btnContractorClick(Sender: TObject);
    procedure tvJobContactsRoleTypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFollowUpDblClick(Sender: TObject);
    procedure AssignRole1Click(Sender: TObject);
    procedure UnassignRole1Click(Sender: TObject);
    procedure EditContact1Click(Sender: TObject);
    procedure pmContactsPopup(Sender: TObject);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cbCustomerJobStatusPropertiesCloseUp(Sender: TObject);
    procedure cbCustomerJobStatusPropertiesDrawItem(AControl: TcxCustomComboBox;
      ACanvas: TcxCanvas; AIndex: Integer; const ARect: TRect;
      AState: TOwnerDrawState);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure edtScheduledByExit(Sender: TObject);
    procedure edtAppointment_StartDateExit(Sender: TObject);
    procedure cbTimeExit(Sender: TObject);
    procedure cbMeetingTypeExit(Sender: TObject);
    procedure cbLocationExit(Sender: TObject);
    procedure edtLunchNeededExit(Sender: TObject);
    procedure edtLunchCountExit(Sender: TObject);
    procedure edtOfferCabinetsExit(Sender: TObject);
    procedure mCommentsExit(Sender: TObject);
    procedure grdFollowUpEnter(Sender: TObject);
    procedure btnInputFormClick(Sender: TObject);
    procedure tvPLSummaryCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    FJobID: integer;
    FShowroomMeetingID: integer;
    FUserID, FMeetingTime, FSelectedProductLine: string;
    FContractorID, FArchitectID, FDesignerID, FJobNumber : integer;
    { Private declarations }
    procedure AssignRole;
    procedure CreateCalendarRequest;
    procedure GetAttendees(const aShowroomMeetingID: integer);
    procedure GetFollowUpInfo(const aJobID: integer);
    function GetSenderEmail(const aUserID: String): String;
    function GetInvitedEmail(const aShowroomMeetingID: integer): String;
    procedure GetJobContacts(const aJobID: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetMeeting(const aShowroomMeetingID: integer);
    procedure SetShowroomMeetingID(const Value: integer);
    procedure SetUserID(const Value: string);
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
    function ValidJobNum(const aJobNum: Integer): boolean;
    function ValidJobID(const aJobNum: String; const aPart: String): integer;
    procedure SetJobID(const Value: integer);
    procedure ModifyControl(const AControl: TControl;
      const ARef: TControlProc);
    procedure LockDown(const aYes: boolean);
    procedure UnAssignRole;
    procedure ContactStuff(const aContractorID, aJobID, aJobNumber, aContactID: integer);
    procedure GetProductLineSummary(const aJobID: integer);
    procedure RequiredFields;
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property ShowroomMeetingID: integer read FShowroomMeetingID write SetShowroomMeetingID;
    property UserID: string read FUserID write SetUserID;
  end;

var
  frmShowroomJobDEF: TfrmShowroomJobDEF;

implementation

uses
  udmShowroomMeeting, ufrmMeetingInfo, udmJobContacts, ufrmJobContactList,
  ufrmAttendeeList, ufrmLeadsDataEntry, ufrmMeetingFollowupEdit,
  ufrmContactCRUD, ufrmProductLines, ugasBinder;

const
  olMailItem = 0;

{$R *.dfm}

procedure TfrmShowroomJobDEF.acCancelExecute(Sender: TObject);
begin
  if datMeeting.State = dsInsert then FShowroomMeetingID := -2;
  datMeeting.Cancel;
  datAttendees.Cancel;
  datMeetingFollowup.Cancel;
  datJobInfo.Cancel;
  RequiredFields;
  edtJobNum.Clear;
  cbPart.Clear;
  ToolBar1.SetFocus;
end;

procedure TfrmShowroomJobDEF.acSaveExecute(Sender: TObject);
begin
  if datMeeting.State in [dsEdit, dsInsert] then datMeeting.Post;
  if datAttendees.State in [dsEdit, dsInsert] then datAttendees.Post;
  if datMeetingFollowup.State in [dsEdit, dsInsert] then datMeetingFollowup.Post;
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  ToolBar1.SetFocus;
end;

procedure TfrmShowroomJobDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
          (((datMeeting.Active) and (datMeeting.State in [dsEdit, dsInsert])) or
            ((datAttendees.Active) and (datAttendees.State in [dsEdit, dsInsert])) or
              ((datJobInfo.Active) and (datJobInfo.State in [dsEdit, dsInsert])) or
                ((datMeetingFollowup.Active) and (datMeetingFollowup.State in [dsEdit, dsInsert])));

  acCancel.Enabled :=
          (((datMeeting.Active) and (datMeeting.State in [dsEdit, dsInsert])) or
            ((datAttendees.Active) and (datAttendees.State in [dsEdit, dsInsert])) or
              ((datJobInfo.Active) and (datJobInfo.State in [dsEdit, dsInsert])) or
                ((datMeetingFollowup.Active) and (datMeetingFollowup.State in [dsEdit, dsInsert])));

end;

procedure TfrmShowroomJobDEF.AssignRole;
var
  iRecordID : integer;
  sRole, sContactID, LOCAL_APP_FOLDER: String;
  frmJobContactList : TfrmJobContactList;
begin
  Screen.Cursor := crHourGlass;
  LOCAL_APP_FOLDER   := '.\modules\';
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := FUserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID,0);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
  end;

  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomJobDEF.AssignRole1Click(Sender: TObject);
begin
  AssignRole;
end;

procedure TfrmShowroomJobDEF.cbCustomerJobStatusPropertiesCloseUp(
  Sender: TObject);
begin
  if (cbCustomerJobStatus.ItemIndex = 0) or
      (cbCustomerJobStatus.ItemIndex = 3) then
    cbCustomerJobStatus.Style.Color := $00B3B3FF
  else
  if cbCustomerJobStatus.ItemIndex = 1 then
    cbCustomerJobStatus.Style.Color := clMoneyGreen
  else
  if cbCustomerJobStatus.ItemIndex = 2 then
    cbCustomerJobStatus.Style.Color := clYellow;
end;

procedure TfrmShowroomJobDEF.cbCustomerJobStatusPropertiesDrawItem(
  AControl: TcxCustomComboBox; ACanvas: TcxCanvas; AIndex: Integer;
  const ARect: TRect; AState: TOwnerDrawState);
begin
  if (AIndex = 0) or (AIndex = 3) then
  begin
    ACanvas.Brush.Color := $00B3B3FF;
    ACanvas.FillRect(ARect);
  end
  else
  if AIndex = 1 then
  begin
    ACanvas.Brush.Color := clMoneyGreen;
    ACanvas.FillRect(ARect);
  end
  else
  if AIndex = 2 then
  begin
    ACanvas.Brush.Color := clYellow;
    ACanvas.FillRect(ARect);
  end;

  ACanvas.TextOut(5,ARect.Top, AControl.Properties.Items[AIndex]);
end;

procedure TfrmShowroomJobDEF.cbLocationExit(Sender: TObject);
begin
    if VarToStr(cbLocation.Text) = '' then
    cbLocation.Style.Color := $00B3B3FF
  else
    cbLocation.Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.cbMeetingTypeExit(Sender: TObject);
begin
    if VarToStr(cbMeetingType.Text) = '' then
    cbMeetingType.Style.Color := $00B3B3FF
  else
    cbMeetingType.Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.cbPartPropertiesCloseUp(Sender: TObject);
begin
  if cbPart.ItemIndex > 0 then
  begin
    FJobID := ValidJobID(edtJobNum.Text, cbPart.Text);
    if FJobID <> -2  then
    begin
      GetJobInfo(FJobID);
      GetMeeting(FShowroomMeetingID);
      GetProductLineSummary(FJobID);

      grdJobContacts.Enabled := True;
      grdAttendees.Enabled := True;
      pnlFollowUp.Enabled := True;
      edtArchitect.Enabled := True;
      edtdesigner.Enabled := True;
      RequiredFields;

      ModifyControl(pnlAppointment,
        procedure (const AControl: TControl)
        begin
          AControl.Enabled := True;
        end);
      edtLoggedInDate.Enabled := False;

      datMeeting.Close;
      datMeeting.ParamByName('ShowroomMeetingID').Value := FShowroomMeetingID;
      datMeeting.Open;
      ToolBar1.SetFocus;
      cbPart.Style.Color := clWindow;
    end
    else
    begin
      cbPart.Style.Color := $00B3B3FF;
      datMeeting.Close;
      MessageDlg('Job# and Part not found', mtError, [mbOK], 0);
    end;
  end;
end;

procedure TfrmShowroomJobDEF.cbTimeExit(Sender: TObject);
begin
  if VarToStr(cbTime.Text) = '' then
    cbTime.Style.Color := $00B3B3FF
  else
    cbTime.Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.cbTimePropertiesCloseUp(Sender: TObject);
var
  dt: TDateTime;
  sDate, sTime: String;
begin
  FMeetingTime := cbTime.Text;
  if datMeeting.State <> dsEdit then
  begin
    datMeeting.Edit;

    sDate := FormatDateTime('mm/dd/yyyy',datMeeting.FieldByName('Appointment_Start').AsDateTime);
    sTime := FMeetingTime;
    dt := StrToDateTime(sDate +' '+sTime);

    datMeeting.FieldByName('Appointment_Start').AsDateTime := dt;
  end;
end;

procedure TfrmShowroomJobDEF.cdsAttendeesBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('FirstName').AsString) = 0 then
  begin
    MessageDlg('Please enter the Attendee''s name.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmShowroomJobDEF.cdsAttendeesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ShowroomMeetingID').AsInteger := datMeeting.FieldByName('ShowroomMeetingID').AsInteger;
end;

procedure TfrmShowroomJobDEF.cdsJobOfferingsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmShowroomJobDEF.ContactStuff(const aContractorID, aJobID,
  aJobNumber, aContactID: integer);
var
  frmContactCRUD: TfrmContactCRUD;
  FContactID :integer;
begin
  Screen.Cursor := crHourGlass;
  try
    frmContactCRUD := TfrmContactCRUD.Create(self);
    frmContactCRUD.JobNumber := aJobNumber;
    frmContactCRUD.JobID := aJobID;
    frmContactCRUD.ContractorID := aContractorID;
    frmContactCRUD.ContactID := aContactID;
    frmContactCRUD.UserID := FUserID;
    frmContactCRUD.ShowModal;
    FContactID := frmContactCRUD.ContactID;
  finally
    frmContactCRUD.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmShowroomJobDEF.CreateCalendarRequest;
var
  Calendar    : TStrings;
  CalendarFile: String;
  SenderEmail, InviteEmail : String;
  Outlook: OLEVariant;
  MailItem: Variant;
  calStart, calEnd: TDateTime;

  function LocalDateTimeFromUTCDateTime(const UTCDateTime: TDateTime): TDateTime;
  var
    LocalSystemTime: TSystemTime;
    UTCSystemTime: TSystemTime;
    LocalFileTime: TFileTime;
    UTCFileTime: TFileTime;
  begin
    DateTimeToSystemTime(UTCDateTime, UTCSystemTime);
    SystemTimeToFileTime(UTCSystemTime, UTCFileTime);
    if FileTimeToLocalFileTime(UTCFileTime, LocalFileTime)
    and FileTimeToSystemTime(LocalFileTime, LocalSystemTime) then begin
      Result := SystemTimeToDateTime(LocalSystemTime);
    end else begin
      Result := UTCDateTime;  // Default to UTC if any conversion function fails.
    end;
  end;
begin
  Screen.Cursor := crHourGlass;
  SenderEmail := GetSenderEmail(FUserID);
  InviteEmail := GetInvitedEmail(FShowroommeetingID);
  CalendarFile:= TPath.GetTempPath+ '\invite.ics';

  calStart := TTimeZone.Local.ToUniversalTime(datMeeting.FieldByName('Appointment_Start').AsDateTime);
  calEnd := TTimeZone.Local.ToUniversalTime(datMeeting.FieldByName('Appointment_End').AsDateTime);

  Calendar:=TStringList.Create;
  try
    Calendar.Add('BEGIN:VCALENDAR');
    Calendar.Add('VERSION:2.0');
    Calendar.Add('BEGIN:VEVENT');
    Calendar.Add('ORGANIZER;CN="'+FUserID+'":MAILTO:'+SenderEmail);

    datAttendees.First;
    while not datAttendees.eof do
    begin
      if Length(Trim(datAttendees.FieldByName('Email').AsString)) <> 0 then
        Calendar.Add('ATTENDEE;CN="'+datAttendees.FieldByName('FullName').AsString+
          '";ROLE=REQ-PARTICIPANT;PARTSTAT=ACCEPTED: mailto:'+datAttendees.FieldByName('Email').AsString);
      datAttendees.Next;
    end;

    Calendar.Add('DTSTART:'+DateToISO8601(calStart));
    Calendar.Add('DTEND:'+DateToISO8601(calEnd));
    Calendar.Add('Location;ENCODING=QUOTED-PRINTABLE: '+datMeeting.FieldByName('Location').AsString);
    Calendar.Add('UID:'+FormatDateTime('YYYY-MM-DD',
        datMeeting.FieldByName('Appointment_Start').AsDateTime)+FormatDateTime('YYYY-MM-DD',
        datMeeting.FieldByName('Appointment_End').AsDateTime));
    Calendar.Add('SUMMARY:Appointment Reminder');
    Calendar.Add('DESCRIPTION:'+mComments.Text);
    Calendar.Add('PRIORITY:5');
    Calendar.Add('END:VEVENT');
    Calendar.Add('END:VCALENDAR');
    Calendar.SaveToFile(CalendarFile);
  finally
    Calendar.Free;
  end;

  ShellExecute(Handle, PChar('open'), PChar(CalendarFile),nil,nil,0);
  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomJobDEF.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('JobFolderLink').AsString) > 0 then
  begin
    btnJobFolderLink.Enabled := True;
    btnJobFolderLink.Caption := 'Job Folder Link';
  end
  else
  begin
    btnJobFolderLink.Enabled := False;
    btnJobFolderLink.Caption := 'No Job Folder';
  end;
end;

procedure TfrmShowroomJobDEF.datMeetingAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('CancelledDate').IsNull) then
  begin
    pnlAppointment.Caption := 'Appointment Information - Cancelled';
    pnlAppointment.CaptionColor := clRed;
    pnlAppointment.Enabled := False;
  end
  else
  begin
    if btnAdmin.Down then
      pnlAppointment.Caption := 'Appointment Information - Editable'
    else
      pnlAppointment.Caption := 'Appointment Information - Read Only';

    pnlAppointment.CaptionColor := clActiveCaption;
    pnlAppointment.Enabled := True;
  end;
end;

procedure TfrmShowroomJobDEF.datMeetingAfterScroll(DataSet: TDataSet);
begin
  FMeetingTime := FormatDateTime('t',DataSet.FieldByName('Appointment_Start').AsDateTime);
  cbTime.ItemIndex := cbTime.Properties.Items.IndexOf(FMeetingTime);
end;

procedure TfrmShowroomJobDEF.datMeetingBeforePost(DataSet: TDataSet);
begin
  if not(btnAdmin.Down) and (DataSet.FieldByName('Appointment_Start').AsDateTime < Date) then
  begin
    MessageDlg('Appointment Date cannot be in the Past.', mtError, [mbOK], 0);
    Abort;
  end
  else
    DataSet.FieldByName('Appointment_End').AsDateTime := IncHour(DataSet.FieldByName('Appointment_Start').AsDateTime,2);

  if (DataSet.FieldByName('Appointment_Start').IsNull) then
  begin
    MessageDlg('Please enter an Appointment Date.', mtError, [mbOK], 0);
    Abort;
  end;

  if cbTime.ItemIndex < 0 then
  begin
    MessageDlg('Please enter an Appointment Time.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('LunchNeeded').IsNull) then
  begin
    MessageDlg('Please select Yes or No for Lunch required.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('Meeting_Type').IsNull) then
  begin
    MessageDlg('Please enter a value for Meeting Type.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('Location').IsNull) then
  begin
    MessageDlg('Please enter a value for Location.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('LunchCount').IsNull) then
  begin
    MessageDlg('Please enter a value for Lunch Count.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('Comments').IsNull) then
  begin
    MessageDlg('Please enter a value for Meeting Purpose.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('OfferApplinaces').IsNull) then
  begin
    MessageDlg('Please enter a value for Appliances Offered.', mtError, [mbOK], 0);
    Abort;
  end;

//  if (DataSet.FieldByName('OfferCounterTops').IsNull) then
//  begin
//    MessageDlg('Please enter a value for Counter Tops Offered.', mtError, [mbOK], 0);
//    Abort;
//  end;

  if (DataSet.FieldByName('OfferFlooring').IsNull) then
  begin
    MessageDlg('Please enter a value for Flooring Offered.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('OfferWindowCoverings').IsNull) then
  begin
    MessageDlg('Please enter a value for Window Covering Offered.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('OfferCabinets').IsNull) then
  begin
    MessageDlg('Please enter a value for Cabinets Offered.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('OfferServices').IsNull) then
  begin
    MessageDlg('Please enter a value for Services Offered.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('ScheduledBy').IsNull) then
  begin
    MessageDlg('Please enter a value for Scheduled By.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmShowroomJobDEF.datMeetingFollowupBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('FollowUpSource').AsString) = 0 then
  begin
    MessageDlg('Please select a Team.', mtWarning, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('changeto').AsDateTime < Date then
  begin
    MessageDlg('Follow Up Date cannot be in the Past.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmShowroomJobDEF.datMeetingFollowupNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('datelogged').AsDateTime := Now;
  DataSet.FieldByName('userlogged').AsString := FUserID;
  DataSet.FieldByName('JobID_New').AsInteger := FJobID;
  DataSet.FieldByName('fielda').AsString := 'FollowUp';
  DataSet.FieldByName('JobID').AsString := datJobInfo.FieldByName('JobNumPart').AsString;
end;

procedure TfrmShowroomJobDEF.datMeetingNewRecord(DataSet: TDataSet);
begin
  FShowroomMeetingID := dmShowroomMeeting.GetNextID('ShowroomMeeting');

  DataSet.FieldByName('ShowroomMeetingID').AsInteger := FShowroomMeetingID;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('Meeting_Type').AsString := dmShowroomMeeting.DefaultMeetingType(FUSerID);
end;

procedure TfrmShowroomJobDEF.EditContact1Click(Sender: TObject);
var
  iRecordID, FContactorID, FContactID : integer;
  sCloseDate, sContractorID, sContactID: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sContractorID := datJobInfo.FieldByName('ContractorID').AsString;
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));
  sCloseDate := '';

  if Length(sCloseDate) = 0 then
  begin
    FContactID := StrToIntDef(sContactID,0);
    FContractorID := StrToIntDef(sContractorID,0);

    ContactStuff(FContractorID, FJobID, FJobNumber, FContactID);
  end
  else
  begin
    MessageDlg('Closed Contacts cannot be Edited.', mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmShowroomJobDEF.edtAppointment_StartDateExit(Sender: TObject);
begin
  if VarToStr(edtAppointment_StartDate.Text) = '' then
    edtAppointment_StartDate.Style.Color := $00B3B3FF
  else
    edtAppointment_StartDate.Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.edtJobNumEnter(Sender: TObject);
begin
  FJobID := -2;
  edtJobNum.Style.Color := $00B3B3FF;
  cbPart.Style.Color := $00B3B3FF;

  GetJobInfo(FJobID);
  qryJobContacts.Close;
  cbPart.Properties.Items.Clear;

  ModifyControl(pnlAppointment,
    procedure (const AControl: TControl)
    begin
      AControl.Enabled := False;
    end
  );

  edtArchitect.Enabled := False;
  edtdesigner.Enabled := False;
  grdJobContacts.Enabled := False;
  grdAttendees.Enabled := False;
  pnlFollowUp.Enabled := False;
end;

procedure TfrmShowroomJobDEF.edtJobNumExit(Sender: TObject);
begin
  if (Length(Trim(edtJobNum.Text)) > 0) then
  begin
    if ValidJobNum(Round(edtJobNum.Value)) then
    begin
      if cbPart.Properties.Items.Count = 1 then
      begin
        FJobID := ValidJobID(edtJobNum.Text, cbPart.Text);
        GetMeeting(FShowroomMeetingID);
        GetJobInfo(FJobID);
        GetProductLineSummary(FJobID);
        grdJobContacts.Enabled := True;
        grdAttendees.Enabled := True;
        pnlFollowUp.Enabled := True;
        edtArchitect.Enabled := True;
        edtdesigner.Enabled := True;
        RequiredFields;
        ModifyControl(pnlAppointment,
          procedure (const AControl: TControl)
          begin
            AControl.Enabled := True;
          end);
        edtLoggedInDate.Enabled := False;
        ToolBar1.SetFocus;

        cbPart.Style.Color := clWindow;

      end
      else
        cbPart.SetFocus;
    end
    else
    begin
      GetJobInfo(FJobID);
      MessageDlg('Job# not found', mtWarning, [mbOK], 0);
    end;
  end;

  if VarToStr(edtJobNum.Text) = '' then
    edtJobNum.Style.Color := $00B3B3FF
  else
    edtJobNum.Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(Trim(edtJobNum.Text)) > 0) then
  begin
    if ValidJobNum(Round(edtJobNum.Value)) then
    begin
      if cbPart.Properties.Items.Count = 1 then
      begin
        FJobID := ValidJobID(edtJobNum.Text, cbPart.Text);
        GetMeeting(FShowroomMeetingID);
        grdJobContacts.Enabled := True;
        grdAttendees.Enabled := True;
        pnlFollowUp.Enabled := True;
        edtArchitect.Enabled := True;
        edtdesigner.Enabled := True;

        ModifyControl(pnlAppointment,
          procedure (const AControl: TControl)
          begin
            AControl.Enabled := True;
          end);
      end
      else
        cbPart.SetFocus;
    end
    else
    begin
      MessageDlg('Job# not found', mtWarning, [mbOK], 0);
    end;
    GetJobInfo(FJobID);
  end;
end;

procedure TfrmShowroomJobDEF.edtLunchCountExit(Sender: TObject);
begin
  if VarToStr(edtLunchCount.Text) = '' then
    edtLunchCount.Style.Color := $00B3B3FF
  else
    edtLunchCount.Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.edtLunchNeededExit(Sender: TObject);
begin
  if VarToStr(edtLunchNeeded.Text) = '' then
    edtLunchNeeded.Style.Color := $00B3B3FF
  else
    edtLunchNeeded.Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.edtOfferCabinetsExit(Sender: TObject);
begin
  if VarToStr((Sender AS TcxDBImageComboBox).Text) = '' then
    (Sender AS TcxDBImageComboBox).Style.Color := $00B3B3FF
  else
    (Sender AS TcxDBImageComboBox).Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.edtScheduledByExit(Sender: TObject);
begin
  if VarToStr(edtScheduledBy.Text) = '' then
    edtScheduledBy.Style.Color := $00B3B3FF
  else
    edtScheduledBy.Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datMeeting.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datMeeting.State in [dsEdit, dsInsert] then datMeeting.Post;
    end
    else
    begin
      datMeeting.Cancel;
    end;
  end;
end;

procedure TfrmShowroomJobDEF.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (datAttendees.Active) and (datMeeting.RecordCount > 0) and (datAttendees.RecordCount = 0) then
  begin
    if (MessageDlg('There are no Attendees for this meeting.'+#13+#10+'Enter some now?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      CanClose := False;
  end;
end;

procedure TfrmShowroomJobDEF.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled := dmShowroomMeeting.IsAdmin(FUserID);

  qryActionTaken.Close;
  qryActionTaken.Open;

  qryScheduledBy.Close;
  qryScheduledBy.Open;

  qryBusiness.Close;
  qryBusiness.Open;

  if FShowroomMeetingID = -2 then
  begin
      edtJobNum.Enabled := True;

    ModifyControl(pnlAppointment,
      procedure (const AControl: TControl)
      begin
        AControl.Enabled := False;
      end
    );
  end
  else
  begin
    GetMeeting(FShowroomMeetingID);
    GetJobInfo(FJobID);
    GetFollowUpInfo(FJobID);
    GetProductLineSummary(FJobID);

    edtJobNum.Enabled := False;
    edtJobNum.Text := datJobInfo.FieldByName('JobNum').AsString;
    cbPart.Enabled := False;
    cbPart.Properties.Items.Clear;
    cbPart.Properties.Items.Add(datJobInfo.FieldByName('Part').AsString);
    cbPart.ItemIndex := 0;
    LockDown(datMeeting.FieldByName('Appointment_Start').AsDateTime < Date);
  end;

  cbCustomerJobStatus.Style.Color := $00B3B3FF;

  if ContainsText(cbCustomerJobStatus.Text,'Not Awarded') then cbCustomerJobStatus.Style.Color := $00B3B3FF
  else
  if ContainsText(cbCustomerJobStatus.Text,'Awarded') then cbCustomerJobStatus.Style.Color := clMoneyGreen
  else
  if ContainsText(cbCustomerJobStatus.Text,'Bidding') then cbCustomerJobStatus.Style.Color := clYellow;

  btnInputForm.Colors.Default := styCabinets.Color;

  ToolBar1.SetFocus;
end;

procedure TfrmShowroomJobDEF.GetAttendees(const aShowroomMeetingID: integer);
begin
  datAttendees.Close;
  datAttendees.ParamByName('ShowroomMeetingID').Value := aShowroomMeetingID;
  datAttendees.Open;
  Self.Caption := 'Schedule Appointment';
end;

procedure TfrmShowroomJobDEF.GetFollowUpInfo(const aJobID: integer);
begin
  datMeetingFollowup.Close;
  datMeetingFollowup.ParamByName('JobID').Value := FJobID;
  datMeetingFollowup.Open;
end;

function TfrmShowroomJobDEF.GetInvitedEmail(
  const aShowroomMeetingID: integer): String;
begin
  Result := '';
  qryInviteList.Close;
  qryInviteList.ParamByName('ShowroomMeetingID').Value := aShowroomMeetingID;
  qryInviteList.Open;
  if qryInviteList.RecordCount = 1 then
    Result := qryInviteList.FieldByName('EmailList').AsString;
  qryInviteList.Close;
end;

procedure TfrmShowroomJobDEF.GetJobContacts(const aJobID: integer);
begin
  qryJobContacts.Close;
  qryJobContacts.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmShowroomJobDEF.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;

  lblJobnum.Hint := 'Job ID: '+IntToStr(aJobID);
  lblJobnum.ShowHint := True;

  FContractorID := datJobInfo.FieldByName('ContractorID').AsInteger;
  FArchitectID := datJobInfo.FieldByName('ArchitectID').AsInteger;
  FDesignerID := datJobInfo.FieldByName('DesignerID').AsInteger;
  FJobNumber := datJobInfo.FieldByName('JobNum').AsInteger;

  GetJobContacts(aJobID);
  pnlAppointment.Enabled := datJobInfo.RecordCount = 1;
  pnlFollowUp.Enabled := datJobInfo.RecordCount = 1;
end;

procedure TfrmShowroomJobDEF.GetMeeting(const aShowroomMeetingID: integer);
begin
  datMeeting.Close;
  datMeeting.ParamByName('ShowroomMeetingID').Value := aShowroomMeetingID;
  datMeeting.Open;

  GetAttendees(aShowroomMeetingID);
end;

procedure TfrmShowroomJobDEF.GetProductLineSummary(const aJobID: integer);
begin
  spViewProductLines.Close;
  spViewProductLines.ParamByName('@JobID').Value := aJobID;
  spViewProductLines.ParamByName('@HideBlank').Value := 0;
  spViewProductLines.Open;
end;

function TfrmShowroomJobDEF.GetSenderEmail(const aUserID: String): String;
begin
  Result := '';
  qrySenderEmail.Close;
  qrySenderEmail.ParamByName('UserID').Value := aUserID;
  qrySenderEmail.Open;
  if qrySenderEmail.RecordCount = 1 then
    Result := qrySenderEmail.FieldByName('eMail').AsString;
  qrySenderEmail.Close;
end;


procedure TfrmShowroomJobDEF.grdAttendeesEnter(Sender: TObject);
begin
  if (datMeeting.State in [dsEdit, dsInsert]) or (FShowroomMeetingID = -2) then
  begin
    MessageDlg('Please Post appointment before adding Attendees.', mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmShowroomJobDEF.grdFollowUpEnter(Sender: TObject);
begin
  if (datMeeting.State in [dsEdit, dsInsert]) or (FShowroomMeetingID = -2) then
  begin
    MessageDlg('Please Post appointment before adding FollowUps.', mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmShowroomJobDEF.LockDown(const aYes: boolean);
begin
  ModifyControl(pnlAppointment,
    procedure (const AControl: TControl)
    begin
      AControl.Enabled := not(aYes);
    end);
  edtLoggedInDate.Enabled := False;
  grdJobContacts.Enabled := not(aYes);
  grdAttendees.Enabled := not(aYes);
  edtArchitect.Enabled := not(aYes);
  edtdesigner.Enabled := not(aYes);
  btnCancelMeeting.Enabled := not(aYes);

  if (aYes) and not(btnAdmin.Enabled) then
    MessageDlg('This meeting has already happened.'+#13+#10+'Appointment info cannot be edited.', mtInformation, [mbOK], 0);
end;

procedure TfrmShowroomJobDEF.mCommentsExit(Sender: TObject);
begin
  if VarToStr(mComments.Text) = '' then
    mComments.Style.Color := $00B3B3FF
  else
    mComments.Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.ModifyControl(const AControl: TControl;
  const ARef: TControlProc);
var
  i : Integer;
begin
  if AControl=nil then Exit;

  if AControl is TWinControl then
  begin
    for i := 0 to TWinControl(AControl).ControlCount-1 do
      ModifyControl(TWinControl(AControl).Controls[i], ARef);
  end;
   ARef(AControl);
end;

procedure TfrmShowroomJobDEF.pmContactsPopup(Sender: TObject);
var
  iRecordID : integer;
  sContactID : String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));
  EditContact1.Enabled := (Length(sContactID) > 0);
  UnassignRole1.Enabled := (Length(sContactID) > 0);
end;

procedure TfrmShowroomJobDEF.RequiredFields;
begin
  if (Length(edtScheduledBy.Text) = 0) then
      edtScheduledBy.Style.Color := $00B3B3FF
    else
      edtScheduledBy.Style.Color := clWindow;

  if (Length(mComments.Text) = 0) then
      mComments.Style.Color := $00B3B3FF
    else
      mComments.Style.Color := clWindow;

  if (Length(edtOfferServices.Text) = 0) then
      edtOfferServices.Style.Color := $00B3B3FF
    else
      edtOfferServices.Style.Color := clWindow;

  if (Length(edtOfferCabinets.Text) = 0) then
      edtOfferCabinets.Style.Color := $00B3B3FF
    else
      edtOfferCabinets.Style.Color := clWindow;

  if (Length(edtOfferWindow.Text) = 0) then
      edtOfferWindow.Style.Color := $00B3B3FF
    else
      edtOfferWindow.Style.Color := clWindow;

  if (Length(edtOfferFlooring.Text) = 0) then
      edtOfferFlooring.Style.Color := $00B3B3FF
    else
      edtOfferFlooring.Style.Color := clWindow;

  if (Length(edtOfferCounterTops.Text) = 0) then
      edtOfferCounterTops.Style.Color := $00B3B3FF
    else
      edtOfferCounterTops.Style.Color := clWindow;

  if (Length(edtOfferAppliances.Text) = 0) then
      edtOfferAppliances.Style.Color := $00B3B3FF
    else
      edtOfferAppliances.Style.Color := clWindow;

  if (Length(edtLunchCount.Text) = 0) then
      edtLunchCount.Style.Color := $00B3B3FF
    else
      edtLunchCount.Style.Color := clWindow;

  if (Length(cbLocation.Text) = 0) then
      cbLocation.Style.Color := $00B3B3FF
    else
      cbLocation.Style.Color := clWindow;

  if (Length(cbMeetingType.Text) = 0) then
      cbMeetingType.Style.Color := $00B3B3FF
    else
      cbMeetingType.Style.Color := clWindow;

  if (Length(edtLunchNeeded.Text) = 0) then
      edtLunchNeeded.Style.Color := $00B3B3FF
    else
      edtLunchNeeded.Style.Color := clWindow;

  if (Length(edtAppointment_StartDate.Text) = 0) then
      edtAppointment_StartDate.Style.Color := $00B3B3FF
    else
      edtAppointment_StartDate.Style.Color := clWindow;

  if (Length(cbTime.Text) = 0) then
      cbTime.Style.Color := $00B3B3FF
    else
      cbTime.Style.Color := clWindow;
end;

procedure TfrmShowroomJobDEF.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmShowroomJobDEF.SetShowroomMeetingID(const Value: integer);
begin
  FShowroomMeetingID := Value;
end;

procedure TfrmShowroomJobDEF.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

procedure TfrmShowroomJobDEF.btnAdminClick(Sender: TObject);
begin
  LockDown(not(btnAdmin.Down));
end;

procedure TfrmShowroomJobDEF.btnCancelMeetingClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;

  try
    if frmMeetingInfo = nil then
      Application.CreateForm(TfrmMeetingInfo, frmMeetingInfo);

    frmMeetingInfo.ShowroomMeetingID := FShowroomMeetingID;
    frmMeetingInfo.ShowroomTourID := -2;
    frmMeetingInfo.InfoOrCancel := 'Cancel';
    frmMeetingInfo.UserID := FUserID;
    frmMeetingInfo.Admin := dmShowroomMeeting.IsAdmin(FUserID);
    frmMeetingInfo.ShowModal;
  finally
    FreeAndNil(frmMeetingInfo);
  end;
  GetMeeting(FShowroomMeetingID);
  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomJobDEF.btnContractorClick(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  try
    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

    with frmLeadsDataEntry do
    begin
      if WindowState = wsMinimized then WindowState:= wsMaximized;
      frmLeadsDataEntry.sCaller := 'LEAD';
      frmLeadsDataEntry.sNJLContractor := datJobInfo.FieldByName('ContractorName').AsString;
      frmLeadsDataEntry.iContractorID :=  datJobInfo.FieldByName('ContractorID').AsInteger;
      frmLeadsDataEntry.ShowModal;
    end;
  finally
    FreeAndNil(frmLeadsDataEntry);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomJobDEF.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(datJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmShowroomJobDEF.btnSendInvitesClick(Sender: TObject);
begin
  CreateCalendarRequest;
end;

procedure TfrmShowroomJobDEF.btnInputFormClick(Sender: TObject);
var
  frmProductLines: TfrmProductLines;
begin
  try
    frmProductLines := TfrmProductLines.Create(Self);
    frmProductLines.JobID := FJobID;
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := FSelectedProductLine = 'Appliance';
    frmProductLines.ShowCounterTop := FSelectedProductLine = 'Solid Surface';
    frmProductLines.ShowFloor := FSelectedProductLine = 'Flooring';
    frmProductLines.ShowDesign := FSelectedProductLine = 'Design Service';
    frmProductLines.ShowWindow := FSelectedProductLine = 'Window Covering';
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;
end;

procedure TfrmShowroomJobDEF.tvAttendeesDblClick(Sender: TObject);
var
  frmAttendeeList : TfrmAttendeeList;
begin
  if (datMeeting.State in [dsEdit, dsInsert]) or (FShowroomMeetingID = -2) then
  begin
    MessageDlg('Please Post appointment before adding Attendees.', mtWarning, [mbOK], 0);
  end
  else
  begin
    Screen.Cursor := crHourGlass;

    frmAttendeeList := TfrmAttendeeList.Create(self);
    try
      frmAttendeeList.ShowroomMeetingID := FShowroomMeetingID;
      frmAttendeeList.ContractorID := FContractorID;
      frmAttendeeList.ArchitectID := FArchitectID;
      frmAttendeeList.DesignerID := FDesignerID;
      frmAttendeeList.JobNumber := FJobNumber;
      frmAttendeeList.JobID := FJobID;
      frmAttendeeList.CabinetSpecialist := datMeeting.FieldByName('OfferCabinets').AsBoolean;
      frmAttendeeList.ApplianceSpecialist := datMeeting.FieldByName('OfferApplinaces').AsBoolean;
      frmAttendeeList.SolidSurfaceSpecialist := datMeeting.FieldByName('OfferCounterTops').AsBoolean;
      frmAttendeeList.FloorSpecialist := datMeeting.FieldByName('OfferFlooring').AsBoolean;
      frmAttendeeList.DesignSpecialist := datMeeting.FieldByName('OfferServices').AsBoolean;
      frmAttendeeList.WindowSpecialist := datMeeting.FieldByName('OfferWindowCoverings').AsBoolean;
      frmAttendeeList.ShowModal;
    finally
      frmAttendeeList.Release;
    end;

    GetAttendees(FShowroomMeetingID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmShowroomJobDEF.tvAttendeesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmShowroomJobDEF.tvFollowUpCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if not(btnAdmin.Down) and (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
    (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmShowroomJobDEF.tvFollowUpColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmShowroomJobDEF.tvFollowUpDblClick(Sender: TObject);
var
  iRecordID : integer;
  sFollowupID: String;
  frmMeetingFollowupEdit : TfrmMeetingFollowupEdit;
begin
  if btnAdmin.Down then
  begin
    Screen.Cursor := crHourGlass;

    iRecordID := tvFollowUp.Controller.SelectedRecords[0].RecordIndex;
    sFollowupID := VarToStr(tvFollowUp.DataController.GetValue(iRecordID, tvFollowUpID.Index));

    frmMeetingFollowupEdit := TfrmMeetingFollowupEdit.Create(self);
    try
      frmMeetingFollowupEdit.FollowupID := StrToIntDef(sFollowupID,-1);
      frmMeetingFollowupEdit.ShowModal;
    finally
      frmMeetingFollowupEdit.Release;
    end;

    GetFollowUpInfo(FJobID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomJobDEF.tvFollowUpEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if Sender.Controller.SelectedRecordCount <> 0 then AAllow := False;
end;

procedure TfrmShowroomJobDEF.tvFollowUpEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmShowroomJobDEF.tvJobContactsDblClick(Sender: TObject);
begin
  AssignRole;
end;

procedure TfrmShowroomJobDEF.tvJobContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmShowroomJobDEF.tvJobContactsRoleTypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  AStyle := dmShowroomMeeting.styFixed;
end;

procedure TfrmShowroomJobDEF.tvPLSummaryCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
begin
  inherited;
  if tvPLSummary.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvPLSummary.Controller.SelectedRecords[0].RecordIndex;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
  if AHitTest is TcxGridRecordHitTest then
    FSelectedProductLine := tvPLSummary.DataController.GetValue(iRecordID, tvPLSummaryProductLine.Index);

  if (ContainsText(FSelectedProductLine, 'Design Service')) then btnInputForm.Colors.Default := styDesignService.Color;
  if (ContainsText(FSelectedProductLine, 'Cabinet')) then btnInputForm.Colors.Default := styCabinets.Color;
  if (ContainsText(FSelectedProductLine, 'Solid Surface')) then btnInputForm.Colors.Default := stySolidSurface.Color;
  if (ContainsText(FSelectedProductLine, 'Flooring')) then btnInputForm.Colors.Default:= styFloor.Color;
  if (ContainsText(FSelectedProductLine, 'Wood')) then btnInputForm.Colors.Default := styWood.Color;
  if (ContainsText(FSelectedProductLine, 'Carpet')) then btnInputForm.Colors.Default := styCarpet.Color;
  if (ContainsText(FSelectedProductLine, 'Appliance')) then btnInputForm.Colors.Default := styAppliances.Color;
  if (ContainsText(FSelectedProductLine, 'Window Covering')) then btnInputForm.Colors.Default := styWindow.Color;
end;

procedure TfrmShowroomJobDEF.tvPLSummaryProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then aStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Floor')) then aStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then aStyle := gasBinder.styWindow;
end;

procedure TfrmShowroomJobDEF.UnAssignRole;
var
  iRecordID : integer;
  sJobID, sContactID, sRole: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsJobID.Index));
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, FJobID);
  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmShowroomJobDEF.UnassignRole1Click(Sender: TObject);
begin
  UnAssignRole;
end;

procedure TfrmShowroomJobDEF.UpdateJobRole(const aRole: String;
  const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText.Text := SQL;
  updJobRole.Execute;
end;

function TfrmShowroomJobDEF.ValidJobID(const aJobNum, aPart: String): integer;
begin
  Result := -2;
  qryJobID.Close;
  qryJobID.ParamByName('JobNum').Value := aJobNum;
  qryJobID.ParamByName('Part').Value := aPart;
  qryJobID.Open;
  if qryJobID.RecordCount = 1 then
    Result := qryJobID.FieldByName('ID').AsInteger;

  qryJobID.Close;
end;

function TfrmShowroomJobDEF.ValidJobNum(const aJobNum: Integer): boolean;
begin
  Result := False;
  cbPart.Properties.Items.Clear;
  qryJobNum.Close;
  qryJobNum.ParamByName('JobNum').Value := aJobNum;
  qryJobNum.Open;

  if qryJobNum.RecordCount > 0 then
  begin
    Result := True;

    qryPart.Close;
    qryPart.ParamByName('JobNum').Value := qryJobNum.FieldByName('JobNum').AsInteger;
    qryPart.Open;
    if qryPart.RecordCount > 1 then cbPart.Properties.Items.Add('Part');
    while not qryPart.eof do
    begin
      cbPart.Properties.Items.Add(qryPart.FieldByName('Part').AsString);
      qryPart.Next;
    end;
    if cbPart.Properties.Items.Count > 0 then cbPart.ItemIndex := 0;
  end;

  qryPart.Close;
  qryJobNum.Close;
end;

end.

