unit ufrmNewWorkOrderJob;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLabel, cxCurrencyEdit, dxUIAClasses;

type
  TfrmNewWorkOrderJob = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsJobInfo: TDataSource;
    ToolButton1: TToolButton;
    pnlSampleDoorsGridFD: TJvCaptionPanel;
    dsCustomTeamLog: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel11: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    datJobInfo: TADODataSet;
    datCustomTeamLog: TADODataSet;
    qryGetNextPart: TADODataSet;
    cxLabel4: TcxLabel;
    edtConstruction_Type: TcxDBTextEdit;
    edtFinalized_Sales: TcxDBDateEdit;
    edtFinalized_Sales_Amount: TcxDBCurrencyEdit;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    edtSite_Ready_Date: TcxDBDateEdit;
    edtMfg_Start: TcxDBDateEdit;
    edtCommitted_Delivery_Date: TcxDBDateEdit;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datCustomTeamLogNewRecord(DataSet: TDataSet);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
    procedure edtSite_Ready_DateEnter(Sender: TObject);
    procedure datJobInfoNewRecord(DataSet: TDataSet);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure datJobInfoAfterPost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    function GetNextPart(): String;
    procedure GetJobData(const aJobID: integer);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmNewWorkOrderJob: TfrmNewWorkOrderJob;

implementation

uses udmMfgQuantities, ufrmMasterChangeLog, ufrmPartsQtyDataEntry;

{$R *.dfm}

procedure TfrmNewWorkOrderJob.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  datCustomTeamLog.Cancel;
  Close;
end;

procedure TfrmNewWorkOrderJob.acSaveExecute(Sender: TObject);
var
  frmPartsQtyDataEntry: TfrmPartsQtyDataEntry;
begin
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;

  Screen.Cursor := crSQLWait;
  frmPartsQtyDataEntry := TfrmPartsQtyDataEntry.Create(Self);
  try
    frmPartsQtyDataEntry.JobID   := FJobID;
    frmPartsQtyDataEntry.Stage   := '' ;
    frmPartsQtyDataEntry.ShowModal;
  finally
    frmPartsQtyDataEntry.Release;
  end;
  Screen.Cursor := crDefault;
  Close;
end;

procedure TfrmNewWorkOrderJob.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
     (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmNewWorkOrderJob.datCustomTeamLogBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
end;

procedure TfrmNewWorkOrderJob.datCustomTeamLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
//  DataSet.FieldByName('bidtype').AsString := 'Samples';
  DataSet.FieldByName('Number_Of_Units').AsInteger := 1;
  DataSet.FieldByName('loggedin').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
end;

procedure TfrmNewWorkOrderJob.datJobInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Sales_Initial').AsString := 'PT';
  DataSet.FieldByName('ContractorID').AsInteger := 6;
  DataSet.FieldByName('Contractor').AsString := 'Precision Cabinets';
//  DataSet.FieldByName('Job_Location').AsString := 'Will Call';
  DataSet.FieldByName('JobNum').AsInteger := 888;
  DataSet.FieldByName('Part').AsString := GetNextPart();
  DataSet.FieldByName('Construction_Type').AsString := 'Workorder';
//  DataSet.FieldByName('Department').AsString := 'Samples';
  DataSet.FieldByName('Finalized_Sales_Amount').AsCurrency := 0;
end;

procedure TfrmNewWorkOrderJob.datJobInfoAfterPost(DataSet: TDataSet);
begin
  FJobID  := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmNewWorkOrderJob.datJobInfoBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Finalized_Sales').IsNull then
  begin
    MessageDlg('Please enter a Finalized Sales Date.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Job_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter a Job Name.', mtError, [mbOK], 0);
    Abort;
  end;

  DataSet.FieldByName('Deposit_Received').AsDateTime := DataSet.FieldByName('Finalized_Sales').AsDateTime;
end;

procedure TfrmNewWorkOrderJob.edtSite_Ready_DateEnter(Sender: TObject);
var
  frmMasterChangeLog : TfrmMasterChangeLog;
begin
  inherited;
  if datJobInfo.State in [dsEdit, dsinsert] then datJobInfo.Post;
  if datCustomTeamLog.State in [dsEdit, dsinsert] then datCustomTeamLog.Post;
  Screen.Cursor := crHourglass;
  frmMasterChangeLog := TfrmMasterChangeLog.Create(Self);
  try
    frmMasterChangeLog.JobID := FJobID;
    frmMasterChangeLog.UserID := FUserID;
    frmMasterChangeLog.ShowModal;
  finally
    frmMasterChangeLog.Release;
  end;
  GetJobData(FJobID);
  Screen.Cursor := crDefault;
  ToolBar1.SetFocus;
end;

procedure TfrmNewWorkOrderJob.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datJobInfo.State in [dsEdit, dsinsert]) or (datCustomTeamLog.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      datJobInfo.Post;
      datCustomTeamLog.Post;
    end
    else
    begin
      datJobInfo.Cancel;
      datCustomTeamLog.Cancel;
    end;
  end;
end;

procedure TfrmNewWorkOrderJob.FormShow(Sender: TObject);
begin
  GetJobData(-1);
end;

procedure TfrmNewWorkOrderJob.GetJobData(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;

  datCustomTeamLog.Close;
  datCustomTeamLog.Parameters.ParamByName('JobID').Value := aJobID;
  datCustomTeamLog.Open;
end;

function TfrmNewWorkOrderJob.GetNextPart: String;
begin
  Result := '';
  qryGetNextPart.Close;
  qryGetNextPart.Open();
  if qryGetNextPart.RecordCount = 1 then
  begin
    Result := IntToStr(qryGetNextPart.FieldByName('Part').AsInteger + 1);
  end;
  qryGetNextPart.Close;
end;

end.



