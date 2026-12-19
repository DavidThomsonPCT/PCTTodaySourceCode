unit ufrmFinalizeCabinetJobs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, System.Actions, Vcl.ActnList, cxContainer,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, System.UITypes, cxCheckBox, cxLabel, cxMemo,
  cxDBLookupComboBox, cxHyperLinkEdit, WinApi.ShellAPI, JvLabel, JvDBControls,
  dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmFinalizeCabinetJobs = class(TPCTSecureForm)
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    Panel1: TPanel;
    ToolBar2: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    GroupBox1: TGroupBox;
    edtJobSearch: TcxTextEdit;
    btnSearch: TButton;
    pnlJobInfo: TJvCaptionPanel;
    pnlGreen: TJvCaptionPanel;
    pnlFinalized: TJvCaptionPanel;
    lbljobnum: TLabel;
    edtJobNum: TcxDBTextEdit;
    lblpart: TLabel;
    edtCalcPart: TcxDBTextEdit;
    lblcontractor: TLabel;
    edContractor: TcxDBTextEdit;
    Label2: TLabel;
    Label5: TLabel;
    edtJobName: TcxDBTextEdit;
    Label1: TLabel;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    lblcity: TLabel;
    edtJobLocation: TcxDBTextEdit;
    lblstate: TLabel;
    edtSuitePOBox: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    Label4: TLabel;
    edtProjectName: TcxDBTextEdit;
    Label6: TLabel;
    edtBidType: TcxDBTextEdit;
    Label7: TLabel;
    edtLotNum: TcxDBTextEdit;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    edtFinalFieldMeasure: TcxDBDateEdit;
    edtClosedBySalesEng: TcxDBDateEdit;
    edtApprovedSales: TcxDBDateEdit;
    edtSalesAmount: TcxDBCurrencyEdit;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    cxLabel24: TcxLabel;
    edtDepositAmountTotal: TcxDBCurrencyEdit;
    cxLabel22: TcxLabel;
    edtDepositReceived: TcxDBDateEdit;
    lblFinalizedAmount: TcxLabel;
    edtFinalizedSalesAmount: TcxDBCurrencyEdit;
    lblFinalizedFootage: TcxLabel;
    edtLFSizeFinal: TcxDBMaskEdit;
    cxLabel10: TcxLabel;
    edtHoursPerJob: TcxDBTextEdit;
    cbCADTool: TcxDBComboBox;
    cxLabel25: TcxLabel;
    datServices: TFDQuery;
    dsServices: TDataSource;
    qryJobDepositInfo: TFDQuery;
    dsJobDepositInfo: TDataSource;
    Label3: TLabel;
    cbWORegion: TcxDBComboBox;
    Label13: TLabel;
    cbHasPreOrderMaterials: TcxDBCheckBox;
    GroupBox2: TGroupBox;
    cbFinalTouchUp: TcxDBCheckBox;
    cbKnobsPulls: TcxDBCheckBox;
    cbReturnTrip: TcxDBCheckBox;
    cbAppliancePanelMeasure: TcxDBCheckBox;
    cbAppliancePanelInstall: TcxDBCheckBox;
    cbInstallFinishedFloor: TcxDBCheckBox;
    cbTrashPickUp: TcxDBCheckBox;
    cbFarmhouse: TcxDBCheckBox;
    cxLabel2: TcxLabel;
    edtConstructionType: TcxDBComboBox;
    lblFinishType: TcxLabel;
    edtFinishType: TcxDBTextEdit;
    lblWoodTypeFinal: TcxLabel;
    edtWoodTypeFinal: TcxDBTextEdit;
    lblComments2: TcxLabel;
    memFinalizedSalesComments: TcxDBMemo;
    Bevel1: TBevel;
    lblServices: TcxLabel;
    edtServices: TcxDBTextEdit;
    lblSiteReadyDate2: TcxLabel;
    edtSiteReadyDate: TcxDBDateEdit;
    lblCommittedDelivery: TcxLabel;
    edtCommittedDelivery: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    edtMfgStartDate: TcxDBDateEdit;
    lblPlannedInstall: TcxLabel;
    edtPlannedInstall: TcxDBDateEdit;
    lblCompSalesDate: TcxLabel;
    edtCompSalesDate: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    edtQualifier: TcxDBComboBox;
    Label14: TLabel;
    edtFinalizedSales: TcxDBDateEdit;
    Label15: TLabel;
    edtJobPrepComplete: TcxDBDateEdit;
    qryPartsTasks: TFDQuery;
    qryEngineeringParts: TFDQuery;
    qryTasksQty: TFDQuery;
    datTasksQty: TFDQuery;
    datPartsQty: TFDQuery;
    cmdCreateManufJobQuantities: TFDCommand;
    dsPartsQty: TDataSource;
    dsTasksQty: TDataSource;
    dsqryTasksQty: TDataSource;
    dsEngineeringParts: TDataSource;
    dsPartsTasks: TDataSource;
    btnPostMfg: TButton;
    pnlParts: TPanel;
    grdPartsQty: TcxGrid;
    tvPartsQty: TcxGridDBTableView;
    tvPartsQtyPartsQtyID: TcxGridDBColumn;
    tvPartsQtyJobID: TcxGridDBColumn;
    tvPartsQtyPartID: TcxGridDBColumn;
    tvPartsQtyTotalPartQty: TcxGridDBColumn;
    tvPartsQtyComments: TcxGridDBColumn;
    tvTasks: TcxGridDBTableView;
    tvTasksJobID: TcxGridDBColumn;
    tvTasksPartID: TcxGridDBColumn;
    tvTasksLaborID: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksWorkCell: TcxGridDBColumn;
    tvTasksTask_Group: TcxGridDBColumn;
    tvTasksTask_Type: TcxGridDBColumn;
    tvTasksTotalTaskQty: TcxGridDBColumn;
    tvTasksCompletedTaskQty: TcxGridDBColumn;
    tvTasksRemainingTaskQty: TcxGridDBColumn;
    tvTasksPercentComplete: TcxGridDBColumn;
    tvTasksTotalBaselineHours: TcxGridDBColumn;
    tvTasksPart: TcxGridDBColumn;
    tvTasksPartType: TcxGridDBColumn;
    tvTasksSort_Dept: TcxGridDBColumn;
    tvTasksWorkStation: TcxGridDBColumn;
    lvPartsQty: TcxGridLevel;
    lvTasks: TcxGridLevel;
    acSaveParts: TAction;
    qryPartCount: TFDQuery;
    acMargin: TAction;
    btnSplit: TButton;
    btnMargin: TButton;
    insWorkOrder: TFDCommand;
    qryJobSuper: TFDQuery;
    dsJobSuper: TDataSource;
    Label16: TLabel;
    edtJobSuperName: TcxDBTextEdit;
    Label17: TLabel;
    edtCell: TcxDBTextEdit;
    Label18: TLabel;
    edtEmail: TcxDBHyperLinkEdit;
    btnEmail: TButton;
    spSendSQLEmail: TFDStoredProc;
    btnJobFolderLink: TButton;
    cxLabel1: TcxLabel;
    edtAppDiscountAmount: TcxDBCurrencyEdit;
    datApplianceJobs: TFDQuery;
    dsApplianceJobs: TDataSource;
    cmdCreatePO: TFDCommand;
    qryPOFound: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnSearchClick(Sender: TObject);
    procedure edtServicesEnter(Sender: TObject);
    procedure acSavePartsExecute(Sender: TObject);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
    procedure acMarginExecute(Sender: TObject);
    procedure btnSplitClick(Sender: TObject);
    procedure edtFinalizedSalesExit(Sender: TObject);
    procedure edtDepositAmountTotalKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbFinalTouchUpPropertiesEditValueChanged(Sender: TObject);
    procedure datServicesAfterPost(DataSet: TDataSet);
    procedure edtEmailDblClick(Sender: TObject);
    procedure datTasksQtyNewRecord(DataSet: TDataSet);
    procedure datPartsQtyNewRecord(DataSet: TDataSet);
    procedure datServicesNewRecord(DataSet: TDataSet);
    procedure btnEmailClick(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure cbHasPreOrderMaterialsClick(Sender: TObject);
    procedure datJobInfoAfterPost(DataSet: TDataSet);
  private
    FJobID, FJobNum: integer;
    FIsGreenFolderComplete: Boolean;
    procedure JobSearch(const aSearch: String);
    procedure GetJobData(const aJobID: integer);
    procedure GetPartsQty(const aJobID: integer);
    procedure GetTasksQty(const aJobID: integer);
    procedure UpdateTasks;
    procedure CloseDataSets;
    function GetPartCount(const aJobID: integer): integer;
    procedure SendEngineeringEmail();
    procedure SendSQLEmail(sRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFinalizeCabinetJobs: TfrmFinalizeCabinetJobs;

implementation

uses udmFinalizeCabinetJobs, uGasBinder, ufrmFindFinalizedJob,
  ufrmMasterChangeLog, ufrmJobCosting, ufrmFinalizeCabinetJobsSplits,
  ufrmShowEmailInfo;

{$R *.dfm}

procedure TfrmFinalizeCabinetJobs.acCancelExecute(Sender: TObject);
begin
  inherited;
  datJobInfo.Cancel;
  datServices.Cancel;
  datApplianceJobs.Cancel;
  CloseDataSets;
  edtJobSearch.SetFocus;
end;

procedure TfrmFinalizeCabinetJobs.acMarginExecute(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourglass;
  if (datJobInfo.State in [dsEdit, dsinsert]) or (datServices.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
      if datServices.State in [dsEdit, dsInsert] then datServices.Post;
      if datApplianceJobs.State in [dsEdit, dsInsert] then datApplianceJobs.Post;
    end;
  end
  else
  begin
    frmJobCosting := TfrmJobCosting.Create(Self);
    try
      frmJobCosting.JobID := FJobID;
      frmJobCosting.JobNum := FJobNum;
      frmJobCosting.AddOnPart := datJobInfo.FieldByName('AddOnPart').AsString;
      frmJobCosting.UserID := gasBinder.UserID;
      frmJobCosting.ShowModal;
    finally
      frmJobCosting.Release;
    end;
    GetJobData(FJobID);
  end;
  ToolBar2.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TfrmFinalizeCabinetJobs.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  if datServices.State in [dsEdit, dsInsert] then datServices.Post;
  if datApplianceJobs.State in [dsEdit, dsInsert] then datApplianceJobs.Post;
  CloseDataSets;
  GetJobData(FJobID);
  edtJobSearch.SetFocus;
end;

procedure TfrmFinalizeCabinetJobs.acSavePartsExecute(Sender: TObject);
var
  iErrors: integer;
begin
  inherited;
  try
    if datPartsQty.State in [dsEdit, dsInsert] then datPartsQty.Post;
    if datPartsQty.ChangeCount > 0 then
    begin
      dmFinalizeCabinetJobs.conMPCS.StartTransaction;
      iErrors := datPartsQty.ApplyUpdates;
      if iErrors = 0 then
      begin
        datPartsQty.CommitUpdates;
        dmFinalizeCabinetJobs.conMPCS.Commit;
      end
      else
      dmFinalizeCabinetJobs.conMPCS.Rollback;
    end;

    datPartsQty.Refresh;

    UpdateTasks;

    qryTasksQty.Close;
    qryTasksQty.ParamByName('JobID').AsInteger := FJobID;
    qryTasksQty.Open;

    cmdCreateManufJobQuantities.ParamByName('JobID').AsInteger := FJobID;
    cmdCreateManufJobQuantities.Execute;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmFinalizeCabinetJobs.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
     (datServices.Active and (datServices.State in [dsEdit, dsInsert])) or
      (datApplianceJobs.Active and (datApplianceJobs.State in [dsEdit, dsinsert]));
  acCancel.Enabled := acSave.Enabled;

  acMargin.Enabled := not(acSave.Enabled) and datJobInfo.Active;

  acSaveParts.Enabled :=
    (datPartsQty.Active and (datPartsQty.State in [dsEdit, dsInsert])) or
     (datTasksQty.Active and (datTasksQty.State in [dsEdit, dsInsert]));
end;

procedure TfrmFinalizeCabinetJobs.btnEmailClick(Sender: TObject);
begin
  inherited;
  SendEngineeringEmail;
end;

procedure TfrmFinalizeCabinetJobs.btnJobFolderLinkClick(Sender: TObject);
begin
  inherited;
  ShellExecute(Handle, 'open', PChar(datJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmFinalizeCabinetJobs.btnSearchClick(Sender: TObject);
begin
  inherited;
  if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
end;

procedure TfrmFinalizeCabinetJobs.btnSplitClick(Sender: TObject);
var
  frmFinalizeCabinetJobsSplits: TfrmFinalizeCabinetJobsSplits;
begin
  inherited;
  if ContainsText(datJobInfo.FieldByName('CalcPart').AsString, 'CC') then
  begin
    MessageDlg('Cannot Split a CC Part.', mtError, [mbOK], 0);
    exit;
  end;

//  if ContainsText(datJobInfo.FieldByName('CalcPart').AsString, 'R') then
//  begin
//    MessageDlg('Cannot Split a R Part.', mtError, [mbOK], 0);
//    exit;
//  end;

  frmFinalizeCabinetJobsSplits := TfrmFinalizeCabinetJobsSplits.Create(self);
  try
    frmFinalizeCabinetJobsSplits.JobID := FJobID;
    frmFinalizeCabinetJobsSplits.UserID := gasBinder.UserID;
    frmFinalizeCabinetJobsSplits.ShowModal;
  finally
    frmFinalizeCabinetJobsSplits.Release;
  end;
  GetJobData(FJobID);
  btnSplit.Caption := 'Splits ('+ IntToStr(GetPartCount(FJobID)) +')';
end;

procedure TfrmFinalizeCabinetJobs.cbFinalTouchUpPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbFinalTouchup.Checked = True then
  begin
    cbKnobsPulls.Enabled  := True;
  end
  else
  begin
    cbKnobsPulls.Enabled := False;
    cbKnobsPulls.Checked := False;
  end;
end;

procedure TfrmFinalizeCabinetJobs.cbHasPreOrderMaterialsClick(Sender: TObject);
begin
  inherited;
  btnEmail.Enabled := cbHasPreOrderMaterials.Checked;
end;

procedure TfrmFinalizeCabinetJobs.CloseDataSets;
var
  i : integer;
begin
  for i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then TFDQuery(components[i]).Close;
  end;
end;

procedure TfrmFinalizeCabinetJobs.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  inherited;
  FJobNum := DataSet.FieldByName('JobNum').AsInteger;
  btnSplit.Enabled := DataSet.RecordCount = 1;
  btnSplit.Caption := 'Splits ('+ IntToStr(GetPartCount(FJobID)) +')';

  edtFinalizedSalesAmount.Enabled := DataSet.FieldByName('Finalized_Sales').IsNull;
  edtLFSizeFinal.Enabled := DataSet.FieldByName('Finalized_Sales').IsNull;
  edtFinalizedSales.Enabled := DataSet.FieldByName('Finalized_Sales').IsNull;
  btnJobFolderLink.Enabled := Length(DataSet.FieldByName('JobFolderLink').AsString) > 0;
  btnEmail.Enabled := DataSet.FieldByName('HasPreOrderMaterials').AsBoolean;

  datApplianceJobs.Close;
  datApplianceJobs.ParamByName('JobID').AsInteger := FJobID;
  datApplianceJobs.Open();
  edtAppDiscountAmount.Enabled := datApplianceJobs.RecordCount > 0;

  FIsGreenFolderComplete := not(DataSet.FieldByName('Green_Folder_Completed').IsNull);
end;

procedure TfrmFinalizeCabinetJobs.datJobInfoAfterPost(DataSet: TDataSet);
begin
  inherited;

  if not(FIsGreenFolderComplete) and not(DataSet.FieldByName('Green_Folder_Completed').IsNull) then
  begin
    cmdCreatePO.ParamByName('JobID').AsInteger := FJobID;
    cmdCreatePO.ParamByName('UserID').AsString := gasBinder.UserID;
    cmdCreatePO.Execute();
  end;
end;

procedure TfrmFinalizeCabinetJobs.datPartsQtyNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmFinalizeCabinetJobs.datServicesAfterPost(DataSet: TDataSet);
begin
  inherited;


  if not(DataSet.FieldByName('FinalTouchUp').IsNull) or
      not(DataSet.FieldByName('KnobsPulls').IsNull) or
       not(DataSet.FieldByName('ReturnTrip').IsNull) or
        not(DataSet.FieldByName('AppliancePanelMeasure').IsNull) or
         not(DataSet.FieldByName('AppliancePanelInstall').IsNull) or
          not(DataSet.FieldByName('TrashPickUpRequest').IsNull) then
  insWorkOrder.ParamByName('JobID').AsInteger := FJobID;
  insWorkOrder.ParamByName('UserID').AsString := gasBinder.UserID;
  insWorkOrder.Execute();
end;

procedure TfrmFinalizeCabinetJobs.datServicesNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmFinalizeCabinetJobs.datTasksQtyNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmFinalizeCabinetJobs.edtDepositAmountTotalKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmFinalizeCabinetJobs.edtEmailDblClick(Sender: TObject);
var
  sEmail: string;
begin
  inherited;
  if Length(Trim(edtEmail.Text)) = 0 then exit;

  sEmail := 'mailto:'+Trim(edtEmail.Text);
  ShellExecute(Handle,'open', PChar(sEmail), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmFinalizeCabinetJobs.edtFinalizedSalesExit(Sender: TObject);
begin
  inherited;
  if datJobInfo.State in [dsEdit, dsinsert] then
    datJobInfo.FieldByName('JobPrepComplete').AsDateTime := edtFinalizedSales.Date;
end;

procedure TfrmFinalizeCabinetJobs.edtJobSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

procedure TfrmFinalizeCabinetJobs.edtServicesEnter(Sender: TObject);
var
  frmMasterChangeLog: TfrmMasterChangeLog;
begin
  Screen.Cursor := crHourglass;
  if (datJobInfo.State in [dsEdit, dsinsert]) or (datServices.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
      if datServices.State in [dsEdit, dsInsert] then datServices.Post;
      if datApplianceJobs.State in [dsEdit, dsInsert] then datApplianceJobs.Post;
      frmMasterChangeLog := TfrmMasterChangeLog.Create(Self);
      try
        frmMasterChangeLog.JobID := FJobID;
        frmMasterChangeLog.UserID := gasBinder.UserID;
        frmMasterChangeLog.ShowModal;
      finally
        frmMasterChangeLog.Release;
      end;
      GetJobData(FJobID);
    end;
  end
  else
  begin
    frmMasterChangeLog := TfrmMasterChangeLog.Create(Self);
    try
      frmMasterChangeLog.JobID := FJobID;
      frmMasterChangeLog.UserID := gasBinder.UserID;
      frmMasterChangeLog.ShowModal;
    finally
      frmMasterChangeLog.Release;
    end;
    GetJobData(FJobID);
  end;
  edtCompSalesDate.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TfrmFinalizeCabinetJobs.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (datJobInfo.State in [dsEdit, dsinsert]) or
      (datServices.State in [dsEdit, dsInsert]) or
       (datapplianceJobs.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
      if datServices.State in [dsEdit, dsInsert] then datServices.Post;
      if datApplianceJobs.State in [dsEdit, dsInsert] then datApplianceJobs.Post;
    end
    else
    begin
      datJobInfo.Cancel;
      datServices.Cancel;
      datApplianceJobs.Cancel;
    end;
  end;

  if (datPartsQty.Active and (datPartsQty.State in [dsEdit, dsInsert])) or
      (datTasksQty.Active and (datTasksQty.State in [dsEdit, dsInsert])) then
  begin
    if (MessageDlg('Save Parts?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      acSaveParts.Execute;
    end;
  end;
end;

procedure TfrmFinalizeCabinetJobs.FormCreate(Sender: TObject);
begin
  FormRev := '1.1v';
  inherited;
end;

procedure TfrmFinalizeCabinetJobs.GetJobData(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := aJobID;
  datJobInfo.Open;

  datServices.Close;
  datServices.ParamByName('JobID').AsInteger := aJobID;
  datServices.Open;

  qryJobDepositInfo.Close;
  qryJobDepositInfo.ParamByName('JobID').AsInteger := aJobID;
  qryJobDepositInfo.Open;

  qryEngineeringParts.Close;
  qryEngineeringParts.Open;

  qryPartsTasks.Close;
  qryPartsTasks.Open;

  GetPartsQty(aJobID);
  GetTasksQty(aJobID);

  if not(datJobInfo.FieldByName('Role_JobSuper').IsNull) then
  begin
    qryJobSuper.Close;
    qryJobSuper.ParamByName('JobSuper').AsInteger := StrToIntDef(datJobInfo.FieldByName('Role_JobSuper').AsString,0);
    qryJobSuper.Open();
  end;
end;

function TfrmFinalizeCabinetJobs.GetPartCount(const aJobID: integer): integer;
begin
  Result := 0;
  qryPartCount.Close;
  qryPartCount.ParamByName('JobID').AsInteger := aJobID;
  qryPartCount.Open();
  if qryPartCount.RecordCount = 1 then
    Result := qryPartCount.FieldByName('PartCount').AsInteger;
  qryPartCount.Close;
end;

procedure TfrmFinalizeCabinetJobs.GetPartsQty(const aJobID: integer);
begin
  datPartsQty.Close;
  datPartsQty.ParamByName('JobID').Value := aJobID;
  datPartsQty.Open;
end;

procedure TfrmFinalizeCabinetJobs.GetTasksQty(const aJobID: integer);
begin
  datTasksQty.Close;
  datTasksQty.Open;

  qryTasksQty.Close;
  qryTasksQty.ParamByName('JobID').Value := aJobID;
  qryTasksQty.Open;
end;

procedure TfrmFinalizeCabinetJobs.JobSearch(const aSearch: String);
begin
  Screen.Cursor := crSQLWait;
  if FindFinalizedJob(edtJobSearch.Text, FJobID) then
  begin
    GetJobData(FJobID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmFinalizeCabinetJobs.SendEngineeringEmail;
var
  slBody, slAttachments: TStringList;
  sRecipients, sSubject: String;
  sJobNumPart: String;
  frmShowEmailInfo : TfrmShowEmailInfo;
begin
  if Length(edtCalcPart.Text) = 0 then
    sJobNumPart := edtJobnum.Text
  else
    sJobNumPart := edtJobnum.Text+'-'+edtCalcPart.Text;

  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'Pre/Special Order Materials for Job#: '+sJobNumPart;

  sRecipients := 'AlanMcNeil@PrecisionCabinets.com;MikeHopkins@PrecisionCabinets.com';
//  sRecipients := 'SQLDEV03@precisioncabinets.com';

  with slBody do
  begin
    Add('This Job# '+sJobNumPart+' has Pre Order Materials <br>');
    Add('<br>');
    Add('====================================================================');
  end;

  if ContainsText(dmFinalizeCabinetJobs.sServer,'SQLPROD') then
  begin
    SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);
  end
  else
  begin
    frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
    try
      frmShowEmailInfo.Recipients := sRecipients;
      frmShowEmailInfo.Subject := sSubject;
      frmShowEmailInfo.Body := slBody;
      frmShowEmailInfo.Attachments := slAttachments;
      frmShowEmailInfo.ShowModal;
    finally
      frmShowEmailInfo.Release;
    end;
  end;
  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmFinalizeCabinetJobs.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.UnPrepare;
  spSendSQLEmail.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Prepare;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmFinalizeCabinetJobs.UpdateTasks;
var
  PartsQtyID: integer;
  JobID: integer;
  LaborID: integer;
  PartID: integer;
  iErrors: integer;
  Department: String;
begin
  // for each PartsQty, get PartsTasks,
  datTasksQty.Close;
  datTasksQty.ParamByName('JobID').AsInteger := FJobID;
  datTasksQty.Open;

  datPartsQty.First;
  while not datPartsQty.eof do
  begin
    qryPartsTasks.Close;
    qryPartsTasks.ParamByName('PartID').AsInteger := datPartsQty.FieldByName('PartID').AsInteger;
    qryPartsTasks.Open;
    qryPartsTasks.First;
    while not qryPartsTasks.eof do
    begin
      PartsQtyID := datPartsQty.FieldByName('PartsQtyID').AsInteger;
      JobID := datPartsQty.FieldByName('JobID').AsInteger;
      LaborID := qryPartsTasks.FieldByName('LaborID').AsInteger;
      PartID := datPartsQty.FieldByName('PartID').AsInteger;
      Department := qryPartsTasks.FieldByName('Department').AsString;

      if datTasksQty.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
      begin
        datTasksQty.Edit;
        datTasksQty.FieldByName('TotalQty').AsFloat := datPartsQty.FieldByName('TotalPartQty').AsFloat;
        datTasksQty.Post;
      end
      else
      begin
        datTasksQty.Insert;
        datTasksQty.FieldByName('JobID').AsInteger := JobID;
        datTasksQty.FieldByName('TotalQty').AsFloat := datPartsQty.FieldByName('TotalPartQty').AsFloat;
        datTasksQty.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
        datTasksQty.FieldByName('PartID').AsInteger := PartID;
        datTasksQty.FieldByName('Task_ID').AsInteger := LaborID;
        datTasksQty.FieldByName('Department').AsString := Department;
        datTasksQty.Post;
      end;
      qryPartsTasks.Next;
    end;
    datPartsQty.Next;
  end;
  if datTasksQty.State in [dsEdit, dsInsert] then datTasksQty.Post;
  if datTasksQty.ChangeCount > 0 then
  begin
    dmFinalizeCabinetJobs.conMPCS.StartTransaction;
    iErrors := datTasksQty.ApplyUpdates;
    if iErrors = 0 then
    begin
      datTasksQty.CommitUpdates;
      dmFinalizeCabinetJobs.conMPCS.Commit;
    end
    else
    dmFinalizeCabinetJobs.conMPCS.Rollback;
  end;
end;

end.


