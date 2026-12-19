unit uFrameLostJobs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, udmLeads, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxCustomData, cxGraphics, Menus,
  ImgList, cxStyles, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCalendar, cxCurrencyEdit, dxSkinsCore, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.Types,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.ImageList,
  cxImageList, dxScrollbarAnnotations, dxBarBuiltInMenu;

type
  TframeLostJobs = class(TFrame)
    grdLostJobs: TcxGrid;
    grdLostJobsDBTableViewLostJobHistory: TcxGridDBTableView;
    grdLostJobsDBTableViewLostJobHistoryJobNum: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryPart: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidtype: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryContractor: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryJob_Name: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryJob_Location: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorystreetadress: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryteam: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorySales_Initial: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorySite_Ready_Date: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorystage: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorynextfollowupdate: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidlogtype: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryNumber_Of_Units: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryLFbid: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidsubmitted: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidamount: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryrevisedbid: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryrevisedbidamount: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidresult: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidresultdate: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryawardedto: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryawardreason: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorycomments: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorysaleslogclosed: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryloggedin: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorySales_Class: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryBuyer: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryOwner: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorypm: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryshowroommeeting: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybiddrawn: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorytrailclose: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybiddate: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidcomp: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidclosed: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidstarted: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidinitials: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorylfby: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorydrawnby: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryestlf: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidcomments: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryestbidamount: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistorybidreview: TcxGridDBColumn;
    grdLostJobsDBTableViewLostJobHistoryID: TcxGridDBColumn;
    grdLostJobsLevel1: TcxGridLevel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    popChangeSortingFormat: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    CopyColumn1: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    procedure grdLostJobsDBTableViewLostJobHistoryDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure grdLostJobsDBTableViewLostJobHistoryCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure CopyColumn1Click(Sender: TObject);
    procedure grdLostJobsDBTableViewLostJobHistoryMouseDown(
      Sender: TObject; Button: TMouseButton; Shift: TShiftState; X,
      Y: Integer);
  private
    { Private declarations }
    HitColumn: Integer;
  public
    { Public declarations }
  end;

implementation

uses
  uGridComparisons;

{$R *.dfm}

procedure TframeLostJobs.grdLostJobsDBTableViewLostJobHistoryDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  iCompare: Integer;
begin
  inherited;
  if grdLostJobsDBTableViewLostJobHistory.Columns[AItemIndex].Tag = 1 then
    CompareGridDatesByWeek(grdLostJobsDBTableViewLostJobHistory, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare)
  else if grdLostJobsDBTableViewLostJobHistory.Columns[AItemIndex].Tag = 2 then
    CompareGridDatesByMonth(grdLostJobsDBTableViewLostJobHistory, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare)
  else if grdLostJobsDBTableViewLostJobHistory.Columns[AItemIndex].Tag = 3 then
    CompareGridDatesByYear(grdLostJobsDBTableViewLostJobHistory, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare)
  else
    CompareGridNullToBottom(grdLostJobsDBTableViewLostJobHistory, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare);

  Compare:= iCompare;
end;

procedure TframeLostJobs.grdLostJobsDBTableViewLostJobHistoryCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
begin
  CustomCompareCustomDrawGroupCell(Sender, ACanvas, AViewInfo, ADone);
end;

procedure TframeLostJobs.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLostJobsLevel1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstSortGlyphs.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
  //btnRefreshGrid.Click;
  CurrentView.DataController.DataSet.Refresh;
  FreeAndNil(Abmp);
end;

procedure TframeLostJobs.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLostJobsLevel1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 1;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstSortGlyphs.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
  CurrentView.DataController.DataSet.Refresh;
  FreeAndNil(Abmp);
end;

procedure TframeLostJobs.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLostJobsLevel1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 2;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstSortGlyphs.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
  CurrentView.DataController.DataSet.Refresh;
  FreeAndNil(Abmp);
end;

procedure TframeLostJobs.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLostJobsLevel1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 3;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstSortGlyphs.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
  CurrentView.DataController.DataSet.Refresh;
  FreeAndNil(Abmp);
end;

procedure TframeLostJobs.CopyColumn1Click(Sender: TObject);
var
  NewColumn: TcxGridDBColumn;
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdLostJobsLevel1.GridView);
  //iColumnCounter:= cxGrid1DBTableView1.ItemCount;
  NewColumn:= CurrentView.CreateColumn;
  // iColumnCounter:= cxGrid1DBTableView1.ItemCount;
  //iColumnCounter:= cxGrid1DBTableView1.ColumnCount; //DEBUG
  NewColumn.Caption:= 'Copy of ' + CurrentView.Columns[HitColumn].Caption;
  NewColumn.DataBinding.FieldName:= CurrentView.Columns[HitColumn].DataBinding.FieldName;
  NewColumn.DataBinding.ValueType:= CurrentView.Columns[HitColumn].DataBinding.ValueType;
  //NewColumn.Properties:= cxGrid1DBTableView1.Columns[HitColumn].GetProperties;
  NewColumn.PropertiesClass:= CurrentView.Columns[HitColumn].PropertiesClass;
  NewColumn.Properties.Update(CurrentView.Columns[HitColumn].GetProperties);
end;

procedure TframeLostJobs.grdLostJobsDBTableViewLostJobHistoryMouseDown(
  Sender: TObject; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;

begin
  inherited;
  if (Button = mbRight) And (ssCtrl in Shift) then begin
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
        popChangeSortingFormat.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

end.
