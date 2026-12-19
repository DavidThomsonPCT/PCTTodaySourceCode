unit ufrmOptionsPricing;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, ToolWin,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxCheckBox, cxMemo,
  cxPC, cxHyperLinkEdit, cxDBLookupComboBox, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxPScxDBEditorLnks,
  dxPSTextLnk, dxPSLbxLnk, cxCurrencyEdit, Data.Win.ADODB, cxGridExportLink,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses,
  Vcl.StdCtrls, System.StrUtils;

type
  TfrmOptionsPricing = class(TPCTSecureForm)
    grdPricing: TcxGrid;
    tvOptionsPricing: TcxGridDBTableView;
    lvMTOMaterials: TcxGridLevel;
    tvOptionsPricingOPID: TcxGridDBColumn;
    tvOptionsPricingCategory: TcxGridDBColumn;
    tvOptionsPricingTerminology: TcxGridDBColumn;
    tvOptionsPricingDescription: TcxGridDBColumn;
    tvOptionsPricingListPrice: TcxGridDBColumn;
    tvOptionsPricingUnitOfMeasure: TcxGridDBColumn;
    tvOptionsPricingStockItem: TcxGridDBColumn;
    tvOptionsPricingVendor: TcxGridDBColumn;
    tvOptionsPricingVendorDescription: TcxGridDBColumn;
    tvOptionsPricingVendorPartNum: TcxGridDBColumn;
    tvOptionsPricingPCTMaterialCost: TcxGridDBColumn;
    tvOptionsPricingPCTLaborCost: TcxGridDBColumn;
    tvOptionsPricingComments: TcxGridDBColumn;
    tvOptionsPricingDiscontinued: TcxGridDBColumn;
    tvOptionsPricingLoggedInBy: TcxGridDBColumn;
    tvOptionsPricingLoggedInDate: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvOptionsPricingWidth: TcxGridDBColumn;
    tvOptionsPricingHeight: TcxGridDBColumn;
    tvOptionsPricingDepth: TcxGridDBColumn;
    tvOptionsPricingListPrice2: TcxGridDBColumn;
    tvOptionsPricingUnitOfMeasure2: TcxGridDBColumn;
    tvOptionsPricingType: TcxGridDBColumn;
    tvOptionsPricingPriceUpdated: TcxGridDBColumn;
    cxTabControl1: TcxTabControl;
    tvOptionsPricingDistributor: TcxGridDBColumn;
    tvOptionsPricingDist_LeadTime: TcxGridDBColumn;
    tvOptionsPricingDist_Stock: TcxGridDBColumn;
    tvOptionsPricingDist_Cost: TcxGridDBColumn;
    tvOptionsPricingDist_CostDate: TcxGridDBColumn;
    tvMTOMaterials: TcxGridDBTableView;
    tvMTOMaterialsMatID: TcxGridDBColumn;
    tvMTOMaterialsManufacturer: TcxGridDBColumn;
    tvMTOMaterialsPartNum: TcxGridDBColumn;
    tvMTOMaterialsName: TcxGridDBColumn;
    tvMTOMaterialsUoM: TcxGridDBColumn;
    tvMTOMaterialsDescription: TcxGridDBColumn;
    tvMTOMaterialsPrimaryVendor: TcxGridDBColumn;
    tvMTOMaterialsSecondaryVendor: TcxGridDBColumn;
    tvMTOMaterialsSpecialOrder: TcxGridDBColumn;
    tvMTOMaterialsStockItem: TcxGridDBColumn;
    tvMTOMaterialsLink: TcxGridDBColumn;
    tvMTOMaterialsSpecialInstructions: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvMTOMaterialsProduct: TcxGridDBColumn;
    tvFinishMaterials: TcxGridDBTableView;
    qryFinishMaterials: TADODataSet;
    dsFinishMaterials: TDataSource;
    tvFinishMaterialsID: TcxGridDBColumn;
    tvFinishMaterialsVendor: TcxGridDBColumn;
    tvFinishMaterialsDescription: TcxGridDBColumn;
    tvFinishMaterialsProductNumber: TcxGridDBColumn;
    tvFinishMaterialsUnitPrice: TcxGridDBColumn;
    tvFinishMaterialsUOM: TcxGridDBColumn;
    tvFinishMaterialsAdditionalInfo: TcxGridDBColumn;
    tvFinishMaterialsNotes: TcxGridDBColumn;
    tvFinishMaterialsMinQty: TcxGridDBColumn;
    tvFinishMaterialsReorderQty: TcxGridDBColumn;
    tvFinishMaterialsSMIS: TcxGridDBColumn;
    tvFinishMaterialsSWPrice: TcxGridDBColumn;
    tvFinishMaterialsFCPrice: TcxGridDBColumn;
    tvMTOMaterialsDiscontinued: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnAddNew: TToolButton;
    ToolButton5: TToolButton;
    btnAddMaterials: TToolButton;
    ToolButton6: TToolButton;
    btnAddFinishMats: TToolButton;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    btnCalDoorPricing: TButton;
    MainMenu1: TMainMenu;
    Caldoor1: TMenuItem;
    PricingModule1: TMenuItem;
    procedure btnAddNewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvOptionsPricingDblClick(Sender: TObject);
    procedure tvOptionsPricingCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvOptionsPricingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnAddMaterialsClick(Sender: TObject);
    procedure tvMTOMaterialsDblClick(Sender: TObject);
    procedure tvMTOMaterialsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFinishMaterialsDblClick(Sender: TObject);
    procedure btnAddFinishMatsClick(Sender: TObject);
    procedure ToolButton8Click(Sender: TObject);
    procedure PricingModule1Click(Sender: TObject);
    procedure btnCalDoorPricingClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sAction, sOPID : String;
  end;

var
  frmOptionsPricing: TfrmOptionsPricing;

implementation

uses
  udmOptionsPricing, ufrmOptionsPricingForm, uVersioning, uGridOperations,
  pctuserClass, ufrmMaterialsDEF, ufrmFinishMaterials, ufrmCalDoorsDEF,
  ufrmCaldoorPricing, ufrmNewOptionPricingItem;

{$R *.dfm}

procedure TfrmOptionsPricing.btnAddFinishMatsClick(Sender: TObject);
var
  iRecordID : integer;
  frmFinishMaterials: TfrmFinishMaterials;
  sID: string;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvFinishMaterials.Controller.SelectedRecords[0].RecordIndex;
  sID := tvFinishMaterials.DataController.GetValue(iRecordID, tvFinishMaterialsID.Index);
  frmFinishMaterials := TfrmFinishMaterials.Create(Self);
  try
    frmFinishMaterials.ID := -1;
    frmFinishMaterials.ShowModal;
  finally
    frmFinishMaterials.Release
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmOptionsPricing.btnAddMaterialsClick(Sender: TObject);
begin
  inherited;
  if not (pctuser.SecLvl = 111) then exit;
  try
    if frmMaterialsDEF = nil then Application.CreateForm(TfrmMaterialsDEF, frmMaterialsDEF);
    with frmMaterialsDEF do
    begin
      MaterialID := 0;
      frmMaterialsDEF.ShowModal;
    end;
  finally
    FreeAndNil(frmMaterialsDEF);
  end;
  btnRefreshGrid.Click;
end;

procedure TfrmOptionsPricing.btnAddNewClick(Sender: TObject);
var
  frmOptionsPricingForm : TfrmOptionsPricingForm;
  frmNewOptionPricingItem: TfrmNewOptionPricingItem;
  frmCalDoorsDEF: TfrmCalDoorsDEF;
  sDoor, sTerminology: String;
begin
  inherited;

  if not (pctuser.SecLvl = 111) then exit;

  Screen.Cursor := crSQLWait;
//  frmNewOptionPricingItem := TfrmNewOptionPricingItem.Create(Self);
//  try
//    frmNewOptionPricingItem.ShowModal;
//    sDoor := frmNewOptionPricingItem.ItemType;
//    sTerminology := frmNewOptionPricingItem.Terminology;
//  finally
//    frmNewOptionPricingItem.Release;
//  end;
//
//  if sDoor = 'Door' then
//  begin
//    frmCalDoorsDEF := TfrmCalDoorsDEF.Create(Self);
//    try
//      frmCalDoorsDEF.ShowModal;
//    finally
//      frmCalDoorsDEF.Release;
//    end;
//  end
//  else
//  begin
    frmOptionsPricingForm := TfrmOptionsPricingForm.Create(Self);
    try
      frmOptionsPricingForm.OPID := '-1';
      frmOptionsPricingForm.ShowModal;
    finally
      frmOptionsPricingForm.Release;
    end;
//  end;
  dmOptionsPricing.qryGrid.Close;
  dmOptionsPricing.qryGrid.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmOptionsPricing.btnCalDoorPricingClick(Sender: TObject);
var
  frmCaldoorPricing: TfrmCaldoorPricing;
begin
  inherited;
  frmCaldoorPricing := TfrmCaldoorPricing.Create(Self);
  try
    frmCaldoorPricing.ShowModal;
  finally
    frmCaldoorPricing.Release;
  end;
end;

procedure TfrmOptionsPricing.cxTabControl1Change(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourglass;
  btnAddNew.Enabled := cxTabControl1.TabIndex = 0;
  btnAddMaterials.Enabled := cxTabControl1.TabIndex = 1;
  btnAddFinishMats.Enabled := cxTabControl1.TabIndex = 2;

  tvMTOMaterials.DataController.Filter.BeginUpdate;
  try
    tvMTOMaterials.DataController.Filter.Root.Clear;
    tvMTOMaterials.DataController.Filter.Root.AddItem
          (tvMTOMaterialsDiscontinued, foNotEqual, True,'True');
  finally
    tvMTOMaterials.DataController.Filter.Active := True;
    tvMTOMaterials.DataController.Filter.EndUpdate;
  end;

  {$region 'Option Pricing Tab 0'}
  if cxTabControl1.TabIndex = 0 then
  begin
    lvMTOMaterials.GridView := tvOptionsPricing;

    with dmOptionsPricing.qryGrid do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * From OptionsPricing ');
      Open;
    end;
    PCTExpandAll1.Click;
  end
  else
  {$endregion}

  {$region 'Special Materials Tab 1'}
  if cxTabControl1.TabIndex = 1 then
  begin
    lvMTOMaterials.GridView := tvMTOMaterials;
    dmOptionsPricing.qryMaterial.Close;
    dmOptionsPricing.qryMaterial.Open;
    PCTExpandAll1.Click;
  end
  else
  {$endregion}

  {$region 'Finishing Materials Tab 2'}
  if cxTabControl1.TabIndex = 2 then
  begin
    lvMTOMaterials.GridView := tvFinishMaterials;
    if not(qryFinishMaterials.Active) then
    begin
      qryFinishMaterials.Close;
      qryFinishMaterials.Open;
    end;
  end;
  {$endregion}

  Screen.Cursor := crDefault;
end;

procedure TfrmOptionsPricing.FormCreate(Sender: TObject);
begin
  FormRev := '1.2r';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmOptionsPricing.FormShow(Sender: TObject);
begin
  inherited;

  if lvMTOMaterials.GridView <> tvOptionsPricing then
    lvMTOMaterials.GridView := tvOptionsPricing;

  SaveGridToRegistry(tvOptionsPricing);
  SaveGridToRegistry(tvMTOMaterials);
  SaveGridToRegistry(tvFinishMaterials);

  dmOptionsPricing.qryManufacturer.Open;
  dmOptionsPricing.qryPrimaryVendor.Open;
  dmOptionsPricing.qrySecondaryVendor.Open;
  dmOptionsPricing.qryProductType.Open;
  dmOptionsPricing.qryMaterialClasses.Open;

  cxTabControl1Change(Self);
end;

procedure TfrmOptionsPricing.PricingModule1Click(Sender: TObject);
var
  frmCaldoorPricing: TfrmCaldoorPricing;
begin
  inherited;
  frmCaldoorPricing := TfrmCaldoorPricing.Create(Self);
  try
    frmCaldoorPricing.ShowModal;
  finally
    frmCaldoorPricing.Release;
  end;
end;

procedure TfrmOptionsPricing.ToolButton8Click(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdPricing, False, True, True, 'xls');
  end;
end;

procedure TfrmOptionsPricing.tvFinishMaterialsDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmFinishMaterials: TfrmFinishMaterials;
  sID: string;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvFinishMaterials.Controller.SelectedRecords[0].RecordIndex;
  sID := tvFinishMaterials.DataController.GetValue(iRecordID, tvFinishMaterialsID.Index);
  frmFinishMaterials := TfrmFinishMaterials.Create(Self);
  try
    frmFinishMaterials.ID := StrToIntDef(sID, -1);
    frmFinishMaterials.ShowModal;
  finally
    frmFinishMaterials.Release
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmOptionsPricing.tvMTOMaterialsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmOptionsPricing.tvMTOMaterialsDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmMaterialsDEF : TfrmMaterialsDEF;
begin
  inherited;
  if not (pctuser.SecLvl = 111) then exit;
  Screen.Cursor := crSQLWait;

  iRecordID := tvMTOMaterials.Controller.SelectedRecords[0].RecordIndex;
  frmMaterialsDEF :=  TfrmMaterialsDEF.Create(Self);
  try
    frmMaterialsDEF.MaterialID := tvMTOMaterials.DataController.GetValue(iRecordID, tvMTOMaterialsMatID.Index);
    frmMaterialsDEF.ShowModal;
  finally
    frmMaterialsDEF.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOptionsPricing.tvOptionsPricingCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmOptionsPricing.tvOptionsPricingDblClick(Sender: TObject);
var
  frmOptionsPricingForm : TfrmOptionsPricingForm;
  frmCalDoorsDEF: TfrmCalDoorsDEF;
  iRecordID : Integer;
  sOPID, sDoor: String;
begin
  inherited;

  if not (pctuser.SecLvl = 111) then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvOptionsPricing.Controller.SelectedRecords[0].RecordIndex;

  sDoor := VarToStr(tvOptionsPricing.DataController.GetValue(iRecordID, tvOptionsPricingType.Index));
  sOPID := VarToStr(tvOptionsPricing.DataController.GetValue(iRecordID, tvOptionsPricingOPID.Index));

  if ContainsText(sDoor,'Door') then
  begin
    frmCalDoorsDEF := TfrmCalDoorsDEF.Create(Self);
    try
      frmCalDoorsDEF.OptionPricingID := StrToIntDef(sOPID,0);
      frmCalDoorsDEF.ShowModal;
    finally
      frmCalDoorsDEF.Release;
    end;
  end
  else
  begin
    frmOptionsPricingForm := TfrmOptionsPricingForm.Create(Self);
    try
      frmOptionsPricingForm.OPID := sOPID;
      frmOptionsPricingForm.ShowModal;
    finally
      frmOptionsPricingForm.Release;
    end;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmOptionsPricing.tvOptionsPricingEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.
