unit ufrmPossiblePermitMatches;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Menus,
  JvMenus, JvComponentBase, JvSystemPopup, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  cxTextEdit, cxCalendar, cxCurrencyEdit, System.UITypes,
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
  System.DateUtils, System.Types, cxButtons, StrUtils, dxUIAClasses;

type
  TfrmPossiblePermitMatches = class(TForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlTop: TPanel;
    ToolBar2: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetFilters: TPCTResetGrid;
    btnPrint: TPCTPrint;
    Separator1: TToolButton;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    datPCJobData: TADODataSet;
    dsPCJobData: TDataSource;
    dsJobInfo: TDataSource;
    qryJobInfo: TADODataSet;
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
    lvMatches: TcxGridLevel;
    qryNotPossible: TADODataSet;
    dsNotPossible: TDataSource;
    grdNotMatches: TcxGrid;
    tvNotMatches: TcxGridDBTableView;
    lvNotMatches: TcxGridLevel;
    cmdNotPossible: TADOCommand;
    pnlJobInfo: TJvCaptionPanel;
    Splitter1: TSplitter;
    updPCJobData: TADOCommand;
    tvMatchesPermitID: TcxGridDBColumn;
    tvMatchesReportDate: TcxGridDBColumn;
    tvMatchesAccountManagerID: TcxGridDBColumn;
    tvMatchesUserID: TcxGridDBColumn;
    tvMatchesNewRemodel: TcxGridDBColumn;
    tvMatchesWorkIncludes: TcxGridDBColumn;
    tvMatchesWorkValuation: TcxGridDBColumn;
    tvMatchesRanking: TcxGridDBColumn;
    tvMatchesContractorName: TcxGridDBColumn;
    tvMatchesSiteStreetNumber: TcxGridDBColumn;
    tvMatchesSiteStreetName: TcxGridDBColumn;
    tvMatchesSiteCity: TcxGridDBColumn;
    tvMatchesPermitStatus: TcxGridDBColumn;
    tvMatchesLinkedContractor: TcxGridDBColumn;
    tvMatchesAssignedSalesRep: TcxGridDBColumn;
    tvMatchesClosedDate: TcxGridDBColumn;
    tvMatchesClosedReason: TcxGridDBColumn;
    tvMatchesClosedComments: TcxGridDBColumn;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtOwner: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    datPCJobDataID: TBCDField;
    datPCJobDataPermitID: TIntegerField;
    tvMatchesJobID: TcxGridDBColumn;
    updPermitClosed: TADOCommand;
    tvMatchesContractorID: TcxGridDBColumn;
    edtBidType: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtLinkedCount: TcxDBTextEdit;
    btnShowDups: TButton;
    edtArchitect: TcxDBTextEdit;
    Label4: TLabel;
    Label8: TLabel;
    edtDesigner: TcxDBTextEdit;
    edtBidAmount: TcxDBCurrencyEdit;
    Label14: TLabel;
    updClearPermitClosed: TADOCommand;
    edtLoggedIn: TcxDBDateEdit;
    cmdMakePossible: TADOCommand;
    tvMatchesOwnerFirstName: TcxGridDBColumn;
    tvMatchesOwnerLastName: TcxGridDBColumn;
    tvMatchesJobsLinkedCount: TcxGridDBColumn;
    tvMatchesOwner: TcxGridDBColumn;
    btnShowProducts: TButton;
    pnlLinked: TJvCaptionPanel;
    Splitter2: TSplitter;
    qryLinked: TADODataSet;
    dsLinked: TDataSource;
    tvLinked: TcxGridDBTableView;
    lvLinked: TcxGridLevel;
    grdLinked: TcxGrid;
    tvLinkedPermitID: TcxGridDBColumn;
    tvLinkedReportDate: TcxGridDBColumn;
    tvLinkedAccountManagerID: TcxGridDBColumn;
    tvLinkedUserID: TcxGridDBColumn;
    tvLinkedNewRemodel: TcxGridDBColumn;
    tvLinkedWorkIncludes: TcxGridDBColumn;
    tvLinkedWorkValuation: TcxGridDBColumn;
    tvLinkedRanking: TcxGridDBColumn;
    tvLinkedContractorName: TcxGridDBColumn;
    tvLinkedOwnerFirstName: TcxGridDBColumn;
    tvLinkedOwnerLastName: TcxGridDBColumn;
    tvLinkedOwner: TcxGridDBColumn;
    tvLinkedSiteStreetNumber: TcxGridDBColumn;
    tvLinkedSiteStreetName: TcxGridDBColumn;
    tvLinkedSiteCity: TcxGridDBColumn;
    tvLinkedPermitStatus: TcxGridDBColumn;
    tvLinkedLinkedContractor: TcxGridDBColumn;
    tvLinkedAssignedSalesRep: TcxGridDBColumn;
    tvLinkedClosedDate: TcxGridDBColumn;
    tvLinkedClosedReason: TcxGridDBColumn;
    tvLinkedClosedComments: TcxGridDBColumn;
    tvLinkedContractorID: TcxGridDBColumn;
    tvLinkedJobID: TcxGridDBColumn;
    tvLinkedJobsLinkedCount: TcxGridDBColumn;
    btnLinkPermit: TcxButton;
    btnUnLink: TcxButton;
    btnNotPossible: TcxButton;
    tvNotMatchesPermitID: TcxGridDBColumn;
    tvNotMatchesReportDate: TcxGridDBColumn;
    tvNotMatchesAccountManagerID: TcxGridDBColumn;
    tvNotMatchesUserID: TcxGridDBColumn;
    tvNotMatchesNewRemodel: TcxGridDBColumn;
    tvNotMatchesWorkIncludes: TcxGridDBColumn;
    tvNotMatchesWorkValuation: TcxGridDBColumn;
    tvNotMatchesRanking: TcxGridDBColumn;
    tvNotMatchesContractorName: TcxGridDBColumn;
    tvNotMatchesOwnerFirstName: TcxGridDBColumn;
    tvNotMatchesOwnerLastName: TcxGridDBColumn;
    tvNotMatchesOwner: TcxGridDBColumn;
    tvNotMatchesSiteStreetNumber: TcxGridDBColumn;
    tvNotMatchesSiteStreetName: TcxGridDBColumn;
    tvNotMatchesSiteCity: TcxGridDBColumn;
    tvNotMatchesPermitStatus: TcxGridDBColumn;
    tvNotMatchesLinkedContractor: TcxGridDBColumn;
    tvNotMatchesAssignedSalesRep: TcxGridDBColumn;
    tvNotMatchesClosedDate: TcxGridDBColumn;
    tvNotMatchesClosedReason: TcxGridDBColumn;
    tvNotMatchesClosedComments: TcxGridDBColumn;
    tvNotMatchesContractorID: TcxGridDBColumn;
    tvNotMatchesJobID: TcxGridDBColumn;
    tvNotMatchesJobsLinkedCount: TcxGridDBColumn;
    pmPermit: TPopupMenu;
    ViewPermit1: TMenuItem;
    updMakePossible: TADOCommand;
    updUnLinkPermit: TADOCommand;
    cmdAddToAlias: TADOCommand;
    qryAlreadyAlias: TADODataSet;
    edtDescription: TcxDBMemo;
    Label15: TLabel;
    Label16: TLabel;
    edtStage: TcxDBTextEdit;
    tvLinkedContractorLinkedMethod: TcxGridDBColumn;
    tvMatchesContractorLinkedMethod: TcxGridDBColumn;
    tvNotMatchesContractorLinkedMethod: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvMatchesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNotPossibleClick(Sender: TObject);
    procedure tvMatchesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvNotMatchesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnShowDupsClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnUnlinkClick(Sender: TObject);
    procedure tvMatchesReportDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnShowProductsClick(Sender: TObject);
    procedure btnLinkPermitClick(Sender: TObject);
    procedure tvLinkedDblClick(Sender: TObject);
    procedure tvMatchesDblClick(Sender: TObject);
    procedure tvNotMatchesDblClick(Sender: TObject);
    procedure tvLinkedColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvMatchesColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvNotMatchesColumnPosChanged(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure ViewPermit1Click(Sender: TObject);
    procedure tvLinkedCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvLinkedPermitStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    FJobID: integer;
    FStreetNumber: String;
    FStreetName: String;
    FCity: String;
    FUserID: String;
    FActiveView: String;
    procedure GetPossibleMatches;
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure GetData;
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmPossiblePermitMatches: TfrmPossiblePermitMatches;

implementation

uses udmJobLeads, ufrmProductLines, ufrmPermitMaintenance, ufrmDuplicateBids,
  ufrmJobsAssignedToPermit, ufrmClosePermit;

{$R *.dfm}

procedure TfrmPossiblePermitMatches.btnNotPossibleClick(Sender: TObject);
var
  I, iRecordIdx, PermitID: integer;
begin
  if tvMatches.Controller.SelectedRecordCount = 0 then
  begin
    MessageDlg('No records selected.', mtInformation, [mbOK], 0);
    Exit
  end;

  Screen.Cursor := crSQLWait;
  for i := 0 to tvMatches.Controller.SelectedRecordCount - 1 do
  begin
    iRecordIdx := tvMatches.Controller.SelectedRecords[i].RecordIndex;
    PermitID := StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordIdx, tvMatchesPermitID.Index)),-1);

    cmdNotPossible.Parameters.ParamByName('JobID').Value := FJobID;
    cmdNotPossible.Parameters.ParamByName('PermitID').Value := PermitID;
    cmdNotPossible.Execute;
  end;
  GetData;
  tvNotMatches.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossiblePermitMatches.btnShowDupsClick(Sender: TObject);
var
  frmDuplicateBids:  TfrmDuplicateBids;
begin
  frmDuplicateBids := TfrmDuplicateBids.Create(Self);
  try
    frmDuplicateBids.JobID := FJobID;
    frmDuplicateBids.ShowModal;
  finally
    frmDuplicateBids.Release;
  end;
end;

procedure TfrmPossiblePermitMatches.btnShowProductsClick(Sender: TObject);
begin
  try
    frmProductLines.JobID := FJobID;
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.Show;
  finally
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmPossiblePermitMatches.btnUnlinkClick(Sender: TObject);
var
  RecordID, i: Integer;
  iPermitID : Integer;
begin
  if FActiveView = 'tvLinked' then
  begin
    if tvLinked.Controller.SelectedRecordCount = 0 then
    begin
      MessageDlg('Please Select at least 1 Permit record to UnLink.', mtError, [mbOK], 0);
      exit;
    end;

    if (MessageDlg('Are you sure you want to unlink these Permits?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

    Screen.Cursor := crHourGlass;

    for i := 0 to tvLinked.Controller.SelectedRecordCount - 1 do
    begin
      RecordID:= tvLinked.Controller.SelectedRecords[i].RecordIndex;
      iPermitID := StrTointDef(VarToStr(tvLinked.DataController.GetValue(RecordID, tvLinkedPermitID.Index)),0);

      updUnLinkPermit.Parameters.ParamByName('PermitID').Value := iPermitID;
      updUnLinkPermit.Execute;

      updClearPermitClosed.Parameters.ParamByName('PermitID').Value := iPermitID;
      updClearPermitClosed.Execute;
    end;
  end;

  if FActiveView = 'tvNotMatches' then
  begin
    if tvNotMatches.Controller.SelectedRecordCount = 0 then
    begin
      MessageDlg('Please Select at least 1 Permit put back to Possible', mtError, [mbOK], 0);
      exit;
    end;

    if (MessageDlg('Are you sure you want to mark these Permits as not Possible Match?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

    Screen.Cursor := crHourGlass;

    for i := 0 to tvNotMatches.Controller.SelectedRecordCount - 1 do
    begin
      RecordID:= tvNotMatches.Controller.SelectedRecords[i].RecordIndex;
      iPermitID := StrTointDef(VarToStr(tvNotMatches.DataController.GetValue(RecordID, tvNotMatchesPermitID.Index)),0);
      updMakePossible.Parameters.ParamByName('JobID').Value := FJobID;
      updMakePossible.Parameters.ParamByName('PermitID').Value := iPermitID;
      updMakePossible.Execute;
    end;
  end;

  GetData;

  Screen.Cursor := crDefault;
end;

procedure TfrmPossiblePermitMatches.btnLinkPermitClick(Sender: TObject);
var
  RecordID: Integer;
  sPermitID, sContractor, sJobNum, sPermitContractorID : string;
//  frmClosePermit: TfrmClosePermit;
begin
  if tvMatches.Controller.SelectedRecordCount <> 1 then
  begin
    MessageDlg('Please Select 1 Permit record to Link Job to.', mtError, [mbOK], 0);
    exit;
  end;

  if (MessageDlg('Are you sure you want to link this Permit to this Jobs?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then exit;

  RecordID:= tvMatches.Controller.SelectedRecords[0].RecordIndex;
  sPermitID := tvMatches.DataController.GetValue(RecordID, tvMatchesPermitID.Index);
  sContractor := VarToStr(tvMatches.DataController.GetValue(RecordID, tvMatchesContractorName.Index));
  sPermitContractorID := VarToStr(tvMatches.DataController.GetValue(RecordID, tvMatchesContractorID.Index));

//  if (edtContractor.Text <> sContractor)  then
//  begin
//    if (MessageDlg('Contractor Name do not match. Continue?', mtConfirmation, [mbYes, mbNo], 0) = mrNo) then
//      exit
//    else
//    begin
////      if (Length(sContractor) > 0) and
////           not(AlreadyLinked(sContractor)) and
////           (MessageDlg('Add Permit Contractor Name to alias list?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
////      begin
////        cmdAddToAlias.Parameters.ParamByName('PermitContractor').Value := sContractor;
////        cmdAddToAlias.Parameters.ParamByName('ContractorID').Value := qryJobInfo.FieldByName('ContractorID').AsInteger;
////        cmdAddToAlias.Parameters.ParamByName('UserID').Value := FUserID;
////        cmdAddToAlias.Execute;
////      end;
//    end;
//  end;

  Screen.Cursor := crHourGlass;
  if not(datPCJobData.State in [dsInsert, dsEdit]) then
  begin
    datPCJobData.Edit;
    datPCJobData.FieldByName('PermitID').AsInteger := StrTointDef(sPermitID,0);
    datPCJobData.Post;
  end;

//  if (MessageDlg('Close Permit?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
//  begin
//    frmClosePermit := TfrmClosePermit.Create(Self);
//    try
//      if Length(edtPart.Text) > 0 then
//        sJobNum := edtJobNum.Text+'-'+edtPart.Text
//      else
//        sJobNum := edtJobNum.Text;
//
//      frmClosePermit.PermitID := StrTointDef(sPermitID,0);
//      frmClosePermit.JobNum := sJobNum;
//      frmClosePermit.UserID := FUserID;
//      frmClosePermit.ShowModal;
//    finally
//      frmClosePermit.Release;
//    end;
//  end;

  if qryJobInfo.FieldByName('ContractorID').AsInteger = StrToIntDef(sPermitContractorID,0) then
  begin
    if Length(edtPart.Text) > 0 then
      sJobNum := edtJobNum.Text+'-'+edtPart.Text
    else
      sJobNum := edtJobNum.Text;
    updPermitClosed.Parameters.ParamByName('ClosedComments').Value := 'Assigned to Job#: '+sJobNum;
    updPermitClosed.Parameters.ParamByName('JobID').Value := FJobID;
    updPermitClosed.Parameters.ParamByName('UserID').Value := FUserID;
    updPermitClosed.Parameters.ParamByName('PermitID').Value := sPermitID;
    updPermitClosed.Execute;
  end;

  GetData;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossiblePermitMatches.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datPCJobData.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datPCJobData.Post
    else
      datPCJobData.Cancel;
  end;
end;

procedure TfrmPossiblePermitMatches.FormShow(Sender: TObject);
begin
  datPCJobData.Close;
  datPCJobData.Parameters.ParamByName('JobID').Value := FJobID;
  datPCJobData.Open;

  qryPermitClosedReason.Close;
  qryPermitClosedReason.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  FStreetNumber := qryJobInfo.FieldByName('Street_Num').AsString;
  FStreetName := qryJobInfo.FieldByName('Street_Name').AsString;
  FCity := qryJobInfo.FieldByName('Job_Location').AsString;

  btnShowDups.Enabled := qryJobInfo.FieldByName('LinkedCount').AsInteger > 0;

  GetPossibleMatches;
  btnExpandAll.Click;
end;

procedure TfrmPossiblePermitMatches.GetData;
begin
  datPCJobData.Close;
  datPCJobData.Parameters.ParamByName('JobID').Value := FJobID;
  datPCJobData.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryLinked.Close;
  qryLinked.Parameters.ParamByName('JobID').Value := FJobID;
  qryLinked.Open;

  qryPossible.Close;
  qryPossible.Parameters.ParamByName('City').Value := FCity;
  qryPossible.Parameters.ParamByName('StreetNumber').Value := FStreetNumber;
  qryPossible.Parameters.ParamByName('JobID').Value := FJobID;
  qryPossible.Open;

  qryNotPossible.Close;
  qryNotPossible.Parameters.ParamByName('JobID').Value := FJobID;
  qryNotPossible.Open;
end;

procedure TfrmPossiblePermitMatches.GetPossibleMatches;
begin
  GetData;

  with tvMatches.DataController.Filter do
  begin
    try
      BeginUpdate;
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvMatchesSiteStreetName, foLike, Copy(edtStreetName.Text,1,1)+'%', Copy(edtStreetName.Text,1,1)+'%');
      Active := True;
    finally
      EndUpdate;
    end;
  end;
end;

procedure TfrmPossiblePermitMatches.tvLinkedCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  FActiveView := (Sender AS TcxCustomGridTableView).Name;
end;

procedure TfrmPossiblePermitMatches.tvLinkedColumnPosChanged(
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

procedure TfrmPossiblePermitMatches.tvLinkedDblClick(Sender: TObject);
var
  iRecordID: Integer;
begin
  inherited;
  if tvLinked.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvLinked.Controller.SelectedRecords[0].RecordIndex;
  frmPermitMaint.ContractorName :=
      VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedContractorName.Index));
  frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedContractorID.Index)),0);
  frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedPermitID.Index)), 0);
  frmPermitMaint.UserID := FUserID;
  frmPermitMaint.Show;
end;

procedure TfrmPossiblePermitMatches.tvLinkedPermitStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Renewal') or
      ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Pending') then aStyle := dmJobLeads.styRed;
end;

procedure TfrmPossiblePermitMatches.tvMatchesColumnPosChanged(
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

procedure TfrmPossiblePermitMatches.tvMatchesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPossiblePermitMatches.tvMatchesDblClick(Sender: TObject);
var
  iRecordID: Integer;
begin
  inherited;
  if tvMatches.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvMatches.Controller.SelectedRecords[0].RecordIndex;
  frmPermitMaint.ContractorName :=
      VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesContractorName.Index));
  frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesContractorID.Index)),0);
  frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesPermitID.Index)), 0);
  frmPermitMaint.Show;
end;

procedure TfrmPossiblePermitMatches.tvMatchesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPossiblePermitMatches.tvMatchesReportDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Days: integer;
begin
  inherited;
  Days := DaysBetween(qryJobInfo.FieldByName('loggedin').AsDateTime,ARecord.Values[AItem.Index]);

  if ABS(Days) > 730 then AStyle := dmJobLeads.styRed;
end;

procedure TfrmPossiblePermitMatches.tvNotMatchesColumnPosChanged(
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

procedure TfrmPossiblePermitMatches.tvNotMatchesDblClick(Sender: TObject);
var
  iRecordID: Integer;
begin
  inherited;
  if tvMatches.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvNotMatches.Controller.SelectedRecords[0].RecordIndex;

  frmPermitMaint.ContractorName :=
      VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesContractorName.Index));
  frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesContractorID.Index)),0);
  frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesPermitID.Index)), 0);
  frmPermitMaint.Show;
end;

procedure TfrmPossiblePermitMatches.tvNotMatchesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPossiblePermitMatches.ViewPermit1Click(Sender: TObject);
var
  iRecordID, iPermitID, iContractorID : Integer;
  sContractorName: String;
begin
  if FActiveView = 'tvLinked' then
  begin
    if tvLinked.Controller.SelectedRecordCount < 1 then exit;

    iRecordID:= tvLinked.Controller.SelectedRecords[0].RecordIndex;
    iContractorID := StrToIntDef(VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedContractorID.Index)),0);
    iPermitID := StrToIntDef(VarToStr(tvLinked.DataController.GetValue(iRecordID, tvLinkedPermitID.Index)),0);
    sContractorName := tvLinked.DataController.GetValue(iRecordID, tvLinkedContractorName.Index);
    if frmPermitMaint = nil then
      Application.CreateForm(TfrmPermitMaint, frmPermitMaint);
    try
      frmPermitMaint.ContractorName := sContractorName;
      frmPermitMaint.ContractorID := iContractorID;
      frmPermitMaint.PermitID := iPermitID;
      frmPermitMaint.Show;
    finally
    end;
  end
  else
  if FActiveView = 'tvMatches' then
  begin
    if tvMatches.Controller.SelectedRecordCount < 1 then exit;

    iRecordID:= tvMatches.Controller.SelectedRecords[0].RecordIndex;
    iContractorID := StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesContractorID.Index)),0);
    iPermitID := StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesPermitID.Index)),0);
    sContractorName := VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesContractorName.Index));
    if frmPermitMaint = nil then
      Application.CreateForm(TfrmPermitMaint, frmPermitMaint);
    try
      frmPermitMaint.ContractorName := sContractorName;
      frmPermitMaint.ContractorID := iContractorID;
      frmPermitMaint.PermitID := iPermitID;
      frmPermitMaint.Show;
    finally
    end;
  end
  else
  if FActiveView = 'tvNotMatches' then
  begin
    if tvNotMatches.Controller.SelectedRecordCount < 1 then exit;

    iRecordID:= tvNotMatches.Controller.SelectedRecords[0].RecordIndex;
    iContractorID := StrToIntDef(VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesContractorID.Index)),0);
    iPermitID := StrToIntDef(VarToStr(tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesPermitID.Index)),0);
    sContractorName := tvNotMatches.DataController.GetValue(iRecordID, tvNotMatchesContractorName.Index);
    if frmPermitMaint = nil then
      Application.CreateForm(TfrmPermitMaint, frmPermitMaint);
    try
      frmPermitMaint.ContractorName := sContractorName;
      frmPermitMaint.ContractorID := iContractorID;
      frmPermitMaint.PermitID := iPermitID;
      frmPermitMaint.Show;
    finally
    end;
  end;
end;

procedure TfrmPossiblePermitMatches.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmPossiblePermitMatches.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
