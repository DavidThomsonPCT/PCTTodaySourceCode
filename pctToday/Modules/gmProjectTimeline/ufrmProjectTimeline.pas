unit ufrmProjectTimeline;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvCreateProcess, dxUIAClasses;

type
  TfrmProjectTimeline = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvProjectTimeline: TcxGridDBTableView;
    lvProjectTimeline: TcxGridLevel;
    grdProjectTimeline: TcxGrid;
    dsTimelines: TDataSource;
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
    qryTimelines: TFDQuery;
    tvProjectTimelineID: TcxGridDBColumn;
    tvProjectTimelineBuilderID: TcxGridDBColumn;
    tvProjectTimelineName: TcxGridDBColumn;
    tvProjectTimelineProjectName: TcxGridDBColumn;
    tvProjectTimelineProductLine: TcxGridDBColumn;
    tvProjectTimelineMaterialDelivery: TcxGridDBColumn;
    tvProjectTimelineInstallStart: TcxGridDBColumn;
    tvProjectTimelineInstallComplete: TcxGridDBColumn;
    tvProjectTimelineProjectType: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    ToolButton2: TToolButton;
    btnExpandAll: TPCTExpandAll;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Projects1: TMenuItem;
    tvProjectTimelineJobCount: TcxGridDBColumn;
    Reports1: TMenuItem;
    AppliancePL1: TMenuItem;
    SolidSurfacePL1: TMenuItem;
    FlooringPL1: TMenuItem;
    WindowCoveringPL1: TMenuItem;
    DesignServicesPL1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    tvProjectTimelineMaterialReceived: TcxGridDBColumn;
    ConstructionStatus1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvProjectTimelineEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProjectTimelineCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvProjectTimelineProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure Projects1Click(Sender: TObject);
    procedure tvProjectTimelineCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure AppliancePL1Click(Sender: TObject);
    procedure ConstructionStatus1Click(Sender: TObject);

  private
    { Private declarations }
    procedure GetTimelineData;
    procedure LaunchReports(const sFile: string);
  public
    { Public declarations }
  end;

var
  frmProjectTimeline: TfrmProjectTimeline;

implementation

uses uGasBinder, udmProjectTimeline, ufrmProjectTimelineDEF, uGridOperations,
  ufrmProjects, ufrmProjectJobList, ufrmProgress, ufrmConstructionStatus;

{$R *.dfm}

procedure TfrmProjectTimeline.AppliancePL1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmAppliancePLReport.exe');
end;

procedure TfrmProjectTimeline.ConstructionStatus1Click(Sender: TObject);
var
  frmConstructionStatus: TfrmConstructionStatus;
begin
  inherited;
  frmConstructionStatus := TfrmConstructionStatus.Create(self);
  try
    frmConstructionStatus.ShowModal;
  finally
    frmConstructionStatus.Release;
  end;
end;

procedure TfrmProjectTimeline.FormCreate(Sender: TObject);
begin
  FormRev := '1.0f';
  inherited;
end;

procedure TfrmProjectTimeline.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvProjectTimeline);
  GetTimelineData;
  btnExpandAll.Click;
end;

procedure TfrmProjectTimeline.GetTimelineData;
begin
  qryTimelines.Close;
  qryTimelines.Open;
end;

procedure TfrmProjectTimeline.LaunchReports(const sFile: string);
begin

end;

procedure TfrmProjectTimeline.Projects1Click(Sender: TObject);
var
  frmProjects: TfrmProjects;
begin
  inherited;
  frmProjects := TfrmProjects.Create(Self);
  try
    frmProjects.UserID := gasBinder.UserID;
    frmProjects.ShowModal;
  finally
    frmProjects.Release;
    GetTimelineData;
    btnExpandAll.Click;
  end;
end;

procedure TfrmProjectTimeline.tvProjectTimelineCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmProjectJobList: TfrmProjectJobList;
  frmProjectTimelineDEF: TfrmProjectTimelineDEF;
  sProjectID: String;
begin
  inherited;
  if tvProjectTimeline.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvProjectTimeline.Controller.SelectedRecords[0].RecordIndex;
  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if not(VarIsNull(tvProjectTimeline.DataController.GetValue(iRecordID, tvProjectTimelineID.Index))) then
      begin
        sProjectID := tvProjectTimeline.DataController.GetValue(iRecordID, tvProjectTimelineID.Index);
        if AColumn.DataBinding.FieldName = 'JobCount' then
        begin
          frmProjectJobList := TfrmProjectJobList.Create(self);
          try
            frmProjectJobList.ProjectID := StrToIntDef(sProjectID,0);
            frmProjectJobList.ShowModal;
          finally
            frmProjectJobList.Release;
          end;
        end
        else
        begin
          frmProjectTimelineDEF := TfrmProjectTimelineDEF.Create(self);
          try
            frmProjectTimelineDEF.ProjectID := StrToIntDef(sProjectID,0);
            frmProjectTimelineDEF.UserID := gasBinder.UserID;
            frmProjectTimelineDEF.ShowModal;
          finally
            frmProjectTimelineDEF.Release;
            GetTimelineData;
            btnExpandAll.Click;
          end;
        end;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProjectTimeline.tvProjectTimelineCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjectTimeline.tvProjectTimelineEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmProjectTimeline.tvProjectTimelineProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

end.




