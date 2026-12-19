unit ufrmTaskList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxSkinscxPCPainter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar, cxCalc, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxPC, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxContainer, cxLabel,
  ToolWin, cxGridExportLink, DateUtils, cxDateUtils, PCTExpandAll,
  PCTCollapseAll, cxVariants, PCTPageSetup, PCTPrintPreview, PCTPrint,
  JvCreateProcess, cxDBLookupComboBox, cxMemo, cxHyperLinkEdit, PCTResetGrid,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, jpeg, dxPSContainerLnk,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPSImgLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxScrollbarAnnotations, System.UITypes, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmTaskList = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    JvCreateProcess: TJvCreateProcess;
    Panel1: TPanel;
    imgLogo: TImage;
    pnl1: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvBuyerNot: TcxGridDBTableView;
    gvBuyerNotID: TcxGridDBColumn;
    gvBuyerNotJobNum: TcxGridDBColumn;
    gvBuyerNotPart: TcxGridDBColumn;
    gvBuyerNotOwner: TcxGridDBColumn;
    gvBuyerNotLot_Num: TcxGridDBColumn;
    gvBuyerNotpd_pctPM: TcxGridDBColumn;
    gvBuyerNotpd_BuildSequence: TcxGridDBColumn;
    gvBuyerNotContractor: TcxGridDBColumn;
    gvBuyerNotpd_Plan: TcxGridDBColumn;
    gvBuyerNotpd_SelectionsStage: TcxGridDBColumn;
    gvBuyerNotpd_CabinetSelections: TcxGridDBColumn;
    gvBuyerNotpd_BuyerNotification: TcxGridDBColumn;
    gvBuyerNotpd_SelectionsAuth: TcxGridDBColumn;
    gvBuyerNotScheduled_For_Measure: TcxGridDBColumn;
    gvBuyerNotFinal_Field_Measure: TcxGridDBColumn;
    gvBuyerNotpd_SentPODocs: TcxGridDBColumn;
    gvBuyerNotpd_POApproval: TcxGridDBColumn;
    gvBuyerNotGreen_Folder_Completed: TcxGridDBColumn;
    gvBuyerNotFinalized_Sales: TcxGridDBColumn;
    gvBuyerNotFinalized_Sales_Amount: TcxGridDBColumn;
    gvBuyerNotLF_Size_Final: TcxGridDBColumn;
    gvBuyerNotMfg_Start: TcxGridDBColumn;
    gvBuyerNotpd_DaysStartCommit: TcxGridDBColumn;
    gvBuyerNotCommitted_Delivery_Date: TcxGridDBColumn;
    gvBuyerNotpd_PlannedFinalized: TcxGridDBColumn;
    gvBuyerNotpd_WeeksTillComm: TcxGridDBColumn;
    gvBuyerNotPlanned_Install_Date: TcxGridDBColumn;
    gvBuyerNotSite_Ready_Date: TcxGridDBColumn;
    gvBuyerNotpd_Comments: TcxGridDBColumn;
    gvBuyerNotpd_SelectorRev: TcxGridDBColumn;
    gvBuyerNotpd_PricingRev: TcxGridDBColumn;
    gvBuyerNotpd_DrawingsRev: TcxGridDBColumn;
    gvBuyerNotLinkToMeasure: TcxGridDBColumn;
    gvBuyerNotDaysBetween_BuyNot_Commit: TcxGridDBColumn;
    gvBuyerNotDaysBetween_PO_Commit: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    pnl2: TJvCaptionPanel;
    cxGrid2: TcxGrid;
    gvPOsend: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridDBColumn21: TcxGridDBColumn;
    cxGridDBColumn22: TcxGridDBColumn;
    cxGridDBColumn23: TcxGridDBColumn;
    cxGridDBColumn24: TcxGridDBColumn;
    cxGridDBColumn25: TcxGridDBColumn;
    cxGridDBColumn26: TcxGridDBColumn;
    cxGridDBColumn27: TcxGridDBColumn;
    cxGridDBColumn28: TcxGridDBColumn;
    cxGridDBColumn29: TcxGridDBColumn;
    cxGridDBColumn30: TcxGridDBColumn;
    cxGridDBColumn31: TcxGridDBColumn;
    cxGridDBColumn32: TcxGridDBColumn;
    cxGridDBColumn33: TcxGridDBColumn;
    cxGridDBColumn34: TcxGridDBColumn;
    cxGridDBColumn35: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnl3: TJvCaptionPanel;
    cxGrid3: TcxGrid;
    gvPOs: TcxGridDBTableView;
    cxGridDBColumn36: TcxGridDBColumn;
    cxGridDBColumn37: TcxGridDBColumn;
    cxGridDBColumn38: TcxGridDBColumn;
    cxGridDBColumn39: TcxGridDBColumn;
    cxGridDBColumn40: TcxGridDBColumn;
    cxGridDBColumn41: TcxGridDBColumn;
    cxGridDBColumn42: TcxGridDBColumn;
    cxGridDBColumn43: TcxGridDBColumn;
    cxGridDBColumn44: TcxGridDBColumn;
    cxGridDBColumn45: TcxGridDBColumn;
    cxGridDBColumn46: TcxGridDBColumn;
    cxGridDBColumn47: TcxGridDBColumn;
    cxGridDBColumn48: TcxGridDBColumn;
    cxGridDBColumn49: TcxGridDBColumn;
    cxGridDBColumn50: TcxGridDBColumn;
    cxGridDBColumn51: TcxGridDBColumn;
    cxGridDBColumn52: TcxGridDBColumn;
    cxGridDBColumn53: TcxGridDBColumn;
    cxGridDBColumn54: TcxGridDBColumn;
    cxGridDBColumn55: TcxGridDBColumn;
    cxGridDBColumn56: TcxGridDBColumn;
    cxGridDBColumn57: TcxGridDBColumn;
    cxGridDBColumn58: TcxGridDBColumn;
    cxGridDBColumn59: TcxGridDBColumn;
    cxGridDBColumn60: TcxGridDBColumn;
    cxGridDBColumn61: TcxGridDBColumn;
    cxGridDBColumn62: TcxGridDBColumn;
    cxGridDBColumn63: TcxGridDBColumn;
    cxGridDBColumn64: TcxGridDBColumn;
    cxGridDBColumn65: TcxGridDBColumn;
    cxGridDBColumn66: TcxGridDBColumn;
    cxGridDBColumn67: TcxGridDBColumn;
    cxGridDBColumn68: TcxGridDBColumn;
    cxGridDBColumn69: TcxGridDBColumn;
    cxGridDBColumn70: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    pnl4: TJvCaptionPanel;
    cxGrid4: TcxGrid;
    gvGF: TcxGridDBTableView;
    cxGridDBColumn71: TcxGridDBColumn;
    cxGridDBColumn72: TcxGridDBColumn;
    cxGridDBColumn73: TcxGridDBColumn;
    cxGridDBColumn74: TcxGridDBColumn;
    cxGridDBColumn75: TcxGridDBColumn;
    cxGridDBColumn76: TcxGridDBColumn;
    cxGridDBColumn77: TcxGridDBColumn;
    cxGridDBColumn78: TcxGridDBColumn;
    cxGridDBColumn79: TcxGridDBColumn;
    cxGridDBColumn80: TcxGridDBColumn;
    cxGridDBColumn81: TcxGridDBColumn;
    cxGridDBColumn82: TcxGridDBColumn;
    cxGridDBColumn83: TcxGridDBColumn;
    cxGridDBColumn84: TcxGridDBColumn;
    cxGridDBColumn85: TcxGridDBColumn;
    cxGridDBColumn86: TcxGridDBColumn;
    cxGridDBColumn87: TcxGridDBColumn;
    cxGridDBColumn88: TcxGridDBColumn;
    cxGridDBColumn89: TcxGridDBColumn;
    cxGridDBColumn90: TcxGridDBColumn;
    cxGridDBColumn91: TcxGridDBColumn;
    cxGridDBColumn92: TcxGridDBColumn;
    cxGridDBColumn93: TcxGridDBColumn;
    cxGridDBColumn94: TcxGridDBColumn;
    cxGridDBColumn95: TcxGridDBColumn;
    cxGridDBColumn96: TcxGridDBColumn;
    cxGridDBColumn97: TcxGridDBColumn;
    cxGridDBColumn98: TcxGridDBColumn;
    cxGridDBColumn99: TcxGridDBColumn;
    cxGridDBColumn100: TcxGridDBColumn;
    cxGridDBColumn101: TcxGridDBColumn;
    cxGridDBColumn102: TcxGridDBColumn;
    cxGridDBColumn103: TcxGridDBColumn;
    cxGridDBColumn104: TcxGridDBColumn;
    cxGridDBColumn105: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    ToolBar2: TToolBar;
    ToolButton6: TToolButton;
    PCTPrint2: TPCTPrint;
    PCTPrintPreview2: TPCTPrintPreview;
    ToolButton9: TToolButton;
    ToolButton11: TToolButton;
    ToolButton12: TToolButton;
    ToolBar3: TToolBar;
    ToolButton7: TToolButton;
    PCTPrint3: TPCTPrint;
    PCTPrintPreview3: TPCTPrintPreview;
    ToolButton8: TToolButton;
    ToolButton10: TToolButton;
    ToolButton13: TToolButton;
    dxComponentPrinter2: TdxComponentPrinter;
    SaveDialog2: TSaveDialog;
    ToolBar4: TToolBar;
    ToolButton14: TToolButton;
    PCTPrint4: TPCTPrint;
    PCTPrintPreview4: TPCTPrintPreview;
    ToolButton15: TToolButton;
    ToolButton16: TToolButton;
    ToolButton17: TToolButton;
    dxComponentPrinter3: TdxComponentPrinter;
    SaveDialog3: TSaveDialog;
    ToolBar5: TToolBar;
    ToolButton18: TToolButton;
    PCTPrint5: TPCTPrint;
    PCTPrintPreview5: TPCTPrintPreview;
    ToolButton19: TToolButton;
    ToolButton20: TToolButton;
    ToolButton21: TToolButton;
    dxComponentPrinter4: TdxComponentPrinter;
    SaveDialog4: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    dxComponentPrinter2Link1: TdxGridReportLink;
    dxComponentPrinter3Link1: TdxGridReportLink;
    dxComponentPrinter4Link1: TdxGridReportLink;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton2: TToolButton;
    dxComponentPrinter5: TdxComponentPrinter;
    dxComponentPrinter5Link1: TdxCustomContainerReportLink;
    gvPOspd_PODueDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvGreenFolderCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure mitmAboutClick(Sender: TObject);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvGreenFolderTrueJobMarginGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure grdFinalizedSalesReportYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure btnCostClick(Sender: TObject);
    procedure ToolButton10Click(Sender: TObject);
    procedure ToolButton16Click(Sender: TObject);
    procedure ToolButton20Click(Sender: TObject);
    procedure gvBuyerNotCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cxGridDBColumn24StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cxGridDBColumn59StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cxGridDBColumn94StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    lstProjects: TStringList;
    sFinalizedAmount, sTotalTime, sCaller : String;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;   
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmTaskList: TfrmTaskList;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation
uses  udmProdSchedule, ufrmProdSchedule, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout, uAssocExec,
pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;

{$R *.dfm}

// implement a date range
procedure TfrmTaskList.btnCostClick(Sender: TObject);
begin
  inherited;
//  grdFinalizedSalesReportYearToDateCabinetsCost.Visible := True;
//  grdFinalizedSalesReportYearToDateOptionsCost.Visible := True;
//  grdFinalizedSalesReportYearToDateFinishCost.Visible := True;
//  grdFinalizedSalesReportYearToDateDeliveryCost.Visible := True;
//  grdFinalizedSalesReportYearToDateInstallCost.Visible := True;
//  grdFinalizedSalesReportYearToDateTouchUpCost.Visible := True;
//  grdFinalizedSalesReportYearToDateReferralCost.Visible := True;
//  grdFinalizedSalesReportYearToDateTotalCost.Visible := True;
//  grdFinalizedSalesReportYearToDateTrueJobMargin.Visible := True;
//  grdFinalizedSalesReportYearToDateMarkupAmount.Visible := True;
//  grdFinalizedSalesReportYearToDateCabinetCost.Visible := True;
//  grdFinalizedSalesReportYearToDateComputerCost.Visible := True;

end;

procedure TfrmTaskList.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmTaskList.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmTaskList.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
//  FreeAndNil(frmFinalizedSales);
end;

procedure TfrmTaskList.FormCreate(Sender: TObject);
begin
  FormRev := '1.2i';
  inherited;

  lstProjects := TStringList.Create;
//  WindowState := wsMaximized;
//
//      // set app server var
//  LOCAL_APP_FOLDER   := '.\modules\';
//  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
//  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmTaskList.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(gvBuyerNot);
  SaveGridToRegistry(gvPOs);
  //PROJECT NAMES
  with dmProdSchedule.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Prod_Schedule_Tabs ORDER BY Owner');
    Open;
    First;
    while not eof do begin
      cxTabControl1.Tabs.Add(FieldByName('Owner').AsString);
      Next;
    end;
  end;

end;


procedure TfrmTaskList.cxGridDBColumn24StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sCommit : String;
begin
  inherited;
  sCommit := VarToStr(ARecord.Values[cxGridDBColumn24.Index]);
  AStyle := dmProdSchedule.cxRed;
  if sCommit <> '' then
  if (StrToDate(sCommit) > (Now + 60)) then AStyle := dmProdSchedule.cxYellow;
end;

procedure TfrmTaskList.cxGridDBColumn59StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sDays, sNotify, sCommit : String;
  iDays : Integer;
begin
  inherited;
  sDays   := VarToStr(ARecord.Values[cxGridDBColumn70.Index]);
  sNotify := VarToStr(ARecord.Values[cxGridDBColumn52.Index]);
  sCommit := VarToStr(ARecord.Values[cxGridDBColumn59.Index]);

  if sDays <> '' then
  begin
    iDays   := StrToInt(sDays);
    if iDays < 40 then AStyle := dmProdSchedule.cxRed;
  end;

  if sCommit <> '' then
  begin
    if (sNotify = '') then AStyle := dmProdSchedule.cxRed;
    if ((sNotify = '') AND (StrToDate(sCommit) > (Now + 40))) then AStyle := dmProdSchedule.cxYellow;
  end;
end;

procedure TfrmTaskList.cxGridDBColumn94StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sWeek, sFinal, sCommit : String;
begin
  inherited;
  sWeek   := VarToStr(ARecord.Values[cxGridDBColumn96.Index]);
  sCommit := VarToStr(ARecord.Values[cxGridDBColumn94.Index]);
  if sCommit <> '' then
  begin
    if sWeek = '0 - Current' then AStyle := dmProdSchedule.cxRed;
    if sWeek = '01' then AStyle := dmProdSchedule.cxRed;
    if sWeek = '02' then AStyle := dmProdSchedule.cxRed;
    if sWeek = '03' then AStyle := dmProdSchedule.cxOrange;
    if sWeek = '04' then AStyle := dmProdSchedule.cxOrange;
    if sWeek = '05' then AStyle := dmProdSchedule.cxYellow;
    if sWeek = '06' then AStyle := dmProdSchedule.cxYellow;
  end;
end;

procedure TfrmTaskList.cxTabControl1Change(Sender: TObject);
var sTab, sTabName : String; iTab : Integer;    columncIndex : integer;  b : boolean;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');

    iTab := cxTabControl1.TabIndex ;
    iTab := iTab + 1; //add 1 to start the index at 1 instead of 0
    sTab  := IntToStr(iTab);
  //FIND top Project name using the Tab Index - if this works, this is crazy cool shit! <3 <3 <3 
  with dmProdSchedule.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT TOP('+sTab+') Owner FROM Prod_Schedule_Tabs ORDER BY Owner');
    Open;
    Last;
    sTabName := FieldValues['Owner'];
  end;

    //BUYER NOTIFICATIONS
    cxGrid1Level1.GridView:= gvBuyerNot;
    with dmProdSchedule.qryBuyerNot do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Prod_Schedule_View_Originals WHERE Owner like '''+sTabName+''' AND ((DaysBetween_BuyNot_Commit < ''80'' AND Committed_Delivery_Date IS NOT NULL ) OR (pd_BuyerNotification IS NULL AND Committed_Delivery_Date < '''+DateToStr(Now + 95)+''' )) ORDER BY Committed_Delivery_Date ' );
      Open;
      end;
      with gvBuyerNot.DataController.Filter do begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvBuyerNotFinalized_Sales, foEqual, NULL, 'Blank');
      Active := True;
      end;
      gvBuyerNot.GetColumnByFieldName('Committed_Delivery_Date').Focused := True;

    //POs TO SEND
    cxGridLevel1.GridView:= gvPOsend;
    with dmProdSchedule.qryPOsend do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Prod_Schedule_View_Originals WHERE Owner like '''+sTabName+''' AND ((pd_SelectionsAuth IS NOT NULL) AND (pd_SentPODocs IS NULL)) ORDER BY Committed_Delivery_Date, pd_SelectionsAuth ' );
      Open;
      end;
      with gvPOsend.DataController.Filter do begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(cxGridDBColumn18, foEqual, NULL, 'Blank');
      Active := True;
      end;
      gvPOsend.GetColumnByFieldName('Committed_Delivery_Date').Focused := True;

    //POs TO RECEIVE  
    cxGridLevel2.GridView:= gvPOs;
    with dmProdSchedule.qryPOs do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Prod_Schedule_View_Originals WHERE ((Owner like '''+sTabName+''') AND (pd_SentPODocs IS NOT NULL) AND (pd_POApproval IS NULL)) OR ((Owner like '''+sTabName+''') AND (DaysBetween_PO_Commit < 40) AND (pd_POApproval IS NOT NULL))  ORDER BY Committed_Delivery_Date ' );
      Open;
      end;
      with gvPOs.DataController.Filter do begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(cxGridDBColumn54, foEqual, NULL, 'Blank');
      Active := True;
      end;
      gvPOs.GetColumnByFieldName('Committed_Delivery_Date').Focused := True;

    //GREEN FOLDERS TO PROCESS    
    cxGridLevel3.GridView:= gvGF;
    with dmProdSchedule.qryGF do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Prod_Schedule_View_Originals WHERE ((Owner like '''+sTabName+''') AND (pd_POApproval IS NOT NULL)) OR ((Owner like '''+sTabName+''') AND (Committed_Delivery_Date < '''+DateToStr(Now + 40)+'''))  ORDER BY Committed_Delivery_Date ' );
      Open;
      end;
      with gvGF.DataController.Filter do begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(cxGridDBColumn88, foEqual, NULL, 'Blank');
      Active := True;
      end;
      gvGF.GetColumnByFieldName('Committed_Delivery_Date').Focused := True;


      Panel1.Caption := sTabName + ' Project Tasks';

  finally
  	// free resources
//    PCTCollapseAll1.Click;
//    PCTCollapseAll1.Click;
    Screen.Cursor:= crArrow;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;


// display filtered columns in sky blue
procedure TfrmTaskList.gvBuyerNotCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sDays, sNotify, sCommit : String;
  iDays : Integer;
begin
  inherited;
  sDays   := VarToStr(ARecord.Values[gvBuyerNotDaysBetween_BuyNot_Commit.Index]);
  sNotify := VarToStr(ARecord.Values[gvBuyerNotpd_BuyerNotification.Index]);
  sCommit := VarToStr(ARecord.Values[gvBuyerNotCommitted_Delivery_Date.Index]);
  if sDays <> '' then
  begin
    iDays   := StrToInt(sDays);
    if iDays < 80 then AStyle := dmProdSchedule.cxRed;
  end;

  if (sNotify = '') then AStyle := dmProdSchedule.cxRed;
  if ((sNotify = '') AND (StrToDate(sCommit) > (Now + 80))) then AStyle := dmProdSchedule.cxYellow;
end;

procedure TfrmTaskList.gvGreenFolderCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


procedure TfrmTaskList.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do begin
    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
  end;
end;


procedure TfrmTaskList.ToolButton10Click(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid2, False, True, True, 'xls');
  end;
end;

procedure TfrmTaskList.ToolButton16Click(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid3, False, True, True, 'xls');
  end;
end;

procedure TfrmTaskList.ToolButton20Click(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid4, False, True, True, 'xls');
  end;
end;

procedure TfrmTaskList.grdFinalizedSalesReportYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmTaskList.gvGreenFolderTrueJobMarginGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

//-----------------------------------------------------------------------------
// execute an application... note sAppName must have full path if sPath is empty or null
// if sPath is empty, then application comes from the MyApps location.
// if sPath contains a value, then the application is a pctToday module.
//-----------------------------------------------------------------------------
procedure TfrmTaskList.ExecuteApp(sAppName, sPath: String);
var sPswrd, sColSec, sCommandLine, sAppName1, sDir: String;
    AssExc: TAssocExec;
    sAppType,sCurrDir: String;
begin
  try

    with frmProgress do begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
//      frmProgress.Show;
//      frmProgress.Update;
//      AppLog.Msg := 'Executing: ' + sAppName;
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
//    sCurrDir := RemoveLastPart(sCurrDir);
    ShowStatusMsg(sCurrDir);
//    sAppName1 := ExtractFileName(sAppName);
    if (not FileExists(sAppName1)) then begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
//      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with JvCreateProcess do begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
//      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
      CommandLine  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end; // with createprocess

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
//    AppLog.Msg := '  EXIT ExecuteApp';
  end;  // try/except

end;

//GET LASTEST APP VERSION
procedure TfrmTaskList.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess do begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';

end;


end.
