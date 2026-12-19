unit ufrmOpenTasks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, ADODB, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, PCTResetGrid,
  PCTRefreshButton, cxTextEdit, cxCurrencyEdit, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, dxPSCore, dxPScxCommon,
  cxGridExportLink, cxCalendar, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxUIAClasses, dxScrollbarAnnotations, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmOpenTasks = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    gvOpenTasks: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    gvOpenTasksJobID: TcxGridDBColumn;
    gvOpenTasksPartID: TcxGridDBColumn;
    gvOpenTasksLaborID: TcxGridDBColumn;
    gvOpenTasksTotalTaskQty: TcxGridDBColumn;
    gvOpenTasksRemainingTaskQty: TcxGridDBColumn;
    gvOpenTasksPercentComplete: TcxGridDBColumn;
    gvOpenTasksSchedule: TcxGridDBColumn;
    gvOpenTasksCompletedTaskQty: TcxGridDBColumn;
    gvOpenTasksSort_Dept: TcxGridDBColumn;
    gvOpenTasksTask_Type: TcxGridDBColumn;
    gvOpenTasksWorkCell: TcxGridDBColumn;
    gvOpenTasksTask_Group: TcxGridDBColumn;
    gvOpenTasksTotalBaselineHours: TcxGridDBColumn;
    gvOpenTasksManufID: TcxGridDBColumn;
    gvOpenTasksTask_ID: TcxGridDBColumn;
    gvOpenTasksTask_Code: TcxGridDBColumn;
    gvOpenTasksTrueCumulative: TcxGridDBColumn;
    gvOpenTasksWoodType: TcxGridDBColumn;
    gvOpenTasksFinishType: TcxGridDBColumn;
    gvOpenTasksFinishColor: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    gvOpenTasksLateDays: TcxGridDBColumn;
    gvOpenTasksMfg_Start: TcxGridDBColumn;
    gvOpenTasksJobNum: TcxGridDBColumn;
    gvOpenTasksPart: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvOpenTasksPercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnExportClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID : string;
  end;

var
  frmOpenTasks: TfrmOpenTasks;

implementation
uses udmManufQuantities;

{$R *.dfm}

procedure TfrmOpenTasks.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmOpenTasks.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;

end;

procedure TfrmOpenTasks.FormShow(Sender: TObject);
var fci : TcxFilterCriteriaItemList;
begin
  inherited;
  with qrySearch do
  begin
    Close;
    Parameters.ParamByName('JobID').Value := sJobID;
    Open;
  end;

  with gvOpenTasks.DataController.Filter do
    begin
      Clear;
      fci := Root.AddItemList(fboAND);
      fci.AddItem(gvOpenTasksRemainingTaskQty, foGreater, 0, '0');
      Active := True;
    end;

end;

procedure TfrmOpenTasks.gvOpenTasksPercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

end.
