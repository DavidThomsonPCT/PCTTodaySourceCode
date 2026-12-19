unit ufrmChangeLogPCOStatus;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxTextEdit, cxCalendar, ToolWin,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, System.Actions, Vcl.ActnList, cxCurrencyEdit,
  cxDropDownEdit, System.UITypes, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, cxContainer, cxLabel, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxMemo, cxDBEdit;

type
  TfrmChangeLogPCOStatus = class(TForm)
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    cxReadOnly: TcxStyle;
    datChangeLogApprovedDrawings: TFDQuery;
    dsChangeLog: TDataSource;
    qryPCOStatus: TFDQuery;
    dsPCOStatus: TDataSource;
    updStatusApprovedDrawings: TFDCommand;
    updStatusAPCSpecifications: TFDCommand;
    datChangeLogAPCSpecifications: TFDQuery;
    datChangeLogBuyerOptions: TFDQuery;
    updStatusBuyerOptions: TFDCommand;
    datChangeLogFieldMeasureBooks: TFDQuery;
    updStatusFieldMeasureBooks: TFDCommand;
    datChangeLogMasterCabinetFile: TFDQuery;
    datChangeLogMasterContract: TFDQuery;
    updStatusMasterCabinetFile: TFDCommand;
    updStatusMasterContract: TFDCommand;
    datChangeLogOptionsPricing: TFDQuery;
    updProjectOptionsPricing: TFDCommand;
    cxLabel1: TcxLabel;
    edtPlan: TcxTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    JvCaptionPanel1: TJvCaptionPanel;
    dsStakeHolder: TDataSource;
    lbCategoryComments: TcxLabel;
    mComments: TcxDBMemo;
    JvCaptionPanel2: TJvCaptionPanel;
    grdChangeLog: TcxGrid;
    tvChangeLog: TcxGridDBTableView;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogPCOStatusID: TcxGridDBColumn;
    tvChangeLogNotes: TcxGridDBColumn;
    tvChangeLogLoggedBy: TcxGridDBColumn;
    tvChangeLogLoggedDate: TcxGridDBColumn;
    lvChangeLog: TcxGridLevel;
    edtVersion: TcxDBTextEdit;
    edtPCONumber: TcxDBTextEdit;
    qryStakeHolder: TFDQuery;
    pnlEdits: TJvCaptionPanel;
    grdEdits: TcxGrid;
    tvEdits: TcxGridDBTableView;
    lvEdits: TcxGridLevel;
    datAPCSpecificationsEdits: TFDQuery;
    dsEdits: TDataSource;
    tvEditsID: TcxGridDBColumn;
    tvEditsNotes: TcxGridDBColumn;
    tvEditsApprovedLoggedBy: TcxGridDBColumn;
    tvEditsApprovedLoggedDate: TcxGridDBColumn;
    tvEditsCompletedLoggedBy: TcxGridDBColumn;
    tvEditsCompletedLoggedDate: TcxGridDBColumn;
    datApprovedDrawingsEdits: TFDQuery;
    datBuyerOptionsProgramEdits: TFDQuery;
    datFieldMeasureBooksEdits: TFDQuery;
    datMasterCabinetFileEdits: TFDQuery;
    datMasterContractEdits: TFDQuery;
    datOptionsPricingEdits: TFDQuery;
    datChangeLogMerchandisingDrawings: TFDQuery;
    updStatusMerchandisingDrawings: TFDCommand;
    datMerchandisingDrawingsEdits: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure datChangeLogApprovedDrawingsNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangeLogApprovedDrawingsAfterPost(DataSet: TDataSet);
    procedure tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeLogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure datChangeLogAPCSpecificationsNewRecord(DataSet: TDataSet);
    procedure datChangeLogAPCSpecificationsAfterPost(DataSet: TDataSet);
    procedure datChangeLogBuyerOptionsAfterPost(DataSet: TDataSet);
    procedure datChangeLogBuyerOptionsNewRecord(DataSet: TDataSet);
    procedure datChangeLogFieldMeasureBooksAfterPost(DataSet: TDataSet);
    procedure datChangeLogFieldMeasureBooksNewRecord(DataSet: TDataSet);
    procedure datChangeLogMasterCabinetFileAfterPost(DataSet: TDataSet);
    procedure datChangeLogMasterCabinetFileNewRecord(DataSet: TDataSet);
    procedure datChangeLogMasterContractNewRecord(DataSet: TDataSet);
    procedure datChangeLogMasterContractAfterPost(DataSet: TDataSet);
    procedure datChangeLogOptionsPricingAfterPost(DataSet: TDataSet);
    procedure datChangeLogOptionsPricingNewRecord(DataSet: TDataSet);
    procedure datAPCSpecificationsEditsNewRecord(DataSet: TDataSet);
    procedure datApprovedDrawingsEditsNewRecord(DataSet: TDataSet);
    procedure datBuyerOptionsProgramEditsNewRecord(DataSet: TDataSet);
    procedure datFieldMeasureBooksEditsNewRecord(DataSet: TDataSet);
    procedure datMasterCabinetFileEditsNewRecord(DataSet: TDataSet);
    procedure datMasterContractEditsNewRecord(DataSet: TDataSet);
    procedure datOptionsPricingEditsNewRecord(DataSet: TDataSet);
    procedure tvEditsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datChangeLogMerchandisingDrawingsAfterPost(DataSet: TDataSet);
    procedure datChangeLogMerchandisingDrawingsNewRecord(DataSet: TDataSet);
    procedure datMerchandisingDrawingsEditsNewRecord(DataSet: TDataSet);
  private
    FUserID: String;
    FID: integer;
    FCategory: string;
    FPlan: String;
    FPlanID: integer;
    FPCOID: integer;
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property Category: string read FCategory write FCategory;
    property ID: integer read FID write FID;
    property PlanID: integer read FPlanID write FPlanID;
    property UserID: String read FUserID write FUserID;
    property Plan: String read FPlan write FPlan;
    property PCOID: integer read FPCOID write FPCOID;
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmChangeLogPCOStatus: TfrmChangeLogPCOStatus;

implementation

uses udmProjectPlansAmendments;

{$R *.dfm}


procedure TfrmChangeLogPCOStatus.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (dsChangeLog.DataSet.State in [dsInsert, dsEdit]) or
      (dsEdits.DataSet.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if dsChangeLog.DataSet.State in [dsInsert, dsEdit] then dsChangeLog.DataSet.Post;
      if dsEdits.DataSet.State in [dsInsert, dsEdit] then dsEdits.DataSet.Post;
    end
    else
    begin
      dsChangeLog.DataSet.Cancel;
      dsEdits.DataSet.Cancel;
    end;
  end;
end;

procedure TfrmChangeLogPCOStatus.FormShow(Sender: TObject);
begin
  edtPlan.Text := FPlan;
  lbCategoryComments.Caption := StringReplace(lbCategoryComments.Caption,'Category',FCategory,[]);
  lbCategoryComments.Caption := StringReplace(lbCategoryComments.Caption,'Approved Drawings','Base House Drawings',[]);

  qryStakeHolder.Close;
  qryStakeHolder.ParamByName('ProjectID').AsInteger := FProjectID;
  qryStakeHolder.ParamByName('PCOID').AsInteger := FPCOID;
  qryStakeHolder.Open();

  if FCategory = 'Approved Drawings' then
  begin
    Self.Caption := 'Base House Drawings PCO Status';
    dsChangeLog.DataSet := datChangeLogApprovedDrawings;
    datChangeLogApprovedDrawings.Close;
    datChangeLogApprovedDrawings.ParamByName('ID').AsInteger := FID;
    datChangeLogApprovedDrawings.Open();

    edtVersion.DataBinding.DataField := 'ApprovedDrawings';
    mComments.DataBinding.DataField := 'ApprovedDrawingsNotes';

    dsEdits.DataSet := datApprovedDrawingsEdits;
    datApprovedDrawingsEdits.Close;
    datApprovedDrawingsEdits.ParamByName('ID').AsInteger := FID;
    datApprovedDrawingsEdits.Open();
  end
  else

  if FCategory = 'Merchandising Drawings' then
  begin
    Self.Caption := 'Merchandising Drawings PCO Status';
    dsChangeLog.DataSet := datChangeLogMerchandisingDrawings;
    datChangeLogMerchandisingDrawings.Close;
    datChangeLogMerchandisingDrawings.ParamByName('ID').AsInteger := FID;
    datChangeLogMerchandisingDrawings.Open();

    edtVersion.DataBinding.DataField := 'MerchandisingDrawings';
    mComments.DataBinding.DataField := 'MerchandisingDrawingsNotes';

    dsEdits.DataSet := datMerchandisingDrawingsEdits;
    datMerchandisingDrawingsEdits.Close;
    datMerchandisingDrawingsEdits.ParamByName('ID').AsInteger := FID;
    datMerchandisingDrawingsEdits.Open();
  end
  else

  if FCategory = 'APC Specifications' then
  begin
    Self.Caption := 'APC Specifications PCO Status';
    dsChangeLog.DataSet := datChangeLogAPCSpecifications;
    datChangeLogAPCSpecifications.Close;
    datChangeLogAPCSpecifications.ParamByName('ID').AsInteger := FID;
    datChangeLogAPCSpecifications.Open();

    edtVersion.DataBinding.DataField := 'APCSpecifications';
    mComments.DataBinding.DataField := 'APCSpecificationsNotes';

    dsEdits.DataSet := datAPCSpecificationsEdits;
    datAPCSpecificationsEdits.Close;
    datAPCSpecificationsEdits.ParamByName('ID').AsInteger := FID;
    datAPCSpecificationsEdits.Open();
  end
  else
  if FCategory = 'Buyer Options Catalog' then
  begin
    Self.Caption := 'Buyer Options Catalog PCO Status';
    dsChangeLog.DataSet := datChangeLogBuyerOptions;
    datChangeLogBuyerOptions.Close;
    datChangeLogBuyerOptions.ParamByName('ID').AsInteger := FID;
    datChangeLogBuyerOptions.Open();

    edtVersion.DataBinding.DataField := 'BuyerOptionsProgram';
    mComments.DataBinding.DataField := 'BuyerOptionsProgramNotes';

    dsEdits.DataSet := datBuyerOptionsProgramEdits;
    datBuyerOptionsProgramEdits.Close;
    datBuyerOptionsProgramEdits.ParamByName('ID').AsInteger := FID;
    datBuyerOptionsProgramEdits.Open();
  end
  else
  if FCategory = 'Field Measure Books' then
  begin
    Self.Caption := 'Field Measure Books PCO Status';
    dsChangeLog.DataSet := datChangeLogFieldMeasureBooks;
    datChangeLogFieldMeasureBooks.Close;
    datChangeLogFieldMeasureBooks.ParamByName('ID').AsInteger := FID;
    datChangeLogFieldMeasureBooks.Open();

    edtVersion.DataBinding.DataField := 'FieldMeasureBooks';
    mComments.DataBinding.DataField  := 'FieldMeasureBooksNotes';

    dsEdits.DataSet := datFieldMeasureBooksEdits;
    datFieldMeasureBooksEdits.Close;
    datFieldMeasureBooksEdits.ParamByName('ID').AsInteger := FID;
    datFieldMeasureBooksEdits.Open();
  end
  else
  if FCategory = 'Master Cabinet File' then
  begin
    Self.Caption := 'Master Cabinet File PCO Status';
    dsChangeLog.DataSet := datChangeLogMasterCabinetFile;
    datChangeLogMasterCabinetFile.Close;
    datChangeLogMasterCabinetFile.ParamByName('ID').AsInteger := FID;
    datChangeLogMasterCabinetFile.Open();

    edtVersion.DataBinding.DataField := 'MasterCabinetFile';
    mComments.DataBinding.DataField := 'MasterCabinetFileNotes';

    dsEdits.DataSet := datMasterCabinetFileEdits;
    datMasterCabinetFileEdits.Close;
    datMasterCabinetFileEdits.ParamByName('ID').AsInteger := FID;
    datMasterCabinetFileEdits.Open();
  end
  else
  if FCategory = 'Master Contract' then
  begin
    Self.Caption := 'Master Contract PCO Status';
    dsChangeLog.DataSet := datChangeLogMasterContract;
    datChangeLogMasterContract.Close;
    datChangeLogMasterContract.ParamByName('ID').AsInteger := FID;
    datChangeLogMasterContract.Open();

    edtVersion.DataBinding.DataField := 'MasterContract';
    mComments.DataBinding.DataField := 'MasterContractNotes';

    dsEdits.DataSet := datMasterContractEdits;
    datMasterContractEdits.Close;
    datMasterContractEdits.ParamByName('ID').AsInteger := FID;
    datMasterContractEdits.Open();
  end
  else
  if FCategory = 'Options Pricing' then
  begin
    Self.Caption := 'Options Price PCO Status';
    dsChangeLog.DataSet := datChangeLogOptionsPricing;
    datChangeLogOptionsPricing.Close;
    datChangeLogOptionsPricing.ParamByName('ID').AsInteger := FID;
    datChangeLogOptionsPricing.Open();

    edtVersion.DataBinding.DataField := 'OptionsPricing';
    mComments.DataBinding.DataField := 'OptionsPricingNotes';

    dsEdits.DataSet := datOptionsPricingEdits;
    datOptionsPricingEdits.Close;
    datOptionsPricingEdits.ParamByName('ID').AsInteger := FID;
    datOptionsPricingEdits.Open();
  end;

  Toolbar1.SetFocus;
  qryPCOStatus.Close;
  qryPCOStatus.Open();
end;


procedure TfrmChangeLogPCOStatus.tvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangeLogPCOStatus.tvChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangeLogPCOStatus.tvChangeLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangeLogPCOStatus.tvChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangeLogPCOStatusID) or
       (AItem = tvChangeLogNotes))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmChangeLogPCOStatus.tvChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogPCOStatus.tvChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogPCOStatus.tvEditsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvEditsNotes then AAllow := True;
end;

procedure TfrmChangeLogPCOStatus.acCancelExecute(Sender: TObject);
begin
  dsChangeLog.DataSet.Cancel;
  dsEdits.DataSet.Cancel;
end;

procedure TfrmChangeLogPCOStatus.acSaveExecute(Sender: TObject);
begin
  if dsChangeLog.DataSet.State in [dsEdit, dsInsert] then dsChangeLog.DataSet.Post;
  if dsEdits.DataSet.State in [dsEdit, dsInsert] then dsEdits.DataSet.Post;
end;

procedure TfrmChangeLogPCOStatus.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (dsChangeLog.DataSet.Active and (dsChangeLog.DataSet.State in [dsEdit, dsInsert])) or
     (dsEdits.DataSet.Active and (dsEdits.DataSet.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeLogPCOStatus.datAPCSpecificationsEditsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansAPCSpecificationsID').AsInteger := FID;
  DataSet.FieldByName('ApprovedLoggedBy').AsString := FUserID;
  DataSet.FieldByName('ApprovedLoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datApprovedDrawingsEditsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansApprovedDrawingsID').AsInteger := FID;
  DataSet.FieldByName('ApprovedLoggedBy').AsString := FUserID;
  DataSet.FieldByName('ApprovedLoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datBuyerOptionsProgramEditsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansBuyerOptionsProgramID').AsInteger := FID;
  DataSet.FieldByName('ApprovedLoggedBy').AsString := FUserID;
  DataSet.FieldByName('ApprovedLoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogAPCSpecificationsAfterPost(
  DataSet: TDataSet);
begin
  updStatusAPCSpecifications.ParamByName('ID').AsInteger := FID;
  updStatusAPCSpecifications.ParamByName('PlanID').AsInteger := FPlanID;
  updStatusAPCSpecifications.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updStatusAPCSpecifications.Execute;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogAPCSpecificationsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansAPCSpecificationsID').AsInteger := FID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogApprovedDrawingsAfterPost(DataSet: TDataSet);
begin
  updStatusApprovedDrawings.ParamByName('ID').AsInteger := FID;
  updStatusApprovedDrawings.ParamByName('PlanID').AsInteger := FPlanID;
  updStatusApprovedDrawings.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updStatusApprovedDrawings.Execute;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogApprovedDrawingsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansApprovedDrawingsID').AsInteger := FID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogBuyerOptionsAfterPost(
  DataSet: TDataSet);
begin
  updStatusBuyerOptions.ParamByName('ID').AsInteger := FID;
  updStatusBuyerOptions.ParamByName('PlanID').AsInteger := FPlanID;
  updStatusBuyerOptions.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updStatusBuyerOptions.Execute;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogBuyerOptionsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansBuyerOptionsProgramID').AsInteger := FID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogFieldMeasureBooksAfterPost(
  DataSet: TDataSet);
begin
  updStatusFieldMeasureBooks.ParamByName('ID').AsInteger := FID;
  updStatusFieldMeasureBooks.ParamByName('PlanID').AsInteger := FPlanID;
  updStatusFieldMeasureBooks.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updStatusFieldMeasureBooks.Execute;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogFieldMeasureBooksNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansFieldMeasureBooksID').AsInteger := FID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogMasterCabinetFileAfterPost(
  DataSet: TDataSet);
begin
  updStatusMasterCabinetFile.ParamByName('ID').AsInteger := FID;
  updStatusMasterCabinetFile.ParamByName('PlanID').AsInteger := FPlanID;
  updStatusMasterCabinetFile.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updStatusMasterCabinetFile.Execute;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogMasterCabinetFileNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansMasterCabinetFileID').AsInteger := FID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogMasterContractAfterPost(
  DataSet: TDataSet);
begin
  updStatusMasterContract.ParamByName('ID').AsInteger := FID;
  updStatusMasterContract.ParamByName('PlanID').AsInteger := FPlanID;
  updStatusMasterContract.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updStatusMasterContract.Execute;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogMasterContractNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansMasterContractID').AsInteger := FID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogMerchandisingDrawingsAfterPost(
  DataSet: TDataSet);
begin
  updStatusMerchandisingDrawings.ParamByName('ID').AsInteger := FID;
  updStatusMerchandisingDrawings.ParamByName('PlanID').AsInteger := FPlanID;
  updStatusMerchandisingDrawings.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updStatusMerchandisingDrawings.Execute;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogMerchandisingDrawingsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansMerchandisingDrawingsID').AsInteger := FID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogOptionsPricingAfterPost(
  DataSet: TDataSet);
begin
  updProjectOptionsPricing.ParamByName('ID').AsInteger := FID;
  updProjectOptionsPricing.ParamByName('PlanID').AsInteger := FPlanID;
  updProjectOptionsPricing.ParamByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  updProjectOptionsPricing.Execute;
end;

procedure TfrmChangeLogPCOStatus.datChangeLogOptionsPricingNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansOptionsPricingID').AsInteger := FID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datFieldMeasureBooksEditsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansFieldMeasureBooksID').AsInteger := FID;
  DataSet.FieldByName('ApprovedLoggedBy').AsString := FUserID;
  DataSet.FieldByName('ApprovedLoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datMasterCabinetFileEditsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansMasterCabinetFileID').AsInteger := FID;
  DataSet.FieldByName('ApprovedLoggedBy').AsString := FUserID;
  DataSet.FieldByName('ApprovedLoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datMasterContractEditsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansMasterContractID').AsInteger := FID;
  DataSet.FieldByName('ApprovedLoggedBy').AsString := FUserID;
  DataSet.FieldByName('ApprovedLoggedDate').AsDateTime := Now;
end;

procedure TfrmChangeLogPCOStatus.datMerchandisingDrawingsEditsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansMerchandisingDrawingsID').AsInteger := FID;
  DataSet.FieldByName('ApprovedLoggedBy').AsString := FUserID;
  DataSet.FieldByName('ApprovedLoggedDate').AsDateTime := Now;

end;

procedure TfrmChangeLogPCOStatus.datOptionsPricingEditsNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('PlansOptionsPricingID').AsInteger := FID;
  DataSet.FieldByName('ApprovedLoggedBy').AsString := FUserID;
  DataSet.FieldByName('ApprovedLoggedDate').AsDateTime := Now;
end;

end.

