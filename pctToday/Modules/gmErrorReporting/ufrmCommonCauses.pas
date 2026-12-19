(******************************************************************************
* ufrmCommonCauses
*
* 4/7/09: Created by Dennis Dean 2009
* NOTES:
*   Displays gridview of common causes
******************************************************************************)
unit ufrmCommonCauses;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ImgList, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, cxStyles, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, cxClasses,
  cxGridLevel, cxControls, cxGrid, cxGridCustomTableView, cxGridCustomPopupMenu,
  cxGridPopupMenu, dxSkinsCore, dxSkinscxPCPainter,
  ExtCtrls, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxCurrencyEdit, cxCalendar,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu,
  Vcl.AppEvnts;

type
  TfrmCommonCauses = class(TPCTSecureForm)
    tlbrButtons: TToolBar;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    Separator1: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    Separator2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    PCTSecurePrinter: TdxComponentPrinter;
    PCTSecurePrinterLink1: TdxGridReportLink;
    PCTSecureGridPopUp: TcxGridPopupMenu;
    gvCauses: TcxGridDBTableView;
    Level1: TcxGridLevel;
    cxGrid: TcxGrid;
    gvCausesCauseID: TcxGridDBColumn;
    gvCausesCauseTitle: TcxGridDBColumn;
    gvCausesCauseDef: TcxGridDBColumn;
    gvCausesErrorCount: TcxGridDBColumn;
    gvCausesTotCost: TcxGridDBColumn;
    gvCausesAvgCost: TcxGridDBColumn;
    gvCausesEntryDate: TcxGridDBColumn;
    gvCausesDeptDesc: TcxGridDBColumn;
    gvCausesSubDeptDesc: TcxGridDBColumn;
    gvCausesSubDeptID: TcxGridDBColumn;
    gvCausesDeptID: TcxGridDBColumn;
    gvCausesSolutionCount: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure gvCausesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvCausesDblClick(Sender: TObject);
    procedure gvCausesKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnHelpClick(Sender: TObject);
    procedure gvCausesDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCommonCauses: TfrmCommonCauses;

implementation

uses uGridOperations, udmErrors, ufrmAbout, uVersioning,
     ufrmCommonCauseDataEntry, ugasBinder;

{$R *.dfm}



procedure TfrmCommonCauses.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FormRev := '1.0b';
  inherited;
  if btnReset.StoredLocation = soRegistry then
    for I := 0 to cxGrid.ViewCount - 1 do
      SaveGridToRegistry(TcxCustomGridTableView(cxGrid.Views[I]));

  WindowState := wsMaximized;
end;

procedure TfrmCommonCauses.FormShow(Sender: TObject);
begin
  inherited;
  // completely hide these fields from user
  gvCausesSubDeptID.Visible := False;
  gvCausesDeptID.Visible    := False;
  // get data
  with dmErrors.qryErrorCauseView do begin
    sql.clear;
    sql.add('Select * from ErrorCausesView');
    Open;
  end;

  Level1.GridView := gvCauses;
  Level1.Visible := True;         // necesary to see grid (for some reason???)
  SaveGridToRegistry(gvCauses);

  Self.Caption := 'Common Causes for Company Errors';
  pctSecurePrinterLink1.ReportTitle.Text := Self.Caption;
end;

procedure TfrmCommonCauses.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

procedure TfrmCommonCauses.gvCausesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

// average the group cabinet cost and computer cost to factor
// group and footer margins
procedure TfrmCommonCauses.gvCausesDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  // calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, AResult: Variant;
    ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    ASummary := Level1.GridView.DataController.Summary;

    V1 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(gvCausesTotCost)];
    V2 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(gvCausesErrorCount)];

    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(gvCausesAvgCost)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(gvCausesAvgCost)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      result := gvCauses.DataController.Groups;
    end;

    // calc an individual group 
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
    begin
      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(gvCausesTotCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(gvCausesErrorCount)];
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(gvCausesAvgCost)] := AResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmCommonCauses.gvCausesDblClick(Sender: TObject);
var iRecIdx: Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if TcxGridDBTableView(Level1.GridView).Controller.SelectedRecordCount = 0 then
    exit;
  iRecIdx := TcxGridDBTableView(Level1.GridView).Controller.SelectedRecords[0].RecordIndex;

  // show data entry form
  frmCommonCauseDataEntry := TfrmCommonCauseDataEntry.Create(Self);
  with frmCommonCauseDataEntry do begin
    sCauseID    := Self.Level1.GridView.dataController.GetValue(iRecIdx, gvCausesCauseID.Index);
    sCauseDesc  := Self.Level1.GridView.dataController.GetValue(iRecIdx, gvCausesCauseTitle.Index);
    sMainDeptID := Self.Level1.GridView.dataController.GetValue(iRecIdx, gvCausesDeptID.Index);
    sSubDeptID  := Self.Level1.GridView.dataController.GetValue(iRecIdx, gvCausesSubDeptID.Index);
    ShowModal
  end;
  FreeAndNil(frmCommonCauseDataEntry);
  Screen.Cursor := crArrow;
end;

procedure TfrmCommonCauses.gvCausesKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  // show data entry form
  gvCausesDblClick(Self);
end;

procedure TfrmCommonCauses.mitmAboutClick(Sender: TObject);
begin
  inherited;
  // show about box
  frmAbout := TfrmAbout.Create(Self);
  with frmAbout do begin
    frmAbout.lblApplicationName.Caption := 'Common Causes Module';
    frmabout.lblVersion.Caption := ExtractExeVersion;
    with memAppDescription.Lines do begin
      Clear;
      Add('This Module provides information and maintenance on common causes for company errors.');
      Add('With this tool you can edit and view the causes and their metrics.  Error lists, ');
      Add('Stories, Suggested Solutions and Policy/Procedure changes are also available to.');
      Add('assist in the reduction of company errors.');
    end;
    ShowModal;
  end;
  FreeAndNil(frmAbout);
end;

procedure TfrmCommonCauses.btnHelpClick(Sender: TObject);
begin
  inherited;
  WinExec(PAnsiChar('gmHelpSystem.exe Key=pctToday User='+ gasBinder.UserID), SW_SHOW);
end;

end.
