unit ufrmJobRepair;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, StdCtrls, StrUtils,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxLookAndFeelPainters, cxButtons,
  cxGraphics, cxLookAndFeels, Vcl.AppEvnts, Data.DB, Data.Win.ADODB,
  cxCurrencyEdit, System.UITypes, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxDBEdit, Datasnap.DBClient, Datasnap.Provider, System.Actions, Vcl.ActnList,
  Vcl.ToolWin, cxLabel, cxCalendar, dxUIAClasses;

type
  TfrmJobRepair = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    btnSearch: TcxButton;
    edtJobNumSearch: TcxCurrencyEdit;
    qryJobInfo: TADODataSet;
    qryFindJob: TADODataSet;
    JvCaptionPanel1: TJvCaptionPanel;
    gbJobInfo: TGroupBox;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblJobOwner: TLabel;
    lblSalesRep: TLabel;
    lbljobname: TLabel;
    edtContractor: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    gbJobSiteInfo: TGroupBox;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblsuitepobox: TLabel;
    lblstreetname: TLabel;
    lblstreetnum: TLabel;
    edtStreetNum: TcxDBTextEdit;
    edtCity: TcxDBTextEdit;
    edtState: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    gbSalesInfo: TGroupBox;
    Label20: TLabel;
    Label4: TLabel;
    lblcontractor: TLabel;
    Label7: TLabel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton5: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    cxLabel1: TcxLabel;
    cbParts: TcxComboBox;
    qryJobsFound: TADODataSet;
    qryGetParts: TADODataSet;
    qryGetJobPartID: TADODataSet;
    qryGetJobID: TADODataSet;
    Label5: TLabel;
    edtProjectName: TcxDBTextEdit;
    dsJobInfo: TDataSource;
    edtSales_Initial: TcxDBTextEdit;
    edtBuyer: TcxDBTextEdit;
    edtOwner: TcxDBTextEdit;
    edtApproved_Sales: TcxDBDateEdit;
    cbInstall: TcxDBComboBox;
    Label6: TLabel;
    datPCJobData: TADODataSet;
    dsPCJobData: TDataSource;
    datCustomTeamLog: TADODataSet;
    dsCustomTeamLog: TDataSource;
    qryRepair: TADODataSet;
    edtRPart: TcxDBTextEdit;
    cbDepartment: TcxDBLookupComboBox;
    qryDepartment: TADODataSet;
    dsDepartment: TDataSource;
    acSearch: TAction;
    insPCProductionData: TADOCommand;
    procedure FormShow(Sender: TObject);
    procedure edtJobNumSearchEnter(Sender: TObject);
    procedure edtJobNumSearchExit(Sender: TObject);
    procedure edtJobNumSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartsPropertiesCloseUp(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datCustomTeamLogNewRecord(DataSet: TDataSet);
    procedure datPCJobDataAfterPost(DataSet: TDataSet);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
    procedure acSearchExecute(Sender: TObject);
    procedure edtBuyerPropertiesChange(Sender: TObject);
    procedure edtApproved_SalesPropertiesChange(Sender: TObject);
    procedure cbDepartmentPropertiesChange(Sender: TObject);
    procedure cbInstallPropertiesChange(Sender: TObject);
    procedure datPCJobDataBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    FJobID: integer;
    FNewJobID: integer;
    FJobNum: integer;
    FPart: String;
    FUserID: String;
    procedure FindJob(const aJobNum: integer);
    function JobMatchesFound(const aJobNum : integer): integer;
    procedure GetParts(const aJobNum: integer);
    function GetJobID(const aJobNum: integer): integer; overload;
    function GetJobID(const aJobNum: integer; const aPart: String): integer; overload;
    procedure GetJobData(const aJobID: integer);
    procedure SaveJob;
    procedure CancelJob;
  public
    { Public declarations }
    property NewJobID: integer read FNewJobID write FNewJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmJobRepair: TfrmJobRepair;

implementation

uses udmProdSchedule, udmGASBinder;

{$R *.dfm}

procedure TfrmJobRepair.acCancelExecute(Sender: TObject);
begin
  CancelJob;
  edtBuyer.Style.Color := $00B3B3FF;
  edtOwner.Style.Color := $00B3B3FF;
  edtApproved_Sales.Style.Color := $00B3B3FF;
  cbDepartment.Style.Color := $00B3B3FF;
  cbInstall.Style.Color := $00B3B3FF;
end;

procedure TfrmJobRepair.acSaveExecute(Sender: TObject);
begin
  SaveJob;
end;

procedure TfrmJobRepair.acSearchExecute(Sender: TObject);
begin
  {$region 'Repair'}
  qryRepair.Close;
  qryRepair.Parameters.ParamByName('JobID').Value := FJobID;
  qryRepair.Open;
  if qryRepair.RecordCount = 1 then
  begin
    datPCJobData.Open;
    datPCJobData.Insert;
    datPCJobData.FieldByName('JobNum').AsInteger := qryRepair.FieldByName('JobNum').AsInteger;
    datPCJobData.FieldByName('Part').AsString := qryRepair.FieldByName('Part').AsString;
    datPCJobData.FieldByName('AddOnPart').AsString := qryRepair.FieldByName('AddOnPart').AsString;
    datPCJobData.FieldByName('SplitPart').AsString := qryRepair.FieldByName('SplitPart').AsString;
    datPCJobData.FieldByName('CCPart').AsString := qryRepair.FieldByName('CCPart').AsString;
    datPCJobData.FieldByName('RPart').AsString := qryRepair.FieldByName('RPart').AsString;
    datPCJobData.FieldByName('Contractor').AsString := qryRepair.FieldByName('Contractor').AsString;
    datPCJobData.FieldByName('ContractorID').AsInteger := qryRepair.FieldByName('ContractorID').AsInteger;
    datPCJobData.FieldByName('AccountManagerID').AsString := qryRepair.FieldByName('AccountManagerID').AsString;
    datPCJobData.FieldByName('Sales_Class').AsString := qryRepair.FieldByName('Sales_Class').AsString;
    datPCJobData.FieldByName('Job_Name').AsString := qryRepair.FieldByName('Job_Name').AsString;
    datPCJobData.FieldByName('Job_Location').AsString := qryRepair.FieldByName('Job_Location').AsString;
    datPCJobData.FieldByName('Sales_Initial').AsString := qryRepair.FieldByName('Sales_Initial').AsString;
    datPCJobData.FieldByName('Site_Ready_Date').AsDateTime := qryRepair.FieldByName('Site_Ready_Date').AsDateTime;
    datPCJobData.FieldByName('ProjectID').AsInteger := qryRepair.FieldByName('ProjectID').AsInteger;
    datPCJobData.FieldByName('Finalized_Sales_Amount').AsCurrency := 0;

    datCustomTeamLog.Open;
    datCustomTeamLog.Insert;
    datCustomTeamLog.FieldByName('BidType').AsString := qryRepair.FieldByName('BidType').AsString;
    datCustomTeamLog.FieldByName('street_num').AsString := qryRepair.FieldByName('street_num').AsString;
    datCustomTeamLog.FieldByName('street_name').AsString := qryRepair.FieldByName('street_name').AsString;
    datCustomTeamLog.FieldByName('Zip').AsString := qryRepair.FieldByName('Zip').AsString;
    datCustomTeamLog.FieldByName('Lead_Provider').AsString := qryRepair.FieldByName('Lead_Provider').AsString;
    if not(qryRepair.FieldByName('Lead_Type').IsNull) then
      datCustomTeamLog.FieldByName('Lead_Type').AsString := qryRepair.FieldByName('Lead_Type').AsString;
    if not(qryRepair.FieldByName('Lead_Category').IsNull) then
      datCustomTeamLog.FieldByName('Lead_Category').AsString := qryRepair.FieldByName('Lead_Category').AsString;
    datCustomTeamLog.FieldByName('Lead_Source').AsString := qryRepair.FieldByName('Lead_Source').AsString;
    datCustomTeamLog.FieldByName('Number_of_Units').AsFloat := qryRepair.FieldByName('Number_of_Units').AsFloat;
    datCustomTeamLog.FieldByName('LoggedIn').AsDateTime := Now;
    datCustomTeamLog.FieldByName('LoggedInBy').AsString := FUserID;
  end
  else
  begin
    MessageDlg('Job not found.', mtError, [mbOK], 0);
  end;
  {$endregion}
end;

procedure TfrmJobRepair.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPCJobData.Active and (datPCJobData.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acSearch.Enabled := not(acSave.Enabled);
end;

procedure TfrmJobRepair.CancelJob;
begin
  datPCJobData.Cancel;
  datCustomTeamLog.Cancel;
  qryJobInfo.Close;
  edtJobNumSearch.Clear;
  cbParts.Properties.Items.Clear;
end;

procedure TfrmJobRepair.cbDepartmentPropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBLookupCombobox).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if (Length((Sender AS TcxDBLookupCombobox).Text) = 0) then
    begin
      (Sender AS TcxDBLookupCombobox).Style.Color := $00B3B3FF;
      (Sender AS TcxDBLookupCombobox).StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      (Sender AS TcxDBLookupCombobox).Style.Color := clWindow;
      (Sender AS TcxDBLookupCombobox).StyleDisabled.Color := clBtnFace;
    end;
  end;
end;

procedure TfrmJobRepair.cbInstallPropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBCombobox).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if (Length((Sender AS TcxDBCombobox).Text) = 0) then
    begin
      (Sender AS TcxDBCombobox).Style.Color := $00B3B3FF;
      (Sender AS TcxDBCombobox).StyleDisabled.Color := $00B3B3FF;
    end
    else
    begin
      (Sender AS TcxDBCombobox).Style.Color := clWindow;
      (Sender AS TcxDBCombobox).StyleDisabled.Color := clBtnFace;
    end;
  end;
end;

procedure TfrmJobRepair.cbPartsPropertiesCloseUp(Sender: TObject);
begin
  if (cbParts.ItemIndex < 0) and (cbParts.Properties.Items.Count > 1) then
  begin
    MessageDlg('Please Select a Part.', mtError, [mbOK], 0);
    exit;
  end;

  FJobID := GetJobID(Trunc(edtJobNumSearch.Value), cbParts.Text);
  GetJobData(FJobID);
end;

procedure TfrmJobRepair.datCustomTeamLogBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
end;

procedure TfrmJobRepair.datCustomTeamLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('State').AsString := 'CA';
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LoggedIn').AsDateTime := Now;
end;

procedure TfrmJobRepair.datPCJobDataAfterPost(DataSet: TDataSet);
var
  iOldJobID, iNewJobID: integer;
begin
  iOldJobID := FJobID;
  FJobID := DataSet.FieldByName('ID').AsInteger;
  iNewJobID := FJobID;
  insPCProductionData.Parameters.ParamByName('OldJobID').Value := iOldJobID;
  insPCProductionData.Parameters.ParamByName('NewJobID').Value := iNewJobID;
  insPCProductionData.Execute;
end;

procedure TfrmJobRepair.datPCJobDataBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Buyer').IsNull then
  begin
    MessageDlg('Please enter a Buyer.', mtError, [mbOK], 0);
    Abort;
  end;
  if DataSet.FieldByName('Owner').IsNull then
  begin
    MessageDlg('Please enter a Owner.', mtError, [mbOK], 0);
    Abort;
  end;
  if DataSet.FieldByName('Approved_Sales').IsNull then
  begin
    MessageDlg('Please enter a Sales Date', mtError, [mbOK], 0);
    Abort;
  end;
  if DataSet.FieldByName('Department').IsNull then
  begin
    MessageDlg('Please select a Department.', mtError, [mbOK], 0);
    Abort;
  end;
  if DataSet.FieldByName('Install').IsNull then
  begin
    MessageDlg('Please select a Install value.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmJobRepair.edtApproved_SalesPropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if (Length((Sender AS TcxDBDateEdit).Text) = 0) then
    begin
      (Sender AS TcxDBDateEdit).Style.Color := $00B3B3FF;
      (Sender AS TcxDBDateEdit).StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).Style.Color := clWindow;
      (Sender AS TcxDBDateEdit).StyleDisabled.Color := clBtnFace;
    end;
  end;
end;

procedure TfrmJobRepair.edtBuyerPropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBTextEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if (Length((Sender AS TcxDBTextEdit).Text) = 0) then
    begin
      (Sender AS TcxDBTextEdit).Style.Color := $00B3B3FF;
      (Sender AS TcxDBTextEdit).StyleDisabled.Color :=  $00B3B3FF;
    end
    else
    begin
      (Sender AS TcxDBTextEdit).Style.Color := clWindow;
      (Sender AS TcxDBTextEdit).StyleDisabled.Color := clBtnFace;
    end;
  end;
end;

procedure TfrmJobRepair.edtJobNumSearchEnter(Sender: TObject);
begin
  if (datPCJobData.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      SaveJob
    else
      CancelJob;
  end;
  FJobID := 0;
end;

procedure TfrmJobRepair.edtJobNumSearchExit(Sender: TObject);
begin
  FindJob(Trunc(edtJobNumSearch.Value));
end;

procedure TfrmJobRepair.edtJobNumSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    FindJob(Trunc(edtJobNumSearch.Value));
  end;
end;

procedure TfrmJobRepair.FindJob(const aJobNum: integer);
begin
  if aJobNum > 0 then
  begin
    if JobMatchesFound(aJobNum) = 0 then
    begin
      MessageDlg('No Job Found.', mtError, [mbOK], 0);
      edtJobNum.SetFocus;
    end
    else
    if JobMatchesFound(aJobNum) = 1 then
    begin
      FJobID := GetJobID(aJobNum);
      GetJobData(FJobID);
      cbParts.ItemIndex := 0;
    end
    else
    if JobMatchesFound(aJobNum) > 1 then
    begin
      GetParts(aJobNum);
      cbParts.SetFocus;
      cbParts.ItemIndex := -1;
      cbParts.DroppedDown := true;
    end;
  end;
end;

procedure TfrmJobRepair.FormShow(Sender: TObject);
begin
  FNewJobID := -1;
  edtJobNumSearch.SetFocus;

  qryDepartment.Close;
  qryDepartment.Open;
end;

procedure TfrmJobRepair.GetJobData(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open();
end;

function TfrmJobRepair.GetJobID(const aJobNum: integer;
  const aPart: String): integer;
begin
  Result := 0;
  qryGetJobPartID.Close;
  qryGetJobPartID.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryGetJobPartID.Parameters.ParamByName('Part').Value := aPart;
  qryGetJobPartID.Open();
  if qryGetJobPartID.RecordCount = 1 then
  begin
    Result := qryGetJobPartID.FieldByName('ID').AsInteger;
  end;
  qryGetJobPartID.Close;
end;

function TfrmJobRepair.GetJobID(const aJobNum: integer): integer;
begin
  Result := 0;
  qryGetJobID.Close;
  qryGetJobID.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryGetJobID.Open();
  if qryGetJobID.RecordCount = 1 then
  begin
    Result := qryGetJobID.FieldByName('ID').AsInteger;
  end;
  qryGetJobID.Close;
end;

procedure TfrmJobRepair.GetParts(const aJobNum: integer);
begin
  qryGetParts.Close;
  qryGetParts.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryGetParts.Open();
  if qryGetParts.RecordCount > 0 then
  begin
    cbParts.Properties.Items.Clear;
    while not qryGetParts.eof do
    begin
      cbParts.Properties.Items.Append(qryGetParts.FieldByName('Part').AsString);
      qryGetParts.Next;
    end;
  end;
  qryGetParts.Close;
end;

function TfrmJobRepair.JobMatchesFound(const aJobNum: integer): integer;
begin
  Result := 0;
  qryJobsFound.Close;
  qryJobsFound.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobsFound.Open();
  if qryJobsFound.RecordCount = 1 then
  begin
    Result := qryJobsFound.FieldByName('Matches').AsInteger;
  end;
  qryJobsFound.Close;
end;

procedure TfrmJobRepair.SaveJob;
begin
  if datPCJobData.State in [dsEdit, dsInsert] then datPCJobData.Post;
  if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;
  edtJobNumSearch.Clear;
  cbParts.Properties.Items.Clear;
end;

end.
