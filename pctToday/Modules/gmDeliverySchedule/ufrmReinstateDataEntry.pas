unit ufrmReinstateDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxMemo, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxLabel, cxControls, cxContainer,
  cxEdit, cxTextEdit, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxCheckBox, cxGraphics, cxCurrencyEdit, cxSpinEdit, cxTimeEdit,
  DB, ADODB, cxLookAndFeels, cxLookAndFeelPainters, Vcl.AppEvnts, System.UITypes,
  dxUIAClasses, System.Actions, Vcl.ActnList, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox;

type
  TfrmReinstateDataEntry = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblPlannedInstall: TLabel;
    edtContractor: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edtJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edtPart: TcxDBTextEdit;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    edtJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edtJobLocation: TcxDBTextEdit;
    edtSalesRep: TcxDBTextEdit;
    edtPlannedInstall: TcxDBDateEdit;
    lblLFSizeFinal: TcxLabel;
    edtLFSizeFinal: TcxDBTextEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    lblREStreetAddress: TLabel;
    lblREJobLocation: TLabel;
    lblRELFSizeFinal: TLabel;
    lblREPlannedShip: TLabel;
    lblREPlannedInstall: TLabel;
    lblREInstallCrew: TLabel;
    lblRERegion: TLabel;
    lblREProjectSuper: TLabel;
    lblREOfficePhone: TLabel;
    lblRECellPhone: TLabel;
    lblREComments_Del: TLabel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    lblShipped: TLabel;
    lblREComments_Inst: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    Label7: TLabel;
    Label4: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label10: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    edtCommittedDelivery: TcxDBDateEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    lblShift: TLabel;
    edtShift: TcxDBComboBox;
    lblRoute: TLabel;
    edtRoute: TcxDBComboBox;
    lblStop: TLabel;
    edtStop: TcxDBComboBox;
    edtVehicle: TcxDBComboBox;
    lblVehicle: TLabel;
    lblDriver: TLabel;
    lblHelper1: TLabel;
    lblHelper2: TLabel;
    edtDepartTime: TcxDBTimeEdit;
    lblDepartTime: TLabel;
    lblOnsiteTime: TLabel;
    edtOnsiteTime: TcxDBTimeEdit;
    Label11: TLabel;
    edtCOD: TcxDBCurrencyEdit;
    spUpdateDaysBetweenStart: TADOStoredProc;
    spUpdateWODeliveryStages: TADOStoredProc;
    Label8: TLabel;
    edtLunchTime: TcxDBTimeEdit;
    Label15: TLabel;
    edtLeaveJobTime: TcxDBTimeEdit;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    datReinstate: TADODataSet;
    dsReinstate: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryDrivers: TADODataSet;
    dsDrivers: TDataSource;
    cbtrDriver: TcxDBLookupComboBox;
    qryHelpers: TADODataSet;
    dsHelpers: TDataSource;
    cbtrHelper1: TcxDBLookupComboBox;
    cbtrHelper2: TcxDBLookupComboBox;
    edtReJobNum: TcxDBTextEdit;
    edtRePart: TcxDBTextEdit;
    edtREStreetNum: TcxDBTextEdit;
    edtREStreetName: TcxDBTextEdit;
    edtREJobLocation: TcxDBTextEdit;
    mREComments_Del: TcxDBMemo;
    mREComments_Inst: TcxDBMemo;
    edtRELFSizeFinal: TcxDBTextEdit;
    edtRERegion: TcxDBTextEdit;
    edtREPlannedShip: TcxDBDateEdit;
    edtREPlannedInstall: TcxDBDateEdit;
    edtREInstallCrew: TcxDBTextEdit;
    edtREDriver: TcxDBTextEdit;
    edtREProjectSuper: TcxDBTextEdit;
    edtREOfficePhone: TcxDBTextEdit;
    edtRECellPhone: TcxDBTextEdit;
    edtBalanceDue: TcxDBTextEdit;
    edtRequestApproved: TcxDBDateEdit;
    cbServices: TcxDBComboBox;
    cxWithMainJob: TcxDBCheckBox;
    cxAnotherJob: TcxDBCheckBox;
    cxAddOn: TcxDBCheckBox;
    cxReinstate: TcxDBCheckBox;
    edtRequestedDate: TcxDBDateEdit;
    edtRequestedTime: TcxDBTextEdit;
    edtWorkOrder: TcxDBTextEdit;
    mOtherWorkOrders: TcxDBMemo;
    cxDelivery: TcxDBCheckBox;
    cxSupervisor: TcxDBCheckBox;
    mSpecialInstructions: TcxDBMemo;
    edtREShipped: TcxDBDateEdit;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datReinstateBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    FReinstateID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ReinstateID: integer read FReinstateID write FReinstateID;
  end;

var
  frmReinstateDataEntry: TfrmReinstateDataEntry;

implementation

uses uGasBinder, udmDeliverySchedule;

{$R *.dfm}

procedure TfrmReinstateDataEntry.acCancelExecute(Sender: TObject);
begin
  inherited;
  datReinstate.Cancel;
  Close;
end;

procedure TfrmReinstateDataEntry.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datReinstate.State in dsEditModes then
  begin
    datReinstate.Post;
    spUpdateDaysBetweenStart.ExecProc;
  end;
  Close;
end;

procedure TfrmReinstateDataEntry.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datReinstate.Active and (datReinstate.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmReinstateDataEntry.datReinstateBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Street_Num').AsString) = 0 then
  begin
    MessageDlg('Please enter a Street Number.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Street_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter a Street Name.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Job_Location').AsString) = 0 then
  begin
    MessageDlg('Please enter a Job Location.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('LF_Size_Final').AsString) = 0 then
  begin
    MessageDlg('Please enter a LF Size Final.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('Committed_Delivery_Date').IsNull then
  begin
    MessageDlg('Please enter a Committed Delivery Date.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('InstallCrew').AsString) = 0 then
  begin
    MessageDlg('Please enter an Install Crew.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Region').AsString) = 0 then
  begin
    MessageDlg('Please enter a Region.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Services').AsString) = 0 then
  begin
    MessageDlg('Please select a Services.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('Services').AsString = 'Delivery/Install') and
    (DataSet.FieldByName('Planned_Install_Date').IsNull) then
  begin
    MessageDlg('Please enter a Planned Install Date.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmReinstateDataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if datReinstate.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datReinstate.Post
    else
      datReinstate.Cancel;
  end;
end;

procedure TfrmReinstateDataEntry.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qryDrivers.Close;
  qryDrivers.Open;

  qryHelpers.Close;
  qryHelpers.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  datReinstate.Close;
  datReinstate.Parameters.ParamByName('ReinstateID').Value := FReinstateID;
  datReinstate.Open;
end;

end.
