unit ufrmWOform;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxGraphics,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxDropDownEdit,
  cxDBLookupComboBox, cxHyperLinkEdit, cxLookupEdit, cxDBLookupEdit, cxMemo,
  cxDBEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, Buttons,
  StdCtrls, cxMaskEdit, cxContainer, cxLabel, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmWOform = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    lblWoNumber: TcxLabel;
    edWoNumber: TcxDBTextEdit;
    lblJobNumber: TcxLabel;
    edJobNumber: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblJobClass: TcxLabel;
    edJobClass: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblBuyer: TcxLabel;
    edBuyer: TcxDBTextEdit;
    lblOwner: TcxLabel;
    edOwner: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    lblStreetAddress: TcxLabel;
    edStreetName: TcxDBTextEdit;
    lblLotNumber: TcxLabel;
    edStreetNum: TcxDBTextEdit;
    lblStreetNum: TcxLabel;
    edJobLocation: TcxDBComboBox;
    edSuitePOBox: TcxDBTextEdit;
    pnlStage1: TJvCaptionPanel;
    lblOneComplete: TLabel;
    lblDiscussed: TLabel;
    lblCustApproved: TLabel;
    lblJobDelay: TLabel;
    lblRequestCause: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    edLoggedIn: TcxDBDateEdit;
    lblWorkorderClass: TcxLabel;
    cbWorkorderClass: TcxDBComboBox;
    lblReinstateDate: TcxLabel;
    edReinstateDate: TcxDBDateEdit;
    lblWhoRequested: TcxLabel;
    edWhoRequested: TcxDBTextEdit;
    lblProblemArises: TcxLabel;
    edProblemArises: TcxDBDateEdit;
    lblRequestTurnedIn: TcxLabel;
    edRequestTurnedIn: TcxDBDateEdit;
    cxLabel4: TcxLabel;
    edworkorderCancelDate: TcxDBDateEdit;
    dbStage1Complete: TcxDBDateEdit;
    dbSolutionDiscussed: TcxDBDateEdit;
    dbCustomerApproved: TcxDBDateEdit;
    cbCauseJobDelay: TcxDBComboBox;
    cbRequestCause: TcxDBComboBox;
    lblRegion: TcxLabel;
    cbRegion: TcxDBComboBox;
    cxGrid2: TcxGrid;
    gvRequests: TcxGridDBTableView;
    gvRequestsID: TcxGridDBColumn;
    gvRequestsJobID: TcxGridDBColumn;
    gvRequestswonum: TcxGridDBColumn;
    gvRequestsType: TcxGridDBColumn;
    gvRequestsComments: TcxGridDBColumn;
    gvRequestsRoom_Num: TcxGridDBColumn;
    gvRequestsCab_Num: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cbBillable: TcxDBComboBox;
    cbLogistics: TcxDBComboBox;
    cxLabel8: TcxLabel;
    edWhoRequestedPhone: TcxDBTextEdit;
    pnlStage2: TJvCaptionPanel;
    Label5: TLabel;
    Label3: TLabel;
    edWorkorderWritten: TcxDBDateEdit;
    lblWorkorderWritten: TcxLabel;
    cxLabel2: TcxLabel;
    edTargetedShopComplete: TcxDBDateEdit;
    grdParts: TcxGrid;
    gvParts: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    Level2: TcxGridLevel;
    dbStage2Complete: TcxDBDateEdit;
    edPartsNeededHeader: TcxDBTextEdit;
    grdInstructions: TcxGrid;
    gvInstructions: TcxGridDBTableView;
    gvInstructionsID: TcxGridDBColumn;
    gvInstructionswonum: TcxGridDBColumn;
    gvInstructionsQuantity: TcxGridDBColumn;
    gvInstructionsParts: TcxGridDBColumn;
    gvInstructionsInstructions: TcxGridDBColumn;
    gvInstructionsWood_Type: TcxGridDBColumn;
    gvInstructionsFinish_Type: TcxGridDBColumn;
    gvInstructionsFinish_Color: TcxGridDBColumn;
    Level4: TcxGridLevel;
    memComments: TcxDBMemo;
    lblComments: TcxLabel;
    cxLabel1: TcxLabel;
    edTargetFinishComplete: TcxDBDateEdit;
    pnlStage3: TJvCaptionPanel;
    Label7: TLabel;
    lblWoReceived: TcxLabel;
    edWoReceived: TcxDBDateEdit;
    lblPartsReceived: TcxLabel;
    edPartsReceived: TcxDBDateEdit;
    lblBinNumber: TcxLabel;
    edBinNumber: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    edTurnedintoStainDept: TcxDBDateEdit;
    dbStage3Complete: TcxDBDateEdit;
    pnlStage4: TJvCaptionPanel;
    Label10: TLabel;
    lblScheduledBy: TcxLabel;
    edScheduledBy: TcxDBLookupComboBox;
    lblConfirmedWith: TcxLabel;
    edConfirmedWith: TcxDBTextEdit;
    lblApptDate: TcxLabel;
    edApptDate: TcxDBDateEdit;
    lblTechnician: TcxLabel;
    edTechnician: TcxDBTextEdit;
    edWorkorderScheduled: TcxDBDateEdit;
    cxLabel6: TcxLabel;
    dbStage4Complete: TcxDBDateEdit;
    lblStopNum: TcxLabel;
    edStopNum: TcxDBTextEdit;
    lblAppointmentTime: TcxLabel;
    edAppointmentTime: TcxDBTextEdit;
    lblArrivalTime: TcxLabel;
    edArrivalTime: TcxDBTextEdit;
    pnlStage5: TJvCaptionPanel;
    Label12: TLabel;
    dbStage5Complete: TcxDBDateEdit;
    pnlStage6: TJvCaptionPanel;
    Label13: TLabel;
    edDocsImagesComplete: TcxDBDateEdit;
    cxLabel3: TcxLabel;
    dbStage6Complete: TcxDBDateEdit;
    dbWOErrorsComplete: TcxDBDateEdit;
    lblWOErrorsComplete: TcxLabel;
    JvCaptionPanel9: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    grdFollowUpDBTableView1: TcxGridDBTableView;
    grdFollowUpDBTableView1datelogged: TcxGridDBColumn;
    grdFollowUpDBTableView1userlogged: TcxGridDBColumn;
    grdFollowUpDBTableView1Contact: TcxGridDBColumn;
    grdFollowUpDBTableView1why: TcxGridDBColumn;
    grdFollowUpDBTableView1changeto: TcxGridDBColumn;
    grdFollowUpLevel1: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sWOID, sWOnum : String;
  end;

var
  frmWOform: TfrmWOform;

implementation
uses udmPctToday, ufrmPctToday, udmSalesDashboard; 

{$R *.dfm}

procedure TfrmWOform.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;
end;

procedure TfrmWOform.FormShow(Sender: TObject);
begin
  inherited;
//  JvCaptionPanel1.SetFocus;

  if sWoNum = '' then sWoNum := '0';

  //customer requests
  with dmPctToday.qryWorkOrder do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Workorder_View WHERE ID = ''' + sWOID + '''');
    Open;
    end;    // with

  //Requests for Action
  with dmPctToday.qryRequests2 do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Workorder_Requests WHERE woID = ''' + sWOID + '''');
    Open;
    end;

   //Parts and Instructions
  with dmPctToday.qryInstructions do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Workorder_Instructions WHERE wonum = ''' + sWOnum + '''');
    Open;
    end;

  //parts ordered/vendor
  with dmPctToday.qryworkorderparts do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM workorder_parts WHERE wonum = ''' + sWOnum + '''');
    Open;
    end;

  with dmPctToday.qryFollowup do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Changelog_Workorder WHERE ((wonum = ''' + sWoNum + ''') OR (WOID = '''+sWOID+''')) ORDER BY LogInDate DESC');
    Open;
  end;
end;

end.
