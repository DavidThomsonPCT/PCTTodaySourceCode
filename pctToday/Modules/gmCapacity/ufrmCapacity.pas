unit ufrmCapacity;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, upctsecureform, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit,
  cxCalendar, cxCurrencyEdit, ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, DateUtils, cxVariants, uGridOperations,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxScrollbarAnnotations, dxUIAClasses, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxBarBuiltInMenu, Vcl.AppEvnts;

type
  TfrmCapacity = class(TPCTSecureForm)
    gvCapacity: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvCapacityID: TcxGridDBColumn;
    gvCapacityCalendarDays: TcxGridDBColumn;
    gvCapacityWeekDays: TcxGridDBColumn;
    gvCapacityOfficeWorkdays: TcxGridDBColumn;
    gvCapacityMfg_Dollar: TcxGridDBColumn;
    gvCapacityMfg_Cap: TcxGridDBColumn;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvCapacityCalendarWeek: TcxGridDBColumn;
    gvCapacityCustom_Dollar: TcxGridDBColumn;
    gvCapacityPD_Dollar: TcxGridDBColumn;
    gvCapacityDifference: TcxGridDBColumn;
    gvCapacityCumulative: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    cxLookAndFeelController1: TcxLookAndFeelController;
    function VarNullToString(varValue: Variant):String;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvCapacityEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvCapacityDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvCapacityCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvCapacityCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

const
  // grouping constants
  cGroupByWeek    = 2;   

var
  frmCapacity: TfrmCapacity;

implementation

uses
  udmCapacity;

{$R *.dfm}

procedure TfrmCapacity.FormCreate(Sender: TObject);
begin
  FormRev := '1.2h';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmCapacity.FormShow(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Toolbar1.SetFocus;
  with dmCapacity.qryGrid do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Calendar_Capacity_Cumulative ORDER BY CalendarDays ');
    Open;
  end;

  with gvCapacity.DataController.Filter do
  begin
    Clear;
    gvCapacity.DataController.Filter.AddItem(Root,gvCapacityCalendarDays, foGreaterEqual, Today, 'Today');
    Active := True;
  end;
  SaveGridToRegistry(gvCapacity);
  Screen.Cursor := crDefault;
end;

procedure TfrmCapacity.gvCapacityCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCapacity.gvCapacityCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 2
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
end;

procedure TfrmCapacity.gvCapacityDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
  if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties)
    and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate)
      and (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
end;

procedure TfrmCapacity.gvCapacityEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem = gvCapacityMfg_Cap then AAllow := True else AAllow := False;
end;

function TfrmCapacity.VarNullToString(varValue: Variant):
String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
