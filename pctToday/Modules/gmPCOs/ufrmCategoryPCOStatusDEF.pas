unit ufrmCategoryPCOStatusDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit,
  cxTextEdit, cxLabel, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit, Vcl.Menus,
  Vcl.StdCtrls, cxButtons;

type
  TfrmCategoryPCOStatusDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlPCO: TJvCaptionPanel;
    pnlCategory: TJvCaptionPanel;
    pnlPlanInfo: TJvCaptionPanel;
    qryPCOInfo: TFDQuery;
    dsPCOInfo: TDataSource;
    cxLabel2: TcxLabel;
    mDescription: TcxDBMemo;
    qryContractAddendum: TFDQuery;
    dsCategory: TDataSource;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    lbCategoryComments: TcxLabel;
    edtVersion: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    mComments: TcxDBMemo;
    qryContractAddendumPlans: TFDQuery;
    dsContractAddendumPlans: TDataSource;
    tvContractAddendumPlans: TcxGridDBTableView;
    lvPlans: TcxGridLevel;
    grdPlans: TcxGrid;
    tvContractAddendumPlansID: TcxGridDBColumn;
    tvContractAddendumPlansProjectID: TcxGridDBColumn;
    tvContractAddendumPlansPlanID: TcxGridDBColumn;
    tvContractAddendumPlansContractAddendumID: TcxGridDBColumn;
    tvContractAddendumPlansAddendum: TcxGridDBColumn;
    tvContractAddendumPlansBaseHouseAmount: TcxGridDBColumn;
    tvContractAddendumPlansOCIPAmount: TcxGridDBColumn;
    tvContractAddendumPlansNotes: TcxGridDBColumn;
    tvContractAddendumPlansLoggedBy: TcxGridDBColumn;
    tvContractAddendumPlansLoggedDate: TcxGridDBColumn;
    tvContractAddendumPlansPCOStatusID: TcxGridDBColumn;
    tvContractAddendumPlansPCOStatus: TcxGridDBColumn;
    tvContractAddendumPlansPlan: TcxGridDBColumn;
    tvContractAddendumPlansLastPCOStatusNotes: TcxGridDBColumn;
    qryOptionsPricing: TFDQuery;
    qryOptionsPricingPlans: TFDQuery;
    dsPlans: TDataSource;
    tvPlans: TcxGridDBTableView;
    lvContractAddendums: TcxGridLevel;
    qryApprovedDrawingsPlans: TFDQuery;
    qryAPCSpecificationsPlans: TFDQuery;
    qryBuyerOptionsPlans: TFDQuery;
    qryMasterCabinetFilePlans: TFDQuery;
    qryApprovedDrawings: TFDQuery;
    qryAPCSpecifications: TFDQuery;
    qryBuyerOptions: TFDQuery;
    qryMasterCabinetFile: TFDQuery;
    qryMasterContract: TFDQuery;
    qryFieldMeasureBooks: TFDQuery;
    qryMasterContractPlans: TFDQuery;
    qryFieldMeasureBooksPlans: TFDQuery;
    tvPlansID: TcxGridDBColumn;
    tvPlansProjectID: TcxGridDBColumn;
    tvPlansPlanID: TcxGridDBColumn;
    tvPlansCategoryID: TcxGridDBColumn;
    tvPlansComments: TcxGridDBColumn;
    tvPlansLoggedDate: TcxGridDBColumn;
    tvPlansLoggedBy: TcxGridDBColumn;
    tvPlansPCOStatusID: TcxGridDBColumn;
    tvPlansPCOStatus: TcxGridDBColumn;
    tvPlansPlan: TcxGridDBColumn;
    tvPlansLastPCOStatusNotes: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styPCOStatus: TcxStyle;
    qryPCOStatus: TFDQuery;
    btnEditPricing: TcxButton;
    tvPlansEditsCount: TcxGridDBColumn;
    tvContractAddendumPlansEditsCount: TcxGridDBColumn;
    tvContractAddendumPlansOldAmount: TcxGridDBColumn;
    tvContractAddendumPlansNetChange: TcxGridDBColumn;
    cxLabel1: TcxLabel;
    edtPCONumber: TcxDBTextEdit;
    tvContractAddendumPlansCancelledDate: TcxGridDBColumn;
    qryMerchandisingDrawings: TFDQuery;
    qryMerchandisingDrawingsPlans: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure tvContractAddendumPlansCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvContractAddendumPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPlansPCOStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnEditPricingClick(Sender: TObject);
    procedure tvPlansDblClick(Sender: TObject);
    procedure tvContractAddendumPlansDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FProjectID: integer;
    FPCOID: integer;
    FCategoryID: integer;
    FCategory: string;
    FUserID: string;
    function GetStatusColor(const aDescription: String): integer;
    procedure GetStatus;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PCOID: integer read FPCOID write FPCOID;
    property CategoryID: integer read FCategoryID write FCategoryID;
    property Category: string read FCategory write FCategory;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmCategoryPCOStatusDEF: TfrmCategoryPCOStatusDEF;

implementation

{$R *.dfm}

uses udmPCOs, ufrmOptionsPriceDEF, ufrmChangeLogPCOStatus, ufrmBaseHousePCOStatusDEF;

procedure TfrmCategoryPCOStatusDEF.btnEditPricingClick(Sender: TObject);
var
  frmOptionsPriceDEF: TfrmOptionsPriceDEF;
begin
  frmOptionsPriceDEF := TfrmOptionsPriceDEF.Create(Self);
  try
    frmOptionsPriceDEF.ProjectID := FProjectID;
    frmOptionsPriceDEF.ProjectOptionsPricingProgramID := FCategoryID;
    frmOptionsPriceDEF.UserID := FUserID;
    frmOptionsPriceDEF.ShowModal;
  finally
    frmOptionsPriceDEF.Release;
  end;
end;

procedure TfrmCategoryPCOStatusDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TfrmCategoryPCOStatusDEF.FormShow(Sender: TObject);
begin
  grdPlans.RootLevelOptions.DetailTabsPosition := dtpNone;
  Self.Caption := FCategory + ' PCO Status DEF';
  pnlCategory.Caption := FCategory;
  pnlPlanInfo.Caption := FCategory+ ' Plan Info';
  btnEditPricing.Visible := False;
  lbCategoryComments.Caption := StringReplace(lbCategoryComments.Caption,'Category',FCategory,[]);

  qryPCOStatus.Close;
  qryPCOStatus.Open();

  qryPCOInfo.Close;
  qryPCOInfo.ParamByName('ProjectID').Asinteger := FProjectID;
  qryPCOInfo.ParamByName('PCOID').Asinteger := FPCOID;
  qryPCOInfo.Open();

  GetStatus;

  tvContractAddendumPlans.DataController.Filter.BeginUpdate;
  try
    tvContractAddendumPlans.DataController.Filter.Root.Clear;
    tvContractAddendumPlans.DataController.Filter.Root.AddItem(tvContractAddendumPlansCancelledDate, foEqual,NULL, 'Not Cancelled');
  finally
    tvContractAddendumPlans.DataController.Filter.Active := True;
    tvContractAddendumPlans.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmCategoryPCOStatusDEF.GetStatus;
begin
  if FCategory = 'Base House Contract' then
  begin
    grdPlans.ActiveLevel := lvContractAddendums;
    qryContractAddendum.Close;
    qryContractAddendum.ParamByName('ProjectID').Asinteger := FProjectID;
    qryContractAddendum.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryContractAddendum.ParamByName('PCOID').Asinteger := FPCOID;
    qryContractAddendum.Open();
    dsCategory.DataSet := qryContractAddendum;

    qryContractAddendumPlans.Close;
    qryContractAddendumPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryContractAddendumPlans.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryContractAddendumPlans.Open();
  end
  else
  if FCategory = 'Options Pricing' then
  begin
    grdPlans.ActiveLevel := lvPlans;
    btnEditPricing.Visible := True;
    qryOptionsPricing.Close;
    qryOptionsPricing.ParamByName('ProjectID').Asinteger := FProjectID;
    qryOptionsPricing.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryOptionsPricing.ParamByName('PCOID').Asinteger := FPCOID;
    qryOptionsPricing.Open();
    dsCategory.DataSet := qryOptionsPricing;

    qryOptionsPricingPlans.Close;
    qryOptionsPricingPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryOptionsPricingPlans.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryOptionsPricingPlans.Open();
    dsPlans.DataSet := qryOptionsPricingPlans;
  end
  else
  if FCategory = 'Approved Drawings' then
  begin
    grdPlans.ActiveLevel := lvPlans;
    qryApprovedDrawings.Close;
    qryApprovedDrawings.ParamByName('ProjectID').Asinteger := FProjectID;
    qryApprovedDrawings.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryApprovedDrawings.ParamByName('PCOID').Asinteger := FPCOID;
    qryApprovedDrawings.Open();
    dsCategory.DataSet := qryApprovedDrawings;

    qryApprovedDrawingsPlans.Close;
    qryApprovedDrawingsPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryApprovedDrawingsPlans.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryApprovedDrawingsPlans.Open();
    dsPlans.DataSet := qryApprovedDrawingsPlans;
  end
  else
  if FCategory = 'Merchandising Drawings' then
  begin
    grdPlans.ActiveLevel := lvPlans;
    qryMerchandisingDrawings.Close;
    qryMerchandisingDrawings.ParamByName('ProjectID').Asinteger := FProjectID;
    qryMerchandisingDrawings.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryMerchandisingDrawings.ParamByName('PCOID').Asinteger := FPCOID;
    qryMerchandisingDrawings.Open();
    dsCategory.DataSet := qryMerchandisingDrawings;

    qryMerchandisingDrawingsPlans.Close;
    qryMerchandisingDrawingsPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryMerchandisingDrawingsPlans.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryMerchandisingDrawingsPlans.Open();
    dsPlans.DataSet := qryMerchandisingDrawingsPlans;
  end
  else
  if FCategory = 'APC Specifications' then
  begin
    grdPlans.ActiveLevel := lvPlans;
    qryAPCSpecifications.Close;
    qryAPCSpecifications.ParamByName('ProjectID').Asinteger := FProjectID;
    qryAPCSpecifications.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryAPCSpecifications.ParamByName('PCOID').Asinteger := FPCOID;
    qryAPCSpecifications.Open();
    dsCategory.DataSet := qryAPCSpecifications;

    qryAPCSpecificationsPlans.Close;
    qryAPCSpecificationsPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryAPCSpecificationsPlans.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryAPCSpecificationsPlans.Open();
    dsPlans.DataSet := qryAPCSpecificationsPlans;
  end
  else
  if FCategory = 'Buyer Options Catalog' then
  begin
    grdPlans.ActiveLevel := lvPlans;
    qryBuyerOptions.Close;
    qryBuyerOptions.ParamByName('ProjectID').Asinteger := FProjectID;
    qryBuyerOptions.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryBuyerOptions.ParamByName('PCOID').Asinteger := FPCOID;
    qryBuyerOptions.Open();
    dsCategory.DataSet := qryBuyerOptions;

    qryBuyerOptionsPlans.Close;
    qryBuyerOptionsPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryBuyerOptionsPlans.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryBuyerOptionsPlans.Open();
    dsPlans.DataSet := qryBuyerOptionsPlans;
  end
  else
  if FCategory = 'Master Cabinet File' then
  begin
    grdPlans.ActiveLevel := lvPlans;
    qryMasterCabinetFile.Close;
    qryMasterCabinetFile.ParamByName('ProjectID').Asinteger := FProjectID;
    qryMasterCabinetFile.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryMasterCabinetFile.ParamByName('PCOID').Asinteger := FPCOID;
    qryMasterCabinetFile.Open();
    dsCategory.DataSet := qryMasterCabinetFile;

    qryMasterCabinetFilePlans.Close;
    qryMasterCabinetFilePlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryMasterCabinetFilePlans.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryMasterCabinetFilePlans.Open();
    dsPlans.DataSet := qryMasterCabinetFilePlans;
  end
  else
  if FCategory = 'Master Contract' then
  begin
    grdPlans.ActiveLevel := lvPlans;
    qryMasterContract.Close;
    qryMasterContract.ParamByName('ProjectID').Asinteger := FProjectID;
    qryMasterContract.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryMasterContract.ParamByName('PCOID').Asinteger := FPCOID;
    qryMasterContract.Open();
    dsCategory.DataSet := qryMasterContract;

    qryMasterContractPlans.Close;
    qryMasterContractPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryMasterContractPlans.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryMasterContractPlans.Open();
    dsPlans.DataSet := qryMasterContractPlans;
  end
  else
  if FCategory = 'Field Measure Books' then
  begin
    grdPlans.ActiveLevel := lvPlans;
    qryFieldMeasureBooks.Close;
    qryFieldMeasureBooks.ParamByName('ProjectID').Asinteger := FProjectID;
    qryFieldMeasureBooks.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryFieldMeasureBooks.ParamByName('PCOID').Asinteger := FPCOID;
    qryFieldMeasureBooks.Open();
    dsCategory.DataSet := qryFieldMeasureBooks;

    qryFieldMeasureBooksPlans.Close;
    qryFieldMeasureBooksPlans.ParamByName('ProjectID').Asinteger := FProjectID;
    qryFieldMeasureBooksPlans.ParamByName('CategoryID').Asinteger := FCategoryID;
    qryFieldMeasureBooksPlans.Open();
    dsPlans.DataSet := qryFieldMeasureBooksPlans;
  end;
end;

function TfrmCategoryPCOStatusDEF.GetStatusColor(
  const aDescription: String): integer;
begin
  Result := clDefault;
  if qryPCOStatus.Locate('Description',aDescription,[]) then
    Result := StrToInt(qryPCOStatus.FieldByName('HexColor').AsString);
end;

procedure TfrmCategoryPCOStatusDEF.tvContractAddendumPlansCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCategoryPCOStatusDEF.tvContractAddendumPlansDblClick(
  Sender: TObject);
var
  iRecordID: integer;
  sContractAddendumID, sPlanID, sPlanContractAddendumID: String;
  frmBaseHousePCOStatusDEF: TfrmBaseHousePCOStatusDEF;
begin
  if tvContractAddendumPlans.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvContractAddendumPlans.Controller.SelectedRecords[0].RecordIndex;
  sContractAddendumID := VarToStr(tvContractAddendumPlans.DataController.GetValue(iRecordID, tvContractAddendumPlansContractAddendumID.Index));
  sPlanID := VarToStr(tvContractAddendumPlans.DataController.GetValue(iRecordID, tvContractAddendumPlansPlanID.Index));
  sPlanContractAddendumID := VarToStr(tvContractAddendumPlans.DataController.GetValue(iRecordID, tvContractAddendumPlansID.Index));

  frmBaseHousePCOStatusDEF := TfrmBaseHousePCOStatusDEF.Create(self);
  try
    frmBaseHousePCOStatusDEF.ProjectID := FProjectID;
    frmBaseHousePCOStatusDEF.PlanID := StrTointDef(sPlanID,0);
    frmBaseHousePCOStatusDEF.ContractAddendumID := StrTointDef(sContractAddendumID,0);
    frmBaseHousePCOStatusDEF.PlansContractAddendumID := StrTointDef(sPlanContractAddendumID,0);
    frmBaseHousePCOStatusDEF.UserID := FUserID;
    frmBaseHousePCOStatusDEF.ShowModal;
  finally
    frmBaseHousePCOStatusDEF.Release;
    GetStatus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCategoryPCOStatusDEF.tvContractAddendumPlansEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmCategoryPCOStatusDEF.tvPlansDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sID, sPlanID, sPlan: String;
  frmChangeLogPCOStatus: TfrmChangeLogPCOStatus;
begin
  iRecordID := tvPlans.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansID.Index));
  sPlanID := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansPlanID.Index));
  sPlan := VarToStr(tvPlans.DataController.GetValue(iRecordID, tvPlansPlan.Index));
  frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
  try
    frmChangeLogPCOStatus.Category := FCategory;
    frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
    frmChangeLogPCOStatus.UserID := FUserID;
    frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
    frmChangeLogPCOStatus.Plan := sPlan;
    frmChangeLogPCOStatus.ProjectID := FProjectID;
    frmChangeLogPCOStatus.PCOID := PCOID;
    frmChangeLogPCOStatus.ShowModal;
  finally
    frmChangeLogPCOStatus.Release;
    GetStatus;
  end;
end;

procedure TfrmCategoryPCOStatusDEF.tvPlansPCOStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  styPCOStatus.Color := GetStatusColor(VarToStr(ARecord.Values[Aitem.Index]));
  AStyle := styPCOStatus;
end;

end.
