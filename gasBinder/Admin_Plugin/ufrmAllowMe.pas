unit ufrmAllowMe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.ImageList, Vcl.ImgList,
  cxImageList, System.Actions, Vcl.ActnList, Datasnap.Provider,
  Datasnap.DBClient, cxTextEdit, cxCalendar, cxHyperLinkEdit,
  cxCheckBox, MidasLib, dxUIAClasses, System.UITypes, Data.Win.ADODB;

type
  TfrmAllowMe = class(TForm)
    cxImageList1: TcxImageList;
    pnlUserControl: TPanel;
    tbUsers: TToolBar;
    ToolButton3: TToolButton;
    tbtnSaveUser: TToolButton;
    tbtnCancelUser: TToolButton;
    ToolButton1: TToolButton;
    tvAllowMe: TcxGridDBTableView;
    lvAllowMe: TcxGridLevel;
    grdAllowMe: TcxGrid;
    datUsers: TADODataSet;
    dsUsers: TDataSource;
    ActionList1: TActionList;
    cdsUsers: TClientDataSet;
    dspUsers: TDataSetProvider;
    acSave: TAction;
    acCancel: TAction;
    tvAllowMeUserID: TcxGridDBColumn;
    tvAllowMeStatus: TcxGridDBColumn;
    tvAllowMeSecurityLevel: TcxGridDBColumn;
    tvAllowMeAllowedCols: TcxGridDBColumn;
    tvAllowMeLastLogonDate: TcxGridDBColumn;
    tvAllowMeWorkstationID: TcxGridDBColumn;
    tvAllowMeeMail: TcxGridDBColumn;
    tvAllowMeLastChangeDt: TcxGridDBColumn;
    tvAllowMeLastChangeBy: TcxGridDBColumn;
    tvAllowMeActiveWorkstationID: TcxGridDBColumn;
    tvAllowMeFullName: TcxGridDBColumn;
    tvAllowMewoRegion: TcxGridDBColumn;
    tvAllowMeNotifyLead: TcxGridDBColumn;
    tvAllowMeNotifyNewLead: TcxGridDBColumn;
    tvAllowMeNotifyNewContractor: TcxGridDBColumn;
    tvAllowMeNotifyNewJob: TcxGridDBColumn;
    tvAllowMeNotifyNewDoorSample: TcxGridDBColumn;
    tvAllowMeNotifyNewRFA: TcxGridDBColumn;
    tvAllowMeNotifySiteFail: TcxGridDBColumn;
    tvAllowMeNotifyCommittedChange: TcxGridDBColumn;
    tvAllowMeNotifyMTOApproval: TcxGridDBColumn;
    tvAllowMeAllowETigerEdit: TcxGridDBColumn;
    tvAllowMeAllowInstallCosting: TcxGridDBColumn;
    tvAllowMeProductionPM: TcxGridDBColumn;
    tvAllowMeProductionDES: TcxGridDBColumn;
    tvAllowMeReassignErrors: TcxGridDBColumn;
    tvAllowMeAllowEmployee: TcxGridDBColumn;
    tvAllowMeEmp_Title: TcxGridDBColumn;
    tvAllowMeAllowWages: TcxGridDBColumn;
    tvAllowMeAllowSuggest: TcxGridDBColumn;
    tvAllowMeAllowEditWO: TcxGridDBColumn;
    tvAllowMeAllowDepositField: TcxGridDBColumn;
    tvAllowMeAllowPDMeeting: TcxGridDBColumn;
    tvAllowMeAllowErrorCost: TcxGridDBColumn;
    tvAllowMeAllowMTO: TcxGridDBColumn;
    tvAllowMeApproveMTO: TcxGridDBColumn;
    tvAllowMeAllowProdSurvey: TcxGridDBColumn;
    tvAllowMeAllowPrePaid: TcxGridDBColumn;
    tvAllowMeAllowMfgForm: TcxGridDBColumn;
    tvAllowMeAllowTimeEst: TcxGridDBColumn;
    tvAllowMeAllowEditCA: TcxGridDBColumn;
    tvAllowMeAllowHelpDesk: TcxGridDBColumn;
    tvAllowMeAllowScoreForm: TcxGridDBColumn;
    tvAllowMeAllowLeads: TcxGridDBColumn;
    tvAllowMeAllowCrew: TcxGridDBColumn;
    tvAllowMeAllowErrorKey: TcxGridDBColumn;
    tvAllowMeAllowScore: TcxGridDBColumn;
    tvAllowMeAllowWoSc: TcxGridDBColumn;
    tvAllowMeAllowToogle: TcxGridDBColumn;
    tvAllowMeAllowProcess: TcxGridDBColumn;
    tvAllowMeJDE_Edit: TcxGridDBColumn;
    tvAllowMeJDE_Admin: TcxGridDBColumn;
    tvAllowMeJDE_God: TcxGridDBColumn;
    tvAllowMepd_PreEng: TcxGridDBColumn;
    tvAllowMeCustomApps_Email: TcxGridDBColumn;
    tvAllowMeWindowsAuth: TcxGridDBColumn;
    tvAllowMeCanRunSP: TcxGridDBColumn;
    tvAllowMeAllowPTO: TcxGridDBColumn;
    tvAllowMeAllowSchedule: TcxGridDBColumn;
    tvAllowMeAllowCloseBid: TcxGridDBColumn;
    tvAllowMeAllowOffice: TcxGridDBColumn;
    tvAllowMeNotifyNewFinish: TcxGridDBColumn;
    tvAllowMeAllowPDS: TcxGridDBColumn;
    tvAllowMeAllowAdmin: TcxGridDBColumn;
    tvAllowMeAllowMeetingCancel: TcxGridDBColumn;
    tvAllowMeAllowVendor: TcxGridDBColumn;
    tvAllowMeNotifyScorecard: TcxGridDBColumn;
    tvAllowMeAllowProductionSched: TcxGridDBColumn;
    tvAllowMeAllowPO: TcxGridDBColumn;
    tvAllowMeShowSites: TcxGridDBColumn;
    tvAllowMeAllowMTOAdmin: TcxGridDBColumn;
    tvAllowMeAllowProductLine: TcxGridDBColumn;
    tvAllowMeIsEngineering: TcxGridDBColumn;
    tvAllowMeAllowMTODelete: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styBold: TcxStyle;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvAllowMeAllowProposedRep: TcxGridDBColumn;
    tvAllowMeAllowHR: TcxGridDBColumn;
    tvAllowMeAllowSurveys: TcxGridDBColumn;
    tvAllowMeAllowProfile: TcxGridDBColumn;
    tvAllowMeAllowPCTPM: TcxGridDBColumn;
    tvAllowMeAllowJobSchedule: TcxGridDBColumn;
    tvAllowMeAllowOperations: TcxGridDBColumn;
    tvAllowMeAllowExecutive: TcxGridDBColumn;
    tvAllowMeAllowPOGold: TcxGridDBColumn;
    tvAllowMeAllowPOPlatinum: TcxGridDBColumn;
    tvAllowMeAllowPLSilver: TcxGridDBColumn;
    tvAllowMeAllowPLGold: TcxGridDBColumn;
    tvAllowMeNotifyGFCChange: TcxGridDBColumn;
    tvAllowMeNotifyGFCChangePD: TcxGridDBColumn;
    tvAllowMeNotifyCustomMaterial: TcxGridDBColumn;
    tvAllowMeAllowAppSilver: TcxGridDBColumn;
    tvAllowMeAllowAppGold: TcxGridDBColumn;
    tvAllowMeAllowSales: TcxGridDBColumn;
    tvAllowMeAllowKPI: TcxGridDBColumn;
    tvAllowMeAllowMeasureIssues: TcxGridDBColumn;
    tvAllowMeAllowReassignCustomApps: TcxGridDBColumn;
    tvAllowMeAllowTimeTracking: TcxGridDBColumn;
    tvAllowMeAllowPriceSchedule: TcxGridDBColumn;
    tvAllowMeAllowOvertime: TcxGridDBColumn;
    tvAllowMeProductionBidandMerch: TcxGridDBColumn;
    tvAllowMeProductionOP: TcxGridDBColumn;
    tvAllowMeAllowTimeCardExceptions: TcxGridDBColumn;
    tvAllowMeAllowRoomChange: TcxGridDBColumn;
    tvAllowMeAllowLotSales: TcxGridDBColumn;
    tvAllowMeAllowFinalizeJobs: TcxGridDBColumn;
    tvAllowMeAllowMeasure: TcxGridDBColumn;
    tvAllowMeAllowOptionsCategories: TcxGridDBColumn;
    tvAllowMeAllowProjectSetup: TcxGridDBColumn;
    tvAllowMeAllowArchive: TcxGridDBColumn;
    tvAllowMeAllowCustomSalesManagement: TcxGridDBColumn;
    tvAllowMeAllowELT: TcxGridDBColumn;
    tvAllowMeAllowPSM: TcxGridDBColumn;
    tvAllowMeAllowAllProductionAudits: TcxGridDBColumn;
    tvAllowMeAllowTimeTasks: TcxGridDBColumn;
    tvAllowMeNotifyNewBid: TcxGridDBColumn;
    tvAllowMeAllowAccounting: TcxGridDBColumn;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAllowMe: TfrmAllowMe;

implementation

{$R *.dfm}

uses udmGASBinder;

procedure TfrmAllowMe.acCancelExecute(Sender: TObject);
begin
  if cdsUsers.State in [dsEdit, dsinsert] then cdsUsers.Post;
  if cdsUsers.ChangeCount > 0 then cdsUsers.CancelUpdates;
end;

procedure TfrmAllowMe.acSaveExecute(Sender: TObject);
begin
  if cdsUsers.State in [dsEdit, dsinsert] then cdsUsers.Post;
  if cdsUsers.ChangeCount > 0 then cdsUsers.ApplyUpdates(0);
end;

procedure TfrmAllowMe.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    cdsUsers.Active and (cdsUsers.State in [dsEdit, dsInsert]) or (cdsUsers.ChangeCount > 0);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAllowMe.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if cdsUsers.State in [dsEdit, dsinsert] then cdsUsers.Post;

  if cdsUsers.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      cdsUsers.ApplyUpdates(0);
    end
    else
    begin
      cdsUsers.CancelUpdates;
    end;
  end;
end;

procedure TfrmAllowMe.FormShow(Sender: TObject);
begin
  cdsUsers.Close;
  cdsUsers.Open;
end;

end.
