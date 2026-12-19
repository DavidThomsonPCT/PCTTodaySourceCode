unit ufrmWDProducts;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.ImageList, Vcl.ImgList,
  cxImageList, cxVariants, System.DateUtils, cxDateUtils, dxPScxDBEditorLnks,
  dxPSTextLnk, System.Types, cxGridExportLink, JvCreateProcess, cxHyperLinkEdit,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, cxContainer, dxCore,
  cxButtons, cxMaskEdit, cxDropDownEdit, System.Actions, Vcl.ActnList,
  Vcl.Grids, Vcl.DBGrids, cxDataUtils, System.UITypes, dxUIAClasses;

type
  TfrmWDProducts = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvSKUs: TcxGridDBTableView;
    lvSKUs: TcxGridLevel;
    grdWDProducts: TcxGrid;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    SaveDialog1: TSaveDialog;
    qrySKUs: TFDQuery;
    dsSKUs: TDataSource;
    tvSKUsCompanyName: TcxGridDBColumn;
    tvSKUsProductName: TcxGridDBColumn;
    tvSKUsDescription: TcxGridDBColumn;
    tvSKUsBrochure: TcxGridDBColumn;
    tvSKUsWebSite: TcxGridDBColumn;
    tvSKUsID: TcxGridDBColumn;
    tvSKUsProductID: TcxGridDBColumn;
    tvSKUsVendorID: TcxGridDBColumn;
    tvSKUsComments: TcxGridDBColumn;
    tvSKUsMaxLength: TcxGridDBColumn;
    tvSKUsWidth: TcxGridDBColumn;
    tvSKUsThickness: TcxGridDBColumn;
    tvSKUsWasteFactor: TcxGridDBColumn;
    tvSKUsDiscontinued: TcxGridDBColumn;
    tvSKUsSQFTCost: TcxGridDBColumn;
    tvSKUsExpireDate: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Species1: TMenuItem;
    FinishAttributes1: TMenuItem;
    Collections1: TMenuItem;
    Options1: TMenuItem;
    lvAdminProducts: TcxGridLevel;
    tvAdminProducts: TcxGridDBTableView;
    qryAdminProducts: TFDQuery;
    dsAdminProducts: TDataSource;
    tvAdminProductsID: TcxGridDBColumn;
    tvAdminProductsVendorID: TcxGridDBColumn;
    tvAdminProductsVendor: TcxGridDBColumn;
    tvAdminProductsProductName: TcxGridDBColumn;
    tvAdminProductsDescription: TcxGridDBColumn;
    tvAdminProductsBrochure: TcxGridDBColumn;
    tvAdminProductsWebSite: TcxGridDBColumn;
    tvAdminProductsWallOnly: TcxGridDBColumn;
    tvAdminProductsSKUCOUNT: TcxGridDBColumn;
    tvAdminProductsSizeCount: TcxGridDBColumn;
    tvAdminProductsWallOnlyID: TcxGridDBColumn;
    tvSKUsRoom: TcxGridDBColumn;
    tvSKUsWall: TcxGridDBColumn;
    tvSKUsSection: TcxGridDBColumn;
    tvSKUsDesignation: TcxGridDBColumn;
    tvSKUsSlot: TcxGridDBColumn;
    tvAdminProductsSKULocationCount: TcxGridDBColumn;
    PricingGroup1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvAdminProductsPricingGroupID: TcxGridDBColumn;
    tvAdminProductsPricingGroup: TcxGridDBColumn;
    ToolButton4: TToolButton;
    btnNewProduct: TToolButton;
    tvAdminProductsMaxLen: TcxGridDBColumn;
    tvAdminProductsMaxWid: TcxGridDBColumn;
    DiscontinuedReasons1: TMenuItem;
    lvSalesProducts: TcxGridLevel;
    tvSalesProducts: TcxGridDBTableView;
    qrySalesProducts: TFDQuery;
    dsSalesProducts: TDataSource;
    tvSalesProductsID: TcxGridDBColumn;
    tvSalesProductsVendorID: TcxGridDBColumn;
    tvSalesProductsVendor: TcxGridDBColumn;
    tvSalesProductsProductName: TcxGridDBColumn;
    tvSalesProductsDescription: TcxGridDBColumn;
    tvSalesProductsBrochure: TcxGridDBColumn;
    tvSalesProductsWebSite: TcxGridDBColumn;
    tvSalesProductsPricingGroupID: TcxGridDBColumn;
    tvSalesProductsPricingGroup: TcxGridDBColumn;
    tvSalesProductsSKUCOUNT: TcxGridDBColumn;
    tvSalesProductsSizeCount: TcxGridDBColumn;
    tvSalesProductsSKULocationCount: TcxGridDBColumn;
    tvSalesProductsMaxLen: TcxGridDBColumn;
    tvSalesProductsMaxWid: TcxGridDBColumn;
    tvSalesProductsHasLocations: TcxGridDBColumn;
    pmShowroom: TPopupMenu;
    ShowroomLocations1: TMenuItem;
    tvSKUsEfectiveDate: TcxGridDBColumn;
    datSKUCosts: TFDQuery;
    dsSKUCosts: TDataSource;
    lvSKUCosts: TcxGridLevel;
    tvSKUCosts: TcxGridDBTableView;
    tvSKUCostsID: TcxGridDBColumn;
    tvSKUCostsProductID: TcxGridDBColumn;
    tvSKUCostsProductName: TcxGridDBColumn;
    tvSKUCostsProductDescription: TcxGridDBColumn;
    tvSKUCostsVendorID: TcxGridDBColumn;
    tvSKUCostsVendor: TcxGridDBColumn;
    tvSKUCostsMinLength: TcxGridDBColumn;
    tvSKUCostsWidth: TcxGridDBColumn;
    tvSKUCostsThickness: TcxGridDBColumn;
    tvSKUCostsSlabCost: TcxGridDBColumn;
    tvSKUCostsSQFTCost: TcxGridDBColumn;
    tvSKUCostsEffectiveDate: TcxGridDBColumn;
    datSKUCostsID: TFDAutoIncField;
    datSKUCostsProductID: TIntegerField;
    datSKUCostsProductName: TStringField;
    datSKUCostsProductDescription: TStringField;
    datSKUCostsVendorID: TIntegerField;
    datSKUCostsVendor: TStringField;
    datSKUCostsWidth: TBCDField;
    datSKUCostsThickness: TStringField;
    datSKUCostsSlabCost: TCurrencyField;
    datSKUCostsSQFTCost: TCurrencyField;
    datSKUCostsEffectiveDate: TSQLTimeStampField;
    datSKUCostsNewSQFTCost: TCurrencyField;
    datSKUCostsNewEffectiveDate: TDateTimeField;
    tvSKUCostsNewSQFTCost: TcxGridDBColumn;
    tvSKUCostsNewEffectiveDate: TcxGridDBColumn;
    pnlNewCost: TPanel;
    btnCopyCosts: TButton;
    Label1: TLabel;
    edtNewEffectiveDate: TcxDateEdit;
    Label2: TLabel;
    edtNewCostComment: TcxTextEdit;
    btnNewCostPost: TcxButton;
    ActionList1: TActionList;
    acSave: TAction;
    cmdCosts: TFDCommand;
    datSKUCostsLoggedBy: TWideStringField;
    datSKUCostsLoggedDate: TSQLTimeStampField;
    datSKUCostsComments: TStringField;
    datSKUCostsNewLoggedBy: TStringField;
    datSKUCostsNewLoggedDate: TDateTimeField;
    datSKUCostsNewComments: TStringField;
    tvSKUCostsLoggedBy: TcxGridDBColumn;
    tvSKUCostsLoggedDate: TcxGridDBColumn;
    tvSKUCostsComments: TcxGridDBColumn;
    tvSKUCostsNewLoggedBy: TcxGridDBColumn;
    tvSKUCostsNewLoggedDate: TcxGridDBColumn;
    tvSKUCostsNewComments: TcxGridDBColumn;
    acCancel: TAction;
    btnCancel: TcxButton;
    acCopy: TAction;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    N1: TMenuItem;
    Clear1: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    tvSalesProductsDiscontinued: TcxGridDBColumn;
    tvSalesProductsDiscontinuedBy: TcxGridDBColumn;
    tvSalesProductsDiscontinuedReasonID: TcxGridDBColumn;
    tvSalesProductsDiscontinuedReason: TcxGridDBColumn;
    tvAdminProductsDiscontinued: TcxGridDBColumn;
    tvAdminProductsDiscontinuedBy: TcxGridDBColumn;
    tvAdminProductsDiscontinuedReasonID: TcxGridDBColumn;
    tvAdminProductsDiscontinuedReason: TcxGridDBColumn;
    tvSKUsDiscontinuedBy: TcxGridDBColumn;
    tvSKUsDiscontinuedReasonID: TcxGridDBColumn;
    tvSKUsDiscontinuedReason: TcxGridDBColumn;
    datSKUCostsWasteFactor: TBCDField;
    datSKUCostsDiscontinued: TSQLTimeStampField;
    datSKUCostsDiscontinuedBy: TStringField;
    datSKUCostsDiscontinuedReasonID: TIntegerField;
    datSKUCostsDiscontinuedReason: TStringField;
    tvSKUCostsDiscontinued: TcxGridDBColumn;
    tvSKUCostsDiscontinuedBy: TcxGridDBColumn;
    tvSKUCostsDiscontinuedReasonID: TcxGridDBColumn;
    tvSKUCostsDiscontinuedReason: TcxGridDBColumn;
    cxGridPopupMenu2: TcxGridPopupMenu;
    BidMarkups1: TMenuItem;
    Views1: TMenuItem;
    tvSalesProductsColorCount: TcxGridDBColumn;
    tvAdminProductsColorCount: TcxGridDBColumn;
    tvSalesProductsShapeCount: TcxGridDBColumn;
    tvAdminProductsShapeCount: TcxGridDBColumn;
    tvSKUsSizing: TcxGridDBColumn;
    tvSKUsMinLength: TcxGridDBColumn;
    tvSKUCostsSizing: TcxGridDBColumn;
    tvSKUCostsMaxLength: TcxGridDBColumn;
    datSKUCostsSizing: TStringField;
    datSKUCostsMinLength: TBCDField;
    datSKUCostsMaxLength: TBCDField;
    tvSKUsCollection: TcxGridDBColumn;
    tvSKUsSpecies: TcxGridDBColumn;
    tvSKUsFinishAttribute: TcxGridDBColumn;
    tvSKUsMFGProcess: TcxGridDBColumn;
    tvSKUsPricingGroup: TcxGridDBColumn;
    tvSalesProductsCollection: TcxGridDBColumn;
    tvSalesProductsSpecies: TcxGridDBColumn;
    tvAdminProductsCollection: TcxGridDBColumn;
    tvAdminProductsSpecies: TcxGridDBColumn;
    tvAdminProductsLoggedBy: TcxGridDBColumn;
    tvAdminProductsColumn2: TcxGridDBColumn;
    tvSKUsLoggedBy: TcxGridDBColumn;
    tvSKUsColumn2: TcxGridDBColumn;
    tvSKUCostsCollection: TcxGridDBColumn;
    datSKUCostsCollectionID: TIntegerField;
    datSKUCostsCollection: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSKUsDblClick(Sender: TObject);
    procedure tvSKUsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSKUsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure Species1Click(Sender: TObject);
    procedure FinishAttributes1Click(Sender: TObject);
    procedure Collections1Click(Sender: TObject);
    procedure Options1Click(Sender: TObject);
    procedure tvAdminProductsDblClick(Sender: TObject);
    procedure tvAdminProductsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure PricingGroup1Click(Sender: TObject);
    procedure grdWDProductsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure btnNewProductClick(Sender: TObject);
    procedure DiscontinuedReasons1Click(Sender: TObject);
    procedure ShowroomLocations1Click(Sender: TObject);
    procedure pmShowroomPopup(Sender: TObject);
    procedure tvSalesProductsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSalesProductsDblClick(Sender: TObject);
    procedure tvSKUCostsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure tvSKUCostsNewSQFTCostPropertiesEditValueChanged(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acCopyExecute(Sender: TObject);
    procedure tvSKUCostsDblClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvSKUCostsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvSKUCostsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvSKUCostsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure btnResetGridClick(Sender: TObject);
    procedure tvSalesProductsBrochureGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure tvSalesProductsWebSiteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure BidMarkups1Click(Sender: TObject);
  private
    HitColumn: Integer;
    procedure GetSKUs;
    procedure GetProducts;
    procedure GetSKUCosts;
    procedure SaveNewCosts;
    procedure CopyOldCostsToNew;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    { Private declarations }
  public
    { Public declarations }
  end;

  const
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

var
  frmWDProducts: TfrmWDProducts;

implementation

uses uGasBinder, udmWDProducts, uGridOperations, ufrmWDSKUDEF, ufrmWDSpecies,
    ufrmWDFinishAttributes, ufrmWDCollections, ufrmWDOptions,ufrmWDProductDEF,
    ufrmWDPricingGroup,ufrmWDDiscontinuedReasons, ufrmWDShowroomLocations,
    ufrmWDBidMarkups;

{$R *.dfm}

procedure TfrmWDProducts.acCancelExecute(Sender: TObject);
begin
  inherited;
  GetSKUCosts;
  edtNewEffectiveDate.Clear;
  edtNewCostComment.Clear;
  tvSKUCosts.DataController.Groups.FullExpand;
end;

procedure TfrmWDProducts.acCopyExecute(Sender: TObject);
begin
  inherited;
  CopyOldCostsToNew;
end;

procedure TfrmWDProducts.acSaveExecute(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Are you sure you want to update SKU Costs?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if datSKUCosts.State in [dsEdit, dsInsert] then datSKUCosts.Post;
    SaveNewCosts;
    tvSKUCosts.DataController.Groups.FullExpand;
  end;
end;

procedure TfrmWDProducts.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    datSKUCosts.Active and ((datSKUCosts.State in [dsEdit, dsInsert]) or (datSKUCosts.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acCopy.Enabled := (Length(edtNewEffectiveDate.Text) > 0) and (Length(edtNewCostComment.Text) > 0);
end;

procedure TfrmWDProducts.BidMarkups1Click(Sender: TObject);
var
  frmWDBidMarkups: TfrmWDBidMarkups;
begin
  inherited;
  frmWDBidMarkups := TfrmWDBidMarkups.Create(Self);
  try
    frmWDBidMarkups.ShowModal;
  finally
    frmWDBidMarkups.Release;
  end;
end;

procedure TfrmWDProducts.Collections1Click(Sender: TObject);
var
  frmWDCollections: TfrmWDCollections;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmWDCollections := TfrmWDCollections.Create(Self);
  try
    frmWDCollections.ShowModal;
  finally
    frmWDCollections.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.btnExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdWDProducts, False, True, True, 'xls');
  end;
end;

procedure TfrmWDProducts.btnNewProductClick(Sender: TObject);
var
  frmWDProductDEF: TfrmWDProductDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmWDProductDEF := TfrmWDProductDEF.Create(Self);
  try
    frmWDProductDEF.ProductID := 0;
    frmWDProductDEF.UserID := gasBinder.UserID;
    frmWDProductDEF.IsAdmin := True;
    frmWDProductDEF.ShowModal;
  finally
    frmWDProductDEF.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.btnResetGridClick(Sender: TObject);
begin
  inherited;
  Clear1.Click;
end;

procedure TfrmWDProducts.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmWDProducts.CopyOldCostsToNew;
var
  iRow, iSKUID: integer;
begin
  with tvSKUCosts.DataController do
  begin
    for iRow := 0 to FilteredRecordCount - 1 do
    begin
      iSKUID := StrToIntDef(VarToStr(DisplayTexts[FilteredRecordIndex[iRow], 0]),0);
      if datSKUCosts.Locate('ID',iSKUID,[]) then
      begin
        if not(datSKUCosts.FieldByName('SQFTCost').IsNull) then
        begin
          datSKUCosts.Edit;
          datSKUCosts.FieldByName('NewSQFTCost').AsCurrency := datSKUCosts.FieldByName('SQFTCost').AsCurrency;
//          if Length(edtNewEffectiveDate.Text) > 0  then
//            datSKUCosts.FieldByName('NewEffectiveDate').AsDateTime := edtNewEffectiveDate.Date;
          datSKUCosts.Post;
        end;
      end;
    end;
  end;
end;

procedure TfrmWDProducts.DiscontinuedReasons1Click(Sender: TObject);
var
  frmWDDiscontinuedReasons: TfrmWDDiscontinuedReasons;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmWDDiscontinuedReasons := TfrmWDDiscontinuedReasons.Create(Self);
  try
    frmWDDiscontinuedReasons.ShowModal;
  finally
    frmWDDiscontinuedReasons.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

function TfrmWDProducts.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmWDProducts.FinishAttributes1Click(Sender: TObject);
var
  frmWDFinishAttributes: TfrmWDFinishAttributes;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmWDFinishAttributes := TfrmWDFinishAttributes.Create(Self);
  try
    frmWDFinishAttributes.ShowModal;
  finally
    frmWDFinishAttributes.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.FormCreate(Sender: TObject);
begin
  FormRev := '1.0o';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmWDProducts.FormShow(Sender: TObject);
begin
  inherited;
  tvSKUs.DataController.Filter.BeginUpdate;
  try
    tvSKUs.DataController.Filter.Root.Clear;
    tvSKUs.DataController.Filter.Root.AddItem(tvSKUsDiscontinued, foEqual, NULL,'Blank');
  finally
    tvSKUs.DataController.Filter.Active := True;
    tvSKUs.DataController.Filter.EndUpdate;
  end;

  tvSKUCosts.DataController.Filter.BeginUpdate;
  try
    tvSKUCosts.DataController.Filter.Root.Clear;
    tvSKUCosts.DataController.Filter.Root.AddItem(tvSKUCostsDiscontinued, foEqual, NULL,'Blank');
  finally
    tvSKUCosts.DataController.Filter.Active := True;
    tvSKUCosts.DataController.Filter.EndUpdate;
  end;

  tvAdminProducts.DataController.Filter.BeginUpdate;
  try
    tvAdminProducts.DataController.Filter.Root.Clear;
    tvAdminProducts.DataController.Filter.Root.AddItem(tvAdminProductsDiscontinued, foEqual, NULL,'Blank');
  finally
    tvAdminProducts.DataController.Filter.Active := True;
    tvAdminProducts.DataController.Filter.EndUpdate;
  end;

  tvSalesProducts.DataController.Filter.BeginUpdate;
  try
    tvSalesProducts.DataController.Filter.Root.Clear;
    tvSalesProducts.DataController.Filter.Root.AddItem(tvSalesProductsDiscontinued, foEqual, NULL,'Blank');
  finally
    tvSalesProducts.DataController.Filter.Active := True;
    tvSalesProducts.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvSalesProducts);
  SaveGridToRegistry(tvAdminProducts);
  SaveGridToRegistry(tvSKUs);
  SaveGridToRegistry(tvSKUCosts);

  GetProducts;
  GetSKUs;
  GetSKUCosts;

  tvSalesProducts.DataController.Groups.FullExpand;
  tvAdminProducts.DataController.Groups.FullExpand;
  tvSKUs.DataController.Groups.FullExpand;
  tvSKUCosts.DataController.Groups.FullExpand;

  tvSalesProducts.Controller.FocusedRowIndex := 0
end;

function TfrmWDProducts.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
  iQtr := -1;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

procedure TfrmWDProducts.GetProducts;
begin
  qryAdminProducts.Close;
  qryAdminProducts.Open();
  qrySalesProducts.Close;
  qrySalesProducts.Open();
end;

procedure TfrmWDProducts.GetSKUCosts;
begin
  datSKUCosts.Close;
  datSKUCosts.Open();
end;

procedure TfrmWDProducts.GetSKUs;
begin
  qrySKUs.Close;
  qrySKUs.Open();
end;

procedure TfrmWDProducts.grdWDProductsActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;

  if ((datSKUCosts.State in [dsEdit, dsInsert]) or (datSKUCosts.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datSKUCosts.State in [dsEdit, dsInsert] then datSKUCosts.Post;
      SaveNewCosts;
    end
    else
      datSKUCosts.Cancel;
  end;

  btnNewProduct.Enabled := ALevel = lvAdminProducts;
  pnlNewCost.Visible := ALevel = lvSKUCosts;
end;

procedure TfrmWDProducts.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWDProducts.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWDProducts.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWDProducts.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWDProducts.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmWDProducts.Species1Click(Sender: TObject);
var
  frmWDSpecies: TfrmWDSpecies;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmWDSpecies := TfrmWDSpecies.Create(Self);
  try
    frmWDSpecies.ShowModal;
  finally
    frmWDSpecies.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.Options1Click(Sender: TObject);
var
  frmWDOptions: TfrmWDOptions;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmWDOptions := TfrmWDOptions.Create(Self);
  try
    frmWDOptions.UserID := gasBinder.UserID;
    frmWDOptions.ShowModal;
  finally
    frmWDOptions.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.pmShowroomPopup(Sender: TObject);
var
  iRecordID : integer;
  sHasLocations: String;
begin
  inherited;
  iRecordID := tvSalesProducts.Controller.SelectedRecords[0].RecordIndex;
  sHasLocations := VarToStr(tvSalesProducts.DataController.GetValue(iRecordID, tvSalesProductsHasLocations.Index));
  ShowroomLocations1.Enabled := sHasLocations = 'Yes';
end;

procedure TfrmWDProducts.PricingGroup1Click(Sender: TObject);
var
  frmWDPricingGroup: TfrmWDPricingGroup;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmWDPricingGroup := TfrmWDPricingGroup.Create(Self);
  try
    frmWDPricingGroup.ShowModal;
  finally
    frmWDPricingGroup.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.tvAdminProductsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  frmWDProductDEF: TfrmWDProductDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvAdminProducts.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvAdminProducts.DataController.GetValue(iRecordID, tvAdminProductsID.Index));
      frmWDProductDEF := TfrmWDProductDEF.Create(Self);
      try
        frmWDProductDEF.ProductID := StrToIntDef(sID,0);
        frmWDProductDEF.UserID := gasBinder.UserID;
        frmWDProductDEF.IsAdmin := True;
        frmWDProductDEF.ShowModal;
      finally
        frmWDProductDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
  tvAdminProducts.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.tvAdminProductsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvAdminProductsBrochure) or (AItem = tvAdminProductsWebSite) then AAllow := True;
end;

procedure TfrmWDProducts.tvSalesProductsBrochureGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if Length(AText) > 0 then AText := 'Link to Brochure';
end;

procedure TfrmWDProducts.tvSalesProductsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  frmWDProductDEF: TfrmWDProductDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvSalesProducts.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvSalesProducts.DataController.GetValue(iRecordID, tvSalesProductsID.Index));
      frmWDProductDEF := TfrmWDProductDEF.Create(Self);
      try
        frmWDProductDEF.ProductID := StrToIntDef(sID,0);
        frmWDProductDEF.UserID := gasBinder.UserID;
        frmWDProductDEF.IsAdmin := False;
        frmWDProductDEF.ShowModal;
      finally
        frmWDProductDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
  tvSalesProducts.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.tvSalesProductsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvSalesProductsBrochure) or (AItem = tvSalesProductsWebSite) then AAllow := True;
end;

procedure TfrmWDProducts.tvSalesProductsWebSiteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then AText := 'Link to WebSite';
end;

procedure TfrmWDProducts.tvSKUCostsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmWDProducts.tvSKUCostsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    T := EndDateOfQuarter(V1, True);
    V := EndDateOfQuarter(V2, True);
    if T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end
  //group by year
  else
  if (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdWDProducts.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := 1
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmWDProducts.tvSKUCostsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  frmWDSKUDEF: TfrmWDSKUDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  if ((datSKUCosts.State in [dsEdit, dsInsert]) or (datSKUCosts.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datSKUCosts.State in [dsEdit, dsInsert] then datSKUCosts.Post;
      SaveNewCosts;
    end
    else
      datSKUCosts.Cancel;
  end;

  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvSKUCosts.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvSKUCosts.DataController.GetValue(iRecordID, tvSKUCostsID.Index));
      frmWDSKUDEF := TfrmWDSKUDEF.Create(Self);
      try
        frmWDSKUDEF.SKUID := StrToIntDef(sID,0);
        frmWDSKUDEF.UserID := gasBinder.UserID;
        frmWDSKUDEF.ShowModal;
      finally
        frmWDSKUDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
  tvSKUCosts.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.tvSKUCostsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if acCopy.Enabled then
  begin
    if (AItem = tvSKUCostsNewSQFTCost) or (AItem = tvSKUCostsNewEffectiveDate) then AAllow := True;
  end;
end;

procedure TfrmWDProducts.tvSKUCostsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight)  then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmWDProducts.tvSKUCostsNewSQFTCostPropertiesEditValueChanged(
  Sender: TObject);
var
  Edit: TcxCustomEdit;
  Value: String;
  View: TcxGridDBTableView;
  AnotherColumn: TcxGridColumn;
begin
  Edit := Sender as TcxCustomEdit;
  if VarIsNumericEx(Edit.EditValue) then
  begin
    Edit.PostEditValue; // To 'stick' the new value in the active cell

    Value := gasBinder.UserID;
    View := grdWDProducts.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('NewLoggedBy');
    View.DataController.SetEditValue(AnotherColumn.Index, Value, evsValue);

    Value := DateTimeToStr(Now);
    View := grdWDProducts.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('NewLoggedDate');
    View.DataController.SetEditValue(AnotherColumn.Index, Value, evsValue);

    Value := DateTimeToStr(edtNewEffectiveDate.Date);
    View := grdWDProducts.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('NewEffectiveDate');
    View.DataController.SetEditValue(AnotherColumn.Index, Value, evsValue);

    Value := edtNewCostComment.Text;
    View := grdWDProducts.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('NewComments');
    View.DataController.SetEditValue(AnotherColumn.Index, Value, evsValue);
  end;
end;

procedure TfrmWDProducts.tvSKUsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWDProducts.tvSKUsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  frmWDSKUDEF: TfrmWDSKUDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvSKUs.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvSKUs.DataController.GetValue(iRecordID, tvSKUsID.Index));
      frmWDSKUDEF := TfrmWDSKUDEF.Create(Self);
      try
        frmWDSKUDEF.SKUID := StrToIntDef(sID,0);
        frmWDSKUDEF.UserID := gasBinder.UserID;
        frmWDSKUDEF.ShowModal;
      finally
        frmWDSKUDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
  tvSKUs.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.tvSKUsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvSKUsBrochure) or (AItem = tvSKUsWebSite) then AAllow := True;
end;

procedure TfrmWDProducts.SaveNewCosts;
begin
  Screen.Cursor := crSQLWait;
  datSKUCosts.DisableControls;
  datSKUCosts.Filter := 'NewSQFTCost > 0';
  datSKUCosts.Filtered := True;
  datSKUCosts.First;

  while not datSKUCosts.eof do
  begin
    cmdCosts.ParamByName('SKUID').AsInteger := datSKUCosts.FieldByName('ID').AsInteger;
    cmdCosts.ParamByName('SQFTCost').AsCurrency := datSKUCosts.FieldByName('NewSQFTCost').AsCurrency;
    cmdCosts.ParamByName('EffectiveDate').AsDateTime := datSKUCosts.FieldByName('NewEffectiveDate').AsDateTime;
    cmdCosts.ParamByName('Comments').AsString := edtNewCostComment.Text;
    cmdCosts.ParamByName('UserID').AsString := gasBinder.UserID;
    cmdCosts.Execute();
    datSKUCosts.Next;
  end;
  datSKUCosts.Filtered := False;
  datSKUCosts.Filter := '';
  datSKUCosts.First;
  datSKUCosts.EnableControls;
  GetSKUCosts;
  edtNewEffectiveDate.Clear;
  edtNewCostComment.Clear;
  Screen.Cursor := crDefault;
end;

procedure TfrmWDProducts.ShowroomLocations1Click(Sender: TObject);
var
  frmWDShowroomLocations: TfrmWDShowroomLocations;
  iRecordID : integer;
  sProductID: String;
  FBookMark : TBookmark;
begin
  inherited;

  FBookMark := TcxGridDBTableView(grdWDProducts.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvSalesProducts.Controller.SelectedRecords[0].RecordIndex;
  sProductID := VarToStr(tvSalesProducts.DataController.GetValue(iRecordID, tvSalesProductsID.Index));

  frmWDShowroomLocations := TfrmWDShowroomLocations.Create(self);
  try
    frmWDShowroomLocations.ProductID := StrTointDef(sProductID,0);
    frmWDShowroomLocations.ShowModal;
  finally
    frmWDShowroomLocations.Release;
  end;
end;

function TfrmWDProducts.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

end.


