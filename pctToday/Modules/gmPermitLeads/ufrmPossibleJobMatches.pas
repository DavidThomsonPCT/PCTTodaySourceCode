unit ufrmPossibleJobMatches;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Menus,
  JvMenus, JvComponentBase, JvSystemPopup, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  cxTextEdit, cxCalendar, cxCurrencyEdit, System.UITypes, System.DateUtils,
  Vcl.ToolWin, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxPC, Vcl.StdCtrls,
  Data.Win.ADODB, cxDBLookupComboBox, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, dxPScxDBEditorLnks,
  dxPSTextLnk, cxContainer, Datasnap.DBClient, Datasnap.Provider,
  System.Actions, Vcl.ActnList, cxMemo, cxDBEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxMaskEdit, dxScrollbarAnnotations, dxPScxExtDBEditorLnks,
  dxPSPrVwAdv, dxPSPrVwRibbon, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxButtons, cxHyperLinkEdit, StrUtils;

type
  TfrmPossibleJobMatches = class(TForm)
    pnlTop: TPanel;
    ToolBar2: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton3: TToolButton;
    qryPermitClosedReason: TADODataSet;
    dsPermitClosedReason: TDataSource;
    qryPossible: TADODataSet;
    dsPossible: TDataSource;
    datNotMatches: TADODataSet;
    dsNotMatches: TDataSource;
    pnlPossible: TJvCaptionPanel;
    pnlNotPossible: TJvCaptionPanel;
    grdMatches: TcxGrid;
    tvMatches: TcxGridDBTableView;
    tvMatchesJobStage: TcxGridDBColumn;
    tvMatchesJobID: TcxGridDBColumn;
    tvMatchesJobNum: TcxGridDBColumn;
    tvMatchesPart: TcxGridDBColumn;
    tvMatchesbidtype: TcxGridDBColumn;
    tvMatchesSales_Initial: TcxGridDBColumn;
    tvMatchesJob_Name: TcxGridDBColumn;
    tvMatchesStreet_Num: TcxGridDBColumn;
    tvMatchesStreet_Name: TcxGridDBColumn;
    tvMatchesJob_Location: TcxGridDBColumn;
    tvMatchesCustomer_Expected_Delivery: TcxGridDBColumn;
    tvMatchesnextfollowupdate: TcxGridDBColumn;
    tvMatchesbidsubmitted: TcxGridDBColumn;
    tvMatchesbidamount: TcxGridDBColumn;
    tvMatchesLFbid: TcxGridDBColumn;
    tvMatchesCabinetJobStageAmount: TcxGridDBColumn;
    tvMatchesCabinetJobStageDate: TcxGridDBColumn;
    tvMatchesApproved_Sales: TcxGridDBColumn;
    tvMatchesSales_Amount: TcxGridDBColumn;
    tvMatchesLF_SIZE: TcxGridDBColumn;
    tvMatchesFinalized_Sales: TcxGridDBColumn;
    tvMatchesFinalized_Sales_Amount: TcxGridDBColumn;
    tvMatchesLF_Size_Final: TcxGridDBColumn;
    tvMatchesbidresultdate: TcxGridDBColumn;
    tvMatchesLost_Sales_Date: TcxGridDBColumn;
    tvMatchesbidresult: TcxGridDBColumn;
    tvMatchesClose_Detail_ID: TcxGridDBColumn;
    tvMatchesawardedto: TcxGridDBColumn;
    tvMatchesawardreason: TcxGridDBColumn;
    lvMatches: TcxGridLevel;
    qryNotPossible: TADODataSet;
    dsNotPossible: TDataSource;
    grdNotMatches: TcxGrid;
    tvNotMatches: TcxGridDBTableView;
    lvNotMatches: TcxGridLevel;
    cmdNotPossible: TADOCommand;
    pnlPermitInfo: TJvCaptionPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    edtPermitStatus: TcxDBTextEdit;
    edtSiteStreetNumber: TcxDBTextEdit;
    edtSiteStreetName: TcxDBTextEdit;
    edtSiteCity: TcxDBTextEdit;
    edtReportDate: TcxDBDateEdit;
    updLinkPermit: TADOCommand;
    tvMatchesPermitID: TcxGridDBColumn;
    tvMatchesLinkedCount: TcxGridDBColumn;
    updUnLinkPermit: TADOCommand;
    tvMatchesloggedin: TcxGridDBColumn;
    tvMatchesContractorID: TcxGridDBColumn;
    tvMatchesContractor: TcxGridDBColumn;
    tvMatchesOwner: TcxGridDBColumn;
    cxDBTextEdit1: TcxDBTextEdit;
    Label3: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    btnLink: TcxButton;
    btnUnlink: TcxButton;
    btnNotPossible: TcxButton;
    pnlLinked: TJvCaptionPanel;
    qryLinked: TADODataSet;
    dsLinked: TDataSource;
    tvLinked: TcxGridDBTableView;
    lvLinked: TcxGridLevel;
    grdLinked: TcxGrid;
    tvLinkedJobID: TcxGridDBColumn;
    tvLinkedJobNum: TcxGridDBColumn;
    tvLinkedPart: TcxGridDBColumn;
    tvLinkedSales_Initial: TcxGridDBColumn;
    tvLinkedCustomer_Expected_Delivery: TcxGridDBColumn;
    tvLinkedJob_Name: TcxGridDBColumn;
    tvLinkedJob_Location: TcxGridDBColumn;
    tvLinkedContractorID: TcxGridDBColumn;
    tvLinkedContractor: TcxGridDBColumn;
    tvLinkedOwner: TcxGridDBColumn;
    tvLinkedNextFollowUpDate: TcxGridDBColumn;
    tvLinkedbidsubmitted: TcxGridDBColumn;
    tvLinkedbidamount: TcxGridDBColumn;
    tvLinkedLFbid: TcxGridDBColumn;
    tvLinkedApproved_Sales: TcxGridDBColumn;
    tvLinkedSales_Amount: TcxGridDBColumn;
    tvLinkedLF_SIZE: TcxGridDBColumn;
    tvLinkedFinalized_Sales: TcxGridDBColumn;
    tvLinkedFinalized_Sales_Amount: TcxGridDBColumn;
    tvLinkedLF_Size_Final: TcxGridDBColumn;
    tvLinkedPermitID: TcxGridDBColumn;
    tvLinkedbidresultdate: TcxGridDBColumn;
    tvLinkedLost_Sales_Date: TcxGridDBColumn;
    tvLinkedloggedin: TcxGridDBColumn;
    tvLinkedbidtype: TcxGridDBColumn;
    tvLinkedbidresult: TcxGridDBColumn;
    tvLinkedclose_detail_ID: TcxGridDBColumn;
    tvLinkedAwardedto: TcxGridDBColumn;
    tvLinkedAwardReason: TcxGridDBColumn;
    tvLinkedStreet_Num: TcxGridDBColumn;
    tvLinkedStreet_Name: TcxGridDBColumn;
    tvLinkedJobStage: TcxGridDBColumn;
    tvLinkedCabinetJobStageAmount: TcxGridDBColumn;
    tvLinkedCabinetJobStageDate: TcxGridDBColumn;
    tvLinkedLinkedCount: TcxGridDBColumn;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    updPermitClosed: TADOCommand;
    updClearPermitClosed: TADOCommand;
    qryPermit: TADODataSet;
    dsPermit: TDataSource;
    tvNotMatchesJobID: TcxGridDBColumn;
    tvNotMatchesJobNum: TcxGridDBColumn;
    tvNotMatchesPart: TcxGridDBColumn;
    tvNotMatchesSales_Initial: TcxGridDBColumn;
    tvNotMatchesCustomer_Expected_Delivery: TcxGridDBColumn;
    tvNotMatchesJob_Name: TcxGridDBColumn;
    tvNotMatchesJob_Location: TcxGridDBColumn;
    tvNotMatchesContractorID: TcxGridDBColumn;
    tvNotMatchesContractor: TcxGridDBColumn;
    tvNotMatchesOwner: TcxGridDBColumn;
    tvNotMatchesNextFollowUpDate: TcxGridDBColumn;
    tvNotMatchesbidsubmitted: TcxGridDBColumn;
    tvNotMatchesbidamount: TcxGridDBColumn;
    tvNotMatchesLFbid: TcxGridDBColumn;
    tvNotMatchesApproved_Sales: TcxGridDBColumn;
    tvNotMatchesSales_Amount: TcxGridDBColumn;
    tvNotMatchesLF_SIZE: TcxGridDBColumn;
    tvNotMatchesFinalized_Sales: TcxGridDBColumn;
    tvNotMatchesFinalized_Sales_Amount: TcxGridDBColumn;
    tvNotMatchesLF_Size_Final: TcxGridDBColumn;
    tvNotMatchesbidresultdate: TcxGridDBColumn;
    tvNotMatchesLost_Sales_Date: TcxGridDBColumn;
    tvNotMatchesloggedin: TcxGridDBColumn;
    tvNotMatchesbidtype: TcxGridDBColumn;
    tvNotMatchesbidresult: TcxGridDBColumn;
    tvNotMatchesclose_detail_ID: TcxGridDBColumn;
    tvNotMatchesAwardedto: TcxGridDBColumn;
    tvNotMatchesAwardReason: TcxGridDBColumn;
    tvNotMatchesStreet_Num: TcxGridDBColumn;
    tvNotMatchesStreet_Name: TcxGridDBColumn;
    tvNotMatchesJobStage: TcxGridDBColumn;
    tvNotMatchesCabinetJobStageAmount: TcxGridDBColumn;
    tvNotMatchesCabinetJobStageDate: TcxGridDBColumn;
    tvNotMatchesLinkedCount: TcxGridDBColumn;
    updMakePossible: TADOCommand;
    btnPermit: TButton;
    pmContractorProduct: TPopupMenu;
    ContractorForm1: TMenuItem;
    Label1: TLabel;
    Label2: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    Label4: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    edtNotLinkedContractor: TcxDBTextEdit;
    ProductInputForm1: TMenuItem;
    btnAddNewLead: TcxButton;
    qryCabSalesRep: TADODataSet;
    procedure FormShow(Sender: TObject);
    procedure tvMatchesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNotPossibleClick(Sender: TObject);
    procedure tvMatchesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnLinkClick(Sender: TObject);
    procedure btnUnlinkClick(Sender: TObject);
    procedure datPermitBeforeClose(DataSet: TDataSet);
    procedure tvMatchesloggedinStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvLinkedColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvMatchesColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvNotMatchesColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvLinkedDblClick(Sender: TObject);
    procedure tvMatchesDblClick(Sender: TObject);
    procedure tvNotMatchesDblClick(Sender: TObject);
    procedure tvLinkedCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvMatchesCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvNotMatchesCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnPermitClick(Sender: TObject);
    procedure ContractorForm1Click(Sender: TObject);
    procedure ProductInputForm1Click(Sender: TObject);
    procedure qryPermitAfterOpen(DataSet: TDataSet);
    procedure btnAddNewLeadClick(Sender: TObject);
  private
    FJobID: integer;
    FPermitID: integer;
    FActiveView, FUserID, FStreetInitial: String;
    { Private declarations }
    procedure SetJobID(const Value: integer);
    procedure SetPermitID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure GetData;
    function GetCabSalesRep(const aUserID: String): String;
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property PermitID: integer read FPermitID write SetPermitID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmPossibleJobMatches: TfrmPossibleJobMatches;

implementation

uses udmJobLeads, ufrmProductLines, uGridOperations, ufrmPermitMaintenance,
  ufrmLeadsDataEntry, ufrmNewJobDEF, pctUserClass;

{$R *.dfm}

procedure TfrmPossibleJobMatches.btnAddNewLeadClick(Sender: TObject);
var
  frmNewJobDEF : TfrmNewJobDEF;
begin
  if qryPermit.FieldByName('ContractorID').IsNull then
  begin
    MessageDlg('Permit Contractor not Linked. Please create a Business record before creating Lead.', mtError, [mbOK], 0);
  end
  else
  begin
    frmNewJobDEF := TfrmNewJobDEF.Create(self);
    try
      frmNewJobDEF.JobID := -1;
      frmNewJobDEF.UserID := FUserID;
      frmNewJobDEF.StreetNumber := qryPermit.FieldByName('SiteStreetNumber').AsString;
      frmNewJobDEF.StreetName := qryPermit.FieldByName('SiteStreetName').AsString;
      frmNewJobDEF.City := qryPermit.FieldByName('SiteCity').AsString;
      frmNewJobDEF.CabSalesRep := GetCabSalesRep(FUserID);
      frmNewJobDEF.IsAdmin := (((pctuser.GroupID = 1) and (pctuser.DeptID = 1)) or (pctuser.SecLvl = 111));
      frmNewJobDEF.ContractorID  := qryPermit.FieldByName('ContractorID').AsInteger;
      frmNewJobDEF.ShowModal;
    finally
      frmNewJobDEF.Release;
    end;
  end;
end;

procedure TfrmPossibleJobMatches.btnLinkClick(Sender: TObject);
var
  RecordID, iJobID: Integer;
  sJobID, sContractor, sContractorID, sJobNum, sPart : string;
begin
  if tvMatches.Controller.SelectedRecordCount <> 1 then
  begin
    MessageDlg('Please Select 1 Job record to Link.', mtError, [mbOK], 0);
    exit;
  end;

  if (MessageDlg('Are you sure you want to link this Job to the Permit?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

  RecordID:= tvMatches.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvMatches.DataController.GetValue(RecordID, tvMatchesJobID.Index);
  sContractor := tvMatches.DataController.GetValue(RecordID, tvMatchesContractor.Index);
  sContractorID := tvMatches.DataController.GetValue(RecordID, tvMatchesContractorID.Index);
  sJobNum := tvMatches.DataController.GetValue(RecordID, tvMatchesJobNum.Index);
  sPart := tvMatches.DataController.GetValue(RecordID, tvMatchesPart.Index);

  iJobID := StrToIntDef(sJobID,-1);

  Screen.Cursor := crHourGlass;

  if qryPermit.FieldByName('ContractorID').AsInteger = StrToIntDef(sContractorID,0) then
  begin
    if Length(sPart) > 0 then
      sJobNum := sJobNum+'-'+sPart
    else
      sJobNum := sJobNum;
    updPermitClosed.Parameters.ParamByName('ClosedComments').Value := 'Assigned to Job#: '+sJobNum;
    updPermitClosed.Parameters.ParamByName('JobID').Value := iJobID;
    updPermitClosed.Parameters.ParamByName('UserID').Value := FUserID;
    updPermitClosed.Parameters.ParamByName('PermitID').Value := FPermitID;
    updPermitClosed.Execute;
  end;

//  updPermitClosed.Parameters.ParamByName('JobID').Value := iJobID;
//  updPermitClosed.Parameters.ParamByName('UserID').Value := FUserID;
//  updPermitClosed.Parameters.ParamByName('PermitID').Value := FPermitID;
//  updPermitClosed.Execute;

  updLinkPermit.Parameters.ParamByName('PermitID').Value := FPermitID;
  updLinkPermit.Parameters.ParamByName('JobID').Value := iJobID;
  updLinkPermit.Execute;

  GetData;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobMatches.btnNotPossibleClick(Sender: TObject);
var
  I, iRecordIdx, JobID: integer;
begin
  Screen.Cursor := crSQLWait;
  for i := 0 to tvMatches.Controller.SelectedRecordCount - 1 do
  begin
    iRecordIdx := tvMatches.Controller.SelectedRecords[i].RecordIndex;
    JobID := StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordIdx, tvMatchesJobID.Index)),-1);

    cmdNotPossible.Parameters.ParamByName('JobID').Value := JobID;
    cmdNotPossible.Parameters.ParamByName('PermitID').Value := FPermitID;
    cmdNotPossible.Execute;
  end;
  GetData;
  tvNotMatches.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobMatches.btnPermitClick(Sender: TObject);
//var
//  frmPermitMaint : TfrmPermitMaint;
begin
  inherited;

//  frmPermitMaint := TfrmPermitMaint.Create(Self);
  if frmPermitMaint = nil then
    Application.CreateForm(TfrmPermitMaint, frmPermitMaint);
  try
    frmPermitMaint.ContractorName := qryPermit.FieldByName('ContractorName').AsString;
    frmPermitMaint.ContractorID := qryPermit.FieldByName('ContractorID').AsInteger;
    frmPermitMaint.PermitID := FPermitID;
    frmPermitMaint.UserID := FUSerID;
    frmPermitMaint.Show;
  finally
//    frmPermitMaint.Release;
  end;
end;

procedure TfrmPossibleJobMatches.btnUnlinkClick(Sender: TObject);
var
  i, RecordID, iJobID: Integer;
  sJobID : string;
begin
  if FActiveView = 'tvNotMatches' then
  begin
    if tvNotMatches.Controller.SelectedRecordCount = 0 then
    begin
      MessageDlg('Please Select at least 1 Job put back to Possible', mtError, [mbOK], 0);
      exit;
    end;
    if (MessageDlg('Are you sure you want to mark these Jobs as not Matched?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

    Screen.Cursor := crHourGlass;

    for i := 0 to tvNotMatches.Controller.SelectedRecordCount - 1 do
    begin
      RecordID:= tvNotMatches.Controller.SelectedRecords[i].RecordIndex;
      iJobID := StrTointDef(VarToStr(tvNotMatches.DataController.GetValue(RecordID, tvNotMatchesJobID.Index)),0);
      updMakePossible.Parameters.ParamByName('JobID').Value := iJobID;
      updMakePossible.Parameters.ParamByName('PermitID').Value := FPermitID;
      updMakePossible.Execute;
    end;
  end;

  if FActiveView = 'tvLinked' then
  begin
    if tvLinked.Controller.SelectedRecordCount = 0 then
    begin
      MessageDlg('Please Select at least 1 Job record to UnLink.', mtError, [mbOK], 0);
      exit;
    end;

    if (MessageDlg('Are you sure you want to unlink these Jobs?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

    Screen.Cursor := crHourGlass;

    for i := 0 to tvLinked.Controller.SelectedRecordCount - 1 do
    begin
      RecordID:= tvLinked.Controller.SelectedRecords[i].RecordIndex;
      iJobID := StrTointDef(VarToStr(tvLinked.DataController.GetValue(RecordID, tvLinkedJobID.Index)),0);

      updUnLinkPermit.Parameters.ParamByName('JobID').Value := iJobID;
      updUnLinkPermit.Execute;

      updClearPermitClosed.Parameters.ParamByName('PermitID').Value := FPermitID;
      updClearPermitClosed.Execute;
    end;
  end;

  GetData;
  FActiveView := '';
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleJobMatches.ContractorForm1Click(Sender: TObject);
var
  iRecordID, iContractorID : Integer;
  sContractor : String;
begin
  inherited;
  if FActiveView = 'tvLinked' then
  begin
    if tvLinked.Controller.SelectedRecordCount < 1 then exit;

    iRecordID:= tvLinked.Controller.SelectedRecords[0].RecordIndex;
    iContractorID := tvLinked.DataController.GetValue(iRecordID, tvLinkedContractorID.Index);
    sContractor := tvLinked.DataController.GetValue(iRecordID, tvLinkedContractor.Index);

    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);
    try
      frmLeadsDataEntry.SelectedContractor := sContractor;
      frmLeadsDataEntry.iContractorID := iContractorID;
      frmLeadsDataEntry.sContractor := sContractor;
      frmLeadsDataEntry.ProductLine := 'AccountManager';
      frmLeadsDataEntry.AsBusiness := 'Contractor';
      frmLeadsDataEntry.Show;
    finally
      // frmLeadsDataEntry.Release;
    end;
  end;

  if FActiveView = 'tvMatches' then
  begin
    if tvMatches.Controller.SelectedRecordCount < 1 then exit;

    iRecordID:= tvMatches.Controller.SelectedRecords[0].RecordIndex;
    iContractorID := tvMatches.DataController.GetValue(iRecordID, tvMatchesContractorID.Index);
    sContractor := tvMatches.DataController.GetValue(iRecordID, tvMatchesContractor.Index);

    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);
    try
      frmLeadsDataEntry.SelectedContractor := sContractor;
      frmLeadsDataEntry.iContractorID := iContractorID;
      frmLeadsDataEntry.sContractor := sContractor;
      frmLeadsDataEntry.ProductLine := 'AccountManager';
      frmLeadsDataEntry.AsBusiness := 'Contractor';
      frmLeadsDataEntry.Show;
    finally
      // frmLeadsDataEntry.Release;
    end;
  end;

  if FActiveView = 'tvNotMatches' then
  begin
    if tvNotMatches.Controller.SelectedRecordCount < 1 then exit;

    iRecordID:= tvNotMatches.Controller.SelectedRecords[0].RecordIndex;
    iContractorID := tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesContractorID.Index);
    sContractor := tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesContractor.Index);

    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);
    try
      frmLeadsDataEntry.SelectedContractor := sContractor;
      frmLeadsDataEntry.iContractorID := iContractorID;
      frmLeadsDataEntry.sContractor := sContractor;
      frmLeadsDataEntry.ProductLine := 'AccountManager';
      frmLeadsDataEntry.AsBusiness := 'Contractor';
      frmLeadsDataEntry.Show;
    finally
      // frmLeadsDataEntry.Release;
    end;
  end;
end;

procedure TfrmPossibleJobMatches.datPermitBeforeClose(DataSet: TDataSet);
begin
  if (not(DataSet.FieldByName('ClosedDate').IsNull)) and
    (DataSet.FieldByName('ClosedReasonID').AsInteger = 0) then
  begin
    MessageDlg('Please enter a Closed Reason.', mtWarning, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('ClosedReasonID').AsInteger = 3) and
    (Length(DataSet.FieldByName('ClosedComments').AsString) = 0) then
  begin
    MessageDlg('Please enter a Closed Comment.', mtWarning, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPossibleJobMatches.FormShow(Sender: TObject);
begin
  SaveGridtoRegistry(tvLinked);
  SaveGridtoRegistry(tvMatches);
  SaveGridtoRegistry(tvNotMatches);

  GetData;

  qryPermitClosedReason.Close;
  qryPermitClosedReason.Open;
end;

function TfrmPossibleJobMatches.GetCabSalesRep(const aUserID: String): String;
begin
  Result := '';
  qryCabSalesRep.Close;
  qryCabSalesRep.Parameters.ParamByName('UserID').Value := aUserID;
  qryCabSalesRep.Open;
  if qryCabSalesRep.RecordCount = 1 then
    Result := qryCabSalesRep.FieldByName('SalesRep').AsString;
  qryCabSalesRep.Close;
end;

procedure TfrmPossibleJobMatches.GetData;
begin
  qryPermit.Close;
  qryPermit.Parameters.ParamByName('PermitID').Value := FPermitID;
  qryPermit.Open;

  FStreetInitial := Copy(qryPermit.FieldByName('SiteStreetName').AsString,1,1);
  with tvMatches.DataController.Filter do
  begin
    try
      BeginUpdate;
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvMatchesStreet_Name, foLike, FStreetInitial+'%', FStreetInitial+'%');
      Active := True;
    finally
      EndUpdate;
    end;
  end;

  qryNotPossible.Close;
  qryNotPossible.Parameters.ParamByName('PermitID').Value := FPermitID;
  qryNotPossible.Open;

  qryLinked.Close;
  qryLinked.Parameters.ParamByName('PermitID').Value := FPermitID;
  qryLinked.Open;

  qryPossible.Close;
  qryPossible.Parameters.ParamByName('PermitID').Value := FPermitID;
  qryPossible.Parameters.ParamByName('City').Value := qryPermit.FieldByName('SiteCity').AsString;
  qryPossible.Parameters.ParamByName('StreetNumber').Value := qryPermit.FieldByName('SiteStreetNumber').AsString;
  qryPossible.Open;
end;

procedure TfrmPossibleJobMatches.ProductInputForm1Click(Sender: TObject);
var
  iRecordID : Integer;
  frmProductLines: TfrmProductLines;
  sJobID: String;
begin
  inherited;
  if FActiveView = 'tvLinked' then
  begin
    if tvLinked.Controller.SelectedRecordCount < 1 then exit;

    iRecordID := tvLinked.Controller.SelectedRecords[0].RecordIndex;
    sJobID := tvLinked.DataController.GetValue(iRecordID, tvLinkedJobID.Index);
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := StrToIntDef(sJobID,0);
      frmProductLines.UserID := FUserID;
      frmProductLines.ShowAppliance := False;
      frmProductLines.ShowCounterTop := False;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowWindow := False;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
    end;
  end
  else
  if FActiveView = 'tvMatches' then
  begin
    if tvMatches.Controller.SelectedRecordCount < 1 then exit;

    iRecordID := tvMatches.Controller.SelectedRecords[0].RecordIndex;
    sJobID := tvMatches.DataController.GetValue(iRecordID, tvMatchesJobID.Index);
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := StrToIntDef(sJobID,0);
      frmProductLines.UserID := FUserID;
      frmProductLines.ShowAppliance := False;
      frmProductLines.ShowCounterTop := False;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowWindow := False;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
    end;
  end
  else
  if FActiveView = 'tvNotMatches' then
  begin
   if tvNotMatches.Controller.SelectedRecordCount < 1 then exit;

    iRecordID := tvNotMatches.Controller.SelectedRecords[0].RecordIndex;
    sJobID := tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesJobID.Index);
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := StrToIntDef(sJobID,0);
      frmProductLines.UserID := FUserID;
      frmProductLines.ShowAppliance := False;
      frmProductLines.ShowCounterTop := False;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowWindow := False;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
    end;
  end;
end;

procedure TfrmPossibleJobMatches.qryPermitAfterOpen(DataSet: TDataSet);
begin
  if ContainsText(DataSet.FieldByName('PermitStatus').AsString,'Renewal') or
      ContainsText(DataSet.FieldByName('PermitStatus').AsString,'Pending') then
        edtPermitStatus.StyleDisabled.Color := dmJobLeads.styRed.Color;
end;

procedure TfrmPossibleJobMatches.tvLinkedCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  FActiveView := (Sender AS TcxCustomGridTableView).Name;
  btnRefreshGrid.GridLink := grdLinked;
  btnResetGrid.GridLink := grdLinked;
end;

procedure TfrmPossibleJobMatches.tvLinkedColumnPosChanged(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
var
  I: Integer;
begin
  for I := 0 to tvLinked.ColumnCount - 1 do
  begin
    tvMatches.Columns[i].Visible := tvLinked.Columns[i].Visible;
    tvNotMatches.Columns[i].Visible := tvLinked.Columns[i].Visible;
  end;
end;

procedure TfrmPossibleJobMatches.tvLinkedDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmProductLines: TfrmProductLines;
  sJobID: String;
begin
  if tvLinked.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvLinked.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvLinked.DataController.GetValue(iRecordID, tvLinkedJobID.Index);
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;
end;

procedure TfrmPossibleJobMatches.tvMatchesCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  FActiveView := (Sender AS TcxCustomGridTableView).Name;
  btnRefreshGrid.GridLink := grdMatches;
  btnResetGrid.GridLink := grdMatches;
end;

procedure TfrmPossibleJobMatches.tvMatchesColumnPosChanged(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
var
  I: Integer;
begin
  for I := 0 to tvMatches.ColumnCount - 1 do
  begin
    tvLinked.Columns[i].Visible := tvMatches.Columns[i].Visible;
    tvNotMatches.Columns[i].Visible := tvMatches.Columns[i].Visible;
  end;
end;

procedure TfrmPossibleJobMatches.tvMatchesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPossibleJobMatches.tvMatchesDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmProductLines: TfrmProductLines;
  sJobID: String;
begin
  if tvMatches.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvMatches.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvMatches.DataController.GetValue(iRecordID, tvMatchesJobID.Index);
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;
end;

procedure TfrmPossibleJobMatches.tvMatchesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPossibleJobMatches.tvMatchesloggedinStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Days: integer;
begin
  Days := DaysBetween(qryPermit.FieldByName('ReportDate').AsDateTime,ARecord.Values[AItem.Index]);
  if ABS(Days) > (365 * 2) then AStyle := dmJobLeads.styRed;
end;

procedure TfrmPossibleJobMatches.tvNotMatchesCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  FActiveView := (Sender AS TcxCustomGridTableView).Name;
  btnRefreshGrid.GridLink := grdNotMatches;
  btnResetGrid.GridLink := grdNotMatches;
end;

procedure TfrmPossibleJobMatches.tvNotMatchesColumnPosChanged(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
var
  I: Integer;
begin
  for I := 0 to tvNotMatches.ColumnCount - 1 do
  begin
    tvLinked.Columns[i].Visible := tvNotMatches.Columns[i].Visible;
    tvMatches.Columns[i].Visible := tvNotMatches.Columns[i].Visible;
  end;
end;

procedure TfrmPossibleJobMatches.tvNotMatchesDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmProductLines: TfrmProductLines;
  sJobID: String;
begin
  if tvNotMatches.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvNotMatches.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesJobID.Index);
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;
end;

procedure TfrmPossibleJobMatches.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmPossibleJobMatches.SetPermitID(const Value: integer);
begin
  FPermitID := Value;
end;

procedure TfrmPossibleJobMatches.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
