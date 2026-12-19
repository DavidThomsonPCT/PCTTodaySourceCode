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
  dxPSCore, dxPScxCommon, cxHyperLinkEdit,
  cxLookAndFeelPainters, cxGroupBox, cxRadioGroup, ADODB, cxLookAndFeels,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmMasterChangeLog = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel2: TJvCaptionPanel;
    grdChanglog: TcxGrid;
    tvChanglog: TcxGridDBTableView;
    lvChanglog: TcxGridLevel;
    tvChanglogJobID: TcxGridDBColumn;
    tvChanglogLogInDate: TcxGridDBColumn;
    tvChanglogLoggedInBy: TcxGridDBColumn;
    tvChanglogContact: TcxGridDBColumn;
    tvChanglogComment: TcxGridDBColumn;
    tvChanglogCommittedDelivery: TcxGridDBColumn;
    tvChanglogSiteReady: TcxGridDBColumn;
    tvChanglogMfgStart: TcxGridDBColumn;
    tvChanglogPlannedInstall: TcxGridDBColumn;
    tvChanglogID: TcxGridDBColumn;
    tvChanglogCommit7: TcxGridDBColumn;
    tvChanglogSite7: TcxGridDBColumn;
    tvChanglogServices: TcxGridDBColumn;
    spUpdateDaysBetweenStart: TADOStoredProc;
    adodsDates: TADODataSet;
    dsDates: TDataSource;
    spSendSQLEmail: TADOStoredProc;
    btnSendEmail: TToolButton;
    tvChanglogNextFollowUp: TcxGridDBColumn;
    tvChanglogDeliveryStatus: TcxGridDBColumn;
    pnlCommentType: TPanel;
    gbCommentType: TcxRadioGroup;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvChanglogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPostClick(Sender: TObject);
    procedure tvChanglogCommittedDeliveryGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure tvChanglogSiteReadyGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure tvChanglogPlannedInstallGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure tvChanglogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChanglogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChanglogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChanglogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChanglogLogInDateGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure tvChanglogLoggedInByGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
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
    procedure edLotNumPropertiesEditValueChanged(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edOrderPropertiesEditValueChanged(Sender: TObject);
    procedure tvChanglogMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvChanglogServicesPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvChanglogServicesGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
      var AText: string);
    procedure tvChanglogSiteReadyPropertiesGetDayState(Sender: TObject;
      ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
      var ABackgroundColor: TColor);
    procedure btnSendEmailClick(Sender: TObject);
    procedure tvChanglogDeliveryStatusPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sReady, sStart, sDelivery, sInstall, sJobNumFull, sNewDelivery, sNewInstall, sNewStart, sNewReady, sServices, sDeliveryStatus : String;

    procedure SendSQLEmail(sRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);

  end;

var
  frmMasterChangeLog: TfrmMasterChangeLog;

implementation
uses ufrmJobDataEntry, udmJobDataEntry, uGasBinder, udmGasBinder;

{$R *.dfm}

procedure TfrmMasterChangeLog.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmJobDataEntry.qryMasterHistory.Cancel;
end;

procedure TfrmMasterChangeLog.btnPostClick(Sender: TObject);
var
  sSQL : String;
  dNullDate : Tdate;
begin
  inherited;
  Toolbar1.SetFocus;

  //CHECK REQUIRED FIELDS
  with dmJobDataEntry.qryMasterHistory do
  begin
    if (State = dsInsert) or (State = dsEdit) then
    begin
      with tvChanglog.DataController do
      begin
        if tvChanglog.DataController.DataSet.FieldValues['Services'] = '' then
        begin
          MessageDlg('Please fill in the ''Services'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end;

        if (sServices = 'Delivery/Install') and (tvChanglog.DataController.DataSet.FieldValues['PlannedInstall'] = NULL) then
        begin
          MessageDlg('Please fill in the ''Planned Install'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end;

        if VarToStr(GetValue(-1, tvChanglogComment.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end
        else
        if VarToStr(GetValue(-1, tvChanglogContact.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end;

        if VarToStr(GetValue(-1, tvChanglogDeliveryStatus.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Delivery Status'' field before posting a record.', mtError, [mbOK],0);
          exit;
        end;

        with dmJobDataEntry.qryMasterHistory do
        begin
          Edit;
          FieldValues['LogInDate']      := Now;
          FieldValues['LoggedInBy']     := gasBinder.UserID;
          FieldValues['JobID']          := sJobID;
          FieldValues['Contact']        := tvChanglogContact.DataBinding.Field.Value;
          FieldValues['Comment']        := tvChanglogComment.DataBinding.Field.Value;

          if ((sNewDelivery = '') AND (sDelivery <> '')) then
          begin
            FieldValues['CommittedDelivery'] := sDelivery;
            sNewDelivery := sDelivery;
          end
          else
          if (sNewDelivery <> '') then
          begin
            FieldValues['CommittedDelivery'] := sNewDelivery;
            sDelivery := sNewDelivery;
          end;

          if ((sNewReady = '') AND (sReady <> '')) then
          begin
            FieldValues['SiteReady'] := sReady;
            sNewReady := sReady;
          end
          else
          if (sNewReady <> '') then
          begin
            FieldValues['SiteReady'] := sNewReady;
            sReady := sNewReady;
          end;
          if ((sNewStart = '') AND (sStart <> '')) then
          begin
            FieldValues['MfgStart'] := sStart;
            sNewStart := sStart;
          end
          else
          if (sNewStart <> '') then
          begin
            FieldValues['MfgStart'] := sNewStart;
            sStart := sNewStart;
          end;

          if sServices = 'Delivery/Install' then
          begin
            if ((sNewInstall = '') AND (sInstall <> '')) then
            begin
              FieldValues['PlannedInstall'] := sInstall;
              sNewInstall := sInstall;
            end
            else
            if (sNewInstall <> '') then
            begin
              FieldValues['PlannedInstall'] := sNewInstall;
              sInstall := sNewInstall;
            end;
          end
          else
          FieldValues['PlannedInstall'] := NULL;
          Post;
        end;    // with

        //POST MAIN GRID INFO
        with dmJobDataEntry.qryPCJobData do
        begin
          Edit;

          //update old installed field -- referenced in too many apps to remove right now.
          if FieldValues['Services'] = 'Delivery/Install' then
            FieldValues['Installed'] := 'Y' else FieldValues['Installed'] := 'N';

          FieldValues['Services'] := VarNullToString(sServices);

          FieldValues['Committed_Delivery_Qualifier'] := sDeliveryStatus;

          if ((sNewDelivery = '') AND (sDelivery <> '')) then
          begin
            FieldValues['Committed_Delivery_Date'] := sDelivery;
            sNewDelivery := sDelivery;
          end
          else
          if (sNewDelivery <> '') then
          begin
            FieldValues['Committed_Delivery_Date'] := sNewDelivery;
            sDelivery := sNewDelivery;
          end;
          if ((sNewReady = '') AND (sReady <> '')) then
          begin
            FieldValues['Site_Ready_Date'] := sReady;
            sNewReady := sReady;
          end
          else
          if (sNewReady <> '') then
          begin
            FieldValues['Site_Ready_Date'] := sNewReady;
            sReady := sNewReady;
          end;
          if ((sNewStart = '') AND (sStart <> '')) then
          begin
            FieldValues['Mfg_Start'] := sStart;
            sNewStart := sStart;
          end
          else
          if (sNewStart <> '') then
          begin
            sSQL := 'UPDATE PCJobData SET Eng_Start = '''+sNewStart+''' WHERE ID = '''+sJobID+''' AND Eng_Start IS NULL ';
            dmJobDataEntry.ADOCommand1.CommandText := sSQL;
            dmJobDataEntry.ADOCommand1.Execute;
            sSQL := 'UPDATE PCJobData SET Eng_Start = '''+sNewStart+''' WHERE ID = '''+sJobID+''' AND Eng_Start = Mfg_Start ';
            dmJobDataEntry.ADOCommand1.CommandText := sSQL;
            dmJobDataEntry.ADOCommand1.Execute;
            FieldValues['Mfg_Start'] := sNewStart;
            sStart := sNewStart;
          end;

          if (sServices <> 'Delivery/Install') then
            FieldValues['Planned_Install_Date'] := NULL
          else
          begin
            if ((sNewInstall = '') AND (sInstall <> '')) then
            begin
              sNewInstall := sInstall;
            end
            else
            if (sNewInstall <> '') then
            begin
              FieldValues['Planned_Install_Date'] := sNewInstall;
              sInstall := sNewInstall;
            end;
          end;

          Post;
        end;

        UpdateDates;

        with dmJobDataEntry.qryMasterHistory do
        begin
          Close;
          Open;
        end;

      end;
    end;
  end;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  Toolbar1.SetFocus;
end;


function TfrmMasterChangeLog.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmMasterChangeLog.edLotNumPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmMasterChangeLog.edOrderPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmMasterChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '1.0k';
  inherited;

end;

procedure TfrmMasterChangeLog.FormShow(Sender: TObject);
var sSql1 : String;
begin
  inherited;
  Toolbar1.SetFocus;


  with dmJobDataEntry.qryMasterHistory do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ChangeLog_Master WHERE JobID = '''+sJobID+''' ORDER By LogInDate DESC ');
    Open;
  end;
  adodsDates.Close;
  adodsDates.Open;
  UpdateDates;
end;

procedure TfrmMasterChangeLog.UpdateDates;
var sSql1, sCount : String;
begin
  //7 Weeks before Committed Delivery
  spUpdateDaysBetweenStart.ExecProc;
  //START AND COMMIT
end;

procedure TfrmMasterChangeLog.tvChanglogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmMasterChangeLog.tvChanglogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMasterChangeLog.tvChanglogCommittedDeliveryGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sDelivery <> '')) then AText := sDelivery;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewDelivery <> '')) then AText := sNewDelivery;
end;

procedure TfrmMasterChangeLog.tvChanglogCommittedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var ChosenItem : Variant;
  begin
  inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      tvChanglog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      tvChanglog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      tvChanglog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      tvChanglog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewDelivery := DisplayValue;
end;

procedure TfrmMasterChangeLog.tvChanglogDeliveryStatusPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sDeliveryStatus := DisplayValue;
end;

procedure TfrmMasterChangeLog.tvChanglogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((tvChanglog.Controller.FocusedRowIndex = -1) AND ((AItem <> tvChanglogLogInDate) AND (AItem <> tvChanglogLoggedInBy)))
    then AAllow := True else AAllow := False;

  if ((tvChanglog.Controller.FocusedRowIndex = -1) AND (tvChanglog.DataController.dataset.fieldvalues['Services'] = 'Delivery Only') AND (AItem = tvChanglogPlannedInstall))
  or ((tvChanglog.Controller.FocusedRowIndex = -1) AND (tvChanglog.DataController.dataset.fieldvalues['Services'] = 'Will Call')) AND (AItem = tvChanglogPlannedInstall)
  then AAllow := False;

end;

procedure TfrmMasterChangeLog.tvChanglogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;                                                                        
end;

procedure TfrmMasterChangeLog.tvChanglogPlannedInstallGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;

//  AText := '';
  if (ARecordIndex = -1) and ((tvChanglog.DataController.GetValue(-1, tvChanglogServices.Index) = 'Delivery Only') or
  (tvChanglog.DataController.GetValue(-1, tvChanglogServices.Index) = 'Will Call'))  then begin
  AText := '';
  sInstall := '';
  sNewInstall := '';
  end;

  if ((ARecordIndex = -1) AND( AText = '') AND (sInstall <> '')) then AText := sInstall;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewInstall <> '')) then AText := sNewInstall;

end;

procedure TfrmMasterChangeLog.tvChanglogPlannedInstallPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var ChosenItem : Variant;
  begin
  inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      tvChanglog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      tvChanglog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      tvChanglog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      tvChanglog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewInstall := DisplayValue;
end;

procedure TfrmMasterChangeLog.tvChanglogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tvChanglog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmMasterChangeLog.tvChanglogLoggedInByGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if (ARecordIndex = -1) then AText := gasBinder.UserID;
end;

procedure TfrmMasterChangeLog.tvChanglogLogInDateGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if (ARecordIndex = -1) then AText := DateToStr(Now);
  
end;

procedure TfrmMasterChangeLog.tvChanglogServicesGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer;
  var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sServices <> '')) then AText := sServices;
end;

procedure TfrmMasterChangeLog.tvChanglogServicesPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sServices := DisplayValue;
end;

procedure TfrmMasterChangeLog.tvChanglogSiteReadyGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sReady <> '')) then AText := sReady;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewReady <> '')) then AText := sNewReady;
end;

procedure TfrmMasterChangeLog.tvChanglogSiteReadyPropertiesGetDayState(
  Sender: TObject; ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
  var ABackgroundColor: TColor);
begin
  inherited;
  adodsDates.DisableControls;
  if adodsDates.Locate('CalendarDays',ADate,[]) then
  begin
    //if adodsDates.FieldByName('WorkDay').AsInteger = 0 then
//     ABackgroundColor := clInactiveCaption;

    if adodsDates.FieldByName('ColorThis').AsString = 'Red' then
     ABackgroundColor := clRed;
    if adodsDates.FieldByName('ColorThis').AsString = 'Yellow' then
     ABackgroundColor := clYellow;
    if adodsDates.FieldByName('ColorThis').AsString = 'Purple' then
     ABackgroundColor := clLime;

  end;
  adodsDates.EnableControls;
end;

procedure TfrmMasterChangeLog.tvChanglogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var ChosenItem : Variant;
  begin
  inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      tvChanglog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1: 
      begin
      tvChanglog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      tvChanglog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      tvChanglog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewReady := DisplayValue;
end;

procedure TfrmMasterChangeLog.tvChanglogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var ChosenItem : Variant;
  begin
  inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      tvChanglog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1: 
      begin
      tvChanglog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      tvChanglog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      tvChanglog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      tvChanglog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      tvChanglog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewStart := DisplayValue;
end;

procedure TfrmMasterChangeLog.tvChanglogMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;

  if tvChanglog.Controller.FocusedRowIndex = -1 then begin

  frmMasterChangeLog.btnPost.Enabled := True;
  frmMasterChangeLog.btnCancel.Enabled := True;

  with dmJobDataEntry.qryMasterHistory do begin
    Edit;
    FieldValues['LogInDate'] := Now;
    FieldValues['LoggedInBy']:= gasBinder.UserID;

    if ((sNewReady = '') AND (sReady <> '')) then FieldValues['SiteReady'] := sReady;
    if (sNewReady <> '') then FieldValues['SiteReady'] := sNewReady;

    if ((sNewStart = '') AND (sStart <> '')) then FieldValues['MfgStart'] := sStart;
    if (sNewStart <> '') then FieldValues['MfgStart'] := sNewStart;

    if ((sNewDelivery = '') AND (sDelivery <> '')) then FieldValues['CommittedDelivery'] := sDelivery;
    if (sNewDelivery <> '') then FieldValues['CommittedDelivery'] := sNewDelivery;

    if ((sNewInstall = '') AND (sInstall <> '') AND (sServices = 'Delivery/Install')) then FieldValues['PlannedInstall'] := sInstall;
    if (sNewInstall <> '') AND (sServices = 'Delivery/Install') then FieldValues['PlannedInstall'] := sNewInstall;

    if (sServices <> '') then FieldValues['Services'] := sServices;

    end;
  end;
end;


procedure TfrmMasterChangeLog.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
//  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmMasterChangeLog.btnSendEmailClick(Sender: TObject);
var
  sRecipients: String;
  slBody, slAttachments:TStringList;
  sSubject, sSql1, sGreenFolderComplete, sSalesRep, sSalesInitial, sJobName: String;
  sCustomerExpected, sSiteReady, sCommittedDelivery, sPlannedInstall, sJobLocation, sCOD : String;
  sPaymentDue, sCustomerRep, sEmail, sJobnum, sPart : String;
begin

  with dmJobDataEntry.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM pcjobdata WHERE ID = '+sJobID+' ');
    Open;

    sPlannedInstall       := FieldByName('Planned_Install_Date').AsString;
    sCommittedDelivery    := FieldByName('Committed_Delivery_Date').AsString;
    sSiteReady            := FieldByName('Site_Ready_Date').AsString;
    sCustomerExpected     := FieldByName('Customer_Expected_Delivery').AsString;
    sGreenFolderComplete  := FieldByName('Green_Folder_Completed').AsString;
    sSalesInitial         := FieldByName('Sales_Initial').AsString;
    sJobName              := FieldByName('Job_Name').AsString;
    sJobLocation          := FieldByName('Job_Location').AsString;
    sCOD                  := FieldByName('tr_CKatDel').AsString;
    sJobNum               := FieldByName('JobNum').AsString;
    sPart                 := FieldByName('Part').AsString;
      sRecipients := 'GreenFolderCompleteNotificationCustom@precisioncabinets.com;';

    if sPart <> '' then
    sJobNumFull := sJobNum + '-' + sPart
    else
    sJobNumFull:= sJobNum;

    slBody        := TSTringList.Create;
    sSubject      := 'Green Folder Complete Notification for Job # ' + sJobNumFull;
  end;

  if dmJobDataEntry.qrySearch.FieldByName('Green_Folder_Completed').AsString = '' then
  begin
    MessageDlg('You must have a green folder complete date '+#13+#10+
               'before notifying the Sales Rep.', mtInformation, [mbOK], 0);
    Exit;
  end;

  screen.cursor := crSqlWait;



  //FIND PAYMENT DUE DATE
  with dmJobDataEntry.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP (5) CalendarDays FROM Calendar WHERE (CalendarDays < '''+sCommittedDelivery+''') ');
    sql.Add(' AND (OfficeWorkdays LIKE ''Workday'') ORDER BY CalendarDays DESC ');
    Open;
    Last;
    sPaymentDue := FieldValues['CalendarDays'];
  end;

    // Find email address of Sales Rep & Design Eng
    with dmgasBinder.qrySearch do
    begin
      sql.Clear;
      sql.Add('Select * from Users where (UserInitials = '''+sSalesInitial+''') ');
      Open;
      sSalesRep := VarToStr(FieldValues['FullName']);
      if sSalesInitial = 'PD' then
      begin
        sSalesRep := 'The Production Dept.';
        sRecipients := sRecipients + 'GreenFolderCompleteNotificationProduction@precisioncabinets.com;';
//          'paultaylor@precisioncabinets.com;'+
//          'ginakemp@precisioncabinets.com;'+
//          'mariachavez@precisioncabinets.com;'+
//          'kristingallego@precisioncabinets.com;'+
//          'mitchelltaylor@precisioncabinets.com;'+
//          'michellewebb@precisioncabinets.com;'+
//          'jimbutler@precisioncabinets.com;'+
//          'karinvalencia@precisioncabinets.com;';
      end;
    end;

    // body
    with slBody do
    begin
      Add('<br>');
      Add('Automated System Message: Precision Cabinets<br>');
      Add('<br>');
      Add('Job # ' + sJobNumFull + '<br>');
      Add('Job Name: ' + sJobName + '<br>');
      Add('Job Location: ' + sJobLocation+'<br>');
      Add('<br>');
      Add('Your Committed Delivery Date is : ' + sCommittedDelivery+'<br>');

      if dmJobDataEntry.qryPCJobData.FieldValues['Installed'] = 'Y' then
        Add('Your Planned Install Date is : ' + sPlannedInstall+'<br>');

      Add('<br>');
      Add('Reminder: The remaining balance of $'+sCOD+ ' is due on ' + sPaymentDue+'<br>');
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

      if dmJobDataEntry.GetCustomerRepInfo(sSalesInitial, sCustomerRep, sEmail) then
      begin
        Add(sCustomerRep + ' / Customer Service Rep<br>');
        Add('Phone:  [925] 240-4500<br>');
        Add(sEmail + ' ');
      end;
    end;  // with Body

  //attachments  NONE
  SendSQLEmail(sRecipients, slBody, Nil, sSubject);  // send email(slRecipients, slBody, slAttachments, sSubject);  // send email

  MessageDlg('Notification emails have been sent.', mtError, [mbOK], 0);

  Screen.Cursor := crDefault;

  FreeAndNil(slBody);
  end;

end.
