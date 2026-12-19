unit ufrmVendorList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, cxTextEdit, cxHyperLinkEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Data.Win.ADODB, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  dxScrollbarAnnotations, Vcl.StdCtrls, cxButtons, ShellAPI, cxCalendar,
  cxCurrencyEdit, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxImageComboBox,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.DateUtils,
  System.Types, dxPScxDBEditorLnks, dxPSTextLnk, dxUIAClasses;

type
  TfrmVendorList = class(TPCTSecureForm)
    qryVendorProductLines: TADODataSet;
    dsVendorProductLines: TDataSource;
    pnlMain: TPanel;
    grdVendorList: TcxGrid;
    tvVendorProductLine: TcxGridDBTableView;
    tvVendorProductLineVendorID: TcxGridDBColumn;
    tvVendorProductLineCompanyName: TcxGridDBColumn;
    tvVendorProductLineStreetNumber: TcxGridDBColumn;
    tvVendorProductLineContact: TcxGridDBColumn;
    tvVendorProductLineStreetName: TcxGridDBColumn;
    tvVendorProductLineSuitePOBox: TcxGridDBColumn;
    tvVendorProductLineCity: TcxGridDBColumn;
    tvVendorProductLineState: TcxGridDBColumn;
    tvVendorProductLineZipCode: TcxGridDBColumn;
    tvVendorProductLineMainPhone: TcxGridDBColumn;
    tvVendorProductLineNextFollowUp: TcxGridDBColumn;
    tvVendorProductLineFollowUpComments: TcxGridDBColumn;
    tvVendorProductLineWebSite: TcxGridDBColumn;
    lvVendorProductLine: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton5: TToolButton;
    btnHelp: TcxButton;
    tvVendorProductLineTotalPOAmount: TcxGridDBColumn;
    tvVendorProductLineProductLine: TcxGridDBColumn;
    tvVendorProductLinePOMaterialAmount: TcxGridDBColumn;
    tvVendorProductLinePOLaborAmount: TcxGridDBColumn;
    lvVendors: TcxGridLevel;
    tvVendors: TcxGridDBTableView;
    qryVendors: TADODataSet;
    dsVendors: TDataSource;
    tvVendorsVendorID: TcxGridDBColumn;
    tvVendorsCompanyName: TcxGridDBColumn;
    tvVendorsStreetNumber: TcxGridDBColumn;
    tvVendorsStreetName: TcxGridDBColumn;
    tvVendorsSuitePOBox: TcxGridDBColumn;
    tvVendorsCity: TcxGridDBColumn;
    tvVendorsState: TcxGridDBColumn;
    tvVendorsZipCode: TcxGridDBColumn;
    tvVendorsMainPhone: TcxGridDBColumn;
    tvVendorsWebSite: TcxGridDBColumn;
    tvVendorsContact: TcxGridDBColumn;
    tvVendorsTotalPOAmount: TcxGridDBColumn;
    tvVendorsPOMaterialAmount: TcxGridDBColumn;
    tvVendorsPOLaborAmount: TcxGridDBColumn;
    tvVendorsProductLines: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvVendorProductLinePOType: TcxGridDBColumn;
    pmVendors: TPopupMenu;
    ShowPOs1: TMenuItem;
    btnFindAdd: TButton;
    pmVendorProductLines: TPopupMenu;
    ShowPOs2: TMenuItem;
    tvVendorsNextFollowUp: TcxGridDBColumn;
    tvVendorsFollowUpComments: TcxGridDBColumn;
    tvVendorsVendorType: TcxGridDBColumn;
    tvVendorsPOMaterialCount: TcxGridDBColumn;
    tvVendorsPOLaborCount: TcxGridDBColumn;
    tvVendorsTotalPOCount: TcxGridDBColumn;
    tvVendorProductLinePOMaterialCount: TcxGridDBColumn;
    tvVendorProductLinePOLaborCount: TcxGridDBColumn;
    tvVendorProductLineTotalPOCount: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvVendorsActivePOAmount: TcxGridDBColumn;
    tvVendorsActivePOCount: TcxGridDBColumn;
    tvVendorsCompletePOAmount: TcxGridDBColumn;
    tvVendorsCompletePOCount: TcxGridDBColumn;
    tvVendorsShowroomVendor: TcxGridDBColumn;
    tvVendorProductLineShowroom: TcxGridDBColumn;
    tvVendorsLoggedBy: TcxGridDBColumn;
    tvVendorsLoggedDate: TcxGridDBColumn;
    tvVendorsReason: TcxGridDBColumn;
    tvVendorProductLineLoggedBy: TcxGridDBColumn;
    tvVendorProductLineLoggedDate: TcxGridDBColumn;
    tvVendorProductLineReason: TcxGridDBColumn;
    tvVendorsStatus: TcxGridDBColumn;
    tvVendorProductLineStatus: TcxGridDBColumn;
    tvVendorsCreatedBy: TcxGridDBColumn;
    tvVendorsCreatedDate: TcxGridDBColumn;
    tvVendorProductLineCreatedBy: TcxGridDBColumn;
    tvVendorProductLineCreatedDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure tvVendorProductLineDblClick(Sender: TObject);
    procedure tvVendorProductLineEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvVendorProductLineCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnHelpClick(Sender: TObject);
    procedure tvVendorProductLineProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvVendorsDblClick(Sender: TObject);
    procedure grdVendorListActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure ShowPOs1Click(Sender: TObject);
    procedure ShowPOs2Click(Sender: TObject);
    procedure btnFindAddClick(Sender: TObject);
    procedure tvVendorsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvVendorProductLineMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure tvVendorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvVendorsNextFollowUpStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);

  private
    { Private declarations }
    TotalTime: Integer;
    StartTime: TDateTime;
  public
    { Public declarations }
  end;

var
  frmVendorList: TfrmVendorList;

implementation

uses uGasBinder, udmVendor, ufrmVendorDEF, ufrmVendorSpending, uGridOperations,
  ufrmPOSummary, ufrmBusinessSearch;

const
  HelpDir = '\\PCT-FS1\pcti$\Applications\pctToday\Help\';
{$R *.dfm}

procedure TfrmVendorList.btnFindAddClick(Sender: TObject);
var
  frmBusinessSearch : TfrmBusinessSearch;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmBusinessSearch := TfrmBusinessSearch.Create(self);
  try
    frmBusinessSearch.UserID := gasBinder.UserID;
    frmBusinessSearch.ShowModal;
  finally
    frmBusinessSearch.Release;
  end;
  btnRefresh.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmVendorList.btnHelpClick(Sender: TObject);
begin
  inherited;
  if FileExists(HelpDir+'How to add new PDS vendor.xlsm') then
    ShellExecute(Handle,'open', PChar(HelpDir+'How to add new PDS vendor.xlsm'), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmVendorList.FormCreate(Sender: TObject);
begin
  FormRev := '1.1s';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmVendorList.FormShow(Sender: TObject);
begin
  inherited;
//  btnHelp.Visible := FileExists(HelpDir+'How to add new PDS vendor.xlsm');

  qryVendors.Close;
  qryVendors.Open;

  tvVendors.DataController.Filter.BeginUpdate;
  try
    tvVendors.DataController.Filter.Root.Clear;
    tvVendors.DataController.Filter.Root.AddItem
          (tvVendorsStatus, foEqual,'Open','Open');
  finally
    tvVendors.DataController.Filter.Active := True;
    tvVendors.DataController.Filter.EndUpdate;
  end;

  tvVendorProductLine.DataController.Filter.BeginUpdate;
  try
    tvVendorProductLine.DataController.Filter.Root.Clear;
    tvVendorProductLine.DataController.Filter.Root.AddItem
          (tvVendorProductLineStatus, foEqual,'Open','Open');
  finally
    tvVendorProductLine.DataController.Filter.Active := True;
    tvVendorProductLine.DataController.Filter.EndUpdate;
  end;


  tvVendors.Controller.FocusedRowIndex := 0;
  SaveGridToRegistry(tvVendors);
  SaveGridToRegistry(tvVendorProductLine);
end;

procedure TfrmVendorList.grdVendorListActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if ALevel = lvVendors then
  begin
    StartTime := Now;
    if not(qryVendors.Active) then qryVendors.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  end
  else
  if ALevel = lvVendorProductLine then
  begin
    StartTime := Now;
    if not(qryVendorProductLines.Active) then qryVendorProductLines.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmVendorList.ShowPOs1Click(Sender: TObject);
var
  iRecordID : integer;
  sVendorID: String;
  frmPOSummary : TfrmPOSummary;
  FBookMark : TBookmark;
begin
  inherited;
  if tvVendors.Controller.SelectedRecordCount < 1 then exit;
  FBookMark := tvVendors.DataController.DataSet.BookMark;
  iRecordID := tvVendors.Controller.SelectedRecords[0].RecordIndex;
  sVendorID := VarToStr(tvVendors.DataController.GetValue(iRecordID, tvVendorsVendorID.Index));
  frmPOSummary := TfrmPOSummary.Create(Self);
  try
    frmPOSummary.VendorID := StrToIntDef(sVendorID,-1);
    frmPOSummary.ShowModal;
  finally
    qryVendorProductLines.Close;
    qryVendorProductLines.Open;
    frmPOSummary.Release;
  end;
  TcxGridDBTableView(grdVendorList.ActiveView).DataController.DataSet.BookMark := FBookMark;
  tvVendors.DataController.Search.Locate(tvVendorProductLineVendorID.Index, sVendorID);
  Screen.Cursor := crDefault;
end;

procedure TfrmVendorList.ShowPOs2Click(Sender: TObject);
var
  iRecordID : integer;
  sVendorID: String;
  frmPOSummary : TfrmPOSummary;
  FBookMark : TBookmark;
begin
  inherited;
  if tvVendorProductLine.Controller.SelectedRecordCount < 1 then exit;
  FBookMark := tvVendorProductLine.DataController.DataSet.BookMark;
  iRecordID := tvVendorProductLine.Controller.SelectedRecords[0].RecordIndex;
  sVendorID := VarToStr(tvVendorProductLine.DataController.GetValue(iRecordID, tvVendorProductLineVendorID.Index));
  frmPOSummary := TfrmPOSummary.Create(Self);
  try
    frmPOSummary.VendorID := StrToIntDef(sVendorID,-1);
    frmPOSummary.ShowModal;
  finally
    qryVendorProductLines.Close;
    qryVendorProductLines.Open;
    frmPOSummary.Release;
  end;
  TcxGridDBTableView(grdVendorList.ActiveView).DataController.DataSet.BookMark := FBookMark;
  tvVendorProductLine.DataController.Search.Locate(tvVendorProductLineVendorID.Index, sVendorID);
  Screen.Cursor := crDefault;
end;

procedure TfrmVendorList.tvVendorProductLineCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmVendorList.tvVendorProductLineDblClick(Sender: TObject);
var
  iRecordID : integer;
  sVendorID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmVendorDEF : TfrmVendorDEF;
  FBookMark : TBookmark;
begin
  inherited;
  if tvVendorProductLine.Controller.SelectedRecordCount < 1 then exit;

  FBookMark := TcxGridDBTableView(grdVendorList.ActiveView).DataController.DataSet.BookMark;
  Screen.Cursor := crSQLWait;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvVendorProductLine.Controller.SelectedRecords[0].RecordIndex;
      sVendorID := VarToStr(tvVendorProductLine.DataController.GetValue(iRecordID, tvVendorProductLineVendorID.Index));
      frmVendorDEF := TfrmVendorDEF.Create(Self);
      try
        frmVendorDEF.UserID := gasBinder.UserID;
        frmVendorDEF.VendorID := StrToIntDef(sVendorID,-1);
        frmVendorDEF.ShowModal;
      finally
        qryVendors.Close;
        qryVendors.Open;
        qryVendorProductLines.Close;
        qryVendorProductLines.Open;
        frmVendorDEF.Release;
      end;
      TcxGridDBTableView(grdVendorList.ActiveView).DataController.DataSet.BookMark := FBookMark;
      tvVendorProductLine.DataController.Search.Locate(tvVendorProductLineVendorID.Index, sVendorID);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmVendorList.tvVendorProductLineEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvVendorProductLineWebSite) then AAllow := True;
end;

procedure TfrmVendorList.tvVendorProductLineMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
begin
  inherited;
  if (Button = mbRight) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmVendorProductLines.Popup(APoint.X,Apoint.Y)
    end
  end;
end;

procedure TfrmVendorList.tvVendorProductLineProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := dmVendor.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := dmVendor.styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := dmVendor.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := dmVendor.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := dmVendor.styFloor;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := dmVendor.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := dmVendor.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := dmVendor.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := dmVendor.styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := dmVendor.styWindow;
end;

procedure TfrmVendorList.tvVendorsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sVendorID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmVendorDEF : TfrmVendorDEF;
  FBookMark : TBookmark;
begin
  inherited;
  if tvVendors.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  FBookMark := TcxGridDBTableView(grdVendorList.ActiveView).DataController.DataSet.BookMark;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvVendors.Controller.SelectedRecords[0].RecordIndex;
      sVendorID := VarToStr(tvVendors.DataController.GetValue(iRecordID, tvVendorsVendorID.Index));
      frmVendorDEF := TfrmVendorDEF.Create(Self);
      try
        frmVendorDEF.UserID := gasBinder.UserID;
        frmVendorDEF.VendorID := StrToIntDef(sVendorID,-1);
        frmVendorDEF.ShowModal;
      finally
        qryVendors.Close;
        qryVendors.Open;
        qryVendorProductLines.Close;
        qryVendorProductLines.Open;
        frmVendorDEF.Release;
      end;
      TcxGridDBTableView(grdVendorList.ActiveView).DataController.DataSet.BookMark := FBookMark;
      tvVendors.DataController.Search.Locate(tvVendorsVendorID.Index, sVendorID);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmVendorList.tvVendorsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvVendorsWebSite) then AAllow := True;
end;

procedure TfrmVendorList.tvVendorsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
begin
  inherited;
  if (Button = mbRight) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmVendors.Popup(APoint.X,Apoint.Y)
    end
  end;
end;

procedure TfrmVendorList.tvVendorsNextFollowUpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  FollowUpDate: String;
  dtToday, dtFollowUpDate: String;
begin
  inherited;
  FollowUpDate := VarToStr(ARecord.Values[Aitem.Index]);

  if Length(FollowUpDate) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtFollowUpDate := FormatDateTime('yyyymmdd',StrToDate(FollowUpDate));
  if dtFollowUpDate < dtToday then aStyle := dmVendor.styRed;
end;

end.
