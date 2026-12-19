unit ufrmHardwareProducts;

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
  System.Types, dxUIAClasses, cxHyperLinkEdit, cxContainer, dxCore, cxButtons,
  cxMaskEdit, cxDropDownEdit, System.Actions, Vcl.ActnList, cxDataUtils,
  System.UITypes, cxGridBandedTableView, cxGridDBBandedTableView;
type
  TfrmHardwareProducts = class(TPCTSecureForm)
    tvProducts: TcxGridDBTableView;
    lvProducts: TcxGridLevel;
    grdHardware: TcxGrid;
    dsProducts: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryProducts: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    HardwareTypes1: TMenuItem;
    Finishies1: TMenuItem;
    ToolButton4: TToolButton;
    btnNewProduct: TToolButton;
    tvProductsProductID: TcxGridDBColumn;
    tvProductsProductName: TcxGridDBColumn;
    qrySKUs: TFDQuery;
    dsSKUs: TDataSource;

    lvSKUs: TcxGridLevel;
    tvSKUs: TcxGridDBTableView;

    tvSKUsID: TcxGridDBColumn;
    tvSKUsProductID: TcxGridDBColumn;
    tvSKUsVendorID: TcxGridDBColumn;
    tvSKUsProductFinishID: TcxGridDBColumn;
    tvSKUsProductChoiceID: TcxGridDBColumn;
    tvSKUsDiscontinuedDate: TcxGridDBColumn;
    tvSKUsDiscontinuedBy: TcxGridDBColumn;
    tvSKUsDiscontinuedReasonID: TcxGridDBColumn;
    tvSKUsLoggedBy: TcxGridDBColumn;
    tvSKUsLoggedDate: TcxGridDBColumn;
    tvSKUsFinish: TcxGridDBColumn;
    tvSKUsCenterToCenter: TcxGridDBColumn;
    tvSKUsOverAll: TcxGridDBColumn;
    tvSKUsHardwareType: TcxGridDBColumn;
    tvSKUsProductName: TcxGridDBColumn;
    tvSKUsVendor: TcxGridDBColumn;
    tvSKUsPartNumber: TcxGridDBColumn;
    tvSKUsCost: TcxGridDBColumn;

    tvProductsVendorID: TcxGridDBColumn;
    tvProductsProductDescription: TcxGridDBColumn;
    tvProductsWebSite: TcxGridDBColumn;
    tvProductsDiscontinuedDate: TcxGridDBColumn;
    tvProductsDiscontinuedBy: TcxGridDBColumn;
    tvProductsDiscontinuedReasonID: TcxGridDBColumn;
    tvProductsPulls: TcxGridDBColumn;
    tvProductsKnobs: TcxGridDBColumn;
    tvProductsTabPulls: TcxGridDBColumn;
    tvProductsNoOfFinishes: TcxGridDBColumn;
    tvProductsMinCenterToCenter: TcxGridDBColumn;
    tvProductsMaxCenterToCenter: TcxGridDBColumn;
    tvProductsNoOfSKUs: TcxGridDBColumn;
    tvProductsNoOfSizes: TcxGridDBColumn;
    tvProductsVendor: TcxGridDBColumn;
    tvProductsAppliancePulls: TcxGridDBColumn;
    lvSKUCosts: TcxGridLevel;
    tvSKUCosts: TcxGridDBTableView;
    tvSKUCostsID: TcxGridDBColumn;
    tvSKUCostsProductID: TcxGridDBColumn;
    tvSKUCostsProductName: TcxGridDBColumn;
    tvSKUCostsProductDescription: TcxGridDBColumn;
    tvSKUCostsVendorID: TcxGridDBColumn;
    tvSKUCostsVendor: TcxGridDBColumn;
    tvSKUCostsCost: TcxGridDBColumn;
    tvSKUCostsEffectiveDate: TcxGridDBColumn;
    tvSKUCostsLoggedBy: TcxGridDBColumn;
    tvSKUCostsLoggedDate: TcxGridDBColumn;
    tvSKUCostsComments: TcxGridDBColumn;
    tvSKUCostsNewCost: TcxGridDBColumn;
    tvSKUCostsNewEffectiveDate: TcxGridDBColumn;
    tvSKUCostsNewLoggedBy: TcxGridDBColumn;
    tvSKUCostsNewLoggedDate: TcxGridDBColumn;
    tvSKUCostsNewComments: TcxGridDBColumn;
    datSKUCosts: TFDQuery;
    datSKUCostsNewCost: TCurrencyField;
    datSKUCostsNewEffectiveDate: TDateTimeField;
    datSKUCostsNewLoggedBy: TStringField;
    datSKUCostsNewLoggedDate: TDateTimeField;
    datSKUCostsNewComments: TStringField;
    dsSKUCosts: TDataSource;
    datSKUCostsID: TFDAutoIncField;
    datSKUCostsProductID: TIntegerField;
    datSKUCostsProductName: TStringField;
    datSKUCostsProductDescription: TStringField;
    datSKUCostsVendorID: TIntegerField;
    datSKUCostsVendor: TStringField;
    datSKUCostsCost: TCurrencyField;
    datSKUCostsEffectiveDate: TSQLTimeStampField;
    datSKUCostsLoggedBy: TWideStringField;
    datSKUCostsLoggedDate: TSQLTimeStampField;
    datSKUCostsComments: TStringField;
    pnlNewCost: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    btnCopyCosts: TButton;
    edtNewEffectiveDate: TcxDateEdit;
    edtNewCostComment: TcxTextEdit;
    btnNewCostPost: TcxButton;
    btnCancel: TcxButton;
    cmdCosts: TFDCommand;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    N1: TMenuItem;
    Clear1: TMenuItem;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acCopy: TAction;
    imgLstSortGlyphs: TcxImageList;
    btvSKUs: TcxGridDBBandedTableView;

    btvSKUsID: TcxGridDBBandedColumn;
    btvSKUsProductID: TcxGridDBBandedColumn;
    btvSKUsVendorID: TcxGridDBBandedColumn;
    btvSKUsProductFinishID: TcxGridDBBandedColumn;
    btvSKUsProductChoiceID: TcxGridDBBandedColumn;
    btvSKUsDiscontinuedDate: TcxGridDBBandedColumn;
    btvSKUsDiscontinuedBy: TcxGridDBBandedColumn;
    btvSKUsDiscontinuedReasonID: TcxGridDBBandedColumn;
    btvSKUsLoggedBy: TcxGridDBBandedColumn;
    btvSKUsLoggedDate: TcxGridDBBandedColumn;
    btvSKUsPartNumber: TcxGridDBBandedColumn;
    btvSKUsFinish: TcxGridDBBandedColumn;
    btvSKUsCenterToCenter: TcxGridDBBandedColumn;
    btvSKUsOverAll: TcxGridDBBandedColumn;
    btvSKUsHardwareType: TcxGridDBBandedColumn;
    btvSKUsProductName: TcxGridDBBandedColumn;
    btvSKUsVendor: TcxGridDBBandedColumn;
    btvSKUsCost: TcxGridDBBandedColumn;
    tvSKUCostsPartNumber: TcxGridDBColumn;
    datSKUCostsPartNumber: TStringField;

    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvProductsDblClick(Sender: TObject);
    procedure tvProductsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure HardwareTypes1Click(Sender: TObject);
    procedure Finishies1Click(Sender: TObject);
    procedure grdHardwareActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure btnNewProductClick(Sender: TObject);
    procedure tvSKUsDblClick(Sender: TObject);
    procedure tvSKUCostsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvSKUCostsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvSKUCostsDblClick(Sender: TObject);
    procedure tvSKUCostsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSKUCostsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acCopyExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure tvSKUCostsNewCostPropertiesEditValueChanged(Sender: TObject);
    procedure btnCopyCostsClick(Sender: TObject);
  private
    HitColumn: Integer;
    procedure GetProductData;
    procedure GetSKUData;
    procedure GetSKUCostData;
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
  frmHardwareProducts: TfrmHardwareProducts;

implementation

uses uGasBinder, uGridOperations, udmHardwareProducts, ufrmHardwareTypes,
  ufrmHardwareFinishes, ufrmHardwareProductDEF, ufrmCreateSKUs, ufrmSKUDEF;

{$R *.dfm}

procedure TfrmHardwareProducts.acCancelExecute(Sender: TObject);
begin
  inherited;
  GetSKUCostData;
  edtNewEffectiveDate.Clear;
  edtNewCostComment.Clear;
  tvSKUCosts.DataController.Groups.FullExpand;
end;

procedure TfrmHardwareProducts.acCopyExecute(Sender: TObject);
begin
  inherited;
  CopyOldCostsToNew;
end;

procedure TfrmHardwareProducts.acSaveExecute(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Are you sure you want to update SKU Costs?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if datSKUCosts.State in [dsEdit, dsInsert] then datSKUCosts.Post;
    SaveNewCosts;
    tvSKUCosts.DataController.Groups.FullExpand;
    GetSKUData;
  end;
end;

procedure TfrmHardwareProducts.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    datSKUCosts.Active and ((datSKUCosts.State in [dsEdit, dsInsert]) or (datSKUCosts.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acCopy.Enabled := (Length(edtNewEffectiveDate.Text) > 0) and (Length(edtNewCostComment.Text) > 0);
end;

procedure TfrmHardwareProducts.btnCopyCostsClick(Sender: TObject);
begin
  inherited;
  CopyOldCostsToNew;
end;

procedure TfrmHardwareProducts.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdHardware, False, True, True, 'xls');
  end;
end;

procedure TfrmHardwareProducts.btnNewProductClick(Sender: TObject);
var
  frmHardwareProductDEF: TfrmHardwareProductDEF;
begin
  inherited;
  frmHardwareProductDEF := TfrmHardwareProductDEF.Create(self);
  try
    frmHardwareProductDEF.ProductID  := 0;
    frmHardwareProductDEF.UserID := gasBinder.UserID;
    frmHardwareProductDEF.ShowModal;
  finally
    frmHardwareProductDEF.Release;
  end;
end;

procedure TfrmHardwareProducts.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdHardware.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmHardwareProducts.CopyOldCostsToNew;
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
        if not(datSKUCosts.FieldByName('Cost').IsNull) then
        begin
          datSKUCosts.Edit;
          datSKUCosts.FieldByName('NewCost').AsCurrency := datSKUCosts.FieldByName('Cost').AsCurrency;
          datSKUCosts.Post;
        end;
      end;
    end;
  end;
end;

function TfrmHardwareProducts.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmHardwareProducts.Finishies1Click(Sender: TObject);
var
  frmHardwareFinishes: TfrmHardwareFinishes;
begin
  inherited;
  frmHardwareFinishes := TfrmHardwareFinishes.Create(Self);
  try
    frmHardwareFinishes.ShowModal;
  finally
    frmHardwareFinishes.Release;
  end;
end;

procedure TfrmHardwareProducts.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmHardwareProducts.FormShow(Sender: TObject);
begin
  inherited;

  tvProducts.DataController.Filter.BeginUpdate;
  try
    tvProducts.DataController.Filter.Root.Clear;
    tvProducts.DataController.Filter.Root.AddItem(tvProductsDiscontinuedDate, foLike, '', 'blank');
  finally
    tvProducts.DataController.Filter.Active := True;
    tvProducts.DataController.Filter.EndUpdate;
  end;

  tvSKUs.DataController.Filter.BeginUpdate;
  try
    tvSKUs.DataController.Filter.Root.Clear;
    tvSKUs.DataController.Filter.Root.AddItem(tvSKUsDiscontinuedDate, foLike, '', 'blank');
  finally
    tvSKUs.DataController.Filter.Active := True;
    tvSKUs.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvProducts);
  SaveGridToRegistry(tvSKUs);
  SaveGridToRegistry(tvSKUCosts);

  GetProductData;
  GetSKUData;
  GetSKUCostData;
end;

function TfrmHardwareProducts.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmHardwareProducts.GetProductData;
begin
  qryProducts.Close;
  qryProducts.Open;
  tvProducts.DataController.Groups.FullExpand;
end;

procedure TfrmHardwareProducts.GetSKUCostData;
begin
  datSKUCosts.Close;
  datSKUCosts.Open();
  tvSKUCosts.DataController.Groups.FullExpand;
end;

procedure TfrmHardwareProducts.GetSKUData;
begin
  qrySKUs.Close;
  qrySKUs.Open();
  tvSKUs.DataController.Groups.FullExpand;
end;

procedure TfrmHardwareProducts.grdHardwareActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  inherited;
  btnNewProduct.Visible := ALevel = lvProducts;
  pnlNewCost.Visible := ALevel = lvSKUCosts;
end;

procedure TfrmHardwareProducts.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdHardware.ActiveLevel.GridView);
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

procedure TfrmHardwareProducts.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdHardware.ActiveLevel.GridView);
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

procedure TfrmHardwareProducts.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdHardware.ActiveLevel.GridView);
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

procedure TfrmHardwareProducts.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdHardware.ActiveLevel.GridView);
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

procedure TfrmHardwareProducts.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdHardware.ActiveLevel.GridView);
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

procedure TfrmHardwareProducts.HardwareTypes1Click(Sender: TObject);
var
  frmHardwareTypes: TfrmHardwareTypes;
begin
  inherited;
  frmHardwareTypes := TfrmHardwareTypes.Create(Self);
  try
    frmHardwareTypes.ShowModal;
  finally
    frmHardwareTypes.Release;
  end;
end;

procedure TfrmHardwareProducts.SaveNewCosts;
begin
  Screen.Cursor := crSQLWait;
  datSKUCosts.DisableControls;
  datSKUCosts.Filter := 'NewCost > 0';
  datSKUCosts.Filtered := True;
  datSKUCosts.First;

  while not datSKUCosts.eof do
  begin
    cmdCosts.ParamByName('SKUID').AsInteger := datSKUCosts.FieldByName('ID').AsInteger;
    cmdCosts.ParamByName('Cost').AsCurrency := datSKUCosts.FieldByName('NewCost').AsCurrency;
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
  GetSKUCostData;
  edtNewEffectiveDate.Clear;
  edtNewCostComment.Clear;
  Screen.Cursor := crDefault;
end;

function TfrmHardwareProducts.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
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

procedure TfrmHardwareProducts.tvProductsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmHardwareProducts.tvProductsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmHardwareProductDEF : TfrmHardwareProductDEF;
begin
  inherited;
  if tvProducts.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvProducts.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvProducts.DataController.GetValue(iRecordID, tvProductsProductID.Index));
//
  frmHardwareProductDEF := TfrmHardwareProductDEF.Create(self);
  try
    frmHardwareProductDEF.ProductID := StrToIntDef(sID,0);
    frmHardwareProductDEF.UserID := gasBinder.UserID;
    frmHardwareProductDEF.ShowModal;
  finally
    frmHardwareProductDEF.Release;
    GetProductData;
    GetSKUData;
    GetSKUCostData;
  end;
end;

procedure TfrmHardwareProducts.tvProductsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvProductsWebSite then AAllow := True;
end;

procedure TfrmHardwareProducts.tvSKUCostsCustomDrawGroupCell(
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

procedure TfrmHardwareProducts.tvSKUCostsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdHardware.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmHardwareProducts.tvSKUCostsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sProductID, sSKUID: String;
  frmSKUDEF : TfrmSKUDEF;
begin
  inherited;
  if tvSKUCosts.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvSKUCosts.Controller.SelectedRecords[0].RecordIndex;
  sProductID := VarToStr(tvSKUCosts.DataController.GetValue(iRecordID, tvSKUCostsProductID.Index));
  sSKUID := VarToStr(tvSKUCosts.DataController.GetValue(iRecordID, tvSKUCostsID.Index));

  frmSKUDEF := TfrmSKUDEF.Create(self);
  try
    frmSKUDEF.ProductID := StrToIntDef(sProductID,0);
    frmSKUDEF.SKUID := StrToIntDef(sSKUID,0);
    frmSKUDEF.UserID := gasBinder.UserID;
    frmSKUDEF.ShowModal;
  finally
    frmSKUDEF.Release;
    GetProductData;
    GetSKUData;
    GetSKUCostData;
  end;
end;

procedure TfrmHardwareProducts.tvSKUCostsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if acCopy.Enabled then
  begin
    if (AItem = tvSKUCostsNewCost) or (AItem = tvSKUCostsNewEffectiveDate) then AAllow := True;
  end;
end;

procedure TfrmHardwareProducts.tvSKUCostsMouseDown(Sender: TObject;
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

procedure TfrmHardwareProducts.tvSKUCostsNewCostPropertiesEditValueChanged(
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
    View := grdHardware.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('NewLoggedBy');
    View.DataController.SetEditValue(AnotherColumn.Index, Value, evsValue);

    Value := DateTimeToStr(Now);
    View := grdHardware.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('NewLoggedDate');
    View.DataController.SetEditValue(AnotherColumn.Index, Value, evsValue);

    Value := DateTimeToStr(edtNewEffectiveDate.Date);
    View := grdHardware.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('NewEffectiveDate');
    View.DataController.SetEditValue(AnotherColumn.Index, Value, evsValue);

    Value := edtNewCostComment.Text;
    View := grdHardware.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('NewComments');
    View.DataController.SetEditValue(AnotherColumn.Index, Value, evsValue);
  end;
end;

procedure TfrmHardwareProducts.tvSKUsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sProductID, sSKUID: String;
  frmSKUDEF : TfrmSKUDEF;
begin
  inherited;
  if tvSKUs.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvSKUs.Controller.SelectedRecords[0].RecordIndex;
  sProductID := VarToStr(tvSKUs.DataController.GetValue(iRecordID, tvSKUsProductID.Index));
  sSKUID := VarToStr(tvSKUs.DataController.GetValue(iRecordID, tvSKUsID.Index));

  frmSKUDEF := TfrmSKUDEF.Create(self);
  try
    frmSKUDEF.ProductID := StrToIntDef(sProductID,0);
    frmSKUDEF.SKUID := StrToIntDef(sSKUID,0);
    frmSKUDEF.UserID := gasBinder.UserID;
    frmSKUDEF.ShowModal;
  finally
    frmSKUDEF.Release;
    GetProductData;
    GetSKUData;
    GetSKUCostData;
  end;
end;

end.


