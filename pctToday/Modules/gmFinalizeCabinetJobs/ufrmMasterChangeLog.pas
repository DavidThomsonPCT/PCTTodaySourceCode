unit ufrmMasterChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,  cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxContainer, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxMemo, PCTPrint, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, cxHyperLinkEdit, cxLookAndFeelPainters, cxGroupBox,
  cxRadioGroup, ADODB, cxLookAndFeels, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.Actions, Vcl.ActnList, Vcl.AppEvnts, System.UITypes,
  dxUIAClasses;

type
  TfrmMasterChangeLog = class(TForm)
    JvCaptionPanel2: TJvCaptionPanel;
    grdChangelog: TcxGrid;
    tvChangelog: TcxGridDBTableView;
    lvChangelog: TcxGridLevel;
    tvChangelogJobID: TcxGridDBColumn;
    tvChangelogLogInDate: TcxGridDBColumn;
    tvChangelogLoggedInBy: TcxGridDBColumn;
    tvChangelogContact: TcxGridDBColumn;
    tvChangelogComment: TcxGridDBColumn;
    tvChangelogCommittedDelivery: TcxGridDBColumn;
    tvChangelogSiteReady: TcxGridDBColumn;
    tvChangelogMfgStart: TcxGridDBColumn;
    tvChangelogPlannedInstall: TcxGridDBColumn;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogCommit7: TcxGridDBColumn;
    tvChangelogSite7: TcxGridDBColumn;
    tvChangelogServices: TcxGridDBColumn;
    dsDates: TDataSource;
    tvChangelogNextFollowUp: TcxGridDBColumn;
    tvChangelogDeliveryStatus: TcxGridDBColumn;
    pnlCommentType: TPanel;
    gbCommentType: TcxRadioGroup;
    ActionList1: TActionList;
    datMasterHistory: TFDQuery;
    dsMasterHistory: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    qryDates: TFDQuery;
    spSendSQLEmail: TFDStoredProc;
    spUpdateDaysBetweenStart: TFDStoredProc;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    btnSendEmail: TButton;
    qryEmailJobData: TFDQuery;
    qryPaymentDueDate: TFDQuery;
    qryCustomerRepInfo: TFDQuery;
    qryMasterHistoryDefault: TFDQuery;
    datJobInfo: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure tvChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangelogPlannedInstallGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure tvChangelogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChanglogSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvChanglogMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvChanglogCommittedDeliveryPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvChanglogPlannedInstallPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    function VarNullToString(varValue: Variant):String ;
    procedure UpdateDates;
    procedure tvChanglogSiteReadyPropertiesGetDayState(Sender: TObject;
      ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
      var ABackgroundColor: TColor);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure btnSendEmailClick(Sender: TObject);
    procedure datMasterHistoryBeforePost(DataSet: TDataSet);
    procedure datMasterHistoryNewRecord(DataSet: TDataSet);
    procedure datMasterHistoryAfterPost(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    { Private declarations }
    procedure SendSQLEmail(aRecipients: String; aBody, aAttachments: TStringList; aSubject: String);
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmMasterChangeLog: TfrmMasterChangeLog;

implementation

uses udmFinalizeCabinetJobs;

{$R *.dfm}

procedure TfrmMasterChangeLog.acCancelExecute(Sender: TObject);
begin
  datMasterHistory.Cancel;
  Close;
end;

procedure TfrmMasterChangeLog.acSaveExecute(Sender: TObject);
begin
  if datMasterHistory.State in [dsEdit, dsInsert] then datMasterHistory.Post;
end;

procedure TfrmMasterChangeLog.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datMasterHistory.Active and (datMasterHistory.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMasterChangeLog.btnSendEmailClick(Sender: TObject);
var
  sRecipients,sSubject: String;
  slBody: TStringList;
begin
  Screen.Cursor := crSqlWait;
  qryEmailJobData.Close;
  qryEmailJobData.ParamByName('JobID').AsInteger := FJobID;
  qryEmailJobData.Open();
  if qryEmailJobData.RecordCount = 1 then
  begin
    if qryEmailJobData.FieldByName('Green_Folder_Completed').IsNull then
    begin
      MessageDlg('You must have a Green Folder Complete DDate '+#13+#10+
                 'before notifying the Sales Rep.', mtInformation, [mbOK], 0);
    end
    else
    begin
      sRecipients := 'GreenFolderCompleteNotificationCustom@precisioncabinets.com;';
      slBody := TStringList.Create;
      sSubject := 'Green Folder Complete Notification for Job # ' + qryEmailJobData.FieldByName('JobNumPart').AsString;
    end;

  end;
  //FIND PAYMENT DUE DATE
  qryPaymentDueDate.Close;
  qryPaymentDueDate.ParamByName('CommittedDelivery').AsDateTime;
  qryPaymentDueDate.Open();

    // Find email address of Sales Rep & Design Eng
  if qryEmailJobData.FieldByName('Sales_Initial').AsString = 'PD' then
  begin
    sRecipients := sRecipients + 'GreenFolderCompleteNotificationProduction@precisioncabinets.com;';
  end;

    // body
    with slBody do
    begin
      Add('<br>');
      Add('Automated System Message: Precision Cabinets<br>');
      Add('<br>');
      Add('Job # ' + qryEmailJobData.FieldByName('JobNumPart').AsString + '<br>');
      Add('Job Name: ' + qryEmailJobData.FieldByName('Job_Name').AsString + '<br>');
      Add('Job Location: ' + qryEmailJobData.FieldByName('Job_Location').AsString+'<br>');
      Add('<br>');
      Add('Your Committed Delivery Date is : ' + qryEmailJobData.FieldByName('Committed_Delivery_Date').AsString+'<br>');

      if qryEmailJobData.FieldByName('Part').AsString = 'Y' then
        Add('Your Planned Install Date is : ' + qryEmailJobData.FieldByName('Planned_Install_Date').AsString+'<br>');

      Add('<br>');
      Add('Reminder: The remaining balance of $'+qryEmailJobData.FieldByName('tr_CKatDel').AsString+ ' is due on ' +qryPaymentDueDate.FieldByName('CalendarDays').AsString+'<br>');
      Add('<br>');
      Add('I will be contacting you weekly to ensure we continue to have the latest information on your job<br>');
      Add('site progress. The earlier we know about changes to your schedule, the more flexibility we will<br>');
      Add('have to help you avoid costly delays.<br>');
      Add('<br>');
      Add('Between 7 and 10 days prior to delivery, our shipping department will contact you for site<br>');
      Add('specific information. We will coordinate delivery as well as installation dates.<br>');
      Add('<br>');
      Add('Please feel free to contact me or any of the following people for additional information.<br>');
      Add('<br>');
      Add('Please reference your Job number.<br>');
      Add('<br>');
      Add('Delivery and Installation:<br>');
      Add('Thomas Turner / Delivery Supervisor<br>');
      Add('Phone:  [925] 634-5552 ext.331<br>');
      Add('Mobile: [925] 250-4970<br>');
      Add('ThomasTurner@precisioncabinets.com<br>');
      Add('<br>');
      Add('Billing:<br>');
      Add('Brandie Smith / Accounts Receivable<br>');
      Add('Phone:  [925] 634-5552 ext.299<br>');
      Add('BrandieSmith@precisioncabinets.com<br>');
      Add('<br>');
      Add('Customer Service:<br>');

      qryCustomerRepInfo.Close;
      qryCustomerRepInfo.ParamByName('SalesRep').AsString := qryEmailJobData.FieldByName('Sales_Initial').AsString;
      qryCustomerRepInfo.Open();
      if qryCustomerRepinfo.RecordCount = 1 then
      begin
        Add(qryCustomerRepInfo.FieldByName('UserName').AsString + ' / Customer Service Rep<br>');
        Add('Phone:  [925] 240-4500<br>');
        Add(qryCustomerRepInfo.FieldByName('Email').AsString + ' ');
      end;
    end;  // with Body

  //attachments  NONE
  SendSQLEmail(sRecipients, slBody, Nil, sSubject);  // send email(slRecipients, slBody, slAttachments, sSubject);  // send email

  MessageDlg('Notification emails have been sent.', mtError, [mbOK], 0);

  qryPaymentDueDate.Close;
  qryEmailJobData.Close;
  qryCustomerRepInfo.Close;

  Screen.Cursor := crDefault;

  FreeAndNil(slBody);
end;

procedure TfrmMasterChangeLog.datMasterHistoryAfterPost(DataSet: TDataSet);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := FJobID;
  datJobInfo.Open();

  if datJobInfo.RecordCount = 1 then
  begin
    datJobInfo.Edit;
    if DataSet.FieldByName('Services').AsString = 'Delivery/Install' then
      datJobInfo.FieldByName('Install').AsString := 'Y'
    else
      datJobInfo.FieldByName('Install').AsString := 'N';

    datJobInfo.FieldByName('Services').AsString := DataSet.FieldByName('Services').AsString;
    datJobInfo.FieldByName('Committed_Delivery_Qualifier').AsString := DataSet.FieldByName('DeliveryStatus').AsString;

    if not(DataSet.FieldByName('CommittedDelivery').IsNull) then
      datJobInfo.FieldByName('Committed_Delivery_Date').AsDateTime := DataSet.FieldByName('CommittedDelivery').AsDateTime
    else
      datJobInfo.FieldByName('Committed_Delivery_Date').Clear;

    if not(DataSet.FieldByName('SiteReady').IsNull) then
      datJobInfo.FieldByName('Site_Ready_Date').AsDateTime := DataSet.FieldByName('SiteReady').AsDateTime
    else
      datJobInfo.FieldByName('Site_Ready_Date').Clear;

    if not(DataSet.FieldByName('MfgStart').IsNull) then
    begin
      datJobInfo.FieldByName('Mfg_Start').AsDateTime := DataSet.FieldByName('MfgStart').AsDateTime;
      datJobInfo.FieldByName('Eng_Start').AsDateTime := DataSet.FieldByName('MfgStart').AsDateTime;
    end
    else
    begin
      datJobInfo.FieldByName('Mfg_Start').Clear;
    end;

    if not(DataSet.FieldByName('PlannedInstall').IsNull) then
      datJobInfo.FieldByName('Planned_Install_Date').AsDateTime := DataSet.FieldByName('PlannedInstall').AsDateTime
    else
      datJobInfo.FieldByName('Planned_Install_Date').Clear;

    datJobInfo.Post;
  end;
end;

procedure TfrmMasterChangeLog.datMasterHistoryBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Services').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Services'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if (DataSet.FieldByName('Services').AsString = 'Delivery/Install') and (DataSet.FieldByName('PlannedInstall').IsNull) then
  begin
    MessageDlg('Please fill in the ''Planned Install'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Comment').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('DeliveryStatus').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Delivery Status'' field before posting a record.', mtError, [mbOK],0);
    Abort;
  end;

  if (DataSet.FieldByName('Services').AsString = 'Will Call') or (DataSet.FieldByName('Services').AsString = 'Delivery Only') then
    DataSet.FieldByName('PlannedInstall').Clear;
end;

procedure TfrmMasterChangeLog.datMasterHistoryNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LogInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('JobID').AsString := IntToStr(FJobID);

  qryMasterHistoryDefault.Close;
  qryMasterHistoryDefault.ParamByName('JobID').AsInteger := FJobID;
  qryMasterHistoryDefault.Open();
  if qryMasterHistoryDefault.RecordCount = 1 then
  begin
    DataSet.FieldByName('Services').AsString := qryMasterHistoryDefault.FieldByName('Services').AsString ;
    DataSet.FieldByName('SiteReady').AsDateTime := qryMasterHistoryDefault.FieldByName('SiteReady').AsDateTime;
    DataSet.FieldByName('MfgStart').AsDateTime := qryMasterHistoryDefault.FieldByName('MfgStart').AsDateTime;
    DataSet.FieldByName('CommittedDelivery').AsDateTime := qryMasterHistoryDefault.FieldByName('CommittedDelivery').AsDateTime;

    if (DataSet.FieldByName('Services').AsString = 'Will Call') or (DataSet.FieldByName('Services').AsString = 'Will Call') then
      DataSet.FieldByName('PlannedInstall').Clear
    else
    begin
      if not(qryMasterHistoryDefault.FieldByName('PlannedInstall').IsNull) then
        DataSet.FieldByName('PlannedInstall').AsDateTime := qryMasterHistoryDefault.FieldByName('PlannedInstall').AsDateTime;
    end;
  end;
  qryMasterHistoryDefault.Close;
end;

function TfrmMasterChangeLog.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmMasterChangeLog.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  datMasterHistory.Close;
  datMasterHistory.ParamByName('JobID').AsInteger := FJobID;
  datMasterHistory.Open();

  qryDates.Close;
  qryDates.Open;

  UpdateDates;
end;

procedure TfrmMasterChangeLog.UpdateDates;
begin
  //7 Weeks before Committed Delivery
  spUpdateDaysBetweenStart.ExecProc;
  //START AND COMMIT
end;

procedure TfrmMasterChangeLog.tvChangelogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmMasterChangeLog.tvChangelogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMasterChangeLog.tvChanglogCommittedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
begin
  inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      tvChangelog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      tvChangelog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      tvChangelog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      tvChangelog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
end;

procedure TfrmMasterChangeLog.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((tvChangelog.Controller.FocusedRowIndex = -1) and
      ((AItem <> tvChangelogLogInDate) and
        (AItem <> tvChangelogLoggedInBy)))
    then AAllow := True else AAllow := False;

  if ((tvChangelog.Controller.FocusedRowIndex = -1) and
      (tvChangelog.DataController.dataset.fieldvalues['Services'] = 'Delivery Only') and
        (AItem = tvChangelogPlannedInstall)) or
        ((tvChangelog.Controller.FocusedRowIndex = -1) and
          (tvChangelog.DataController.dataset.fieldvalues['Services'] = 'Will Call')) and
            (AItem = tvChangelogPlannedInstall)
  then AAllow := False;

end;

procedure TfrmMasterChangeLog.tvChangelogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmMasterChangeLog.tvChangelogPlannedInstallGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if (ARecordIndex = -1) and ((tvChangelog.DataController.GetValue(-1, tvChangelogServices.Index) = 'Delivery Only') or
  (tvChangelog.DataController.GetValue(-1, tvChangelogServices.Index) = 'Will Call')) then
  begin
    AText := '';
  end;
end;

procedure TfrmMasterChangeLog.tvChanglogPlannedInstallPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
begin
  inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      tvChangelog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      tvChangelog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      tvChangelog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      tvChangelog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
end;

procedure TfrmMasterChangeLog.tvChangelogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tvChangelog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmMasterChangeLog.tvChanglogSiteReadyPropertiesGetDayState(
  Sender: TObject; ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
  var ABackgroundColor: TColor);
begin
  inherited;
  qryDates.DisableControls;
  if qryDates.Locate('CalendarDays',ADate,[]) then
  begin
    if qryDates.FieldByName('ColorThis').AsString = 'Red' then ABackgroundColor := clRed;
    if qryDates.FieldByName('ColorThis').AsString = 'Yellow' then ABackgroundColor := clYellow;
    if qryDates.FieldByName('ColorThis').AsString = 'Purple' then ABackgroundColor := clLime;
  end;
  qryDates.EnableControls;
end;

procedure TfrmMasterChangeLog.tvChanglogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
begin
  inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      tvChangelog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      tvChangelog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      tvChangelog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      tvChangelog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
end;

procedure TfrmMasterChangeLog.tvChanglogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
begin
  inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      tvChangelog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      tvChangelog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      tvChangelog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      tvChangelog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      tvChangelog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChangelog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
end;

procedure TfrmMasterChangeLog.SendSQLEmail(aRecipients: String; aBody,
  aAttachments: TStringList; aSubject: String);
begin
  spSendSQLEmail.UnPrepare;
  spSendSQLEmail.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := aSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := aRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := aBody.Text;
  spSendSQLEmail.Prepare;
  spSendSQLEmail.ExecProc;
end;

end.
