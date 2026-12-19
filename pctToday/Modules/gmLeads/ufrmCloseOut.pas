unit ufrmCloseOut;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, System.UITypes, System.TypInfo,
  System.Rtti, cxLabel, cxDBLabel, System.StrUtils, Vcl.Menus, Vcl.DBCtrls,
  System.DateUtils, dxUIAClasses, cxCurrencyEdit;

type
  TControlProc = reference to procedure (const AControl: TControl);

type
  TfrmCloseOut = class(TForm)
    pnlToolbar: TPanel;
    pnlMain: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnAdmin: TToolButton;
    datCabinet: TADODataSet;
    datAppliance: TADODataSet;
    dsCabinet: TDataSource;
    dsAppliance: TDataSource;
    updLostStatusStage: TADOCommand;
    datCounterTop: TADODataSet;
    dsCounterTop: TDataSource;
    datFloor: TADODataSet;
    dsFloor: TDataSource;
    datDesign: TADODataSet;
    dsDesign: TDataSource;
    datWindow: TADODataSet;
    dsWindow: TDataSource;
    qryCabCompetitors: TADODataSet;
    dsCabCompetitors: TDataSource;
    qryJobInfo: TADODataSet;
    qryAppCompetitors: TADODataSet;
    dsAppCompetitors: TDataSource;
    qrySSCompetitors: TADODataSet;
    dsSSCompetitors: TDataSource;
    qryFLCompetitors: TADODataSet;
    dsFLCompetitors: TDataSource;
    qryDSCompetitors: TADODataSet;
    dsDSCompetitors: TDataSource;
    qryWCCompetitors: TADODataSet;
    dsWCCompetitors: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    Label16: TLabel;
    edtJobNum: TcxDBTextEdit;
    Label18: TLabel;
    edtPart: TcxDBTextEdit;
    Label20: TLabel;
    edtJobName: TcxDBTextEdit;
    Label22: TLabel;
    edtJobLocation: TcxDBTextEdit;
    Label23: TLabel;
    edtContractor: TcxDBTextEdit;
    dsJobInfo: TDataSource;
    qryCabClosedReason: TADODataSet;
    dsCabClosedReason: TDataSource;
    qryCabClosedDetail: TADODataSet;
    dsCabClosedDetail: TDataSource;
    dsAppClosedDetail: TDataSource;
    qryAppClosedDetail: TADODataSet;
    dsAppClosedReason: TDataSource;
    qryAppClosedReason: TADODataSet;
    dsSSClosedDetail: TDataSource;
    qrySSClosedDetail: TADODataSet;
    dsSSClosedReason: TDataSource;
    qrySSClosedReason: TADODataSet;
    dsFLClosedDetail: TDataSource;
    qryFLClosedDetail: TADODataSet;
    dsFLClosedReason: TDataSource;
    qryFLClosedReason: TADODataSet;
    dsDSClosedDetail: TDataSource;
    qryDSClosedDetail: TADODataSet;
    dsDSClosedReason: TDataSource;
    qryDSClosedReason: TADODataSet;
    dsWCClosedDetail: TDataSource;
    qryWCClosedDetail: TADODataSet;
    dsWCClosedReason: TDataSource;
    qryWCClosedReason: TADODataSet;
    qryNAID: TADODataSet;
    btnReviewed: TButton;
    qryTLClosedReason: TADODataSet;
    dsTLClosedReason: TDataSource;
    qryTLClosedDetail: TADODataSet;
    dsTLClosedDetail: TDataSource;
    datTile: TADODataSet;
    dsTile: TDataSource;
    qryTLCompetitors: TADODataSet;
    dsTLCompetitors: TDataSource;
    ScrollBox1: TScrollBox;
    pnlCabinet: TJvCaptionPanel;
    Label1: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    lbCabBid: TLabel;
    Label11: TLabel;
    Label25: TLabel;
    mClosedCabinetCommentsBid: TcxDBMemo;
    edtClosedCabinetDateBid: TcxDBDateEdit;
    btnReOpenCabBid: TButton;
    edtCabClosedBy: TcxDBTextEdit;
    edtCabStage: TcxDBTextEdit;
    cbCompetitorsCabinetBid: TcxDBLookupComboBox;
    cbCabClosedReason: TcxDBLookupComboBox;
    cbCabClosedDetail: TcxDBLookupComboBox;
    pnlAppliance: TJvCaptionPanel;
    Label4: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Label3: TLabel;
    lbAppBid: TLabel;
    Label19: TLabel;
    Label28: TLabel;
    edtClosedApplianceDateBid: TcxDBDateEdit;
    mClosedApplianceCommentsBid: TcxDBMemo;
    btnReOpenAppBid: TButton;
    edtApplianceClosedBy: TcxDBTextEdit;
    edtApplianceStage: TcxDBTextEdit;
    cbCompetitorsApplianceBid: TcxDBLookupComboBox;
    cbAppClosedReason: TcxDBLookupComboBox;
    cbAppClosedDetail: TcxDBLookupComboBox;
    pnlCounterTop: TJvCaptionPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    lbSSBid: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    edtClosedCounterTopDateBid: TcxDBDateEdit;
    mClosedCounterTopCommentsBid: TcxDBMemo;
    btnReOpenSSBid: TButton;
    edtCounterTopClosedBy: TcxDBTextEdit;
    edtCounterTopStage: TcxDBTextEdit;
    cbCompetitorsCounterTopBid: TcxDBLookupComboBox;
    cbSSClosedReason: TcxDBLookupComboBox;
    cbSSClosedDetail: TcxDBLookupComboBox;
    pnlFloor: TJvCaptionPanel;
    Labelt12: TLabel;
    Labelt13: TLabel;
    Labelt14: TLabel;
    Labelt15: TLabel;
    lbFLBid: TLabel;
    Labelt21: TLabel;
    Label31: TLabel;
    edtClosedFloorDateBid: TcxDBDateEdit;
    mClosedFloorCommentsBid: TcxDBMemo;
    btnReOpenFLBid: TButton;
    edtFloorStage: TcxDBTextEdit;
    edyFloorClosedBy: TcxDBTextEdit;
    cbCompetitorsFloorBid: TcxDBLookupComboBox;
    cbFLClosedReason: TcxDBLookupComboBox;
    cbFLClosedDetail: TcxDBLookupComboBox;
    pnlTile: TJvCaptionPanel;
    Label6: TLabel;
    Label10: TLabel;
    Label17: TLabel;
    Label21: TLabel;
    Label24: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    edtClosedTileDateBid: TcxDBDateEdit;
    mClosedTileCommentsBid: TcxDBMemo;
    btnReOpenTLBid: TButton;
    edtTileStage: TcxDBTextEdit;
    edtTileClosedBy: TcxDBTextEdit;
    cbCompetitorsTileBid: TcxDBLookupComboBox;
    cbTLClosedReason: TcxDBLookupComboBox;
    cbTLClosedDetail: TcxDBLookupComboBox;
    pnlDesign: TJvCaptionPanel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    lbDSBid: TLabel;
    Label42: TLabel;
    Label33: TLabel;
    edtClosedDesignDateBid: TcxDBDateEdit;
    mClosedDesignCommentsBid: TcxDBMemo;
    btnReOpenDSBid: TButton;
    edtDesignStage: TcxDBTextEdit;
    edtDesignClosedBy: TcxDBTextEdit;
    cbCompetitorsDesignBid: TcxDBLookupComboBox;
    cbDSClosedReason: TcxDBLookupComboBox;
    cbDSClosedDetail: TcxDBLookupComboBox;
    pnlWindow: TJvCaptionPanel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    lbWCBid: TLabel;
    Label56: TLabel;
    Label43: TLabel;
    edtClosedWindowDateBid: TcxDBDateEdit;
    mClosedWindowCommentsBid: TcxDBMemo;
    btnReOpenWCBid: TButton;
    edtWindowClosedBy: TcxDBTextEdit;
    edtWindowStage: TcxDBTextEdit;
    cbCompetitorsWindowBid: TcxDBLookupComboBox;
    cbWCClosedReason: TcxDBLookupComboBox;
    cbWCClosedDetail: TcxDBLookupComboBox;
    qryWDClosedReason: TADODataSet;
    dsWDClosedReason: TDataSource;
    qryWDClosedDetail: TADODataSet;
    dsWDClosedDetail: TDataSource;
    datWood: TADODataSet;
    dsWood: TDataSource;
    qryWDCompetitors: TADODataSet;
    dsWDCompetitors: TDataSource;
    pnlWood: TJvCaptionPanel;
    Label32: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label41: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    edtClosedWoodDateBid: TcxDBDateEdit;
    mClosedWoodCommentsBid: TcxDBMemo;
    btnReOpenWDBid: TButton;
    edtWoodStage: TcxDBTextEdit;
    edtWoodClosedBy: TcxDBTextEdit;
    cbCompetitorsWoodBid: TcxDBLookupComboBox;
    cbWDClosedReason: TcxDBLookupComboBox;
    cbWDClosedDetail: TcxDBLookupComboBox;
    pnlCarpet: TJvCaptionPanel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label55: TLabel;
    Label57: TLabel;
    edtClosedCarpetDateBid: TcxDBDateEdit;
    mClosedCarpetCommentsBid: TcxDBMemo;
    btnReOpenCPBid: TButton;
    edtCarpetStage: TcxDBTextEdit;
    edtCarpetClosedBy: TcxDBTextEdit;
    cbCompetitorsCarpetBid: TcxDBLookupComboBox;
    cbCPClosedReason: TcxDBLookupComboBox;
    cbCPClosedDetail: TcxDBLookupComboBox;
    qryCPClosedReason: TADODataSet;
    dsCPClosedReason: TDataSource;
    qryCPClosedDetail: TADODataSet;
    dsCPClosedDetail: TDataSource;
    datCarpet: TADODataSet;
    dsCarpet: TDataSource;
    qryCPCompetitors: TADODataSet;
    dsCPCompetitors: TDataSource;
    updBidRevsionStatus: TADOCommand;
    pnlDecision: TJvCaptionPanel;
    Label58: TLabel;
    cbDecision: TcxDBComboBox;
    datDecision: TADODataSet;
    dsDecision: TDataSource;
    Label59: TLabel;
    cbDecisionBidRevisionID: TcxDBLookupComboBox;
    qryBidRevisions: TADODataSet;
    dsBidRevisions: TDataSource;
    edtDecisionDate: TcxDBDateEdit;
    Label60: TLabel;
    Label61: TLabel;
    edtDecisionBy: TcxDBTextEdit;
    Label62: TLabel;
    edtAwardedAmount: TcxDBCurrencyEdit;
    Label63: TLabel;
    edtAwardedPriceLF: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datCabinetBeforePost(DataSet: TDataSet);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure edtClosedApplianceDateBidPropertiesCloseUp(Sender: TObject);
    procedure edtClosedWindowDateBidPropertiesCloseUp(Sender: TObject);
    procedure edtClosedCounterTopDateBidPropertiesCloseUp(Sender: TObject);
    procedure edtClosedDesignDateBidPropertiesCloseUp(Sender: TObject);
    procedure btnReOpenAppBidClick(Sender: TObject);
    procedure btnReOpenSSBidClick(Sender: TObject);
    procedure btnReOpenFLBidClick(Sender: TObject);
    procedure btnReOpenDSBidClick(Sender: TObject);
    procedure btnReOpenWCBidClick(Sender: TObject);
    procedure btnReOpenCabBidClick(Sender: TObject);
    procedure datApplianceBeforePost(DataSet: TDataSet);
    procedure edtClosedCabinetDateBidPropertiesCloseUp(Sender: TObject);
    procedure cbCabClosedReasonExit(Sender: TObject);
    procedure cbAppClosedReasonExit(Sender: TObject);
    procedure cbSSClosedReasonExit(Sender: TObject);
    procedure cbFLClosedReasonExit(Sender: TObject);
    procedure cbDSClosedReasonExit(Sender: TObject);
    procedure cbWCClosedReasonExit(Sender: TObject);
    procedure cbSSClosedReasonPropertiesChange(Sender: TObject);
    procedure cbCabClosedReasonPropertiesChange(Sender: TObject);
    procedure cbAppClosedReasonPropertiesChange(Sender: TObject);
    procedure cbFLClosedReasonPropertiesChange(Sender: TObject);
    procedure cbDSClosedReasonPropertiesChange(Sender: TObject);
    procedure cbWCClosedReasonPropertiesChange(Sender: TObject);
    procedure btnReviewedClick(Sender: TObject);
    procedure cbTLClosedReasonExit(Sender: TObject);
    procedure cbTLClosedDetailExit(Sender: TObject);
    procedure edtClosedFloorDateBidPropertiesCloseUp(Sender: TObject);
    procedure edtClosedTileDateBidPropertiesCloseUp(Sender: TObject);
    procedure btnReOpenTLBidClick(Sender: TObject);
    procedure btnReOpenWDBidClick(Sender: TObject);
    procedure cbWDClosedReasonPropertiesChange(Sender: TObject);
    procedure cbTLClosedReasonPropertiesChange(Sender: TObject);
    procedure cbWDClosedReasonExit(Sender: TObject);
    procedure cbWDClosedDetailExit(Sender: TObject);
    procedure edtClosedWoodDateBidPropertiesCloseUp(Sender: TObject);
    procedure cbCPClosedReasonExit(Sender: TObject);
    procedure cbCPClosedReasonPropertiesChange(Sender: TObject);
    procedure cbCPClosedDetailExit(Sender: TObject);
    procedure edtClosedCarpetDateBidPropertiesCloseUp(Sender: TObject);
    procedure btnReOpenCPBidClick(Sender: TObject);
    procedure datDecisionBeforePost(DataSet: TDataSet);
    procedure datDecisionNewRecord(DataSet: TDataSet);
    procedure datCabinetAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    FJobID: integer;
    FShowCounterTop: boolean;
    FShowAppliance: boolean;
    FUserID: String;
    FIsAdmin: boolean;
    FShowFloor: boolean;
    FShowDesign: boolean;
    FShowWindow: boolean;
    FAppClosedBid, FSSClosedBid, FFLClosedBid, FDSClosedBid, FWCClosedBid: boolean;
    FTLClosedBid, FWDClosedBid, FCPClosedBid: boolean;
    FAppClosedSale, FSSClosedSale, FFLClosedSale, FDSClosedSale, FWCClosedSale: boolean;
    FTLClosedSale, FWDClosedSale, FCPClosedSale: boolean;
    FCabClosedBid, FCabClosedSale: boolean;
    FIsCabSold, FIsAppSold, FIsSSSold, FIsFLSold, FIsDSSold, FIsWCSold: Boolean;
    FIsTLSold, FIsWDSold, FIsCPSold: Boolean;
    FHasCab,FHasApp, FHasSS, FHasFL, FHasDS, FHasWC: Boolean;
    FHasTL, FHasWD, FHasCP: boolean;
    FAccountManager: boolean;
    FShowCabinets: boolean;
    FCabNAID, FAppNAID, FSSNAID, FFLNAID, FDSNAID, FWCNAID: integer;
    FTLNAID, FWDNAID, FCPNAID: integer;
    FShowTile: boolean;
    FShowWood: boolean;
    FShowCarpet: boolean;
    FProduction: boolean;
    FShowDecision: boolean;
    FBidResultDate: TDateTime;
    procedure GetProductLinesData(const aJobID: integer);
    function HasStyleDisabledProp(AControl: TcxControl): Boolean;
    procedure SetStyleDisabed;
    procedure UpdateLostStatusStage(const aJobID: integer);
    procedure LockDownCabinet;
    procedure LockDownAppliance;
    procedure LockDownCounterTop;
    procedure LockDownFloor;
    procedure LockDownTile;
    procedure LockDownWood;
    procedure LockDownCarpet;
    procedure LockDownDesign;
    procedure LockDownWindow;
    procedure SetNAID;
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ShowCabinets: boolean read FShowCabinets write FShowCabinets;
    property ShowAppliance: boolean read FShowAppliance write FShowAppliance;
    property ShowCounterTop: boolean read FShowCounterTop write FShowCounterTop;
    property ShowFloor: boolean read FShowFloor write FShowFloor;
    property ShowTile: boolean read FShowTile write FShowTile;
    property ShowWood: boolean read FShowWood write FShowWood;
    property ShowCarpet: boolean read FShowCarpet write FShowCarpet;
    property ShowDesign: boolean read FShowDesign write FShowDesign;
    property ShowWindow: boolean read FShowWindow write FShowWindow;
    property ShowDecision: boolean read FShowDecision write FShowDecision;
    property AccountManager: boolean read FAccountManager write FAccountManager;
    property UserID: String read FUserID write FUserID;
    property IsAdmin: boolean read FIsAdmin write FIsAdmin;
    property Production: boolean read FProduction write FProduction;
  end;

var
  frmCloseOut: TfrmCloseOut;

implementation

{$R *.dfm}

uses udmLeads, udmSalesDEF, ufrmNotAwarded, ugasBinder;

procedure TfrmCloseOut.acCancelExecute(Sender: TObject);
begin
  if datCabinet.State in dsEditModes then datCabinet.Cancel;
  if datAppliance.State in dsEditModes then datAppliance.Cancel;
  if datCounterTop.State in dsEditModes then datCounterTop.Cancel;
  if datFloor.State in dsEditModes then datFloor.Cancel;
  if datTile.State in dsEditModes then datTile.Cancel;
  if datWood.State in dsEditModes then datWood.Cancel;
  if datCarpet.State in dsEditModes then datCarpet.Cancel;
  if datDesign.State in dsEditModes then datDesign.Cancel;
  if datWindow.State in dsEditModes then datWindow.Cancel;
  if datDecision.State in dsEditModes then datDecision.Cancel;
end;

procedure TfrmCloseOut.acSaveExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if datCabinet.State in dsEditModes then datCabinet.Post;
    if datAppliance.State in dsEditModes then datAppliance.Post;
    if datCounterTop.State in dsEditModes then datCounterTop.Post;
    if datFloor.State in dsEditModes then datFloor.Post;
    if datTile.State in dsEditModes then datTile.Post;
    if datWood.State in dsEditModes then datWood.Post;
    if datCarpet.State in dsEditModes then datCarpet.Post;
    if datDesign.State in dsEditModes then datDesign.Post;
    if datWindow.State in dsEditModes then datWindow.Post;
    if datDecision.State in dsEditModes then datDecision.Post;
    UpdateLostStatusStage(FJobID);
    btnAdmin.Down := False;
    ToolBar1.SetFocus;
    GetProductLinesData(JobID);
  end;
end;

procedure TfrmCloseOut.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datCabinet.State in dsEditModes) or
     (datAppliance.State in dsEditModes) or
      (datCounterTop.State in dsEditModes) or
       (datFloor.State in dsEditModes) or
        (datTile.State in dsEditModes) or
         (datWood.State in dsEditModes) or
          (datCarpet.State in dsEditModes) or
           (datDesign.State in dsEditModes) or
            (datWindow.State in dsEditModes) or
             (datDecision.State in dsEditModes));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCloseOut.btnAdminClick(Sender: TObject);
begin
  LockDownCabinet;
  LockDownAppliance;
  LockDownCounterTop;
  LockDownFloor;
  LockDownTile;
  LockDownWood;
  LockDownCarpet;
  LockDownDesign;
  LockDownWindow;
end;

procedure TfrmCloseOut.btnReOpenAppBidClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Re-open this?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datAppliance.State in dsEditModes) then datAppliance.Edit;
    datAppliance.FieldByName('LostBid_Date').Clear;
    datAppliance.FieldByName('LostBid_Reason').Clear;
    datAppliance.FieldByName('LostBid_Detail').Clear;
    datAppliance.FieldByName('LostBid_AwardedTo').Clear;
    datAppliance.FieldByName('LostBid_Comments').Clear;
    datAppliance.FieldByName('Closed_By').Clear;
    datAppliance.FieldByName('Closed_Date').Clear;
    datAppliance.FieldByName('ClosedBidDetailID').Clear;
    datAppliance.FieldByName('CompetitorID').Clear;
    datAppliance.FieldByName('LostBid_Comments').AsString :=
      'Re-Open By '+FUserID+chr(10)+'Re-Open Date '+ DateToStr(Now);

    datAppliance.FieldByName('LostSale_Date').Clear;
    datAppliance.FieldByName('LostSale_Reason').Clear;
    datAppliance.FieldByName('ClosedSaleDetailID').Clear;
    datAppliance.FieldByName('LostSale_AwardedTo').Clear;
    datAppliance.FieldByName('LostSale_Comments').Clear;
  end;
end;

procedure TfrmCloseOut.btnReOpenDSBidClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Re-open this?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datDesign.State in dsEditModes) then datDesign.Edit;
    datDesign.FieldByName('LostBid_Date').Clear;
    datDesign.FieldByName('LostBid_Reason').Clear;
    datDesign.FieldByName('LostBid_Detail').Clear;
    datDesign.FieldByName('LostBid_AwardedTo').Clear;
    datDesign.FieldByName('LostBid_Comments').Clear;
    datDesign.FieldByName('Closed_By').Clear;
    datDesign.FieldByName('Closed_Date').Clear;
    datDesign.FieldByName('ClosedBidDetailID').Clear;
    datDesign.FieldByName('CompetitorID').Clear;
    datDesign.FieldByName('LostBid_Comments').AsString :=
      'Re-Open By '+FUserID+chr(10)+'Re-Open Date '+ DateToStr(Now);

    datDesign.FieldByName('LostSale_Date').Clear;
    datDesign.FieldByName('LostSale_Reason').Clear;
    datDesign.FieldByName('ClosedSaleDetailID').Clear;
    datDesign.FieldByName('LostSale_AwardedTo').Clear;
    datDesign.FieldByName('LostSale_Comments').Clear;
  end;
end;

procedure TfrmCloseOut.btnReOpenFLBidClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Re-open this?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datFloor.State in dsEditModes) then datFloor.Edit;
    datFloor.FieldByName('LostBid_Date').Clear;
    datFloor.FieldByName('LostBid_Reason').Clear;
    datFloor.FieldByName('LostBid_Detail').Clear;
    datFloor.FieldByName('LostBid_AwardedTo').Clear;
    datFloor.FieldByName('LostBid_Comments').Clear;
    datFloor.FieldByName('Closed_By').Clear;
    datFloor.FieldByName('Closed_Date').Clear;
    datFloor.FieldByName('ClosedBidDetailID').Clear;
    datFloor.FieldByName('CompetitorID').Clear;
    datFloor.FieldByName('LostBid_Comments').AsString :=
      'Re-Open By '+FUserID+chr(10)+'Re-Open Date '+ DateToStr(Now);

    datFloor.FieldByName('LostSale_Date').Clear;
    datFloor.FieldByName('LostSale_Reason').Clear;
    datFloor.FieldByName('ClosedSaleDetailID').Clear;
    datFloor.FieldByName('LostSale_AwardedTo').Clear;
    datFloor.FieldByName('LostSale_Comments').Clear;
  end;
end;

procedure TfrmCloseOut.btnReOpenSSBidClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Re-open this?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datCounterTop.State in dsEditModes) then datCounterTop.Edit;
    datCounterTop.FieldByName('LostBid_Date').Clear;
    datCounterTop.FieldByName('LostBid_Reason').Clear;
    datCounterTop.FieldByName('LostBid_Detail').Clear;
    datCounterTop.FieldByName('LostBid_AwardedTo').Clear;
    datCounterTop.FieldByName('LostBid_Comments').Clear;
    datCounterTop.FieldByName('Closed_By').Clear;
    datCounterTop.FieldByName('Closed_Date').Clear;
    datCounterTop.FieldByName('ClosedBidDetailID').Clear;
    datCounterTop.FieldByName('CompetitorID').Clear;
    datCounterTop.FieldByName('LostBid_Comments').AsString :=
      'Re-Open By '+FUserID+chr(10)+'Re-Open Date '+ DateToStr(Now);

    datCounterTop.FieldByName('LostSale_Date').Clear;
    datCounterTop.FieldByName('LostSale_Reason').Clear;
    datCounterTop.FieldByName('ClosedSaleDetailID').Clear;
    datCounterTop.FieldByName('LostSale_AwardedTo').Clear;
    datCounterTop.FieldByName('LostSale_Comments').Clear;
  end;
end;

procedure TfrmCloseOut.btnReOpenTLBidClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Re-open this?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datTile.State in dsEditModes) then datTile.Edit;
    datTile.FieldByName('LostBid_Date').Clear;
    datTile.FieldByName('LostBid_Reason').Clear;
    datTile.FieldByName('LostBid_Detail').Clear;
    datTile.FieldByName('LostBid_AwardedTo').Clear;
    datTile.FieldByName('LostBid_Comments').Clear;
    datTile.FieldByName('Closed_By').Clear;
    datTile.FieldByName('Closed_Date').Clear;
    datTile.FieldByName('ClosedBidDetailID').Clear;
    datTile.FieldByName('CompetitorID').Clear;
    datTile.FieldByName('LostBid_Comments').AsString :=
      'Re-Open By '+FUserID+chr(10)+'Re-Open Date '+ DateToStr(Now);

    datTile.FieldByName('LostSale_Date').Clear;
    datTile.FieldByName('LostSale_Reason').Clear;
    datTile.FieldByName('ClosedSaleDetailID').Clear;
    datTile.FieldByName('LostSale_AwardedTo').Clear;
    datTile.FieldByName('LostSale_Comments').Clear;
  end;
end;

procedure TfrmCloseOut.btnReOpenWCBidClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Re-open this?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datWindow.State in dsEditModes) then datWindow.Edit;
    datWindow.FieldByName('LostBid_Date').Clear;
    datWindow.FieldByName('LostBid_Reason').Clear;
    datWindow.FieldByName('LostBid_Detail').Clear;
    datWindow.FieldByName('LostBid_AwardedTo').Clear;
    datWindow.FieldByName('LostBid_Comments').Clear;
    datWindow.FieldByName('Closed_By').Clear;
    datWindow.FieldByName('Closed_Date').Clear;
    datWindow.FieldByName('ClosedBidDetailID').Clear;
    datWindow.FieldByName('CompetitorID').Clear;
    datWindow.FieldByName('LostBid_Comments').AsString :=
      'Re-Open By '+FUserID+chr(10)+'Re-Open Date '+ DateToStr(Now);

    datWindow.FieldByName('LostSale_Date').Clear;
    datWindow.FieldByName('LostSale_Reason').Clear;
    datWindow.FieldByName('ClosedSaleDetailID').Clear;
    datWindow.FieldByName('LostSale_AwardedTo').Clear;
    datWindow.FieldByName('LostSale_Comments').Clear;
  end;
end;

procedure TfrmCloseOut.btnReOpenWDBidClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Re-open this?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datWood.State in dsEditModes) then datWood.Edit;
    datWood.FieldByName('LostBid_Date').Clear;
    datWood.FieldByName('LostBid_Reason').Clear;
    datWood.FieldByName('LostBid_Detail').Clear;
    datWood.FieldByName('LostBid_AwardedTo').Clear;
    datWood.FieldByName('LostBid_Comments').Clear;
    datWood.FieldByName('Closed_By').Clear;
    datWood.FieldByName('Closed_Date').Clear;
    datWood.FieldByName('ClosedBidDetailID').Clear;
    datWood.FieldByName('CompetitorID').Clear;
    datWood.FieldByName('LostBid_Comments').AsString :=
      'Re-Open By '+FUserID+chr(10)+'Re-Open Date '+ DateToStr(Now);

    datWood.FieldByName('LostSale_Date').Clear;
    datWood.FieldByName('LostSale_Reason').Clear;
    datWood.FieldByName('ClosedSaleDetailID').Clear;
    datWood.FieldByName('LostSale_AwardedTo').Clear;
    datWood.FieldByName('LostSale_Comments').Clear;
  end;
end;

procedure TfrmCloseOut.btnReviewedClick(Sender: TObject);
var
  frmNotAwarded: TfrmNotAwarded;
begin
  frmNotAwarded := TfrmNotAwarded.Create(Self);
  try
    frmNotAwarded.JobID := FJobID;
    frmNotAwarded.UserID := FUserID;
    frmNotAwarded.ShowModal;
  finally
    frmNotAwarded.Release;
  end;
end;

procedure TfrmCloseOut.btnReOpenCPBidClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Re-open this?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datCarpet.State in dsEditModes) then datCarpet.Edit;
    datCarpet.FieldByName('LostBid_Date').Clear;
    datCarpet.FieldByName('LostBid_Reason').Clear;
    datCarpet.FieldByName('LostBid_Detail').Clear;
    datCarpet.FieldByName('LostBid_AwardedTo').Clear;
    datCarpet.FieldByName('LostBid_Comments').Clear;
    datCarpet.FieldByName('Closed_By').Clear;
    datCarpet.FieldByName('Closed_Date').Clear;
    datCarpet.FieldByName('ClosedBidDetailID').Clear;
    datCarpet.FieldByName('CompetitorID').Clear;
    datCarpet.FieldByName('LostBid_Comments').AsString :=
      'Re-Open By '+FUserID+chr(10)+'Re-Open Date '+ DateToStr(Now);

    datCarpet.FieldByName('LostSale_Date').Clear;
    datCarpet.FieldByName('LostSale_Reason').Clear;
    datCarpet.FieldByName('ClosedSaleDetailID').Clear;
    datCarpet.FieldByName('LostSale_AwardedTo').Clear;
    datCarpet.FieldByName('LostSale_Comments').Clear;
  end;
end;

procedure TfrmCloseOut.cbCabClosedReasonExit(Sender: TObject);
begin
  if ((Length(cbCabClosedReason.Text) > 0) or
      (Length(cbCabClosedDetail.Text) > 0) or
       (Length(mClosedCabinetCommentsBid.Text) > 0)) and
        datCabinet.FieldByName('bidresultdate').IsNull then
  begin
    if not(datCabinet.State in [dsEdit]) then datCabinet.Edit;
    datCabinet.FieldByName('Closed_Date').AsDateTime := Now;
    datCabinet.FieldByName('Closed_By').AsString:= FUserID;
    datCabinet.FieldByName('bidresultdate').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbCabClosedReasonPropertiesChange(Sender: TObject);
begin
  qryCabClosedDetail.Close;
  qryCabCompetitors.Close;
  if datCabinet.State in [dsEdit, dsInsert] then
  begin
    qryCabClosedDetail.Parameters.ParamByName('Reason').Value := cbCabClosedReason.Text;
    qryCabClosedDetail.Parameters.ParamByName('Active').Value := 1;
    qryCabCompetitors.Parameters.ParamByName('Active').Value := 1;
  end
  else
  begin
    qryCabClosedDetail.Parameters.ParamByName('Reason').Value := cbCabClosedReason.Text;
    qryCabClosedDetail.Parameters.ParamByName('Active').Value := 0;
    qryCabCompetitors.Parameters.ParamByName('Active').Value := 0;
  end;
  qryCabClosedDetail.Open;
  qryCabCompetitors.Open;

  if cbCabClosedReason.Text = 'Lost' then
  begin
    cbCompetitorsCabinetBid.Enabled := True
  end
  else
  begin
    cbCompetitorsCabinetBid.Enabled := False;
    if datCabinet.State in [dsEdit, dsInsert] then
    begin
      datCabinet.FieldByName('CompetitorID').AsInteger := FCABNAID;
    end;
  end;
end;

procedure TfrmCloseOut.cbCPClosedDetailExit(Sender: TObject);
begin
  if ((Length(cbCPClosedReason.Text) > 0) or
      (Length(cbCPClosedDetail.Text) > 0) or
       (Length(mClosedCarpetCommentsBid.Text) > 0)) and
         datCarpet.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datCarpet.State in [dsEdit]) then datCarpet.Edit;
    datCarpet.FieldByName('Closed_Date').AsDateTime := Now;
    datCarpet.FieldByName('Closed_By').AsString:= FUserID;
    datCarpet.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbCPClosedReasonExit(Sender: TObject);
begin
  if ((Length(cbCPClosedReason.Text) > 0) or
      (Length(cbCPClosedDetail.Text) > 0) or
       (Length(mClosedCarpetCommentsBid.Text) > 0)) and
         datCarpet.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datCarpet.State in [dsEdit]) then datCarpet.Edit;
    datCarpet.FieldByName('Closed_Date').AsDateTime := Now;
    datCarpet.FieldByName('Closed_By').AsString:= FUserID;
    datCarpet.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbCPClosedReasonPropertiesChange(Sender: TObject);
begin
  qryCPClosedDetail.Close;
  qryCPCompetitors.Close;
  if datCarpet.State in [dsEdit, dsInsert] then
  begin
    qryCPClosedDetail.Parameters.ParamByName('Reason').Value := cbCPClosedReason.Text;
    qryCPClosedDetail.Parameters.ParamByName('Active').Value := 1;
    qryCPCompetitors.Parameters.ParamByName('Active').Value := 1;
  end
  else
  begin
    qryCPClosedDetail.Parameters.ParamByName('Reason').Value := cbCPClosedReason.Text;
    qryCPClosedDetail.Parameters.ParamByName('Active').Value := 0;
    qryCPCompetitors.Parameters.ParamByName('Active').Value := 0;
  end;
  qryCPClosedDetail.Open;
  qryCPCompetitors.Open;

  if cbCPClosedReason.Text = 'Lost' then
  begin
    cbCompetitorsCarpetBid.Enabled := True
  end
  else
  begin
    cbCompetitorsCarpetBid.Enabled := False;
    if datCarpet.State in [dsEdit, dsInsert] then
    begin
      datCarpet.FieldByName('CompetitorID').AsInteger := FCPNAID;
    end;
  end;
end;

procedure TfrmCloseOut.cbDSClosedReasonExit(Sender: TObject);
begin
  if ((Length(cbDSClosedReason.Text) > 0) or
      (Length(cbDSClosedDetail.Text) > 0) or
       (Length(mClosedDesignCommentsBid.Text) > 0)) and
         datDesign.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datDesign.State in [dsEdit]) then datDesign.Edit;
    datDesign.FieldByName('Closed_Date').AsDateTime := Now;
    datDesign.FieldByName('Closed_By').AsString:= FUserID;
    datDesign.FieldByName('LostBid_Date').AsDateTime := Now;
    datDesign.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbDSClosedReasonPropertiesChange(Sender: TObject);
begin
  qryDSClosedDetail.Close;
  qryDSCompetitors.Close;
  if datDesign.State in [dsEdit, dsInsert] then
  begin
    qryDSClosedDetail.Parameters.ParamByName('Reason').Value := cbDSClosedReason.Text;
    qryDSClosedDetail.Parameters.ParamByName('Active').Value := 1;
    qryDSCompetitors.Parameters.ParamByName('Active').Value := 1;
  end
  else
  begin
    qryDSClosedDetail.Parameters.ParamByName('Reason').Value := cbDSClosedReason.Text;
    qryDSClosedDetail.Parameters.ParamByName('Active').Value := 0;
    qryDSCompetitors.Parameters.ParamByName('Active').Value := 0;
  end;
  qryDSClosedDetail.Open;
  qryDSCompetitors.Open;

  if cbDSClosedReason.Text = 'Lost' then
  begin
    cbCompetitorsDesignBid.Enabled := True
  end
  else
  begin
    cbCompetitorsDesignBid.Enabled := False;
    if datDesign.State in [dsEdit, dsInsert] then
    begin
      datDesign.FieldByName('CompetitorID').AsInteger := FDSNAID;
    end;
  end;
end;

procedure TfrmCloseOut.cbFLClosedReasonExit(Sender: TObject);
begin
  if ((Length(cbFLClosedReason.Text) > 0) or
      (Length(cbFLClosedDetail.Text) > 0) or
       (Length(mClosedFloorCommentsBid.Text) > 0)) and
         datFloor.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datFloor.State in [dsEdit]) then datFloor.Edit;
    datFloor.FieldByName('Closed_Date').AsDateTime := Now;
    datFloor.FieldByName('Closed_By').AsString:= FUserID;
    datFloor.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbFLClosedReasonPropertiesChange(Sender: TObject);
begin
  qryFLClosedDetail.Close;
  qryFLCompetitors.Close;
  if datFloor.State in [dsEdit, dsInsert] then
  begin
    qryFLClosedDetail.Parameters.ParamByName('Reason').Value := cbFLClosedReason.Text;
    qryFLClosedDetail.Parameters.ParamByName('Active').Value := 1;
    qryFLCompetitors.Parameters.ParamByName('Active').Value := 1;
  end
  else
  begin
    qryFLClosedDetail.Parameters.ParamByName('Reason').Value := cbFLClosedReason.Text;
    qryFLClosedDetail.Parameters.ParamByName('Active').Value := 0;
    qryFLCompetitors.Parameters.ParamByName('Active').Value := 0;
  end;
  qryFLClosedDetail.Open;
  qryFLCompetitors.Open;

  if cbFLClosedReason.Text = 'Lost' then
  begin
    cbCompetitorsFloorBid.Enabled := True
  end
  else
  begin
    cbCompetitorsFloorBid.Enabled := False;
    if datFloor.State in [dsEdit, dsInsert] then
    begin
      datFloor.FieldByName('CompetitorID').AsInteger := FFLNAID;
    end;
  end;
end;

procedure TfrmCloseOut.cbSSClosedReasonExit(Sender: TObject);
begin
  if ((Length(cbSSClosedReason.Text) > 0) or
      (Length(cbSSClosedDetail.Text) > 0) or
       (Length(mClosedCounterTopCommentsBid.Text) > 0)) and
         datCounterTop.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datCounterTop.State in [dsEdit]) then datCounterTop.Edit;
    datCounterTop.FieldByName('Closed_Date').AsDateTime := Now;
    datCounterTop.FieldByName('Closed_By').AsString:= FUserID;
    datCounterTop.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbSSClosedReasonPropertiesChange(Sender: TObject);
begin
  qrySSClosedDetail.Close;
  qrySSCompetitors.Close;
  if datCounterTop.State in [dsEdit, dsInsert] then
  begin
    qrySSClosedDetail.Parameters.ParamByName('Reason').Value := cbSSClosedReason.Text;
    qrySSClosedDetail.Parameters.ParamByName('Active').Value := 1;
    qrySSCompetitors.Parameters.ParamByName('Active').Value := 1;
  end
  else
  begin
    qrySSClosedDetail.Parameters.ParamByName('Reason').Value := cbSSClosedReason.Text;
    qrySSClosedDetail.Parameters.ParamByName('Active').Value := 0;
    qrySSCompetitors.Parameters.ParamByName('Active').Value := 0;
  end;
  qrySSClosedDetail.Open;
  qrySSCompetitors.Open;

  if cbSSClosedReason.Text = 'Lost' then
  begin
    cbCompetitorsCounterTopBid.Enabled := True
  end
  else
  begin
    cbCompetitorsCounterTopBid.Enabled := False;
    if datCounterTop.State in [dsEdit, dsInsert] then
    begin
      datCounterTop.FieldByName('CompetitorID').AsInteger := FSSNAID;
    end;
  end;
end;

procedure TfrmCloseOut.cbTLClosedDetailExit(Sender: TObject);
begin
  if ((Length(cbTLClosedReason.Text) > 0) or
      (Length(cbTLClosedDetail.Text) > 0) or
       (Length(mClosedTileCommentsBid.Text) > 0)) and
         datTile.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datTile.State in [dsEdit]) then datTile.Edit;
    datTile.FieldByName('Closed_Date').AsDateTime := Now;
    datTile.FieldByName('Closed_By').AsString:= FUserID;
    datTile.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbTLClosedReasonExit(Sender: TObject);
begin
  if ((Length(cbTLClosedReason.Text) > 0) or
      (Length(cbTLClosedDetail.Text) > 0) or
       (Length(mClosedTileCommentsBid.Text) > 0)) and
         datTile.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datTile.State in [dsEdit]) then datTile.Edit;
    datTile.FieldByName('Closed_Date').AsDateTime := Now;
    datTile.FieldByName('Closed_By').AsString:= FUserID;
    datTile.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbTLClosedReasonPropertiesChange(Sender: TObject);
begin
  qryTLClosedDetail.Close;
  qryTLCompetitors.Close;
  if datTile.State in [dsEdit, dsInsert] then
  begin
    qryTLClosedDetail.Parameters.ParamByName('Reason').Value := cbTLClosedReason.Text;
    qryTLClosedDetail.Parameters.ParamByName('Active').Value := 1;
    qryTLCompetitors.Parameters.ParamByName('Active').Value := 1;
  end
  else
  begin
    qryTLClosedDetail.Parameters.ParamByName('Reason').Value := cbTLClosedReason.Text;
    qryTLClosedDetail.Parameters.ParamByName('Active').Value := 0;
    qryTLCompetitors.Parameters.ParamByName('Active').Value := 0;
  end;
  qryTLClosedDetail.Open;
  qryTLCompetitors.Open;

  if cbTLClosedReason.Text = 'Lost' then
  begin
    cbCompetitorsTileBid.Enabled := True
  end
  else
  begin
    cbCompetitorsTileBid.Enabled := False;
    if datTile.State in [dsEdit, dsInsert] then
    begin
      datTile.FieldByName('CompetitorID').AsInteger := FTLNAID;
    end;
  end;
end;

procedure TfrmCloseOut.cbWCClosedReasonExit(Sender: TObject);
begin
  if ((Length(cbWCClosedReason.Text) > 0) or
      (Length(cbWCClosedDetail.Text) > 0) or
       (Length(mClosedWindowCommentsBid.Text) > 0)) and
         datWindow.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datWindow.State in [dsEdit]) then datWindow.Edit;
    datWindow.FieldByName('Closed_Date').AsDateTime := Now;
    datWindow.FieldByName('Closed_By').AsString:= FUserID;
    datWindow.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbWCClosedReasonPropertiesChange(Sender: TObject);
begin
  qryWCClosedDetail.Close;
  qryWCCompetitors.Close;
  if datWindow.State in [dsEdit, dsInsert] then
  begin
    qryWCClosedDetail.Parameters.ParamByName('Reason').Value := cbWCClosedReason.Text;
    qryWCClosedDetail.Parameters.ParamByName('Active').Value := 1;
    qryWCCompetitors.Parameters.ParamByName('Active').Value := 1;
  end
  else
  begin
    qryWCClosedDetail.Parameters.ParamByName('Reason').Value := cbWCClosedReason.Text;
    qryWCClosedDetail.Parameters.ParamByName('Active').Value := 0;
    qryWCCompetitors.Parameters.ParamByName('Active').Value := 0;
  end;
  qryWCClosedDetail.Open;
  qryWCCompetitors.Open;

  if cbWCClosedReason.Text = 'Lost' then
  begin
    cbCompetitorsWindowBid.Enabled := True
  end
  else
  begin
    cbCompetitorsWindowBid.Enabled := False;
    if datWindow.State in [dsEdit, dsInsert] then
    begin
      datWindow.FieldByName('CompetitorID').AsInteger := FWCNAID;
    end;
  end;
end;

procedure TfrmCloseOut.cbWDClosedDetailExit(Sender: TObject);
begin
  if ((Length(cbWDClosedReason.Text) > 0) or
      (Length(cbWDClosedDetail.Text) > 0) or
       (Length(mClosedWoodCommentsBid.Text) > 0)) and
         datWood.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datWood.State in [dsEdit]) then datWood.Edit;
    datWood.FieldByName('Closed_Date').AsDateTime := Now;
    datWood.FieldByName('Closed_By').AsString:= FUserID;
    datWood.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbWDClosedReasonExit(Sender: TObject);
begin
  if ((Length(cbWDClosedReason.Text) > 0) or
      (Length(cbWDClosedDetail.Text) > 0) or
       (Length(mClosedWoodCommentsBid.Text) > 0)) and
         datWood.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datWood.State in [dsEdit]) then datWood.Edit;
    datWood.FieldByName('Closed_Date').AsDateTime := Now;
    datWood.FieldByName('Closed_By').AsString:= FUserID;
    datWood.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbWDClosedReasonPropertiesChange(Sender: TObject);
begin
  qryWDClosedDetail.Close;
  qryWDCompetitors.Close;
  if datWood.State in [dsEdit, dsInsert] then
  begin
    qryWDClosedDetail.Parameters.ParamByName('Reason').Value := cbWDClosedReason.Text;
    qryWDClosedDetail.Parameters.ParamByName('Active').Value := 1;
    qryWDCompetitors.Parameters.ParamByName('Active').Value := 1;
  end
  else
  begin
    qryWDClosedDetail.Parameters.ParamByName('Reason').Value := cbWDClosedReason.Text;
    qryWDClosedDetail.Parameters.ParamByName('Active').Value := 0;
    qryWDCompetitors.Parameters.ParamByName('Active').Value := 0;
  end;
  qryWDClosedDetail.Open;
  qryWDCompetitors.Open;

  if cbWDClosedReason.Text = 'Lost' then
  begin
    cbCompetitorsWoodBid.Enabled := True
  end
  else
  begin
    cbCompetitorsWoodBid.Enabled := False;
    if datWood.State in [dsEdit, dsInsert] then
    begin
      datWood.FieldByName('CompetitorID').AsInteger := FWDNAID;
    end;
  end;
end;

procedure TfrmCloseOut.cbAppClosedReasonExit(Sender: TObject);
begin
  if ((Length(cbAppClosedReason.Text) > 0) or
      (Length(cbAppClosedDetail.Text) > 0) or
       (Length(mClosedApplianceCommentsBid.Text) > 0)) and
         datAppliance.FieldByName('LostBid_Date').IsNull then
  begin
    if not(datAppliance.State in [dsEdit]) then datAppliance.Edit;
    datAppliance.FieldByName('Closed_Date').AsDateTime := Now;
    datAppliance.FieldByName('Closed_By').AsString := FUserID;
    datAppliance.FieldByName('LostBid_Date').AsDateTime := Now;
  end;
end;

procedure TfrmCloseOut.cbAppClosedReasonPropertiesChange(Sender: TObject);
begin
  qryAppClosedDetail.Close;
  qryAppCompetitors.Close;
  if datAppliance.State in [dsEdit, dsInsert] then
  begin
    qryAppClosedDetail.Parameters.ParamByName('Reason').Value := cbAppClosedReason.Text;
    qryAppClosedDetail.Parameters.ParamByName('Active').Value := 1;
    qryAppCompetitors.Parameters.ParamByName('Active').Value := 1;
  end
  else
  begin
    qryAppClosedDetail.Parameters.ParamByName('Reason').Value := cbAppClosedReason.Text;
    qryAppClosedDetail.Parameters.ParamByName('Active').Value := 0;
    qryAppCompetitors.Parameters.ParamByName('Active').Value := 0;
  end;
  qryAppClosedDetail.Open;
  qryAppCompetitors.Open;

  if cbAppClosedReason.Text = 'Lost' then
  begin
    cbCompetitorsApplianceBid.Enabled := True
  end
  else
  begin
    cbCompetitorsApplianceBid.Enabled := False;
    if datAppliance.State in [dsEdit, dsInsert] then
    begin
      datAppliance.FieldByName('CompetitorID').AsInteger := FAPPNAID;
    end;
  end;
end;

procedure TfrmCloseOut.btnReOpenCabBidClick(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Re-open this?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datCabinet.State in dsEditModes) then datCabinet.Edit;

    datCabinet.FieldByName('bidresult').Clear;
    datCabinet.FieldByName('bidresultdate').Clear;
    datCabinet.FieldByName('Close_Detail_ID').Clear;
    datCabinet.FieldByName('awardedto').Clear;
    datCabinet.FieldByName('awardreason').Clear;
    datCabinet.FieldByName('Closed_By').Clear;
    datCabinet.FieldByName('Closed_Date').Clear;
    datCabinet.FieldByName('Lost_Sales_Date').Clear;
    datCabinet.FieldByName('CompetitorID').Clear;
    datCabinet.FieldByName('awardreason').AsString :=
      'Re-Open By '+FUserID+chr(10)+'Re-Open Date '+ DateToStr(Now);
  end;
end;

procedure TfrmCloseOut.datApplianceBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('LostBid_Date').IsNull) or
    (DataSet.FieldByName('ClosedBidDetailID').AsInteger <> 0) or
     (Length(DataSet.FieldByName('LostBid_Comments').AsString) > 0) then
  begin
    if not(ContainsText(DataSet.FieldByName('LostBid_Comments').AsString,'Re-Open')) then
    begin
      if DataSet.FieldByName('LostBid_Date').IsNull then
      begin
        MessageDlg('Please enter a Closed Date', mtError, [mbOK], 0);
        Abort;
      end;
      if DataSet.FieldByName('ClosedBidDetailID').AsInteger = 0 then
      begin
        MessageDlg('Please select Detail', mtError, [mbOK], 0);
        Abort;
      end;
      if Length(DataSet.FieldByName('LostBid_Comments').AsString) = 0 then
      begin
        MessageDlg('Please enter some Comments', mtError, [mbOK], 0);
        Abort;
      end;
    end;
  end;

  if not(DataSet.FieldByName('LostBid_Date').IsNull) then
  begin
    if (DataSet.FieldByName('LostBid_Date').AsDateTime < Date) and not(btnAdmin.Down) then
    begin
      MessageDlg('Only Admin can Backdate Closed Dates.', mtError, [mbOK], 0);
      Abort;
    end;

    if (DataSet.FieldByName('LostBid_Date').AsDateTime > Date) and
        (DaysBetween(Date, DataSet.FieldByName('LostBid_Date').AsDateTime) > 0) then
    begin
      MessageDlg('Future Closed Date not Allowed.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if not(DataSet.FieldByName('LostBid_Date').IsNull) then
  begin
    if not(DataSet.FieldByName('Sold_Date').IsNull) then
    begin
      DataSet.FieldByName('LostSale_Date').AsDateTime := DataSet.FieldByName('LostBid_Date').AsDateTime;
      DataSet.FieldByName('LostSale_Reason').AsString := DataSet.FieldByName('LostBid_Reason').AsString;
      DataSet.FieldByName('ClosedSaleDetailID').AsInteger := DataSet.FieldByName('ClosedBidDetailID').AsInteger;
      DataSet.FieldByName('LostSale_AwardedTo').AsString := DataSet.FieldByName('LostBid_AwardedTo').AsString;
      DataSet.FieldByName('LostSale_Comments').AsString := DataSet.FieldByName('LostBid_Comments').AsString;
    end;
  end;
end;

procedure TfrmCloseOut.datCabinetAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('bidresultdate').IsNull) then
    FBidResultDate := DataSet.FieldByName('bidresultdate').AsDateTime;
end;

procedure TfrmCloseOut.datCabinetBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('bidresult').IsNull) or
    (DataSet.FieldByName('Close_Detail_ID').AsInteger <> 0) or
     (Length(DataSet.FieldByName('awardreason').AsString) > 0) then
  begin
    if not(ContainsText(DataSet.FieldByName('awardreason').AsString,'Re-Open')) then
    begin
      if DataSet.FieldByName('bidresult').IsNull then
      begin
        MessageDlg('Please enter a Closed Date', mtError, [mbOK], 0);
        Abort;
      end;
      if DataSet.FieldByName('Close_Detail_ID').AsInteger = 0 then
      begin
        MessageDlg('Please select Detail', mtError, [mbOK], 0);
        Abort;
      end;
      if Length(DataSet.FieldByName('awardreason').AsString) = 0 then
      begin
        MessageDlg('Please enter some Comments', mtError, [mbOK], 0);
        Abort;
      end;
    end;

    if not(DataSet.FieldByName('bidresultdate').IsNull) and (FBidResultDate <> DataSet.FieldByName('bidresultdate').AsDateTime) then
    begin
      if (DataSet.FieldByName('bidresultdate').AsDateTime < Date) and not(btnAdmin.Down) then
      begin
        MessageDlg('Only Admin can Backdate Closed Dates.', mtError, [mbOK], 0);
        Abort;
      end;
    end;
  end;

  if not(DataSet.FieldByName('Approved_Sales').IsNull) and not(DataSet.FieldByName('bidresultdate').IsNull) then
    DataSet.FieldByName('Lost_Sales_Date').AsDateTime := DataSet.FieldByName('bidresultdate').AsDateTime;
end;

procedure TfrmCloseOut.datDecisionBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('DecisionBy').AsString := FUserID;
  DataSet.FieldByName('DecisionDate').AsDateTime := Now;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmCloseOut.datDecisionNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmCloseOut.edtClosedApplianceDateBidPropertiesCloseUp(
  Sender: TObject);
begin
  if datAppliance.State in [dsEdit] then
  begin
    if datAppliance.FieldByName('LostBid_Date').IsNull then
    begin
      datAppliance.FieldByName('Closed_By').Clear;
      datAppliance.FieldByName('Closed_Date').Clear;
    end
    else
    begin
      datAppliance.FieldByName('Closed_By').AsString := FUserID;
      datAppliance.FieldByName('Closed_Date').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmCloseOut.edtClosedCabinetDateBidPropertiesCloseUp(
  Sender: TObject);
begin
  if datCabinet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtClosedCabinetDateBid.Text) = 0 then
    begin
      datCabinet.FieldByName('Closed_By').Clear;
      datCabinet.FieldByName('Closed_Date').Clear;
    end
    else
    begin
      datCabinet.FieldByName('Closed_By').AsString := FUserID;
      datCabinet.FieldByName('Closed_Date').Clear;
    end;
  end;
end;

procedure TfrmCloseOut.edtClosedCarpetDateBidPropertiesCloseUp(Sender: TObject);
begin
  if datCarpet.State in [dsEdit] then
  begin
    if datCarpet.FieldByName('LostBid_Date').IsNull then
    begin
      datCarpet.FieldByName('Closed_By').Clear;
      datCarpet.FieldByName('Closed_Date').Clear;
    end
    else
    begin
      datCarpet.FieldByName('Closed_By').AsString := FUserID;
      datCarpet.FieldByName('Closed_Date').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmCloseOut.edtClosedCounterTopDateBidPropertiesCloseUp(
  Sender: TObject);
begin
  if datCounterTop.State in [dsEdit] then
  begin
    if datCounterTop.FieldByName('LostBid_Date').IsNull then
    begin
      datCounterTop.FieldByName('Closed_By').Clear;
      datCounterTop.FieldByName('Closed_Date').Clear;
    end
    else
    begin
      datCounterTop.FieldByName('Closed_By').AsString := FUserID;
      datCounterTop.FieldByName('Closed_Date').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmCloseOut.edtClosedDesignDateBidPropertiesCloseUp(Sender: TObject);
begin
  if datDesign.State in [dsEdit] then
  begin
    if datDesign.FieldByName('LostBid_Date').IsNull then
    begin
      datDesign.FieldByName('Closed_By').Clear;
      datDesign.FieldByName('Closed_Date').Clear;
    end
    else
    begin
      datDesign.FieldByName('Closed_By').AsString := FUserID;
      datDesign.FieldByName('Closed_Date').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmCloseOut.edtClosedFloorDateBidPropertiesCloseUp(Sender: TObject);
begin
  if datFloor.State in [dsEdit] then
  begin
    if datFloor.FieldByName('LostBid_Date').IsNull then
    begin
      datFloor.FieldByName('Closed_By').Clear;
      datFloor.FieldByName('Closed_Date').Clear;
    end
    else
    begin
      datFloor.FieldByName('Closed_By').AsString := FUserID;
      datFloor.FieldByName('Closed_Date').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmCloseOut.edtClosedTileDateBidPropertiesCloseUp(Sender: TObject);
begin
  if datTile.State in [dsEdit] then
  begin
    if datTile.FieldByName('LostBid_Date').IsNull then
    begin
      datTile.FieldByName('Closed_By').Clear;
      datTile.FieldByName('Closed_Date').Clear;
    end
    else
    begin
      datTile.FieldByName('Closed_By').AsString := FUserID;
      datTile.FieldByName('Closed_Date').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmCloseOut.edtClosedWindowDateBidPropertiesCloseUp(Sender: TObject);
begin
  if datWindow.State in [dsEdit] then
  begin
    if datWindow.FieldByName('LostBid_Date').IsNull then
    begin
      datWindow.FieldByName('Closed_By').Clear;
      datWindow.FieldByName('Closed_Date').Clear;
    end
    else
    begin
      datWindow.FieldByName('Closed_By').AsString := FUserID;
      datWindow.FieldByName('Closed_Date').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmCloseOut.edtClosedWoodDateBidPropertiesCloseUp(Sender: TObject);
begin
  if datWood.State in [dsEdit] then
  begin
    if datWood.FieldByName('LostBid_Date').IsNull then
    begin
      datWood.FieldByName('Closed_By').Clear;
      datWood.FieldByName('Closed_Date').Clear;
    end
    else
    begin
      datWood.FieldByName('Closed_By').AsString := FUserID;
      datWood.FieldByName('Closed_Date').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmCloseOut.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datCabinet.State in dsEditModes) or
      (datAppliance.State in dsEditModes) or
       (datCounterTop.State in dsEditModes) or
        (datFloor.State in dsEditModes) or
         (datTile.State in dsEditModes) or
          (datWood.State in dsEditModes) or
           (datCarpet.State in dsEditModes) or
            (datDesign.State in dsEditModes) or
             (datWindow.State in dsEditModes) or
              (datDecision.State in dsEditModes) then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datCabinet.State in dsEditModes then datCabinet.Post;
      if datAppliance.State in dsEditModes then datAppliance.Post;
      if datCounterTop.State in dsEditModes then datCounterTop.Post;
      if datFloor.State in dsEditModes then datFloor.Post;
      if datTile.State in dsEditModes then datTile.Post;
      if datWood.State in dsEditModes then datWood.Post;
      if datCarpet.State in dsEditModes then datCarpet.Post;
      if datDesign.State in dsEditModes then datDesign.Post;
      if datWindow.State in dsEditModes then datWindow.Post;
      if datDecision.State in dsEditModes then datDecision.Post;
    end
    else
    begin
      if datCabinet.State in dsEditModes then datCabinet.Cancel;
      if datAppliance.State in dsEditModes then datAppliance.Cancel;
      if datCounterTop.State in dsEditModes then datCounterTop.Cancel;
      if datFloor.State in dsEditModes then datFloor.Cancel;
      if datTile.State in dsEditModes then datTile.Cancel;
      if datWood.State in dsEditModes then datWood.Cancel;
      if datCarpet.State in dsEditModes then datCarpet.Cancel;
      if datDesign.State in dsEditModes then datDesign.Cancel;
      if datWindow.State in dsEditModes then datWindow.Cancel;
      if datDecision.State in dsEditModes then datDecision.Cancel;
    end;
  end;
end;

procedure TfrmCloseOut.FormShow(Sender: TObject);
begin
  SetStyleDisabed;

  btnAdmin.Enabled := FIsAdmin;
  pnlDecision.Visible := False;
  pnlCabinet.CaptionColor := gasBinder.styCabinets.Color;
  pnlAppliance.CaptionColor := gasBinder.styAppliance.Color;
  pnlFloor.CaptionColor := gasBinder.styFlooring.Color;
  pnlCounterTop.CaptionColor := gasBinder.stySolidSurface.Color;
  pnlTile.CaptionColor := gasBinder.styTile.Color;
  pnlWood.CaptionColor := gasBinder.styWood.Color;
  pnlCarpet.CaptionColor := gasBinder.styCarpet.Color;
  pnlDesign.CaptionColor := gasBinder.styDesign.Color;
  pnlWindow.CaptionColor := gasBinder.styWindow.Color;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  if FAccountManager or FProduction then
  begin
    FShowCabinets := True;
    FShowAppliance := True;
    FShowCounterTop := True;
    FShowFloor := True;
    FShowTile := True;
    FShowWood := True;
    FShowCarpet := True;
    FShowDesign := True;
    FShowWindow := True;
    FShowDecision := True;
  end;

  if FShowFloor then
  begin
    FShowCounterTop := True;
    FShowTile := True;
    FShowWood := True;
    FShowCarpet := True;
  end;

  if FShowDecision then
  begin
    pnlDecision.Visible := True;
    pnlCabinet.Visible := True;
    pnlAppliance.Visible := False;
    pnlCounterTop.Visible := False;
    pnlTile.Visible := False;
    pnlWood.Visible := False;
    pnlCarpet.Visible := False;
    pnlFloor.Visible := False;
    pnlDesign.Visible := False;
    pnlWindow.Visible := False;
  end;

  qryCabClosedReason.Close;
  qryCabClosedReason.Open;
  qryCabClosedDetail.Close;
  qryCabClosedDetail.Parameters.ParamByName('Reason').Value := cbCabClosedReason.Text;
  qryCabClosedDetail.Parameters.ParamByName('Active').Value := 0;
  qryCabClosedDetail.Open;    qryCabClosedReason.Close;
  qryCabClosedReason.Open;
  qryCabClosedDetail.Close;
  qryCabClosedDetail.Parameters.ParamByName('Reason').Value := cbCabClosedReason.Text;
  qryCabClosedDetail.Parameters.ParamByName('Active').Value := 0;
  qryCabClosedDetail.Open;

  qryAppClosedReason.Close;
  qryAppClosedReason.Open;
  qryAppClosedDetail.Close;
  qryAppClosedDetail.Parameters.ParamByName('Reason').Value := cbAppClosedReason.Text;
  qryAppClosedDetail.Parameters.ParamByName('Active').Value := 0;
  qryAppClosedDetail.Open;

  qrySSClosedReason.Close;
  qrySSClosedReason.Open;
  qrySSClosedDetail.Close;
  qrySSClosedDetail.Parameters.ParamByName('Reason').Value := cbSSClosedReason.Text;
  qrySSClosedDetail.Parameters.ParamByName('Active').Value := 0;
  qrySSClosedDetail.Open;

  qryFLClosedReason.Close;
  qryFLClosedReason.Open;
  qryFLClosedDetail.Close;
  qryFLClosedDetail.Parameters.ParamByName('Reason').Value := cbFLClosedReason.Text;
  qryFLClosedDetail.Parameters.ParamByName('Active').Value := 0;
  qryFLClosedDetail.Open;

  qryTLClosedReason.Close;
  qryTLClosedReason.Open;
  qryTLClosedDetail.Close;
  qryTLClosedDetail.Parameters.ParamByName('Reason').Value := cbTLClosedReason.Text;
  qryTLClosedDetail.Parameters.ParamByName('Active').Value := 0;
  qryTLClosedDetail.Open;

  qryWDClosedReason.Close;
  qryWDClosedReason.Open;
  qryWDClosedDetail.Close;
  qryWDClosedDetail.Parameters.ParamByName('Reason').Value := cbWDClosedReason.Text;
  qryWDClosedDetail.Parameters.ParamByName('Active').Value := 0;
  qryWDClosedDetail.Open;

  qryCPClosedReason.Close;
  qryCPClosedReason.Open;
  qryCPClosedDetail.Parameters.ParamByName('Reason').Value := cbCPClosedReason.Text;
  qryCPClosedDetail.Parameters.ParamByName('Active').Value := 0;
  qryCPClosedDetail.Open;

  qryDSClosedReason.Close;
  qryDSClosedReason.Open;
  qryDSClosedDetail.Close;
  qryDSClosedDetail.Parameters.ParamByName('Reason').Value := cbDSClosedReason.Text;
  qryDSClosedDetail.Parameters.ParamByName('Active').Value := 0;
  qryDSClosedDetail.Open;

  qryWCClosedReason.Close;
  qryWCClosedReason.Open;
  qryWCClosedDetail.Close;
  qryWCClosedDetail.Parameters.ParamByName('Reason').Value := cbWCClosedReason.Text;
  qryWCClosedDetail.Parameters.ParamByName('Active').Value := 0;
  qryWCClosedDetail.Open;

  qryCabCompetitors.Close;
  qryCabCompetitors.Parameters.ParamByName('Active').Value := 0;
  qryCabCompetitors.Open;

  qryAppCompetitors.Close;
  qryAppCompetitors.Parameters.ParamByName('Active').Value := 0;
  qryAppCompetitors.Open;

  qrySSCompetitors.Close;
  qrySSCompetitors.Parameters.ParamByName('Active').Value := 0;
  qrySSCompetitors.Open;

  qryFLCompetitors.Close;
  qryFLCompetitors.Parameters.ParamByName('Active').Value := 0;
  qryFLCompetitors.Open;

  qryDSCompetitors.Close;
  qryDSCompetitors.Parameters.ParamByName('Active').Value := 0;
  qryDSCompetitors.Open;

  qryWCCompetitors.Close;
  qryWCCompetitors.Parameters.ParamByName('Active').Value := 0;
  qryWCCompetitors.Open;

  qryBidRevisions.Close;
  qryBidRevisions.Parameters.ParamByName('JobID').Value := FJobID;
  qryBidRevisions.Open;

  GetProductLinesData(JobID);

  SetNAID;

  ToolBar1.SetFocus;
end;

procedure TfrmCloseOut.GetProductLinesData(const aJobID: integer);
begin
  btnAdmin.Down := False;

  datCabinet.Close;
  datCabinet.Parameters.ParamByName('JobID').Value := aJobID;
  datCabinet.Open;
  FCabClosedBid := not(datCabinet.FieldByName('bidresultdate').IsNull);
  FCabClosedSale := not(datCabinet.FieldByName('Lost_Sales_Date').IsNull) and FCabClosedBid;
  FHasCab := datCabinet.RecordCount > 0;
  FIsCabSold := not(qryJobInfo.FieldByName('Approved_Sales').IsNull);
  LockDownCabinet;
  pnlCabinet.Visible := FHasCab;

  datAppliance.Close;
  datAppliance.Parameters.ParamByName('JobID').Value := aJobID;
  datAppliance.Open;
  FAppClosedBid := not(datAppliance.FieldByName('LostBid_Date').IsNull);
  FAppClosedSale := not(datAppliance.FieldByName('LostSale_Date').IsNull) and FAppClosedBid;
  FHasApp := datAppliance.RecordCount > 0;
  FIsAppSold := not(datAppliance.FieldByName('Sold_Date').IsNull);
  LockDownAppliance;
  pnlAppliance.Visible := FHasApp;

  datCounterTop.Close;
  datCounterTop.Parameters.ParamByName('JobID').Value := aJobID;
  datCounterTop.Open;
  FSSClosedBid := not(datCounterTop.FieldByName('LostBid_Date').IsNull);
  FSSClosedSale := not(datCounterTop.FieldByName('LostSale_Date').IsNull) and FSSClosedBid;
  FHasSS := datCounterTop.RecordCount > 0;
  FIsSSSold := not(datCounterTop.FieldByName('Sold_Date').IsNull);
  LockDownCounterTop;
  pnlCounterTop.Visible := FHasSS;

  datTile.Close;
  datTile.Parameters.ParamByName('JobID').Value := aJobID;
  datTile.Open;
  FTLClosedBid := not(datTile.FieldByName('LostBid_Date').IsNull);
  FTLClosedSale := not(datTile.FieldByName('LostSale_Date').IsNull) and FTLClosedBid;
  FHasTL := datTile.RecordCount > 0;
  FIsTLSold := not(datTile.FieldByName('Sold_Date').IsNull);
  LockDownTile;
  pnlTile.Visible := FHasTL;

  datWood.Close;
  datWood.Parameters.ParamByName('JobID').Value := aJobID;
  datWood.Open;
  FWDClosedBid := not(datWood.FieldByName('LostBid_Date').IsNull);
  FWDClosedSale := not(datWood.FieldByName('LostSale_Date').IsNull) and FWDClosedBid;
  FHasWD := datWood.RecordCount > 0;
  FIsWDSold := not(datWood.FieldByName('Sold_Date').IsNull);
  LockDownWood;
  pnlWood.Visible := FHasWD;

  datCarpet.Close;
  datCarpet.Parameters.ParamByName('JobID').Value := aJobID;
  datCarpet.Open;
  FCPClosedBid := not(datCarpet.FieldByName('LostBid_Date').IsNull);
  FCPClosedSale := not(datCarpet.FieldByName('LostSale_Date').IsNull) and FCPClosedBid;
  FHasCP := datCarpet.RecordCount > 0;
  FIsCPSold := not(datCarpet.FieldByName('Sold_Date').IsNull);
  LockDownCarpet;
  pnlCarpet.Visible := FHasCP;

  datFloor.Close;
  datFloor.Parameters.ParamByName('JobID').Value := aJobID;
  datFloor.Open;
  FFLClosedBid := not(datFloor.FieldByName('LostBid_Date').IsNull);
  FFLClosedSale := not(datFloor.FieldByName('LostSale_Date').IsNull) and FFLClosedBid;
  FHasFL := datFloor.RecordCount > 0;
  FIsFLSold := not(datFloor.FieldByName('Sold_Date').IsNull);
  LockDownFloor;
  pnlFloor.Visible := FHasFL and not(FHasTL or FHasWD or FHasCP);

  datDesign.Close;
  datDesign.Parameters.ParamByName('JobID').Value := aJobID;
  datDesign.Open;
  FDSClosedBid := not(datDesign.FieldByName('LostBid_Date').IsNull);
  FDSClosedSale := not(datDesign.FieldByName('LostSale_Date').IsNull) and FDSClosedBid;
  FHasDS := datDesign.RecordCount > 0;
  FIsDSSold := not(datDesign.FieldByName('Sold_Date').IsNull);
  LockDownDesign;
  pnlDesign.Visible := FHasDS;

  datWindow.Close;
  datWindow.Parameters.ParamByName('JobID').Value := aJobID;
  datWindow.Open;
  FWCClosedBid := not(datWindow.FieldByName('LostBid_Date').IsNull);
  FWCClosedSale := not(datWindow.FieldByName('LostSale_Date').IsNull) and FWCClosedBid;
  FHasWC := datWindow.RecordCount > 0;
  FIsWCSold := not(datWindow.FieldByName('Sold_Date').IsNull);
  LockDownWindow;
  pnlWindow.Visible := FHasWC;

  datDecision.Close;
  datDecision.Parameters.ParamByName('JobID').Value := FJobID;
  datDecision.Open;
end;

function TfrmCloseOut.HasStyleDisabledProp(AControl: TcxControl): Boolean;
var
  Ctx: TRttiContext;
  Prop: TRttiProperty;
begin
  Prop := Ctx.GetType(aControl.ClassType).GetProperty('StyleDisabled');
  Result := (Prop <> nil) and (Prop.Visibility in [mvPublic, mvPublished]);
end;

procedure TfrmCloseOut.LockDownCabinet;
begin
  if not(qryJobInfo.FieldByName('Green_Folder_Completed').IsNull) then
  begin
    edtClosedCabinetDateBid.Enabled := False;
    cbCabClosedReason.Enabled := False;
    cbCabClosedDetail.Enabled := False;
    cbCompetitorsCabinetBid.Enabled := False;
    mClosedCabinetCommentsBid.Properties.ReadOnly := True;
  end
  else
  begin
    cbCabClosedReason.Enabled :=
      FHasCab and ((not(FCabClosedBid) and not(FIsCabSold) and (FShowCabinets)) or (FShowCabinets and btnAdmin.Down));
    cbCabClosedDetail.Enabled := cbCabClosedReason.Enabled;
    mClosedCabinetCommentsBid.Properties.ReadOnly := not(cbCabClosedReason.Enabled);
    btnReOpenCabBid.Enabled := cbCabClosedReason.Enabled and (FCabClosedBid and not(FCabClosedSale));
  end;
  btnReOpenCabBid.Enabled := FCabClosedBid and not(FCabClosedSale) and btnAdmin.Down;
end;

procedure TfrmCloseOut.LockDownCarpet;
begin
  if not(datCarpet.FieldByName('Finalized_Date').IsNull) then
  begin
    edtClosedCarpetDateBid.Enabled := False;
    cbCPClosedReason.Enabled := False;
    cbCPClosedDetail.Enabled := False;
    cbCompetitorsCarpetBid.Enabled := False;
    mClosedCarpetCommentsBid.Properties.ReadOnly := True;
  end
  else
  begin
    cbCPClosedReason.Enabled  :=
      FHasCP and ((not(FCPClosedBid) and not(FIsCPSold) and (FShowCarpet)) or (FShowCarpet and btnAdmin.Down));
    cbCPClosedDetail.Enabled  := cbCPClosedReason.Enabled;
    mClosedCarpetCommentsBid.Properties.ReadOnly := not(cbCPClosedReason.Enabled);
    edtClosedCarpetDateBid.Enabled  := cbCPClosedReason.Enabled and (FCPClosedBid and not(FCPClosedSale));
  end;
  btnReOpenCPBid.Enabled := FCPClosedBid and not(FCPClosedSale) and btnAdmin.Down;
end;

procedure TfrmCloseOut.LockDownAppliance;
begin
  exit;
  if not(datAppliance.FieldByName('Ordered_Date').IsNull) then
  begin
    edtClosedApplianceDateBid.Enabled := False;
    cbAppClosedReason.Enabled := False;
    cbAppClosedDetail.Enabled := False;
    mClosedApplianceCommentsBid.Properties.ReadOnly := True;
  end
  else
  begin
    cbAppClosedReason.Enabled  :=
      FHasApp and ((not(FAppClosedBid) and not(FIsAppSold) and (FShowAppliance)) or (FShowAppliance and btnAdmin.Down));
    cbAppClosedDetail.Enabled  := cbAppClosedReason.Enabled;
    mClosedApplianceCommentsBid.Properties.ReadOnly := not(cbAppClosedReason.Enabled);
    edtClosedApplianceDateBid.Enabled  := cbAppClosedReason.Enabled and (FAppClosedBid and not(FAppClosedSale));
  end;
  btnReOpenAppBid.Enabled := FAppClosedBid and not(FAppClosedSale) and btnAdmin.Down;
end;

procedure TfrmCloseOut.LockDownCounterTop;
begin
  if not(datCounterTop.FieldByName('Finalized_Date').IsNull) then
  begin
    edtClosedCounterTopDateBid.Enabled := False;
    cbSSClosedReason.Enabled := False;
    cbSSClosedDetail.Enabled := False;
    cbCompetitorsCounterTopBid.Enabled := False;
    mClosedCounterTopCommentsBid.Properties.ReadOnly := True;
  end
  else
  begin
    cbSSClosedReason.Enabled  :=
      FHasSS and ((not(FSSClosedBid) and not(FIsSSSold) and (FShowCounterTop)) or (FShowCounterTop and btnAdmin.Down));
    cbSSClosedDetail.Enabled  := cbSSClosedReason.Enabled;
    mClosedCounterTopCommentsBid.Properties.ReadOnly := not(cbSSClosedReason.Enabled);
    edtClosedCounterTopDateBid.Enabled  := cbSSClosedReason.Enabled and (FSSClosedBid and not(FSSClosedSale));
  end;
  btnReOpenTLBid.Enabled := FTLClosedBid and not(FTLClosedSale) and btnAdmin.Down;
end;

procedure TfrmCloseOut.LockDownDesign;
begin
  if not(datDesign.FieldByName('Finalized_Date').IsNull) then
  begin
    edtClosedDesignDateBid.Enabled := False;
    cbDSClosedReason.Enabled := False;
    cbDSClosedDetail.Enabled := False;
    cbCompetitorsDesignBid.Enabled := False;
    mClosedDesignCommentsBid.Properties.ReadOnly := True;
  end
  else
  begin
    cbDSClosedReason.Enabled  :=
      FHasDS and ((not(FDSClosedBid) and not(FIsDSSold) and (FShowDesign)) or (FShowDesign and btnAdmin.Down));
    cbDSClosedDetail.Enabled  := cbDSClosedReason.Enabled;
    mClosedDesignCommentsBid.Properties.ReadOnly := not(cbDSClosedReason.Enabled);
    edtClosedDesignDateBid.Enabled  := cbDSClosedReason.Enabled and (FDSClosedBid and not(FDSClosedSale))
  end;
  btnReOpenDSBid.Enabled := FDSClosedBid and not(FDSClosedSale) and btnAdmin.Down;
end;

procedure TfrmCloseOut.LockDownFloor;
begin
  if not(datFloor.FieldByName('Finalized_Date').IsNull) then
  begin
    edtClosedFloorDateBid.Enabled := False;
    cbFLClosedReason.Enabled := False;
    cbFLClosedDetail.Enabled := False;
    cbCompetitorsFloorBid.Enabled := False;
    mClosedFloorCommentsBid.Properties.ReadOnly := True;
  end
  else
  begin
    cbFLClosedReason.Enabled  :=
      FHasFL and ((not(FFLClosedBid) and not(FIsFLSold) and (FShowFloor)) or (FShowFloor and btnAdmin.Down));
    cbFLClosedDetail.Enabled  := cbFLClosedReason.Enabled;
    mClosedFloorCommentsBid.Properties.ReadOnly := not(cbFLClosedReason.Enabled);
    edtClosedFloorDateBid.Enabled  := cbFLClosedReason.Enabled and (FFLClosedBid and not(FFLClosedSale));
  end;
  btnReOpenFLBid.Enabled := FFLClosedBid and not(FFLClosedSale) and btnAdmin.Down;
end;

procedure TfrmCloseOut.LockDownTile;
begin
  if not(datTile.FieldByName('Finalized_Date').IsNull) then
  begin
    edtClosedTileDateBid.Enabled := False;
    cbTLClosedReason.Enabled := False;
    cbTLClosedDetail.Enabled := False;
    cbCompetitorsTileBid.Enabled := False;
    mClosedTileCommentsBid.Properties.ReadOnly := True;
  end
  else
  begin
    cbTLClosedReason.Enabled  :=
      FHasTL and ((not(FTLClosedBid) and not(FIsTLSold) and (FShowTile)) or (FShowTile and btnAdmin.Down));
    cbTLClosedDetail.Enabled  := cbTLClosedReason.Enabled;
    mClosedTileCommentsBid.Properties.ReadOnly := not(cbTLClosedReason.Enabled);
    edtClosedTileDateBid.Enabled  := cbTLClosedReason.Enabled and (FTLClosedBid and not(FTLClosedSale));
  end;
  btnReOpenTLBid.Enabled := FTLClosedBid and not(FTLClosedSale) and btnAdmin.Down;
end;

procedure TfrmCloseOut.LockDownWindow;
begin
  if not(datWindow.FieldByName('Finalized_Date').IsNull) then
  begin
    edtClosedWindowDateBid.Enabled := False;
    cbWCClosedReason.Enabled := False;
    cbWCClosedDetail.Enabled := False;
    cbCompetitorsWindowBid.Enabled := False;
    mClosedWindowCommentsBid.Properties.ReadOnly := True;
  end
  else
  begin
    cbWCClosedReason.Enabled  :=
      FHasWC and ((not(FWCClosedBid) and not(FIsWCSold) and (FShowWindow)) or (FShowWindow and btnAdmin.Down));
    cbWCClosedDetail.Enabled  := cbWCClosedReason.Enabled;
    mClosedWindowCommentsBid.Properties.ReadOnly := not(cbWCClosedReason.Enabled);
    edtClosedWindowDateBid.Enabled := cbWCClosedReason.Enabled and (FWCClosedBid and not(FWCClosedSale));
  end;
  btnReOpenWCBid.Enabled := FWCClosedBid and not(FWCClosedSale) and btnAdmin.Down;
end;

procedure TfrmCloseOut.LockDownWood;
begin
  if not(datWood.FieldByName('Finalized_Date').IsNull) then
  begin
    edtClosedWoodDateBid.Enabled := False;
    cbWDClosedReason.Enabled := False;
    cbWDClosedDetail.Enabled := False;
    cbCompetitorsWoodBid.Enabled := False;
    mClosedWoodCommentsBid.Properties.ReadOnly := True;
  end
  else
  begin
    cbWDClosedReason.Enabled  :=
      FHasWD and ((not(FWDClosedBid) and not(FIsWDSold) and (FShowWood)) or (FShowWood and btnAdmin.Down));
    cbWDClosedDetail.Enabled  := cbWDClosedReason.Enabled;
    mClosedWoodCommentsBid.Properties.ReadOnly := not(cbWDClosedReason.Enabled);
    edtClosedWoodDateBid.Enabled  := cbWDClosedReason.Enabled and (FWDClosedBid and not(FWDClosedSale));
  end;
  btnReOpenWDBid.Enabled := FWDClosedBid and not(FWDClosedSale) and btnAdmin.Down;
end;

procedure TfrmCloseOut.SetNAID;
begin
  qryNAID.Close;
  qryNAID.Open;
  while not qryNAID.eof do
  begin
    if qryNAID.FieldByName('ProductLine').AsString = 'Cabinets' then FCABNAID := qryNAID.FieldByName('ID').AsInteger;
    if qryNAID.FieldByName('ProductLine').AsString = 'Appliance' then FAPPNAID := qryNAID.FieldByName('ID').AsInteger;
    if qryNAID.FieldByName('ProductLine').AsString = 'Solid Surface' then FSSNAID := qryNAID.FieldByName('ID').AsInteger;
    if qryNAID.FieldByName('ProductLine').AsString = 'Flooring' then FFLNAID := qryNAID.FieldByName('ID').AsInteger;
    if qryNAID.FieldByName('ProductLine').AsString = 'Tile' then FTLNAID := qryNAID.FieldByName('ID').AsInteger;
    if qryNAID.FieldByName('ProductLine').AsString = 'Wood' then FWDNAID := qryNAID.FieldByName('ID').AsInteger;
    if qryNAID.FieldByName('ProductLine').AsString = 'Carpet' then FCPNAID := qryNAID.FieldByName('ID').AsInteger;
    if qryNAID.FieldByName('ProductLine').AsString = 'Design Service' then FDSNAID := qryNAID.FieldByName('ID').AsInteger;
    if qryNAID.FieldByName('ProductLine').AsString = 'Window Covering' then FWCNAID := qryNAID.FieldByName('ID').AsInteger;
    qryNAID.Next;
  end;
  qryNAID.Close;
end;

procedure TfrmCloseOut.SetStyleDisabed;
var
  I: Integer;
  Ctrl: TcxControl;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if (components[i] is TcxControl) then
    begin
      Ctrl := (components[i] as TcxControl);
      if HasStyleDisabledProp(Ctrl) then
      begin
        (Ctrl as TcxCustomEdit).StyleDisabled.Color := clBtnFace;
        (Ctrl as TcxCustomEdit).StyleDisabled.TextColor := clWindowText;
      end;
    end;
  end;
end;

procedure TfrmCloseOut.UpdateLostStatusStage(const aJobID: integer);
begin
  updLostStatusStage.Parameters.ParamByName('JobID').Value := aJobID;
  updLostStatusStage.Execute;

  updBidRevsionStatus.Parameters.ParamByName('JobID').Value := aJobID;
  updBidRevsionStatus.Execute;
end;

end.

