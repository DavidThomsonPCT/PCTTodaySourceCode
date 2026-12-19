unit ufrmCheckSumReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ComCtrls,
  ToolWin, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, dxSkinsCore, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxSkinscxPCPainter,
  Grids, cxPC, cxCurrencyEdit, uGridOperations, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers;

type
  TfrmCheckSumReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    gvCheckSumReport: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvCheckSumReportJobID: TcxGridDBColumn;
    gvCheckSumReportJobNum: TcxGridDBColumn;
    gvCheckSumReportPart: TcxGridDBColumn;
    gvCheckSumReportDepartment: TcxGridDBColumn;
    gvCheckSumReportTask: TcxGridDBColumn;
    gvCheckSumReportMfg_Start: TcxGridDBColumn;
    gvCheckSumReportChangelog_CompletedQty: TcxGridDBColumn;
    gvCheckSumReportManuf_CompletedQty: TcxGridDBColumn;
    gvCheckSumReportdifference: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxTabControl1: TcxTabControl;
    StringGrid1: TStringGrid;
    gvCheckSUMJobQty: TcxGridDBTableView;
    gvPercentCheck: TcxGridDBTableView;
    gvPercentCheckJobID: TcxGridDBColumn;
    gvPercentCheckJobNum: TcxGridDBColumn;
    gvPercentCheckPart: TcxGridDBColumn;
    gvPercentCheckMfgStart: TcxGridDBColumn;
    gvPercentCheckDepartment: TcxGridDBColumn;
    gvPercentCheckTaskGroup: TcxGridDBColumn;
    gvPercentCheckWoodType: TcxGridDBColumn;
    gvPercentCheckFinishType: TcxGridDBColumn;
    gvPercentCheckFinishColor: TcxGridDBColumn;
    gvPercentCheckTotalQty: TcxGridDBColumn;
    gvPercentCheckRemainingQty: TcxGridDBColumn;
    gvPercentCheckCompletedQty: TcxGridDBColumn;
    gvPercentCheckPercentComplete: TcxGridDBColumn;
    gvCheckSUMJobQtyJobID: TcxGridDBColumn;
    gvCheckSUMJobQtyTask_ID: TcxGridDBColumn;
    gvCheckSUMJobQtyTotalQty: TcxGridDBColumn;
    gvCheckSUMJobQtyCompletedQty: TcxGridDBColumn;
    gvCheckSUMJobQtyRemainingQty: TcxGridDBColumn;
    gvCheckSUMJobQtyPercentComplete: TcxGridDBColumn;
    gvDoorsCheck: TcxGridDBTableView;
    gvDoorsCheckID: TcxGridDBColumn;
    gvDoorsCheckJobID: TcxGridDBColumn;
    gvDoorsCheckWood: TcxGridDBColumn;
    gvDoorsCheckFinish_Type: TcxGridDBColumn;
    gvDoorsCheckFinish_Color: TcxGridDBColumn;
    gvDoorsCheckDoorReceiving_TotalQty: TcxGridDBColumn;
    gvDoorsCheckDoorReceiving_Completed: TcxGridDBColumn;
    gvDoorsCheckDoorReceiving_Remaining: TcxGridDBColumn;
    gvDoorsCheckDoorReceiving_PercentComplete: TcxGridDBColumn;
    gvCheckSumReportLaborID: TcxGridDBColumn;
    gvCheckSumReportRecentLoggedInDate: TcxGridDBColumn;
    gvCheckSumReportManufID: TcxGridDBColumn;
    gvCheckSumReportBaseline_UnitsPerHour: TcxGridDBColumn;
    gvCheckSumReportRecentLoggedInBy: TcxGridDBColumn;
    gvCheckSumReportCompletedHours: TcxGridDBColumn;
    gvCheckSumReportRemaminingHours: TcxGridDBColumn;
    gvCheckSumReportDifferenceHours: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvCheckSumReportBaseline_DifferenceGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvPercentCheckPercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvCheckSumReportDblClick(Sender: TObject);
    procedure gvCheckSumReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCheckSumReport: TfrmCheckSumReport;

implementation
uses udmManufQuantities, ufrmChangeLogDetails;

{$R *.dfm}

procedure TfrmCheckSumReport.cxTabControl1Change(Sender: TObject);
begin
  inherited;
    if cxTabControl1.TabIndex = 0 then begin
      dxComponentPrinter1Link1.ReportTitle.Text := 'Completed vs Changelog Qty';
      cxGrid1Level1.GridView := gvCheckSumReport;
      with dmManufQuantities.qryCheckSumReport do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM CheckSUM_Manuf_View ');
        Open;
      end;
    end;

    if cxTabControl1.TabIndex = 1 then begin
      dxComponentPrinter1Link1.ReportTitle.Text := 'Master Schedule Dept %';
      cxGrid1Level1.GridView := gvPercentCheck;
      with dmManufQuantities.qryCheckSumPercent do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT JobID, JobNum, Part, Mfg_Start, Manuf_Reference_Labor.Department, Task_Group, Manuf_Task_Quantities.Wood_Type, ');
        Sql.Add('Manuf_Task_Quantities.Finish_Type, Finish_Color, TotalQty, RemainingQty, CompletedQty, PercentComplete ');
        Sql.Add('FROM Manuf_Task_Quantities INNER JOIN pcjobdata on JobID=ID INNER JOIN Manuf_Reference_Labor ON Task_ID=LaborID  ');
        Sql.Add('WHERE PercentComplete < 0 OR PercentComplete > 1 ');
        Open;
      end;
    end;

    if cxTabControl1.TabIndex = 2 then begin
      dxComponentPrinter1Link1.ReportTitle.Text := 'Complete w/Remaining Qty';
      cxGrid1Level1.GridView := gvCheckSUMJobQty;
      with dmManufQuantities.qryCheckSumJobQty do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM Manuf_Task_Quantities WHERE ((RemainingQty <> 0) AND (PercentComplete = 1) AND (OldValue IS NULL)) OR (RemainingQty < 0) and OLDValue IS NULL ');
        Open;
      end;
    end;

    if cxTabControl1.TabIndex = 3 then begin
      dxComponentPrinter1Link1.ReportTitle.Text := 'Total vs Received(Doors)';
      cxGrid1Level1.GridView := gvDoorsCheck;
      with dmManufQuantities.qryCheckSumPercent do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM Mfg_Finishing_Quantities WHERE DoorReceiving_TotalQty < DoorReceiving_Completed');
        Open;
      end;
    end;

end;

procedure TfrmCheckSumReport.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(frmCheckSumReport);
end;

procedure TfrmCheckSumReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;

end;

procedure TfrmCheckSumReport.FormShow(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
  SaveGridToRegistry(gvCheckSumReport);
  SaveGridToRegistry(gvCheckSUMJobQty);
  SaveGridToRegistry(gvPercentCheck);
end;

procedure TfrmCheckSumReport.gvCheckSumReportBaseline_DifferenceGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmCheckSumReport.gvCheckSumReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCheckSumReport.gvCheckSumReportDblClick(Sender: TObject);
var
  iRecordID, iLaborID, iJobID: integer;
begin
  inherited;

  if gvCheckSumReport.DataController.RecordCount > 0 then
  begin
    Screen.Cursor := crSQLWait;
    iRecordID := gvCheckSumReport.Controller.SelectedRecords[0].RecordIndex;
    iLaborID  := gvCheckSumReport.DataController.GetValue(iRecordID, gvCheckSumReportLaborID.Index);
    iJobID    := gvCheckSumReport.DataController.GetValue(iRecordID, gvCheckSumReportJobID.Index);
    try
      if frmChangeLogDetails = nil then
        Application.CreateForm(TfrmChangeLogDetails, frmChangeLogDetails);

      with frmChangeLogDetails do
      begin
        frmChangeLogDetails.JobID    := iJobID;
        frmChangeLogDetails.LaborID  := iLaborID;
        frmChangeLogDetails.ShowModal;
      end;
    finally
      FreeAndNil(frmChangeLogDetails);
    end;
    Screen.Cursor := crArrow;
  end;
end;

procedure TfrmCheckSumReport.gvPercentCheckPercentCompleteGetDisplayText(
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
