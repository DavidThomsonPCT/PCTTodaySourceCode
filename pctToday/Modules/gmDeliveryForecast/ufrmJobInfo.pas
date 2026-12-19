unit ufrmJobInfo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxContainer, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxMemo, PCTPrint, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, cxHyperLinkEdit, System.UITypes,
  cxLookAndFeelPainters, cxGroupBox, cxRadioGroup, cxCheckBox, ADODB,
  cxLookAndFeels, cxNavigator, dxDateRanges, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  cxCurrencyEdit, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts;

type
  TfrmJobInfo = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    cxGrid3: TcxGrid;
    gvMasterChangeLog: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    gvMasterChangeLogJobID: TcxGridDBColumn;
    gvMasterChangeLogLogInDate: TcxGridDBColumn;
    gvMasterChangeLogLoggedInBy: TcxGridDBColumn;
    gvMasterChangeLogContact: TcxGridDBColumn;
    gvMasterChangeLogComment: TcxGridDBColumn;
    gvMasterChangeLogCommittedDelivery: TcxGridDBColumn;
    gvMasterChangeLogSiteReady: TcxGridDBColumn;
    gvMasterChangeLogMfgStart: TcxGridDBColumn;
    gvMasterChangeLogPlannedInstall: TcxGridDBColumn;
    gvMasterChangeLogID: TcxGridDBColumn;
    gvMasterChangeLogCommit7: TcxGridDBColumn;
    gvMasterChangeLogSite7: TcxGridDBColumn;
    PCTPrint1: TPCTPrint;
    ToolButton2: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    Label2: TLabel;
    edOrder: TcxDBTextEdit;
    Label15: TLabel;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    memDeliveryComments: TcxDBMemo;
    Label9: TLabel;
    cxLabel3: TcxLabel;
    edEngStart: TcxDBDateEdit;
    qryMasterHistory: TADOQuery;
    dsMasterHistory: TDataSource;
    dsShopHours: TDataSource;
    qryShopHours: TADOQuery;
    ADOCommand1: TADOCommand;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    dsSearch2: TDataSource;
    qrySearch2: TADOQuery;
    qryJobSuper: TADOQuery;
    dsJobSuper: TDataSource;
    dsContractor: TDataSource;
    qryContractor: TADOQuery;
    cxDBDateEdit1: TcxDBDateEdit;
    lblOriginalCommit: TcxLabel;
    gvMasterChangeLogNextFollowUp: TcxGridDBColumn;
    gvMasterChangeLogDeliveryStatus: TcxGridDBColumn;
    dsInstallServices: TDataSource;
    qryInstallServices: TADOQuery;
    pnlMiddleBit: TPanel;
    pnlScheduling: TJvCaptionPanel;
    Label3: TLabel;
    Label1: TLabel;
    lblPlannedInstallDate: TcxLabel;
    edPlannedInstallDate: TcxDBDateEdit;
    lblSiteReadyDate: TcxLabel;
    lblCommittedDeliveryDate: TcxLabel;
    lblComments: TcxLabel;
    memoComments: TcxDBMemo;
    memoDelivery: TcxDBMemo;
    lblDeliveryComments: TcxLabel;
    lblDriver: TcxLabel;
    edDriver: TcxDBTextEdit;
    lblShipped: TcxLabel;
    edShipped: TcxDBDateEdit;
    edSiteReady: TcxDBDateEdit;
    edCommittedDelivery: TcxDBDateEdit;
    cxGrid2: TcxGrid;
    gvJobSuper: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxGrid4: TcxGrid;
    gvContractor: TcxGridDBTableView;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    cxLabel1: TcxLabel;
    edCommittedINstall: TcxDBDateEdit;
    rgPreSched: TcxDBRadioGroup;
    pnlServices: TJvCaptionPanel;
    cbInstallFinishedFloor: TcxDBCheckBox;
    cbTrashPickup: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
    edtShopHours: TcxDBCurrencyEdit;
    memPreSched: TcxDBMemo;
    Panel1: TPanel;
    gbCommentType: TcxRadioGroup;
    GroupBox1: TGroupBox;
    cbCalc: TcxCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvMasterChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPostClick(Sender: TObject);
    procedure gvMasterChangeLogCommittedDeliveryGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogSiteReadyGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogMfgStartGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogPlannedInstallGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvMasterChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvMasterChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvMasterChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvMasterChangeLogLogInDateGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogLoggedInByGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure gvMasterChangeLogSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvMasterChangeLogCommittedDeliveryPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvMasterChangeLogPlannedInstallPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    function VarNullToString(varValue: Variant):String ;
    procedure edLotNumPropertiesEditValueChanged(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edOrderPropertiesEditValueChanged(Sender: TObject);
    procedure gvMasterChangeLogMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);

  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    sReady, sStart, sDelivery, sInstall, sJobNumFull, sNewDelivery,
    sNewInstall, sNewStart, sNewReady, sSelNeeded, sMfg, sCDD, sCount, sID : String;
    sSelComp, sPOComp, sSignedDraw, sSentFM, sFinalFM, sNewSelComp,
    sNewPOComp, sNewSignedDraw, sNewSentFM, sNewFinalFM, sFollowup, sProject, sContractor : String;
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmJobInfo: TfrmJobInfo;

implementation
uses  uGasBinder, ufrmDeliveryForecast, udmDeliveryForecast;

{$R *.dfm}

procedure TfrmJobInfo.btnCancelClick(Sender: TObject);
begin
  inherited;
  qryShopHours.Cancel;
  qryMasterHistory.Cancel;
end;

procedure TfrmJobInfo.btnPostClick(Sender: TObject);
var sSQL, sSql1 : String;
begin
  inherited;
  Toolbar1.SetFocus;

  with qryShopHours do
  begin
    Edit;
    Post;
  end;

  //CHECK REQUIRED FIELDS
  with qryMasterHistory do
  begin
    if (State = dsInsert) or (State = dsEdit) then
    begin
      with gvMasterChangeLog.DataController do
      begin
        if VarToStr(GetValue(-1, gvMasterChangeLogComment.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end
        else
        if VarToStr(GetValue(-1, gvMasterChangeLogContact.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK],0);
          exit;
        end
        else
        if VarToStr(GetValue(-1, gvMasterChangeLogDeliveryStatus.Index)) = '' then
        begin
          MessageDlg('Please fill in the ''Delivery Status'' field before posting a record.', mtError, [mbOK],0);
          exit;
        end;

        with qryMasterHistory do
        begin
          Edit;
          FieldValues['LogInDate']      := Now;
          FieldValues['LoggedInBy']     := gasBinder.UserID;
          FieldValues['JobID']          := FJobID;
          FieldValues['Contact']        := gvMasterChangeLogContact.DataBinding.Field.Value;
          FieldValues['Comment']        := gvMasterChangeLogComment.DataBinding.Field.Value;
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
          Post;
        end;    // with

  //POST MAIN GRID INFO
        with qryShopHours do
        begin
          Edit;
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
            sSQL := 'UPDATE PCJobData SET Eng_Start = '''+sNewStart+''' WHERE ID = '+IntToStr(FJobID)+' AND Eng_Start IS NULL ';
            ADOCommand1.CommandText := sSQL;
            ADOCommand1.Execute;
            sSQL := 'UPDATE PCJobData SET Eng_Start = '''+sNewStart+''' WHERE ID = '+IntToStr(FJobID)+' AND Eng_Start = Mfg_Start ';
            ADOCommand1.CommandText := sSQL;
            ADOCommand1.Execute;
            FieldValues['Mfg_Start'] := sNewStart;
            sStart := sNewStart;
          end;

          if ((sNewInstall = '') AND (sInstall <> '')) then
          begin
            FieldValues['Planned_Install_Date'] := sInstall;
            sNewInstall := sInstall;
          end
          else
          if (sNewInstall <> '') then
          begin
            FieldValues['Planned_Install_Date'] := sNewInstall;
            sInstall := sNewInstall;
          end;
          Post;
        end;

        with qrySearch2 do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT (COUNT(ID)) AS Count FROM Calendar WHERE CalendarDays >= '''+sStart+''' AND CalendarDays < '''+sDelivery+''' AND OfficeWorkdays like ''Workday'' ');
          Open;
          sCount := FieldValues['Count'];
          with ADOCommand1 do
          begin
            CommandText := 'UPDATE PCJobData SET pd_DaysStartCommit = '''+sCount+''' WHERE ID = '+IntToStr(FJobID);
            Execute;
          end;
        end;

        //  Calculate days between COMMIT & SITE - LATE
        sSql1 := ' UPDATE PCJobData SET DaysBetween_CommitSite = -(SELECT (COUNT(ID) - 1) AS DaysBetween_CommitSite From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
        sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Committed_Delivery_Date AND PCJobData.Site_Ready_Date ))';
        sSql1 := sSql1 + ' WHERE Committed_Delivery_Date >= ''1/1/2011'' AND Committed_Delivery_Date < Site_Ready_Date ' ;       //CHANGED FROM > TO <
        ADOCommand1.CommandText:= sSql1;
        ADOCommand1.Execute;
        //Calculate days between COMMIT & SITE - EARLY
        sSql1 := ' UPDATE PCJobData SET DaysBetween_CommitSite = (SELECT (COUNT(ID) - 1) AS DaysBetween_CommitSite From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
        sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Site_Ready_Date AND PCJobData.Committed_Delivery_Date ))';
        sSql1 := sSql1 + ' WHERE Committed_Delivery_Date >= ''1/1/2011'' AND Site_Ready_Date < Committed_Delivery_Date ' ;
        ADOCommand1.CommandText:= sSql1;
        ADOCommand1.Execute;
        //Calculate days between COMMIT & SITE - SAME DAY
        sSql1 := ' UPDATE PCJobData SET DaysBetween_CommitSite = 0';
        sSql1 := sSql1 + ' WHERE Committed_Delivery_Date >= ''1/1/2011'' AND Site_Ready_Date = Committed_Delivery_Date ' ;
        ADOCommand1.CommandText:= sSql1;
        ADOCommand1.Execute;


        with qryMasterHistory do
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

function TfrmJobInfo.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmJobInfo.edLotNumPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobInfo.edOrderPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobInfo.FormCreate(Sender: TObject);
begin
  FormRev := '1.0h';
  inherited;

end;

procedure TfrmJobInfo.FormShow(Sender: TObject);
var
  sJobSuper, sContractor : String;
begin
  inherited;
  Toolbar1.SetFocus;

  with qryShopHours do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM PCJobData WHERE ID = '+IntToStr(FJobID));
    Open;
  end;

  with frmDeliveryForecast.qryDelivery do
  begin
      Close;
      sql.Clear;
      sql.Add('SELECT *  ');
      sql.add('FROM PCJobData WHERE ID = ' + IntToStr(FJobID));
      Open;
  end;


  with qryMasterHistory do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ChangeLog_Master WHERE JobID = '+IntToStr(FJobID)+' ORDER By LogInDate DESC ');
    Open;
  end;

  with qrySearch do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT Role_JobSuper, Role_Contractor ');
    sql.add('FROM DataEntryView WHERE ctJobID = ' + IntToStr(FJobID));
    Open;
    sJobSuper   := VarNullToString(FieldValues['Role_JobSuper']);
    sContractor := VarNullToString(FieldValues['Role_Contractor']);
  end;

  with qryJobSuper do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = ''' + sJobSuper + ''' ');
    Open;
  end;

  with qryContractor do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts where ID = ''' + sContractor + ''' ');
    Open;
  end;

  with qryShopHours do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM PCJobData WHERE ID = '+IntToStr(FJobID));
    Open;
  end;

  qryInstallServices.Close;
  qryInstallServices.Parameters.ParamByName('JobID').Value := FJobID;
  qryInstallServices.Open;
end;

procedure TfrmJobInfo.gvMasterChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmJobInfo.gvMasterChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmJobInfo.gvMasterChangeLogCommittedDeliveryGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sDelivery <> '')) then AText := sDelivery;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewDelivery <> '')) then AText := sNewDelivery;
end;

procedure TfrmJobInfo.gvMasterChangeLogCommittedDeliveryPropertiesValidate(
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
      gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewDelivery := DisplayValue;
end;

procedure TfrmJobInfo.gvMasterChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((gvMasterChangeLog.Controller.FocusedRowIndex = -1) and
      (AItem <> gvMasterChangeLogLogInDate) and
       (AItem <> gvMasterChangeLogLoggedInBy))
    then AAllow := True else AAllow := False;
end;

procedure TfrmJobInfo.gvMasterChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmJobInfo.gvMasterChangeLogPlannedInstallGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sInstall <> '')) then AText := sInstall;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewInstall <> '')) then AText := sNewInstall;
end;

procedure TfrmJobInfo.gvMasterChangeLogPlannedInstallPropertiesValidate(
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
      gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewInstall := DisplayValue;
end;

procedure TfrmJobInfo.gvMasterChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvMasterChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmJobInfo.gvMasterChangeLogLoggedInByGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if (ARecordIndex = -1) then AText := gasBinder.UserID;
end;

procedure TfrmJobInfo.gvMasterChangeLogLogInDateGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if (ARecordIndex = -1) then AText := DateToStr(Now);

end;

procedure TfrmJobInfo.gvMasterChangeLogSiteReadyGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sReady <> '')) then AText := sReady;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewReady <> '')) then AText := sNewReady;
end;

procedure TfrmJobInfo.gvMasterChangeLogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  ChosenItem : Variant;
  sCalcSite, sCalcMfg, sCalcInst : String;
begin
  inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1: 
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewReady := DisplayValue;

  //CALCULATE DATES?
  if cbCalc.Checked then begin
  //SITE AND DELIVERY = MATCHES
  sCalcSite := DisplayValue;
  //GET PLANNED INSTALL DATE (SITE + 1)
    with qrySearch do begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(1) CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays > '''+sCalcSite+''')) ');
      Open;
      sCalcInst := FieldValues['CalendarDays'];
      end;
  //GET MFG START (SITE - 7)
    with qrySearch do begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(7) CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays < '''+sCalcSite+''')) ORDER BY CalendarDays DESC ');
      Open;
      Last;
      sCalcMfg := FieldValues['CalendarDays'];
      end;

  gvMasterChangeLog.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;  //SITE
  gvMasterChangeLog.DataController.DataSet.FieldValues['CommittedDelivery'] := DisplayValue; //DELIVERY
  gvMasterChangeLog.DataController.DataSet.FieldValues['PlannedInstall'] := sCalcInst; //INSTALL
  gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart'] := sCalcMfg; //MFG

  sNewReady   := DisplayValue;
  sNewStart   := sCalcMfg;
  sNewDelivery:= DisplayValue;
  sNewInstall := sCalcInst;
  end;
end;

procedure TfrmJobInfo.gvMasterChangeLogMfgStartGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if ((ARecordIndex = -1) AND( AText = '') AND (sStart <> '')) then AText := sStart;
  if ((ARecordIndex = -1) AND( AText = '') AND (sNewStart <> '')) then AText := sNewStart;
end;

procedure TfrmJobInfo.gvMasterChangeLogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var ChosenItem : Variant;
  begin
  inherited;
  ChosenItem := gbCommentType.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Placeholder';
      end;
    1: 
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Finalized';
      end;
    2: // its a zero based array
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved up to fill Mfg Schedule';
      end;
    3:
      begin
      gvMasterChangeLog.DataController.DataSet.FieldValues['MfgStart']  := DisplayValue;
      gvMasterChangeLog.DataController.DataSet.FieldValues['Contact']   := 'SYSTEM';
      gvMasterChangeLog.DataController.DataSet.FieldValues['Comment']   := 'Moved out due to Mfg running behind';
      end;
  end;
  sNewStart := DisplayValue;
end;

procedure TfrmJobInfo.gvMasterChangeLogMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;

  if gvMasterChangeLog.Controller.FocusedRowIndex = -1 then begin

  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  with qryMasterHistory do begin
    Edit;
    FieldValues['LogInDate'] := Now;
    FieldValues['LoggedInBy']:= gasBinder.UserID;

    if ((sNewReady = '') AND (sReady <> '')) then FieldValues['SiteReady'] := sReady;
    if (sNewReady <> '') then FieldValues['SiteReady'] := sNewReady;

    if ((sNewStart = '') AND (sStart <> '')) then FieldValues['MfgStart'] := sStart;
    if (sNewStart <> '') then FieldValues['MfgStart'] := sNewStart;

    if ((sNewDelivery = '') AND (sDelivery <> '')) then FieldValues['CommittedDelivery'] := sDelivery;
    if (sNewDelivery <> '') then FieldValues['CommittedDelivery'] := sNewDelivery;

    if ((sNewInstall = '') AND (sInstall <> '')) then FieldValues['PlannedInstall'] := sInstall;
    if (sNewInstall <> '') then FieldValues['PlannedInstall'] := sNewInstall;

    end;
  end;
end;

end.
