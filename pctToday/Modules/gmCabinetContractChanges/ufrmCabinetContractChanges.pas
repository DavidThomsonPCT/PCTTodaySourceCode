unit ufrmCabinetContractChanges;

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
  System.Types, dxUIAClasses, System.Actions, Vcl.ActnList, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxContainer, cxMaskEdit, cxDropDownEdit,
  cxDBEdit, cxLabel, cxMemo, System.UITypes;

type
  TfrmCabinetContractChanges = class(TPCTSecureForm)
    dsJobInfo: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    SaveDialog1: TSaveDialog;
    datJobInfo: TFDQuery;
    ActionList1: TActionList;
    pnlContractChange: TJvCaptionPanel;
    acSave: TAction;
    acCancel: TAction;
    ToolButton1: TToolButton;
    btnCancel: TToolButton;
    gbJobSearch: TGroupBox;
    edtJobSearch: TcxTextEdit;
    btnSearch: TButton;
    ToolButton3: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblcontractor: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    lblcity: TLabel;
    lblstate: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label11: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtCalcPart: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    edtBidType: TcxDBTextEdit;
    edtLotNum: TcxDBTextEdit;
    edtMainJobShipped: TcxDBDateEdit;
    Label3: TLabel;
    edtDepartment: TcxDBTextEdit;
    qryMainJob: TFDQuery;
    dsMainJob: TDataSource;
    lblFinalizedAmount: TcxLabel;
    edtFinalizedSalesAmount: TcxDBCurrencyEdit;
    edtFinalizedSales: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtGreenFolderCompleted: TcxDBDateEdit;
    lblComments2: TcxLabel;
    memFinalizedSalesComments: TcxDBMemo;
    lblServices: TcxLabel;
    edtServices: TcxDBTextEdit;
    lblSiteReadyDate2: TcxLabel;
    edtSiteReadyDate: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    edtMfgStartDate: TcxDBDateEdit;
    lblCommittedDelivery: TcxLabel;
    edtCommittedDelivery: TcxDBDateEdit;
    lblPlannedInstall: TcxLabel;
    edtPlannedInstall: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    edtQualifier: TcxDBComboBox;
    Label8: TLabel;
    edtShipped: TcxDBDateEdit;
    Label9: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    Label10: TLabel;
    edtLoggedInBy: TcxDBTextEdit;
    qryContract: TFDQuery;
    datPCJobData: TFDQuery;
    datCustomTeamLog: TFDQuery;
    cmdChangeLog: TFDCommand;
    qryIsJobCC: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtServicesEnter(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure datPCJobDataAfterPost(DataSet: TDataSet);
    procedure datCustomTeamLogBeforePost(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    FJobID: integer;
    procedure GetJobData(const aJobID: Integer);
    procedure JobSearch(const aSearch: String);
    procedure CreateCCJob(const aJobID: Integer);
    function IsJobCC(const aJobID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCabinetContractChanges: TfrmCabinetContractChanges;

implementation

uses uGasBinder, udmCabinetContractChanges, ufrmFindContractJob, ufrmMasterChangeLog;

{$R *.dfm}

procedure TfrmCabinetContractChanges.acCancelExecute(Sender: TObject);
begin
  inherited;
  datJobInfo.Cancel;
end;

procedure TfrmCabinetContractChanges.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datJobInfo.State in [dsinsert, dsEdit] then datJobInfo.Post;
end;

procedure TfrmCabinetContractChanges.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCabinetContractChanges.btnSearchClick(Sender: TObject);
begin
  inherited;
  if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
end;

procedure TfrmCabinetContractChanges.CreateCCJob(const aJobID: Integer);
begin
  {$region 'Contract Change'}
  qryContract.Close;
  qryContract.ParamByName('JobID').AsInteger := FJobID;
  qryContract.Open;
  if qryContract.RecordCount = 1 then
  begin
    datPCJobData.Open();
    datPCJobData.Insert;
    datPCJobData.FieldByName('JobNum').AsInteger := qryContract.FieldByName('JobNum').AsInteger;
    datPCJobData.FieldByName('Part').AsString := qryContract.FieldByName('Part').AsString;
    if not(qryContract.FieldByName('AddOnPart').IsNull) then
      datPCJobData.FieldByName('AddOnPart').AsString := qryContract.FieldByName('AddOnPart').AsString;
//    if not(qryContract.FieldByName('SplitPart').IsNull) then
//      datPCJobData.FieldByName('SplitPart').AsString := qryContract.FieldByName('SplitPart').AsString;
    if not(qryContract.FieldByName('CCPart').IsNull) then
      datPCJobData.FieldByName('CCPart').AsString := qryContract.FieldByName('CCPart').AsString;
    if not(qryContract.FieldByName('RPart').IsNull) then
      datPCJobData.FieldByName('RPart').AsString := qryContract.FieldByName('RPart').AsString;
    datPCJobData.FieldByName('Contractor').AsString := qryContract.FieldByName('Contractor').AsString;
    datPCJobData.FieldByName('ContractorID').AsInteger := qryContract.FieldByName('ContractorID').AsInteger;
    datPCJobData.FieldByName('AccountManagerID').AsString := qryContract.FieldByName('AccountManagerID').AsString;
    datPCJobData.FieldByName('Sales_Class').AsString := qryContract.FieldByName('Sales_Class').AsString;
    datPCJobData.FieldByName('Job_Name').AsString := qryContract.FieldByName('Job_Name').AsString;
    datPCJobData.FieldByName('Job_Location').AsString := qryContract.FieldByName('Job_Location').AsString;
    datPCJobData.FieldByName('Sales_Initial').AsString := qryContract.FieldByName('Sales_Initial').AsString;
    datPCJobData.FieldByName('Owner').AsString := qryContract.FieldByName('Owner').AsString;
    datPCJobData.FieldByName('Buyer').AsString := qryContract.FieldByName('Buyer').AsString;
    datPCJobData.FieldByName('ProjectID').AsInteger := qryContract.FieldByName('ProjectID').AsInteger;
    if not(qryContract.FieldByName('Shipped').IsNull) then
      datPCJobData.FieldByName('Shipped').AsDateTime := qryContract.FieldByName('Shipped').AsDateTime;

    if not(qryContract.FieldByName('Site_Ready_Date').IsNull) then
      datPCJobData.FieldByName('Site_Ready_Date').AsDateTime := qryContract.FieldByName('Site_Ready_Date').AsDateTime;
    if not(qryContract.FieldByName('Mfg_Start').IsNull) then
      datPCJobData.FieldByName('Mfg_Start').AsDateTime := qryContract.FieldByName('Mfg_Start').AsDateTime;
    if not(qryContract.FieldByName('Committed_Delivery_Date').IsNull) then
      datPCJobData.FieldByName('Committed_Delivery_Date').AsDateTime := qryContract.FieldByName('Committed_Delivery_Date').AsDateTime;
//    if not(qryContract.FieldByName('Finalized_Sales').IsNull) then
//      datPCJobData.FieldByName('Finalized_Sales').AsDateTime := qryContract.FieldByName('Finalized_Sales').AsDateTime;
//    if not(qryContract.FieldByName('Approved_Sales').IsNull) then
//      datPCJobData.FieldByName('Approved_Sales').AsDateTime := qryContract.FieldByName('Approved_Sales').AsDateTime;

    datPCJobData.FieldByName('Finalized_Sales').Clear;
    datPCJobData.FieldByName('Approved_Sales').Clear;
    datPCJobData.FieldByName('Planned_Install_Date').Clear;

    if qryContract.FieldByName('Sales_Initial').AsString = 'PD' then
      datPCJobData.FieldByName('Department').AsString := 'Production'
    else
      datPCJobData.FieldByName('Department').AsString := 'Custom';
    datPCJoBData.FieldByName('Services').AsString := 'Best Guess';
    datPCJobData.Post;

    datCustomTeamLog.Open();
    datCustomTeamLog.Insert;
    datCustomTeamLog.FieldByName('BidType').AsString := qryContract.FieldByName('BidType').AsString;
    datCustomTeamLog.FieldByName('street_num').AsString := qryContract.FieldByName('street_num').AsString;
    datCustomTeamLog.FieldByName('street_name').AsString := qryContract.FieldByName('street_name').AsString;
    datCustomTeamLog.FieldByName('Zip').AsString := qryContract.FieldByName('Zip').AsString;
    datCustomTeamLog.FieldByName('Lead_Provider').AsString := qryContract.FieldByName('Lead_Provider').AsString;
    if not(qryContract.FieldByName('Lead_Type').IsNull) then
      datCustomTeamLog.FieldByName('Lead_Type').AsString := qryContract.FieldByName('Lead_Type').AsString;
    if not(qryContract.FieldByName('Lead_Category').IsNull) then
      datCustomTeamLog.FieldByName('Lead_Category').AsString := qryContract.FieldByName('Lead_Category').AsString;
    datCustomTeamLog.FieldByName('Lead_Source').AsString := qryContract.FieldByName('Lead_Source').AsString;
    datCustomTeamLog.FieldByName('Number_of_Units').AsFloat := qryContract.FieldByName('Number_of_Units').AsFloat;
    datCustomTeamLog.FieldByName('LoggedIn').AsDateTime := Now;
    datCustomTeamLog.FieldByName('LoggedInBy').AsString := gasBinder.UserID;
    datCustomTeamLog.Post;

    cmdChangeLog.ParamByName('JobID').AsInteger := FJobID;
    cmdChangeLog.ParamByName('UserID').AsString := gasBinder.UserID;
    cmdChangeLog.Execute();
  end
  else
  begin
    MessageDlg('Job not found.', mtError, [mbOK], 0);
  end;
  datPCJobData.Close;
  datCustomTeamLog.Close;
  {$endregion}
end;

procedure TfrmCabinetContractChanges.datCustomTeamLogBeforePost(
  DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('jobnum').AsInteger := FJobID;
end;

procedure TfrmCabinetContractChanges.datPCJobDataAfterPost(DataSet: TDataSet);
begin
  inherited;
  FJobID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmCabinetContractChanges.edtJobSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

procedure TfrmCabinetContractChanges.edtServicesEnter(Sender: TObject);
var
  frmMasterChangeLog: TfrmMasterChangeLog;
begin
  Screen.Cursor := crHourglass;
  if (datJobInfo.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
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
  ToolBar1.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TfrmCabinetContractChanges.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;
end;

procedure TfrmCabinetContractChanges.GetJobData(const aJobID: Integer);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := aJobID;
  datJobInfo.Open();

  qryMainJob.Close;
  qryMainJob.ParamByName('JobNum').AsInteger := datJobInfo.FieldByName('JobNum').AsInteger;
  qryMainJob.ParamByName('AddOnPart').AsString := datJobInfo.FieldByName('AddOnPart').AsString;
  qryMainJob.Open();
end;

function TfrmCabinetContractChanges.IsJobCC(const aJobID: integer): boolean;
begin
  Result := False;
  qryIsJobCC.Close;
  qryIsJobCC.ParamByName('JobID').AsInteger := aJobID;
  qryIsJobCC.Open();
  if qryIsJobCC.RecordCount = 1 then
  begin
    Result := qryIsJobCC.FieldByName('IsJobCC').AsInteger = 1;
  end;
  qryIsJobCC.Close;
end;

procedure TfrmCabinetContractChanges.JobSearch(const aSearch: String);
begin
  Screen.Cursor := crSQLWait;
  if FindContractJob(edtJobSearch.Text, FJobID) then
  begin
    if IsJobCC(FJobID) then
      GetJobData(FJobID)
    else
    begin
      CreateCCJob(FJobID);
      GetJobData(FJobID)
    end;
  end;
  Screen.Cursor := crDefault;
end;

end.


