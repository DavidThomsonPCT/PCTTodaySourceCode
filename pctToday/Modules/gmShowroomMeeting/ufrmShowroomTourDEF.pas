unit ufrmShowroomTourDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Data.DB, Vcl.StdCtrls, Data.Win.ADODB, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxCheckBox, Datasnap.DBClient, Datasnap.Provider, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxSpinEdit, cxTimeEdit, Vcl.ComCtrls, dxCore,
  cxDateUtils, System.DateUtils, Vcl.Grids, Vcl.DBGrids, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, cxCurrencyEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, cxLabel, cxDBLabel, System.IOUtils,
  ComObj, cxMemo, System.UITypes, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxHyperLinkEdit, cxPC, cxImageComboBox,
  dxScrollbarAnnotations, ShellAPI, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TControlProc = reference to procedure (const AControl: TControl);

type
  TfrmShowroomTourDEF = class(TForm)
    pnlTop: TPanel;
    dsMeeting: TDataSource;
    alMeetingDB: TActionList;
    acMeetingSave: TAction;
    acMeetingCancel: TAction;
    dsContractorInfo: TDataSource;
    dsTourFollowup: TDataSource;
    dsActionTaken: TDataSource;
    dsContacts: TDataSource;
    dsTourAttendees: TDataSource;
    dsContactsList: TDataSource;
    dsContractorList: TDataSource;
    tbTour: TToolBar;
    ToolButton2: TToolButton;
    btnTourSave: TToolButton;
    btnTourCancel: TToolButton;
    ToolButton5: TToolButton;
    btnAdmin: TToolButton;
    ToolButton3: TToolButton;
    btnCancelTour: TToolButton;
    ToolButton4: TToolButton;
    dsScheduledBy: TDataSource;
    pnlCustomer: TJvCaptionPanel;
    lblCompanyName: TLabel;
    lblStreetNumber: TLabel;
    edtStreetNumber: TcxDBMaskEdit;
    lblStreet_Name: TLabel;
    edtStreet_Name: TcxDBTextEdit;
    lblAddress2: TLabel;
    edtAddress2: TcxDBTextEdit;
    lblCity: TLabel;
    edtCity: TcxDBTextEdit;
    lblState: TLabel;
    edtState: TcxDBTextEdit;
    lblZip: TLabel;
    edtZip: TcxDBMaskEdit;
    lblLicenseNumber: TLabel;
    edLicenseNumber: TcxDBMaskEdit;
    Label22: TLabel;
    edtPrimaryConstType: TcxDBTextEdit;
    lblWebSite: TLabel;
    edWebSite: TcxDBHyperLinkEdit;
    lblMainPhone: TLabel;
    edMainPhone: TcxDBTextEdit;
    lblOwner: TLabel;
    edtOwner: TcxDBTextEdit;
    Label19: TLabel;
    edtCustomerType: TcxDBTextEdit;
    Label20: TLabel;
    edtTrade: TcxDBTextEdit;
    lblStatus: TLabel;
    edtAcctStatus: TcxDBTextEdit;
    lblStatusDetail: TLabel;
    edtAcctStage: TcxDBTextEdit;
    lblAssignedSalesPerson: TLabel;
    edtSalesPerson: TcxDBTextEdit;
    lblProjectCoordinator: TLabel;
    edtProject_Coord: TcxDBTextEdit;
    lblBillingTerms: TLabel;
    edtBillingTerms: TcxDBTextEdit;
    edtRanking: TcxDBTextEdit;
    lblCYearVolume: TLabel;
    edtCYearVolume: TcxDBCurrencyEdit;
    lblLYearVolume: TLabel;
    edtLYearVolume: TcxDBCurrencyEdit;
    Label21: TLabel;
    mContractorComments: TcxDBMemo;
    lblRanking: TLabel;
    pnlContacts: TJvCaptionPanel;
    grdContacts: TcxGrid;
    tvContacts: TcxGridDBTableView;
    tvContactsID: TcxGridDBColumn;
    tvContactsFirst_Name: TcxGridDBColumn;
    tvContactsLast_Name: TcxGridDBColumn;
    tvContactsTitle: TcxGridDBColumn;
    tvContactsPhone: TcxGridDBColumn;
    tvContactsCell: TcxGridDBColumn;
    tvContactsHomePhone: TcxGridDBColumn;
    tvContactsFax: TcxGridDBColumn;
    tvContactsEmail: TcxGridDBColumn;
    tvContactsLinkID: TcxGridDBColumn;
    lvContacts: TcxGridLevel;
    pnlTourAppointments: TPanel;
    pnlAppointment: TJvCaptionPanel;
    Label2: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label6: TLabel;
    Label17: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label10: TLabel;
    edtAppointment_StartDate: TcxDBDateEdit;
    mComments: TcxDBMemo;
    cbMeetingType: TcxDBComboBox;
    cbLocation: TcxDBComboBox;
    edtScheduledBy: TcxDBLookupComboBox;
    cbTime: TcxComboBox;
    lbLoggedInBy: TcxDBLabel;
    edtLunchCount: TcxDBCurrencyEdit;
    edtLunchNeeded: TcxDBImageComboBox;
    gbOffered: TGroupBox;
    Label4: TLabel;
    Label15: TLabel;
    Label7: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    edtOfferServices: TcxDBImageComboBox;
    edtOfferFlooring: TcxDBImageComboBox;
    edtOfferCabinets: TcxDBImageComboBox;
    edtOfferAppliances: TcxDBImageComboBox;
    edtOfferCounterTops: TcxDBImageComboBox;
    edtOfferWindow: TcxDBImageComboBox;
    Splitter1: TSplitter;
    pnlAttendees: TJvCaptionPanel;
    grdTourAttendees: TcxGrid;
    tvTourAttendees: TcxGridDBTableView;
    tvTourAttendeesTourAttendeeID: TcxGridDBColumn;
    tvTourAttendeesContactID: TcxGridDBColumn;
    tvTourAttendeesShowroomTourID: TcxGridDBColumn;
    tvTourAttendeesTitle: TcxGridDBColumn;
    tvTourAttendeesCellPhone: TcxGridDBColumn;
    lvTourAttendees: TcxGridLevel;
    pnlFollowUp: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    tvFollowUp: TcxGridDBTableView;
    tvFollowUpEntryDate: TcxGridDBColumn;
    tvFollowUpUserName: TcxGridDBColumn;
    tvFollowUpFollowUpSource: TcxGridDBColumn;
    tvFollowUpType: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    tvFollowUpComments: TcxGridDBColumn;
    tvFollowUpActionTaken: TcxGridDBColumn;
    tvFollowUpNextFollowUp: TcxGridDBColumn;
    lvFollowUp: TcxGridLevel;
    cbContractor: TcxDBLookupComboBox;
    tvFollowUpID: TcxGridDBColumn;
    btnSendInvites: TToolButton;
    btnBusinessFolderLink: TButton;
    edtLoggedInDate: TcxDBDateEdit;
    qrySenderEmail: TFDQuery;
    qryInviteList: TFDQuery;
    qryContractorInfo: TFDQuery;
    qryContractorList: TFDQuery;
    qryAppointmentExists: TFDQuery;
    qryContactsList: TFDQuery;
    datContacts: TFDQuery;
    datMeeting: TFDQuery;
    qryScheduledBy: TFDQuery;
    datTourAttendees: TFDQuery;
    datTourFollowup: TFDQuery;
    qryActionTaken: TFDQuery;
    Label11: TLabel;
    edtWalkIn: TcxTextEdit;
    procedure acMeetingSaveExecute(Sender: TObject);
    procedure acMeetingCancelExecute(Sender: TObject);
    procedure alMeetingDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure cdsMeetingAttendeesNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSendInvitesClick(Sender: TObject);
    procedure grdAttendeesEnter(Sender: TObject);
    procedure cdsMeetingAttendeesBeforePost(DataSet: TDataSet);
    procedure lbNextAppointmentMouseEnter(Sender: TObject);
    procedure lbNextAppointmentMouseLeave(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datContactsNewRecord(DataSet: TDataSet);
    procedure datContactsAfterPost(DataSet: TDataSet);
    procedure grdTourAttendeesEnter(Sender: TObject);
    procedure datTourAttendeesNewRecord(DataSet: TDataSet);
    procedure datTourFollowupNewRecord(DataSet: TDataSet);
    procedure tvFollowUpCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelTourClick(Sender: TObject);
    procedure grdFollowUpEnter(Sender: TObject);
    procedure datMeetingAfterScroll(DataSet: TDataSet);
    procedure datMeetingBeforePost(DataSet: TDataSet);
    procedure datMeetingNewRecord(DataSet: TDataSet);
    procedure cbMeetingTimePropertiesCloseUp(Sender: TObject);
    procedure datMeetingAfterOpen(DataSet: TDataSet);
    procedure cbTimePropertiesCloseUp(Sender: TObject);
    procedure datTourFollowupBeforePost(DataSet: TDataSet);
    procedure cbContractorPropertiesCloseUp(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure tvFollowUpDblClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnBusinessFolderLinkClick(Sender: TObject);
    procedure qryContractorInfoAfterOpen(DataSet: TDataSet);
    procedure edtAppointment_StartDateExit(Sender: TObject);
    procedure cbTimeExit(Sender: TObject);
    procedure cbMeetingTypeExit(Sender: TObject);
    procedure cbLocationExit(Sender: TObject);
    procedure edtScheduledByExit(Sender: TObject);
    procedure edtLunchNeededExit(Sender: TObject);
    procedure edtLunchCountExit(Sender: TObject);
    procedure edtOfferCabinetsExit(Sender: TObject);
    procedure cbContractorEnter(Sender: TObject);
    procedure cbContractorExit(Sender: TObject);
    procedure mCommentsExit(Sender: TObject);
    procedure datMeetingAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    FUserID, FTourTime, FMeetingTime: String;
    FShowroomTourID: integer;
    FContractorID: integer;
    FWalkIn: boolean;
    function AppointmentExists(const aJobID: integer): boolean; overload;
    function AppointmentExists(const aJobID: integer; var aNextDate: TDateTime;
      var aNextShowroomMeetingID: integer): boolean; overload;
    procedure CreateCalendarRequest;
    function GetSenderEmail(const aUserID: String): String;
    function GetInvitedEmail(const aShowroomMeetingID: integer): String;
    procedure GetMeeting(const aShowroomMeetingID: integer);
    procedure SetUserID(const Value: String);
    procedure GetContractorInfo(const aContractorID: integer);
    procedure GetContacts(const aContractorID: integer);
    procedure GetContactsList(const aContractorID: integer);
    procedure GetTours(const aShowroomTourID: integer);
    procedure GetTourAttendees(const aShowroomTourID: integer);
    procedure GetTourFollowUps(const aContractorID: integer);
    procedure SetShowroomTourID(const Value: integer);
    procedure SetContractorID(const Value: integer);
    procedure ModifyControl(const AControl: TControl;
      const ARef: TControlProc);
    procedure LockDown(const aYes: boolean);
    procedure RequiredFields;
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property ShowroomTourID: integer read FShowroomTourID write SetShowroomTourID;
    property UserID: String read FUserID write SetUserID;
    property WalkIn: boolean read FWalkIn write FWalkIn;
  end;

var
  frmShowroomTourDEF: TfrmShowroomTourDEF;

implementation

{$R *.dfm}

uses udmShowroomMeeting, ufrmMeetingInfo, ufrmTourFollowupEdit;

const
  olMailItem = 0;

{ TfrmShowroomMeetingDEF }

procedure TfrmShowroomTourDEF.acMeetingCancelExecute(Sender: TObject);
begin
  if datMeeting.State = dsInsert then FShowroomTourID := -2;
  datMeeting.Cancel;
  datContacts.Cancel;
  datTourAttendees.Cancel;
  datTourFollowUp.Cancel;

  FContractorID := -2;
  GetContractorInfo(FContractorID);
  GetContacts(FContractorID);
  GetContactsList(FContractorID);
  GetTours(FShowroomTourID);
  RequiredFields;
  tbTour.SetFocus;

  edtWalkIn.Clear;

  ModifyControl(pnlAppointment,
    procedure (const AControl: TControl)
    begin
      AControl.Enabled := False;
    end);
  edtLoggedInDate.Enabled := False;
  edtWalkIn.Enabled := False;
end;

procedure TfrmShowroomTourDEF.acMeetingSaveExecute(Sender: TObject);
begin
  if datMeeting.State in [dsEdit, dsInsert] then datMeeting.Post;
  if datContacts.State in [dsEdit, dsInsert] then datContacts.Post;
  if datTourAttendees.State in [dsEdit, dsInsert] then datTourAttendees.Post;
  if datTourFollowUp.State in [dsEdit, dsInsert] then datTourFollowUp.Post;
  tbTour.SetFocus;
end;

procedure TfrmShowroomTourDEF.alMeetingDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acMeetingCancel.Enabled :=
    (datMeeting.Active and (datMeeting.State in [dsEdit, dsInsert])) or
    (datContacts.Active and (datContacts.State in [dsEdit, dsInsert])) or
    (datTourAttendees.Active and (datTourAttendees.State in [dsEdit, dsInsert])) or
    (datTourFollowUp.Active and (datTourFollowUp.State in [dsEdit, dsInsert]));

  acMeetingSave.Enabled :=
    (datMeeting.Active and (datMeeting.State in [dsEdit, dsInsert])) or
    (datContacts.Active and (datContacts.State in [dsEdit, dsInsert])) or
    (datTourAttendees.Active and (datTourAttendees.State in [dsEdit, dsInsert])) or
    (datTourFollowUp.Active and (datTourFollowUp.State in [dsEdit, dsInsert]));
end;

function TfrmShowroomTourDEF.AppointmentExists(const aJobID: integer;
  var aNextDate: TDateTime; var aNextShowroomMeetingID: integer): boolean;
begin
  Result := False;
  qryAppointmentExists.Close;
  qryAppointmentExists.ParamByName('JobID').Value := aJobID;
  qryAppointmentExists.Open;
  if qryAppointmentExists.RecordCount > 0 then
  begin
    aNextDate := qryAppointmentExists.FieldByName('Appointment_Start').AsDateTime;
    aNextShowroomMeetingID := qryAppointmentExists.FieldByName('ShowroomMeetingID').AsInteger;
    Result := True;
  end;
  qryAppointmentExists.Close;
end;

function TfrmShowroomTourDEF.AppointmentExists(const aJobID: integer): boolean;
begin
  Result := False;
  qryAppointmentExists.Close;
  qryAppointmentExists.ParamByName('JobID').Value := aJobID;
  qryAppointmentExists.Open;
  if qryAppointmentExists.RecordCount > 0 then Result := True;
  qryAppointmentExists.Close;
end;

procedure TfrmShowroomTourDEF.btnAdminClick(Sender: TObject);
begin
  LockDown(not(btnAdmin.Down));
end;

procedure TfrmShowroomTourDEF.btnBusinessFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryContractorInfo.FieldByName('BusinessFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmShowroomTourDEF.btnCancelTourClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;

  try
    if frmMeetingInfo = nil then
      Application.CreateForm(TfrmMeetingInfo, frmMeetingInfo);

    frmMeetingInfo.ShowroomMeetingID := -2;
    frmMeetingInfo.ShowroomTourID := FShowroomTourID;
    frmMeetingInfo.InfoOrCancel := 'Cancel';
    frmMeetingInfo.UserID := FUserID;
    frmMeetingInfo.Admin := dmShowroomMeeting.IsAdmin(FUserID);
    frmMeetingInfo.ShowModal;
  finally
    FreeAndNil(frmMeetingInfo);
  end;
  GetTours(FShowroomTourID);
  GetTourAttendees(FShowroomTourID);
  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomTourDEF.btnSendInvitesClick(Sender: TObject);
begin
  CreateCalendarRequest;
end;

procedure TfrmShowroomTourDEF.cbContractorEnter(Sender: TObject);
begin
  cbContractor.Style.Color := $00B3B3FF
end;

procedure TfrmShowroomTourDEF.cbContractorExit(Sender: TObject);
begin
  if VarToStr(cbContractor.Text) = '' then
    cbContractor.Style.Color := $00B3B3FF
  else
  begin
    cbContractor.Style.Color := clWindow;
    ModifyControl(pnlAppointment,
      procedure (const AControl: TControl)
      begin
        AControl.Enabled := True;
      end);
    edtLoggedInDate.Enabled := False;
    edtWalkIn.Enabled := False;
  end;
end;

procedure TfrmShowroomTourDEF.cbContractorPropertiesCloseUp(Sender: TObject);
begin
  if qryContractorList.Locate('ContractorName',cbContractor.Text,[]) then
  FContractorID := qryContractorList.FieldByName('ID').AsInteger;
  GetContractorInfo(FContractorID);
  GetContactsList(FContractorID);
  GetContacts(FContractorID);
  RequiredFields;
  mContractorComments.SetFocus;
end;

procedure TfrmShowroomTourDEF.cbLocationExit(Sender: TObject);
begin
  if VarToStr(cbLocation.Text) = '' then
    cbLocation.Style.Color := $00B3B3FF
  else
    cbLocation.Style.Color := clWindow;
end;

procedure TfrmShowroomTourDEF.cbMeetingTimePropertiesCloseUp(
  Sender: TObject);
var
  dt: TDateTime;
  sDate, sTime: String;
begin
  if datMeeting.State <> dsEdit then
  begin
    datMeeting.Edit;

    sDate := FormatDateTime('mm/dd/yyyy',datMeeting.FieldByName('Appointment_Start').AsDateTime);
    sTime := FMeetingTime;
    dt := StrToDateTime(sDate +' '+sTime);

    datMeeting.FieldByName('Appointment_Start').AsDateTime := dt;
  end;
end;

procedure TfrmShowroomTourDEF.cbMeetingTypeExit(Sender: TObject);
begin
  if VarToStr(cbMeetingType.Text) = '' then
    cbMeetingType.Style.Color := $00B3B3FF
  else
    cbMeetingType.Style.Color := clWindow;
end;

procedure TfrmShowroomTourDEF.cbTimeExit(Sender: TObject);
begin
  if VarToStr(cbTime.Text) = '' then
    cbTime.Style.Color := $00B3B3FF
  else
    cbTime.Style.Color := clWindow;
end;

procedure TfrmShowroomTourDEF.cbTimePropertiesCloseUp(Sender: TObject);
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

procedure TfrmShowroomTourDEF.cdsMeetingAttendeesBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('FirstName').AsString) = 0 then
  begin
    MessageDlg('Please enter the Attendee''s name.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmShowroomTourDEF.cdsMeetingAttendeesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ShowroomMeetingID').AsInteger := datMeeting.FieldByName('ShowroomMeetingID').AsInteger;
end;

procedure TfrmShowroomTourDEF.CreateCalendarRequest;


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
//  InviteEmail := GetInvitedEmail(FShowroommeetingID);
  CalendarFile:= TPath.GetTempPath+ '\invite.ics';

  calStart := TTimeZone.Local.ToUniversalTime(datMeeting.FieldByName('Appointment_Start').AsDateTime);
  calEnd := TTimeZone.Local.ToUniversalTime(datMeeting.FieldByName('Appointment_End').AsDateTime);

  Calendar:=TStringList.Create;
  try
    Calendar.Add('BEGIN:VCALENDAR');
    Calendar.Add('VERSION:2.0');
    Calendar.Add('BEGIN:VEVENT');
    Calendar.Add('ORGANIZER;CN="'+FUserID+'":MAILTO:'+SenderEmail);

    datTourAttendees.First;
    while not datTourAttendees.eof do
    begin
      if Length(Trim(datTourAttendees.FieldByName('Email').AsString)) <> 0 then
        Calendar.Add('ATTENDEE;CN="'+datTourAttendees.FieldByName('FullName').AsString+
          '";ROLE=REQ-PARTICIPANT;PARTSTAT=ACCEPTED: mailto:'+datTourAttendees.FieldByName('Email').AsString);
      datTourAttendees.Next;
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
end;

procedure TfrmShowroomTourDEF.datContactsAfterPost(DataSet: TDataSet);
begin
  GetContactsList(DataSet.FieldByName('ContractorID').AsInteger);
end;

procedure TfrmShowroomTourDEF.datContactsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
end;

procedure TfrmShowroomTourDEF.datMeetingAfterOpen(DataSet: TDataSet);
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

  if (DataSet.RecordCount > 0) then
  begin
    if (DataSet.FieldByName('WalkIn').AsBoolean) then
      edtWalkIn.Text := 'Walk-In'
    else
      edtWalkIn.Text := 'Tour';
  end
end;

procedure TfrmShowroomTourDEF.datMeetingAfterPost(DataSet: TDataSet);
begin
  GetTourAttendees(FShowroomTourID);
end;

procedure TfrmShowroomTourDEF.datMeetingAfterScroll(DataSet: TDataSet);
begin
  FMeetingTime := FormatDateTime('t',DataSet.FieldByName('Appointment_Start').AsDateTime);
  cbTime.ItemIndex := cbTime.Properties.Items.IndexOf(FMeetingTime);
end;

procedure TfrmShowroomTourDEF.datMeetingBeforePost(DataSet: TDataSet);
begin
  if FWalkIn then DataSet.FieldByName('WalkIn').AsBoolean := True;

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

procedure TfrmShowroomTourDEF.datMeetingNewRecord(DataSet: TDataSet);
begin
  FShowroomTourID := dmShowroomMeeting.GetNextID('ShowroomTour');

  DataSet.FieldByName('ShowroomTourID').AsInteger := FShowroomTourID;
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('Meeting_Type').AsString := dmShowroomMeeting.DefaultMeetingType(FUSerID);
  if FWalkIn then
  begin
    edtWalkIn.Text := 'Walk-In';
    DataSet.FieldByName('WalkIn').AsBoolean := True;
  end;
end;

procedure TfrmShowroomTourDEF.datTourAttendeesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ShowroomTourID').AsInteger := FShowroomTourID;
end;

procedure TfrmShowroomTourDEF.datTourFollowupBeforePost(DataSet: TDataSet);
begin
  if not((DataSet.FieldByName('FollowUpSource').AsString = 'Cab') or (DataSet.FieldByName('FollowUpSource').AsString = 'App') or
      not(DataSet.FieldByName('FollowUpSource').AsString = 'SS') or (DataSet.FieldByName('FollowUpSource').AsString = 'FL') or
       not(DataSet.FieldByName('FollowUpSource').AsString = 'DS') or (DataSet.FieldByName('FollowUpSource').AsString = 'WC')) then
  begin
    MessageDlg('Please Select Product Line for Team.', mtWarning, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('NextFollowUp').AsDateTime < Date then
  begin
    MessageDlg('Follow Up Date cannot be in the Past.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmShowroomTourDEF.datTourFollowupNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EntryDate').AsDateTime := Now;
  DataSet.FieldByName('UserName').AsString := FUserID;
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('FollowUpSource').AsString := 'SS';
  DataSet.FieldByName('Contractor').AsString := qryContractorInfo.FieldByName('Name').AsString;
end;

procedure TfrmShowroomTourDEF.edtAppointment_StartDateExit(Sender: TObject);
begin
  if VarToStr(edtAppointment_StartDate.Text) = '' then
    edtAppointment_StartDate.Style.Color := $00B3B3FF
  else
    edtAppointment_StartDate.Style.Color := clWindow;
end;

procedure TfrmShowroomTourDEF.edtLunchCountExit(Sender: TObject);
begin
  if VarToStr(edtLunchCount.Text) = '' then
    edtLunchCount.Style.Color := $00B3B3FF
  else
    edtLunchCount.Style.Color := clWindow;
end;

procedure TfrmShowroomTourDEF.edtLunchNeededExit(Sender: TObject);
begin
  if VarToStr(edtLunchNeeded.Text) = '' then
    edtLunchNeeded.Style.Color := $00B3B3FF
  else
    edtLunchNeeded.Style.Color := clWindow;
end;

procedure TfrmShowroomTourDEF.edtOfferCabinetsExit(Sender: TObject);
begin
  if VarToStr((Sender AS TcxDBImageComboBox).Text) = '' then
    (Sender AS TcxDBImageComboBox).Style.Color := $00B3B3FF
  else
    (Sender AS TcxDBImageComboBox).Style.Color := clWindow;
end;

procedure TfrmShowroomTourDEF.edtScheduledByExit(Sender: TObject);
begin
  if VarToStr(edtScheduledBy.Text) = '' then
    edtScheduledBy.Style.Color := $00B3B3FF
  else
    edtScheduledBy.Style.Color := clWindow;
end;

procedure TfrmShowroomTourDEF.FormClose(Sender: TObject;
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

procedure TfrmShowroomTourDEF.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (datTourAttendees.Active) and (datTourAttendees.RecordCount = 0) then
  begin
    if (MessageDlg('There are no Attendees for this meeting.'+#13+#10+'Enter some now?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      CanClose := False;
  end;
end;

procedure TfrmShowroomTourDEF.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled := dmShowroomMeeting.IsAdmin(FUserID);

  qryContractorList.Close;
  qryContractorList.Open;

  qryActionTaken.Close;
  qryActionTaken.Open;

  qryScheduledBy.Close;
  qryScheduledBy.Open;

  if FShowroomTourID > 0 then
  begin
    GetContractorInfo(FContractorID);
    GetContacts(FContractorID);
    GetContactsList(FContractorID);
    GetTours(FShowroomTourID);
    GetTourAttendees(FShowroomTourID);
    GetTourFollowUps(FContractorID);
    LockDown(datMeeting.FieldByName('Appointment_Start').AsDateTime < Date);
  end
  else
  begin
    ModifyControl(pnlAppointment,
      procedure (const AControl: TControl)
      begin
        AControl.Enabled := False;
      end
    );
    GetTours(FShowroomTourID);
  end;
  edtWalkIn.Enabled := False;
end;

procedure TfrmShowroomTourDEF.GetContacts(const aContractorID: integer);
begin
  datContacts.Close;
  datContacts.ParamByName('ContractorID').Value := aContractorID;
  datContacts.Open;
end;

procedure TfrmShowroomTourDEF.GetContactsList(const aContractorID: integer);
begin
  qryContactsList.Close;
  qryContactsList.ParamByName('ContractorID').Value := aContractorID;
  qryContactsList.Open;
end;

procedure TfrmShowroomTourDEF.GetContractorInfo(
  const aContractorID: integer);
begin
  qryContractorInfo.Close;
  qryContractorInfo.ParamByName('ContractorID').Value := aContractorID;
  qryContractorInfo.Open;
end;

function TfrmShowroomTourDEF.GetInvitedEmail(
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

function TfrmShowroomTourDEF.GetSenderEmail(const aUserID: String): String;
begin
  Result := '';
  qrySenderEmail.Close;
  qrySenderEmail.ParamByName('UserID').Value := aUserID;
  qrySenderEmail.Open;
  if qrySenderEmail.RecordCount = 1 then
    Result := qrySenderEmail.FieldByName('eMail').AsString;
  qrySenderEmail.Close;
end;

procedure TfrmShowroomTourDEF.GetTourAttendees(
  const aShowroomTourID: integer);
begin
  datTourAttendees.Close;
  datTourAttendees.ParamByName('ShowroomTourID').Value := aShowroomTourID;
  datTourAttendees.Open;
//  if datTourAttendees.RecordCount = 0 then datTourAttendees.Insert;
end;

procedure TfrmShowroomTourDEF.GetTourFollowUps(
  const aContractorID: integer);
begin
  datTourFollowUp.Close;
  datTourFollowUp.ParamByName('ContractorID').Value := aContractorID;
  datTourFollowUp.Open;
end;

procedure TfrmShowroomTourDEF.GetTours(const aShowroomTourID: integer);
begin
  datMeeting.Close;
  datMeeting.ParamByName('ShowroomTourID').Value := aShowroomTourID;
  datMeeting.Open;
end;

procedure TfrmShowroomTourDEF.grdAttendeesEnter(Sender: TObject);
begin
  if datMeeting.State in [dsEdit, dsInsert] then datMeeting.Post;
end;

procedure TfrmShowroomTourDEF.grdFollowUpEnter(Sender: TObject);
begin
  if (datMeeting.State in [dsEdit, dsInsert]) or (FShowroomTourID = -2) then
  begin
    MessageDlg('Please Post appointment before adding Follow-Ups.', mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmShowroomTourDEF.grdTourAttendeesEnter(Sender: TObject);
begin
  if (datMeeting.State in [dsEdit, dsInsert]) or (FShowroomTourID = -2) then
  begin
    MessageDlg('Please Post appointment before adding Attendees.', mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmShowroomTourDEF.lbNextAppointmentMouseEnter(Sender: TObject);
begin
  Screen.Cursor := crHandPoint
end;

procedure TfrmShowroomTourDEF.lbNextAppointmentMouseLeave(Sender: TObject);
begin
  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomTourDEF.LockDown(const aYes: boolean);
begin
  ModifyControl(pnlAppointment,
    procedure (const AControl: TControl)
    begin
      AControl.Enabled := not(aYes);
    end);
  edtLoggedInDate.Enabled := False;
  edtWalkIn.Enabled := False;

  pnlCustomer.Enabled := not(aYes);
  pnlContacts.Enabled := not(aYes);
  pnlAttendees.Enabled := not(aYes);
  btnCancelTour.Enabled := not(aYes);

  if (aYes) and not(btnAdmin.Enabled) then
    MessageDlg('This meeting has already happened.'+#13+#10+'Appointment info cannot be edited.', mtInformation, [mbOK], 0);
end;

procedure TfrmShowroomTourDEF.mCommentsExit(Sender: TObject);
begin
  if VarToStr(mComments.Text) = '' then
    mComments.Style.Color := $00B3B3FF
  else
    mComments.Style.Color := clWindow;
end;

procedure TfrmShowroomTourDEF.ModifyControl(const AControl: TControl;
  const ARef: TControlProc);
var
  i : Integer;
begin
  if AControl=nil then Exit;

  if AControl is TWinControl then
  begin
    for i := 0 to TWinControl(AControl).ControlCount - 1 do
      ModifyControl(TWinControl(AControl).Controls[i], ARef);
  end;
   ARef(AControl);
end;

procedure TfrmShowroomTourDEF.qryContractorInfoAfterOpen(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('BusinessFolderLink').AsString) > 0 then
  begin
    btnBusinessFolderLink.Enabled := True;
    btnBusinessFolderLink.Caption := 'Business Folder Link';
  end
  else
  begin
    btnBusinessFolderLink.Enabled := False;
    btnBusinessFolderLink.Caption := 'No Business Folder';
  end;
end;

procedure TfrmShowroomTourDEF.RequiredFields;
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

procedure TfrmShowroomTourDEF.GetMeeting(const aShowroomMeetingID: integer);
begin
  datMeeting.Close;
  datMeeting.ParamByName('ShowroomMeetingID').Value := aShowroomMeetingID;
  datMeeting.Open;
end;

procedure TfrmShowroomTourDEF.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmShowroomTourDEF.SetShowroomTourID(const Value: integer);
begin
  FShowroomTourID := Value;
end;

procedure TfrmShowroomTourDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmShowroomTourDEF.tvFollowUpCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if not(btnAdmin.Down) and (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
    (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmShowroomTourDEF.tvFollowUpColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmShowroomTourDEF.tvFollowUpDblClick(Sender: TObject);
var
  iRecordID : integer;
  sFollowupID: String;
  frmTourFollowupEdit : TfrmTourFollowupEdit;
begin
  if btnAdmin.Down then
  begin
    Screen.Cursor := crHourGlass;

    iRecordID := tvFollowUp.Controller.SelectedRecords[0].RecordIndex;
    sFollowupID := VarToStr(tvFollowUp.DataController.GetValue(iRecordID, tvFollowUpID.Index));

    frmTourFollowupEdit := TfrmTourFollowupEdit.Create(self);
    try
      frmTourFollowupEdit.FollowupID := StrToIntDef(sFollowupID,-2);
      frmTourFollowupEdit.ShowModal;
    finally
      frmTourFollowupEdit.Release;
    end;

    GetTourFollowUps(FContractorID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmShowroomTourDEF.tvFollowUpEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow := False;
end;

procedure TfrmShowroomTourDEF.tvFollowUpEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
