unit ufrmAppointmentScorecard;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxGraphics, cxMemo, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxTextEdit,
  cxControls, cxContainer, cxEdit, cxLabel, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxCalendar, StdCtrls, cxLookAndFeels, cxLookAndFeelPainters,
  Data.DB, Data.Win.ADODB, System.Actions, Vcl.ActnList, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmAppointmentScorecard = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    lblWoNumber: TcxLabel;
    edWoNumber: TcxDBTextEdit;
    lblJobNumber: TcxLabel;
    edJobNumber: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    lblStreetAddress: TcxLabel;
    edStreetName: TcxDBTextEdit;
    lblLotNumber: TcxLabel;
    edStreetNum: TcxDBTextEdit;
    lblStreetNum: TcxLabel;
    edSuitePOBox: TcxDBTextEdit;
    lblRegion: TcxLabel;
    cbRegion: TcxDBComboBox;
    lblWorkorderClass: TcxLabel;
    cbWorkorderClass: TcxDBComboBox;
    lblComments: TcxLabel;
    memComments: TcxDBMemo;
    cxLabel1: TcxLabel;
    memParts: TcxDBMemo;
    JvCaptionPanel3: TJvCaptionPanel;
    Label3: TLabel;
    Label4: TLabel;
    edApptCompleteDate: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    edApptComplete: TcxDBComboBox;
    cxLabel14: TcxLabel;
    memMissingDetails: TcxDBMemo;
    edApptLoggedBy: TcxDBTextEdit;
    edApptLoggedDate: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    edApptCommitDate: TcxDBDateEdit;
    memMissingReasons: TcxDBMemo;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edScheduledBy: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edOnTime: TcxDBComboBox;
    cxLabel13: TcxLabel;
    edMissingItems: TcxDBTextEdit;
    lblMainDept: TcxLabel;
    lblSubDept: TcxLabel;
    memRoot: TcxDBMemo;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    memCounter: TcxDBMemo;
    cxLabel7: TcxLabel;
    edCategory: TcxDBTextEdit;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    datWorkOrder: TADODataSet;
    dsWorkOrder: TDataSource;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    qryGetDPCommitDate: TADODataSet;
    qryErrorDepts: TADODataSet;
    dsErrorDepts: TDataSource;
    edtMissingMainDept: TcxDBLookupComboBox;
    qryErrorSubDepts: TADODataSet;
    dsErrorSubDepts: TDataSource;
    edtMissingSubDept: TcxDBLookupComboBox;
    edtJobLocation: TcxDBTextEdit;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure edApptCompletePropertiesCloseUp(Sender: TObject);
    procedure edOnTimePropertiesCloseUp(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure datWorkOrderBeforePost(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FWONum: integer;
    FUserID: String;
    { Private declarations }
    procedure GetWorkOrder(const aWONum: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure SetWONum(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure OpenLookups;
  public
    { Public declarations }
    property WONum: integer read FWONum write SetWONum;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmAppointmentScorecard: TfrmAppointmentScorecard;

implementation

uses udmWorkorder, uGasBinder;

{$R *.dfm}

procedure TfrmAppointmentScorecard.acCancelExecute(Sender: TObject);
begin
  datWorkOrder.Cancel;
end;

procedure TfrmAppointmentScorecard.acSaveExecute(Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
end;

procedure TfrmAppointmentScorecard.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datWorkOrder.Active and (datWorkOrder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAppointmentScorecard.datWorkOrderBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('woClass').AsString = 'DP' then
  begin
    if DataSet.FieldByName('woappt_complete').AsString = 'Yes' then
    begin
       DataSet.FieldByName('woappt_percent').AsInteger := 1;
    end
    else
    if DataSet.FieldByName('woappt_complete').AsString = 'No' then
    begin
      qryGetDPCommitDate.Close;
      qryGetDPCommitDate.Parameters.ParamByName('CommitDate').Value :=
        DataSet.FieldByName('woappt_commitdate').AsDateTime;
      qryGetDPCommitDate.Open;
      if qryGetDPCommitDate.RecordCount = 1 then
      begin
         DataSet.FieldByName('woappt_percent').AsInteger := 0;
         DataSet.FieldByName('dp_commitdate').AsDateTime :=  qryGetDPCommitDate.FieldByName('CalendarDays').AsDateTime;
      end;
      qryGetDPCommitDate.Close;
    end;
  end;

  if DataSet.FieldByName('woClass').AsString <> 'DP' then
  begin
    if DataSet.FieldByName('woappt_complete').AsString = 'Yes' then
    begin
       DataSet.FieldByName('woappt_percent').AsInteger := 1;
    end
    else
    if DataSet.FieldByName('woappt_complete').AsString = 'No' then
    begin
      DataSet.FieldByName('woappt_percent').AsInteger := 0;
    end;
  end;

  if DataSet.FieldByName('woapptontime').AsString = 'Yes' then
    DataSet.FieldByName('woappt_ontimepercent').AsInteger := 1
  else
    DataSet.FieldByName('woappt_ontimepercent').AsInteger := 0;
end;

procedure TfrmAppointmentScorecard.edApptCompletePropertiesCloseUp(Sender: TObject);
begin
  if edApptComplete.Text = 'No' then
  begin
    memMissingDetails.Enabled := True;
    memMissingReasons.Enabled := True;
    edMissingItems.Enabled := True;
  end;

  if edApptComplete.Text = 'Yes' then
  begin
    edApptCompleteDate.Enabled  := True;
    Toolbar1.SetFocus;
  end;

  if not(datWorkOrder.State in [dsEdit, dsinsert]) then datWorkOrder.Edit;

  if datWOrkOrder.FieldByName('woappt_loggedindate').IsNull then
  begin
    datWorkOrder.FieldByName('woappt_loggedindate').AsDateTime := Now;
    datWorkOrder.FieldByName('woappt_loggedinby').AsString := FUserID ;
  end;
end;

procedure TfrmAppointmentScorecard.edOnTimePropertiesCloseUp(Sender: TObject);
begin
  if edOnTime.Text = 'No' then
  begin
    memMissingReasons.Enabled   := True;
  end;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmAppointmentScorecard.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datWorkOrder.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datWorkOrder.Post
    else
      datWorkOrder.Cancel;
  end;
end;

procedure TfrmAppointmentScorecard.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;
  OpenLookups;
  GetWorkOrder(FWONum);
end;

procedure TfrmAppointmentScorecard.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmAppointmentScorecard.GetWorkOrder(const aWONum: integer);
begin
  datWorkOrder.Close;
  datWorkOrder.Parameters.ParamByName('WONum').Value := aWONum;
  datWOrkOrder.Open;

  GetJobInfo(datWorkOrder.FieldByName('woJobID').AsInteger);
end;

procedure TfrmAppointmentScorecard.OpenLookups;
begin
  qryErrorDepts.Close;
  qryErrorDepts.Open;

  qryErrorSubDepts.Close;
  qryErrorSubDepts.Open;
end;

procedure TfrmAppointmentScorecard.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmAppointmentScorecard.SetWONum(const Value: integer);
begin
  FWONum := Value;
end;

end.
