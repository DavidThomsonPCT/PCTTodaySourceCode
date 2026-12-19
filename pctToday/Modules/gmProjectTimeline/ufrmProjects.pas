unit ufrmProjects;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxTextEdit, cxCurrencyEdit, Vcl.StdCtrls, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  Vcl.Menus, System.UITypes, dxPScxDBEditorLnks, dxPSTextLnk, cxCalendar,
  cxHyperLinkEdit, dxUIAClasses, PCTExpandAll, PCTCollapseAll;

type
  TfrmProjects = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    qryProjects: TFDQuery;
    dsProjects: TDataSource;
    grdProjects: TcxGrid;
    tvProjects: TcxGridDBTableView;
    tvProjectsID: TcxGridDBColumn;
    tvProjectsBuilderID: TcxGridDBColumn;
    tvProjectsBuilderName: TcxGridDBColumn;
    tvProjectsProjectName: TcxGridDBColumn;
    lvProjects: TcxGridLevel;
    tvProjectsProjectTaskCount: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvProjectsProjectType: TcxGridDBColumn;
    tvProjectsJobCount: TcxGridDBColumn;
    pmDeleteProject: TPopupMenu;
    DeleteProject1: TMenuItem;
    cmdDeleteProject: TFDCommand;
    tvProjectsStatus: TcxGridDBColumn;
    tvProjectsStatusLoggedDate: TcxGridDBColumn;
    tvProjectsStatusLoggedBy: TcxGridDBColumn;
    tvProjectsFieldMeasureWeeks: TcxGridDBColumn;
    tvProjectsSelectionCutOffWeeks: TcxGridDBColumn;
    tvProjectsDeliveryConfirmedWeeks: TcxGridDBColumn;
    tvProjectsFieldMeasureRequired: TcxGridDBColumn;
    tvProjectsSelectionHoldWeeks: TcxGridDBColumn;
    tvProjectsSheetRockHoldWeeks: TcxGridDBColumn;
    tvProjectsFramingHoldWeeks: TcxGridDBColumn;
    tvProjectsFieldMeasureDay: TcxGridDBColumn;
    tvProjectsFieldMeasureRange: TcxGridDBColumn;
    tvProjectsJobsNotShippedCount: TcxGridDBColumn;
    tvProjectsLocation: TcxGridDBColumn;
    tvProjectsPlanCount: TcxGridDBColumn;
    tvProjectsLatestAmendment: TcxGridDBColumn;
    tvProjectsProjectFolderLink: TcxGridDBColumn;
    tvProjectsMarketingName: TcxGridDBColumn;
    tvProjectsCustomerCutOffWeeks: TcxGridDBColumn;
    tvProjectsJobNum: TcxGridDBColumn;
    tvProjectsAssignedJobsCount: TcxGridDBColumn;
    tvProjectsStage: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    procedure tvProjectsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvProjectsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvProjectsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure DeleteProject1Click(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProjects: TfrmProjects;

implementation

{$R *.dfm}

uses udmProjectTimeline, ufrmProjectScheduleDEF, ufrmProjectJobList, uGridOperations;

procedure TfrmProjects.DeleteProject1Click(Sender: TObject);
var
  iRecordID : Integer;
  sProjectID: String;
begin
  if tvProjects.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvProjects.Controller.SelectedRecords[0].RecordIndex;

  if (MessageDlg('This will delete all the Timelines.'+#13+#10+
    'Are you sure you want to delete this Project?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
     sProjectID := VarToStr(tvProjects.DataController.GetValue(iRecordID, tvProjectsID.Index));
    cmdDeleteProject.ParamByName('ProjectID').AsInteger := StrToIntDef(sProjectID,0);
    cmdDeleteProject.Execute();
    MessageDlg('Project Deleted.', mtConfirmation, [mbOK], 0);
    qryProjects.Close;
    qryProjects.Open();
  end;
end;

procedure TfrmProjects.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  tvProjects.DataController.Filter.BeginUpdate;
  try
    tvProjects.DataController.Filter.Root.Clear;
    AItemList := tvProjects.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvProjectsStage, foNotEqual, '6 - Project Complete', '6 - Project Complete');

    AItemList := tvProjects.DataController.Filter.Root.AddItemList(fboAnd);
    AItemList.AddItem(tvProjectsProjectType, foEqual, 'Prod.','Prod.');
  finally
    tvProjects.DataController.Filter.Active := True;
    tvProjects.DataController.Filter.EndUpdate;
  end;

  SaveGridtoRegistry(tvProjects);
  qryProjects.Close;
  qryProjects.Open();

  btnExpandAll.Click;
end;

procedure TfrmProjects.tvProjectsCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmProjectJobList: TfrmProjectJobList;
  sProjectID: String;
  frmProjectScheduleDEF : TfrmProjectScheduleDEF;
begin
  inherited;
  if tvProjects.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvProjects.Controller.SelectedRecords[0].RecordIndex;
  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if not(VarIsNull(tvProjects.DataController.GetValue(iRecordID, tvProjectsID.Index))) then
      begin
        sProjectID := VarToStr(tvProjects.DataController.GetValue(iRecordID, tvProjectsID.Index));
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
          frmProjectScheduleDEF := TfrmProjectScheduleDEF.Create(self);
          try
            frmProjectScheduleDEF.ProjectID := StrToIntDef(sProjectID,0);
            frmProjectScheduleDEF.UserID := FUserID;
            frmProjectScheduleDEF.ShowModal;
          finally
            frmProjectScheduleDEF.Release;
          end;
        end;
      end;
    end;
  finally
    qryProjects.Close;
    qryProjects.Open();
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProjects.tvProjectsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjects.tvProjectsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvProjectsProjectFolderLink then AAllow := True;
end;

end.
