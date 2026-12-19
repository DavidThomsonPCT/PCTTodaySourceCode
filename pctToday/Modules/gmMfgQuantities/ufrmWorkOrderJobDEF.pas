unit ufrmWorkOrderJobDEF;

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
  TfrmWorkOrderJobDEF = class(TForm)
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
    edtFinalized_Sales_Amount: TcxDBCurrencyEdit;
    cxLabel6: TcxLabel;
    edtMfg_Start: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    btnEstimate: TButton;
    acEstimates: TAction;
    datMasterChangeLog: TADODataSet;
    qryGetDate: TADODataSet;
    cmdJobDates: TADOCommand;
    Label94: TLabel;
    edtWONumber: TcxDBCurrencyEdit;
    qryWOExists: TADODataSet;
    datMfgJobInfo: TADODataSet;
    dsMfgJobInfo: TDataSource;
    lblFinishType: TcxLabel;
    edtFinishType: TcxDBTextEdit;
    lblWoodTypeFinal: TcxLabel;
    edtWoodTypeFinal: TcxDBTextEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datCustomTeamLogNewRecord(DataSet: TDataSet);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
    procedure datJobInfoNewRecord(DataSet: TDataSet);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure datJobInfoAfterPost(DataSet: TDataSet);
    procedure acEstimatesExecute(Sender: TObject);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
    procedure datMfgJobInfoNewRecord(DataSet: TDataSet);
    procedure datMfgJobInfoBeforePost(DataSet: TDataSet);
    procedure edtWONumberExit(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    dtOriginalMfgStartDate: TDateTime;
    function GetNextPart(): String;
    procedure GetJobData(const aJobID: integer);
    function GetDate(const aMfgStartDate: TDateTime): TDateTime;
    function WOExists(const aWONumber: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmWorkOrderJobDEF: TfrmWorkOrderJobDEF;

implementation

uses udmMfgQuantities, ufrmPartsQtyDataEntry;

{$R *.dfm}

procedure TfrmWorkOrderJobDEF.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  datCustomTeamLog.Cancel;
  datMfgJobInfo.Cancel;
  Close;
end;

procedure TfrmWorkOrderJobDEF.acEstimatesExecute(Sender: TObject);
var
  frmPartsQtyDataEntry: TfrmPartsQtyDataEntry;
begin
  Screen.Cursor := crSQLWait;
  frmPartsQtyDataEntry := TfrmPartsQtyDataEntry.Create(Self);
  try
    frmPartsQtyDataEntry.JobID   := FJobID;
    frmPartsQtyDataEntry.Stage   := '' ;
    frmPartsQtyDataEntry.ShowModal;
  finally
    frmPartsQtyDataEntry.Release;
  end;
  GetJobData(FJobID);
  ToolBar1.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkOrderJobDEF.acSaveExecute(Sender: TObject);
begin
  if Length(edtWONumber.Text) = 0 then
  begin
    MessageDlg('Please enter a WO#.', mtError, [mbOK], 0);
    Abort;
  end;

  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;
  if datMfgJobInfo.State in [dsEdit, dsInsert] then datMfgJobInfo.Post;
  Close;
end;

procedure TfrmWorkOrderJobDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
     (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert])) or
      (datMfgJobInfo.Active and (datMfgJobInfo.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWorkOrderJobDEF.datCustomTeamLogBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
end;

procedure TfrmWorkOrderJobDEF.datCustomTeamLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
  DataSet.FieldByName('Number_Of_Units').AsInteger := 1;
  DataSet.FieldByName('loggedin').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
end;

procedure TfrmWorkOrderJobDEF.datJobInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Sales_Initial').AsString := 'PT';
  DataSet.FieldByName('ContractorID').AsInteger := 6;
  DataSet.FieldByName('Contractor').AsString := 'Precision Cabinets';
  DataSet.FieldByName('JobNum').AsInteger := 888;
  DataSet.FieldByName('Part').AsString := GetNextPart();
  DataSet.FieldByName('AddOnPart').AsString := GetNextPart();
  DataSet.FieldByName('Construction_Type').AsString := 'Workorder';
  DataSet.FieldByName('Finalized_Sales_Amount').AsCurrency := 0;

  datCustomTeamLog.Close;
  datCustomTeamLog.Parameters.ParamByName('JobID').Value := FJobID;
  datCustomTeamLog.Open;
  if datCustomTeamLog.RecordCount = 0 then datCustomTeamLog.Insert;
end;

procedure TfrmWorkOrderJobDEF.datMfgJobInfoBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  if Length(DataSet.FieldByName('WONumber').AsString) = 0 then
  begin
    MessageDlg('Please enter a WO#.', mtError, [mbOK], 0);
    Abort;
  end;

  if not(WOExists(DataSet.FieldByName('WONumber').AsString)) then
  begin
    MessageDlg('WO# must Exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmWorkOrderJobDEF.datMfgJobInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
end;

procedure TfrmWorkOrderJobDEF.edtWONumberExit(Sender: TObject);
begin
  if Length(edtWONumber.Text) = 0 then
  begin
    MessageDlg('Please enter a WO#.', mtError, [mbOK], 0);
  end;
end;

procedure TfrmWorkOrderJobDEF.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Mfg_Start').IsNull) then
  begin
    dtOriginalMfgStartDate := DataSet.FieldByName('Mfg_Start').AsDateTime;
  end;
end;

procedure TfrmWorkOrderJobDEF.datJobInfoAfterPost(DataSet: TDataSet);
begin
  FJobID  := DataSet.FieldByName('ID').AsInteger;
  if DataSet.FieldByName('Mfg_Start').AsDateTime <> dtOriginalMfgStartDate then
  begin
    datMasterChangeLog.Close;
    datMasterChangeLog.Parameters.ParamByName('JobID').Value := -1;
    datMasterChangeLog.Open;
    datMasterChangeLog.Insert;
    datMasterChangeLog.FieldByName('LogInDate').AsDateTime := Now;
    datMasterChangeLog.FieldByName('LoggedInBy').AsString := FUserID;
    datMasterChangeLog.FieldByName('JobID').AsString := IntToStr(FJobID);
    datMasterChangeLog.FieldByName('DeliveryStatus').AsString := 'Confirmed';
    datMasterChangeLog.FieldByName('Contact').AsString := 'System';
    datMasterChangeLog.FieldByName('Services').AsString := 'Will Call';
    datMasterChangeLog.FieldByName('MfgStart').AsDateTime := DataSet.FieldByName('Mfg_Start').AsDateTime;
    datMasterChangeLog.FieldByName('SiteReady').AsDateTime := GetDate(DataSet.FieldByName('Mfg_Start').AsDateTime);
    datMasterChangeLog.FieldByName('CommittedDelivery').AsDateTime := datMasterChangeLog.FieldByName('SiteReady').AsDateTime;
    datMasterChangeLog.FieldByName('Comment').AsString := 'WO Job Entered';
    datMasterChangeLog.Post;

    cmdJobDates.Parameters.ParamByName('JobID').Value := FJobID;
    cmdJobDates.Parameters.ParamByName('SiteReadyDate').Value := datMasterChangeLog.FieldByName('SiteReady').AsDateTime;
    cmdJobDates.Parameters.ParamByName('CommittedDeliveryDate').Value := datMasterChangeLog.FieldByName('CommittedDelivery').AsDateTime;
    cmdJobDates.Execute;

    datMasterChangeLog.Close;
  end;
end;

procedure TfrmWorkOrderJobDEF.datJobInfoBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Job_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter a Job Name.', mtError, [mbOK], 0);
    Abort;
  end;

  DataSet.FieldByName('Deposit_Received').AsDateTime := DataSet.FieldByName('Finalized_Sales').AsDateTime;
end;

procedure TfrmWorkOrderJobDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datJobInfo.State in [dsEdit, dsinsert]) or
      (datCustomTeamLog.State in [dsEdit, dsinsert]) or
       (datMfgJobInfo.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
      if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;
      if datMfgJobInfo.State in [dsEdit, dsInsert] then datMfgJobInfo.Post;
    end
    else
    begin
      datJobInfo.Cancel;
    end;
  end;
end;

procedure TfrmWorkOrderJobDEF.FormShow(Sender: TObject);
begin
  GetJobData(FJobID);
  edtWONumber.SetFocus;
end;

function TfrmWorkOrderJobDEF.GetDate(const aMfgStartDate: TDateTime): TDateTime;
var
  tempDate: TDateTime;
begin
  Result := tempDate;
  qryGetDate.Close;
  qryGetDate.Parameters.ParamByName('MfgStartDate').Value := aMfgStartDate;
  qryGetDate.Open;
  if qryGetDate.RecordCount = 1 then
  begin
    if not(qryGetDate.FieldByName('CalendarDays').IsNull) then
      Result := qryGetDate.FieldByName('CalendarDays').AsDateTime;
  end;
  qryGetDate.Close;
end;

procedure TfrmWorkOrderJobDEF.GetJobData(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;

  datMfgJobInfo.Close;
  datMfgJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  datMfgJobInfo.Open;
end;

function TfrmWorkOrderJobDEF.GetNextPart: String;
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

function TfrmWorkOrderJobDEF.WOExists(const aWONumber: String): boolean;
begin
  Result := False;
  qryWOExists.Close;
  qryWOExists.Parameters.ParamByName('WONumber').Value := aWONumber;
  qryWOExists.Open;
  if qryWOExists.RecordCount = 1 then
  begin
    Result := qryWOExists.FieldByName('WOCount').AsInteger <> 0;
  end;
  qryWOExists.Close;
end;

end.



