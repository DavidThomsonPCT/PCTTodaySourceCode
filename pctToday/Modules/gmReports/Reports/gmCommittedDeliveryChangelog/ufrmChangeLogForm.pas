unit ufrmChangeLogForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, upctsecureform, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxLabel,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxCalendar, cxMemo, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxCheckBox,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Vcl.AppEvnts, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, System.UItypes;

type
  TfrmChangeLogForm = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    edContractor: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    lblLFSizeFinal: TcxLabel;
    edLFSizeFinal: TcxDBTextEdit;
    pnlDates: TJvCaptionPanel;
    grdDetails: TcxGrid;
    tvDetails: TcxGridDBTableView;
    tvDetailsID: TcxGridDBColumn;
    tvDetailsJobID: TcxGridDBColumn;
    tvDetailsLogInDate: TcxGridDBColumn;
    tvDetailsLoggedInBy: TcxGridDBColumn;
    tvDetailsContact: TcxGridDBColumn;
    tvDetailsSiteReady: TcxGridDBColumn;
    tvDetailsCommittedDelivery: TcxGridDBColumn;
    tvDetailsPlannedInstall: TcxGridDBColumn;
    tvDetailsComment: TcxGridDBColumn;
    lvDetails: TcxGridLevel;
    tvDetailsMfgStart: TcxGridDBColumn;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    cbCalc: TcxCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure tvDetailsSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvDetailsMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvDetailsCommittedDeliveryPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvDetailsPlannedInstallPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvDetailsSiteReadyGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure tvDetailsMfgStartGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure tvDetailsCommittedDeliveryGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure tvDetailsPlannedInstallGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure btnCancelClick(Sender: TObject);
    procedure tvDetailsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvDetailsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvDetailsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvDetailsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvDetailsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDetailsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    sJobNum, sPart, sDelivery, sInstall, sSite, sStart, sNewDelivery, sNewInstall, sNewSite, sNewStart : String;
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmChangeLogForm: TfrmChangeLogForm;

implementation

uses udmCommittedDeliveryChangeLog, ufrmCommittedDeliveryChangeLog, uGasBinder;

{$R *.dfm}

procedure TfrmChangeLogForm.btnCancelClick(Sender: TObject);
begin
  dmCommittedDeliveryChangeLog.qryMaster.Cancel;
end;

procedure TfrmChangeLogForm.btnPostClick(Sender: TObject);
begin
  Toolbar1.SetFocus;

  //CHECK REQUIRED FIELDS
  with dmCommittedDeliveryChangeLog.qryMaster do
  begin
    if (State = dsInsert) or (State = dsEdit) then
    begin
      with tvDetails.DataController do
      begin
        if VarToStr(GetValue(-1, tvDetailsComment.Index)) = '' then
        begin
        MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK],0);
        exit;
        end
        else
        if VarToStr(GetValue(-1, tvDetailsContact.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end;
      end;
     end;

    //POST CHANGE LOG
    with dmCommittedDeliveryChangeLog.qryMaster do
    begin
      Edit;
      FieldValues['LogInDate']      := Now;
      FieldValues['LoggedInBy']     := gasBinder.UserID;
      FieldValues['JobID']          := FJobID;
      FieldValues['Contact']        := tvDetailsContact.DataBinding.Field.Value;
      FieldValues['Comment']        := tvDetailsComment.DataBinding.Field.Value;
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

      if ((sNewSite = '') AND (sSite <> '')) then
      begin
        FieldValues['SiteReady'] := sSite;
        sNewSite := sSite;
      end
      else
      if (sNewSite <> '') then
      begin
        FieldValues['SiteReady'] := sNewSite;
        sSite := sNewSite;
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
      Post;
    end;    // with
  end;

//  with dmCommittedDeliveryChangeLog.qryInstall do
  with datJobInfo do
  begin
    Edit;
    if ((sNewDelivery = '') AND (sDelivery <> '')) then
    begin
      FieldValues['Committed_Delivery_Date'] := sDelivery;
    end
    else
    if (sNewDelivery <> '') then
    begin
      FieldValues['Committed_Delivery_Date'] := sNewDelivery;
    end;

    if ((sNewInstall = '') AND (sInstall <> '')) then
    begin
      FieldValues['Planned_Install_Date'] := sInstall;
    end
    else
    if (sNewInstall <> '') then
    begin
      FieldValues['Planned_Install_Date'] := sNewInstall;
    end;

    if ((sNewSite = '') AND (sSite <> '')) then
    begin
      FieldValues['Site_Ready_Date'] := sSite;
    end
    else
    if (sNewSite <> '') then
    begin
      FieldValues['Site_Ready_Date'] := sNewSite;
    end;

    if ((sNewStart = '') AND (sStart <> '')) then
    begin
      FieldValues['Mfg_Start'] := sStart;
    end
    else
      if (sNewStart <> '') then
      begin
        FieldValues['Mfg_Start'] := sNewStart;
      end;
      Post;
  end;

  Self.Close;
end;

procedure TfrmChangeLogForm.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;
  
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;

//  with dmCommittedDeliveryChangeLog.qryInstall do
//  begin
//    Close;
//    sql.Clear;
//    sql.add('SELECT * ');
//    sql.add('FROM DataEntryView WHERE ID = ' + IntToStr(FJobID) + ' ');
//    Open;
//  end;

  with dmCommittedDeliveryChangeLog.qryMaster do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM ChangeLog_Master WHERE JobID = '+IntToStr(FJobID)+' ORDER By LogInDate DESC ');
      Open;
    end;
end;

procedure TfrmChangeLogForm.tvDetailsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmChangeLogForm.tvDetailsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangeLogForm.tvDetailsCommittedDeliveryGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if ((ARecordIndex = -1) AND( AText = '') AND (sDelivery <> '')) then AText := sDelivery;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewDelivery <> '')) then AText := sNewDelivery;
end;

procedure TfrmChangeLogForm.tvDetailsCommittedDeliveryPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  sNewDelivery := DisplayValue;
end;

procedure TfrmChangeLogForm.tvDetailsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if ((tvDetails.Controller.FocusedRowIndex = -1) and
       ((AItem <> tvDetailsLogInDate) and
         (AItem <> tvDetailsLoggedInBy))) then
    AAllow := True else AAllow := False;
end;

procedure TfrmChangeLogForm.tvDetailsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogForm.tvDetailsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvDetails.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogForm.tvDetailsMfgStartGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if ((ARecordIndex = -1) AND( AText = '') AND (sStart <> '')) then AText := sStart;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewStart <> '')) then AText := sNewStart;
end;

procedure TfrmChangeLogForm.tvDetailsMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  sNewStart := DisplayValue;
end;

procedure TfrmChangeLogForm.tvDetailsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if tvDetails.Controller.FocusedRowIndex = -1 then
  begin
    btnPost.Enabled := True;
    btnCancel.Enabled := True;

    with dmCommittedDeliveryChangeLog.qryMaster do
    begin
      Edit;
      FieldValues['LogInDate'] := Now;
      FieldValues['LoggedInBy']:= gasBinder.UserID;

      if ((sNewSite = '') AND (sSite <> '')) then FieldValues['SiteReady'] := sSite;
      if (sNewSite <> '') then FieldValues['SiteReady'] := sNewSite;

      if ((sNewStart = '') AND (sStart <> '')) then FieldValues['MfgStart'] := sStart;
      if (sNewStart <> '') then FieldValues['MfgStart'] := sNewStart;

      if ((sNewDelivery = '') AND (sDelivery <> '')) then FieldValues['CommittedDelivery'] := sDelivery;
      if (sNewDelivery <> '') then FieldValues['CommittedDelivery'] := sNewDelivery;

      if ((sNewInstall = '') AND (sInstall <> '')) then FieldValues['PlannedInstall'] := sInstall;
      if (sNewInstall <> '') then FieldValues['PlannedInstall'] := sNewInstall;
    end;
  end;
end;

procedure TfrmChangeLogForm.tvDetailsPlannedInstallGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if ((ARecordIndex = -1) AND( AText = '') AND (sInstall <> '')) then AText := sInstall;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewInstall <> '')) then AText := sNewInstall;
end;

procedure TfrmChangeLogForm.tvDetailsPlannedInstallPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  sNewInstall := DisplayValue;
end;

procedure TfrmChangeLogForm.tvDetailsSiteReadyGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if ((ARecordIndex = -1) AND( AText = '') AND (sSite <> '')) then AText := sSite;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewSite <> '')) then AText := sNewSite;
end;

procedure TfrmChangeLogForm.tvDetailsSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  sCalcSite, sCalcMfg, sCalcInst : String;
begin
  sNewSite := DisplayValue;

  //CALCULATE DATES?
  if cbCalc.Checked then begin
  //SITE AND DELIVERY = MATCHES
  sCalcSite := DisplayValue;
  //GET PLANNED INSTALL DATE (SITE + 1)
    with dmCommittedDeliveryChangeLog.qrySearch do begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(1) CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays > '''+sCalcSite+''')) ');
      Open;
      sCalcInst := FieldValues['CalendarDays'];
      end;
  //GET MFG START (SITE - 7)
    with dmCommittedDeliveryChangeLog.qrySearch do begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(7) CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays < '''+sCalcSite+''')) ORDER BY CalendarDays DESC ');
      Open;
      Last;
      sCalcMfg := FieldValues['CalendarDays'];
      end;

  tvDetails.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;  //SITE
  tvDetails.DataController.DataSet.FieldValues['CommittedDelivery'] := DisplayValue; //DELIVERY
  tvDetails.DataController.DataSet.FieldValues['PlannedInstall'] := sCalcInst; //INSTALL
  tvDetails.DataController.DataSet.FieldValues['MfgStart'] := sCalcMfg; //MFG

  sNewSite    := DisplayValue;
  sNewStart   := sCalcMfg;
  sNewDelivery:= DisplayValue;
  sNewInstall := sCalcInst;
  end;
end;

end.
