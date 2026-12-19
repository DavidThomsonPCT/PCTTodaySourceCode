unit ufrmJobActivity;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Menus,
  JvMenus, JvComponentBase, JvSystemPopup, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  cxTextEdit, cxCalendar, cxCurrencyEdit,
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
  dxPSPrVwAdv, dxPSPrVwRibbon;

type
  TfrmJobActivity = class(TForm)
    GroupBox2: TGroupBox;
    cxGrid1: TcxGrid;
    gvActivities: TcxGridDBTableView;
    gvActivitiesJobStage: TcxGridDBColumn;
    gvActivitiesctjobid: TcxGridDBColumn;
    gvActivitiesJobNum: TcxGridDBColumn;
    gvActivitiesPart: TcxGridDBColumn;
    gvActivitiesbidtype: TcxGridDBColumn;
    gvActivitiesSales_Initial: TcxGridDBColumn;
    gvActivitiesJob_Name: TcxGridDBColumn;
    gvActivitiesJob_Location: TcxGridDBColumn;
    gvActivitiesCustomer_Expected_Delivery: TcxGridDBColumn;
    gvActivitiesnextfollowupdate: TcxGridDBColumn;
    gvActivitiesbidsubmitted: TcxGridDBColumn;
    gvActivitiesbidamount: TcxGridDBColumn;
    gvActivitiesLFbid: TcxGridDBColumn;
    gvActivitiesApproved_Sales: TcxGridDBColumn;
    gvActivitiesSales_Amount: TcxGridDBColumn;
    gvActivitiesLF_SIZE: TcxGridDBColumn;
    gvActivitiesFinalized_Sales: TcxGridDBColumn;
    gvActivitiesFinalized_Sales_Amount: TcxGridDBColumn;
    gvActivitiesLF_Size_Final: TcxGridDBColumn;
    gvActivitiesbidresultdate: TcxGridDBColumn;
    gvActivitiesLost_Sales_Date: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    gvActivitiesbidresult: TcxGridDBColumn;
    gvActivitiesawardedto: TcxGridDBColumn;
    gvActivitiesawardreason: TcxGridDBColumn;
    gvActivitiesClose_Detail_ID: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvActivitiesStreet_Name: TcxGridDBColumn;
    gvActivitiesStreet_Num: TcxGridDBColumn;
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
    pnlAssignedClosed: TPanel;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datPermit: TADODataSet;
    datPermitID: TAutoIncField;
    datPermitClosedDate: TDateTimeField;
    datPermitClosedComments: TWideStringField;
    datPermitLinkedJobID: TIntegerField;
    datPermitClosedReasonID: TIntegerField;
    datPermitContractorID: TIntegerField;
    dspPermit: TDataSetProvider;
    cdsPermit: TClientDataSet;
    dsPermit: TDataSource;
    dsPCJobData: TDataSource;
    qryPCJobData: TADODataSet;
    qryPermitClosedReason: TADODataSet;
    dsPermitClosedReason: TDataSource;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label4: TLabel;
    Label2: TLabel;
    edtClosedDate: TcxDBDateEdit;
    edtClosedReason: TcxDBLookupComboBox;
    mClosedComments: TcxDBMemo;
    GroupBox3: TGroupBox;
    Label3: TLabel;
    lbJobNumPart: TLabel;
    lbStreetNumber: TLabel;
    lbStreetName: TLabel;
    Label9: TLabel;
    lbCity: TLabel;
    datPermitClosedBy: TWideStringField;
    qryActivities: TADODataSet;
    dsActivities: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure gvActivitiesDblClick(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure edtClosedReasonEnter(Sender: TObject);
    procedure cdsPermitBeforePost(DataSet: TDataSet);
    procedure lbCityDblClick(Sender: TObject);
    procedure lbStreetNameClick(Sender: TObject);
    procedure lbStreetNumberDblClick(Sender: TObject);
    procedure gvActivitiesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FContractorID: integer;
    FJobID: integer;
    FPermitID: integer;
    FStreetNumber: String;
    FStreetName: String;
    FCity: String;
    FUserID: String;
    { Private declarations }
    procedure GetActivities;
    function GetJobID(const aContractorID : integer): integer;
    function GetJobNumPart(const aJobID:integer): String;
    procedure SetContractorID(const Value: integer);
    procedure SetJobID(const Value: integer);
    procedure SetPermitID(const Value: integer);
    procedure SetStreetNumber(const Value: String);
    procedure SetStreetName(const Value: String);
    procedure SetCity(const Value: String);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property JobID: integer read FJobID write SetJobID;
    property PermitID: integer read FPermitID write SetPermitID;
    property StreetNumber: String read FStreetNumber write SetStreetNumber;
    property StreetName: String read FStreetName write SetStreetName;
    property City: String read FCity write SetCity;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmJobActivity: TfrmJobActivity;

implementation

uses udmLeads;

{$R *.dfm}

procedure TfrmJobActivity.acCancelExecute(Sender: TObject);
begin
  cdsPermit.Cancel;
  if cdsPermit.ChangeCount > 0 then cdsPermit.CancelUpdates;
  lbJobNumPart.Caption := GetJobNumPart(cdsPermit.FieldByName('LinkedJobID').AsInteger);
end;

procedure TfrmJobActivity.acSaveExecute(Sender: TObject);
begin
  if cdsPermit.State in [dsEdit, dsInsert] then cdsPermit.Post;
  if cdsPermit.ChangeCount > 0 then cdsPermit.ApplyUpdates(0);
end;

procedure TfrmJobActivity.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (cdsPermit.Active)  then
  begin
    acCancel.Enabled :=
      ((cdsPermit.ChangeCount > 0) or (cdsPermit.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((cdsPermit.ChangeCount > 0) or (cdsPermit.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmJobActivity.cdsPermitBeforePost(DataSet: TDataSet);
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

procedure TfrmJobActivity.edtClosedReasonEnter(Sender: TObject);
begin
  if not(cdsPermit.State in [dsInsert, dsEdit]) then
  begin
    cdsPermit.Edit;
  end;

  cdsPermit.FieldByName('ClosedDate').AsDateTime := Now;
end;

procedure TfrmJobActivity.FormShow(Sender: TObject);
begin
  cdsPermit.Close;
  datPermit.Parameters.ParamByName('PermitID').Value := FPermitID;
  cdsPermit.Open;

  qryPermitClosedReason.Close;
  qryPermitClosedReason.Open;

  qryPCJobData.Close;
  qryPCJobData.Parameters.ParamByName('JobID').Value :=
    cdsPermit.FieldByName('LinkedJobID').AsInteger;
  qryPCJobData.Open;

  lbJobNumPart.Caption := GetJobNumPart(cdsPermit.FieldByName('LinkedJobID').AsInteger);
  lbStreetNumber.Caption := FStreetNumber;
  lbStreetName.Caption := FStreetName;
  lbCity.Caption := FCity;

  GetActivities;
  btnExpandAll.Click;
end;

procedure TfrmJobActivity.GetActivities;
var
  sTwoYears : String;
begin
  sTwoYears := DateTimeToStr(Now - 730);

  qryActivities.Close;
  qryActivities.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryActivities.Open;

  with gvActivities.DataController.Filter do
  begin
    try
      BeginUpdate;
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvActivitiesJob_Location, foEqual, FCity, FCity);
      Active := True;
//      if gvActivities.DataController.FilteredRecordCount > 0 then
//      begin
//        Active := False;
//        Root.AddItem(gvActivitiesStreet_Num, foEqual, FStreetNumber, FStreetNumber);
//        Active := True;
//        if gvActivities.DataController.FilteredRecordCount = 0 then
//        begin
//          Active := False;
//          Root.Clear;
//        end;
//      end
//      else
//      begin
//        Active := False;
//        Root.Clear;
//      end;
    finally
      EndUpdate;
    end;
  end;
end;

function TfrmJobActivity.GetJobID(const aContractorID: integer): integer;
var
  frmJobActivity: TfrmJobActivity;
  JobID: Integer;
begin
  Result := 0;
  frmJobActivity := TfrmJobActivity.Create(Self);
  try
    frmJobActivity.ContractorID := aContractorID;
    frmJobActivity.ShowModal;
  finally
    JobID := frmJobActivity.JobID;
    frmJobActivity.Free;
  end;

  Result := JobID;
end;

function TfrmJobActivity.GetJobNumPart(const aJobID: integer): String;
begin
  Result := '';
  qryPCJobData.Close;
  qryPCJobData.Parameters.ParamByName('JobID').Value := aJobID;
  qryPCJobData.Open;
  if qryPCJobData.RecordCount = 1 then
    Result := qryPCJobData.FieldByName('JobNumPart').AsString;
  qryPCJobData.Close;
end;

procedure TfrmJobActivity.gvActivitiesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobActivity.gvActivitiesDblClick(Sender: TObject);
var
  RecordID: Integer;
  sJobID : string;
begin
  Screen.Cursor := crHourGlass;
  RecordID:= gvActivities.Controller.SelectedRecords[0].RecordIndex;
  sJobID := gvActivities.DataController.GetValue(RecordID, gvActivitiesctJobID.Index);
  JobID := StrToIntDef(sJobID,-1);

  if not(cdsPermit.State in [dsInsert, dsEdit]) then
  begin
    cdsPermit.Edit;
  end;

  if JobID <> 0 then
  begin
    lbJobNumPart.Caption := GetJobNumPart(JobID);
    cdsPermit.FieldByName('LinkedJobID').AsInteger := JobID;
    cdsPermit.FieldByName('ClosedDate').AsDateTime := Now;
    cdsPermit.FieldByName('ClosedReasonID').AsInteger := 1;
    cdsPermit.FieldByName('ClosedBy').AsString := FUserID;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobActivity.lbCityDblClick(Sender: TObject);
begin
  with gvActivities.DataController.Filter do
  begin
    try
      BeginUpdate;
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvActivitiesJob_Location, foEqual, FCity, FCity);
      Active := True;
    finally
      EndUpdate;
    end;
  end;
end;

procedure TfrmJobActivity.lbStreetNameClick(Sender: TObject);
begin
  with gvActivities.DataController.Filter do
  begin
    try
      BeginUpdate;
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvActivitiesStreet_Name, foEqual, FStreetName, FStreetName);
      Active := True;
    finally
      EndUpdate;
    end;
  end;
end;

procedure TfrmJobActivity.lbStreetNumberDblClick(Sender: TObject);
begin
  with gvActivities.DataController.Filter do
  begin
    try
      BeginUpdate;
      Active := False;
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvActivitiesStreet_Num, foEqual, FStreetNumber, FStreetNumber);
      Active := True;
    finally
      EndUpdate;
    end;
  end;
end;

procedure TfrmJobActivity.SetCity(const Value: String);
begin
  FCity := Value;
end;

procedure TfrmJobActivity.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmJobActivity.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmJobActivity.SetPermitID(const Value: integer);
begin
  FPermitID := Value;
end;

procedure TfrmJobActivity.SetStreetName(const Value: String);
begin
  FStreetName := Value;
end;

procedure TfrmJobActivity.SetStreetNumber(const Value: String);
begin
  FStreetNumber := Value;
end;

procedure TfrmJobActivity.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
