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

uses udmSampleDoors;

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
    DataSet.FieldByName('PlannedInstall').AsDateTime := qryMasterHistoryDefault.FieldByName('PlannedInstall').AsDateTime;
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
