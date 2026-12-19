unit ufrmCustomFinishesMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics, DateUtils,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ToolWin, ADODB, cxTextEdit,
  cxCheckBox, cxCurrencyEdit, cxCalendar, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxSkinscxPCPainter, cxPC, dxPSCore, dxPScxCommon,
  PCTExpandAll, PCTCollapseAll, uGridOperations, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, cxGridExportLink,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxScrollbarAnnotations, cxHyperLinkEdit, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxExtEditorProducers, dxSpellCheckerCore, dxSpellChecker,
  Vcl.AppEvnts, dxUIAClasses, Vcl.StdCtrls, cxButtons, Vcl.Buttons,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;


type
  TfrmCustomFinishesMain = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnPrintGrid: TPCTPrint;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnAddNew: TToolButton;
    ToolButton5: TToolButton;
    btnExportToExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxSpellChecker1: TdxSpellChecker;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    WoodTypes2: TMenuItem;
    Panel1: TPanel;
    btnReset: TSpeedButton;
    btnRefresh: TSpeedButton;
    btnExpand: TSpeedButton;
    btnContract: TSpeedButton;
    btnPrint: TSpeedButton;
    btnExcel: TSpeedButton;
    btnNew: TSpeedButton;
    tvRequests: TcxGridDBTableView;
    lvRequests: TcxGridLevel;
    grdFinishes: TcxGrid;
    qryRequests: TFDQuery;
    dsRequests: TDataSource;
    tvRequestsStage: TcxGridDBColumn;
    tvRequestsCustomFinishNumber: TcxGridDBColumn;
    tvRequestsDoorSampleNumber: TcxGridDBColumn;
    tvRequestsJobNum: TcxGridDBColumn;
    tvRequestsPart: TcxGridDBColumn;
    tvRequestsSales_Initial: TcxGridDBColumn;
    tvRequestsFinishMaterialType: TcxGridDBColumn;
    tvRequestsColorDescription: TcxGridDBColumn;
    tvRequestsWoodType: TcxGridDBColumn;
    tvRequestsDoorStyle: TcxGridDBColumn;
    tvRequestsSubmitted_By: TcxGridDBColumn;
    tvRequestsSubmitted_Date: TcxGridDBColumn;
    tvRequestsCustomer_Expected_Delivery: TcxGridDBColumn;
    tvRequestsCAID: TcxGridDBColumn;
    lvFormulas: TcxGridLevel;
    tvFormulas: TcxGridDBTableView;
    tvFormulasStage: TcxGridDBColumn;
    tvFormulasCustomFinishNumber: TcxGridDBColumn;
    tvFormulasDoorSampleNumber: TcxGridDBColumn;
    tvFormulasJobNum: TcxGridDBColumn;
    tvFormulasPart: TcxGridDBColumn;
    tvFormulasSales_Initial: TcxGridDBColumn;
    tvFormulasFinishMaterialType: TcxGridDBColumn;
    tvFormulasColorDescription: TcxGridDBColumn;
    tvFormulasWoodType: TcxGridDBColumn;
    tvFormulasDoorStyle: TcxGridDBColumn;
    tvFormulasSubmitted_By: TcxGridDBColumn;
    tvFormulasSubmitted_Date: TcxGridDBColumn;
    tvFormulasCustomer_Expected_Delivery: TcxGridDBColumn;
    tvFormulasCAID: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryFormulas: TFDQuery;
    dsFormulas: TDataSource;
    tvFormulasFormula_Link: TcxGridDBColumn;
    tvFormulasFormulated_Date: TcxGridDBColumn;
    tvFormulasFormulaExpireDate: TcxGridDBColumn;
    lvDoors: TcxGridLevel;
    tvDoors: TcxGridDBTableView;
    qrySampleDoors: TFDQuery;
    dsSampleDoors: TDataSource;
    tvDoorsID: TcxGridDBColumn;
    tvDoorsJobNum: TcxGridDBColumn;
    tvDoorsPart: TcxGridDBColumn;
    tvDoorsJob_Name: TcxGridDBColumn;
    tvDoorsTargetDeliveryDate: TcxGridDBColumn;
    tvDoorsFinalized_Sales: TcxGridDBColumn;
    tvDoorsMfgQty: TcxGridDBColumn;
    tvDoorsSite_Ready_Date: TcxGridDBColumn;
    tvDoorsMfg_Start: TcxGridDBColumn;
    tvDoorsCommitted_Delivery_Date: TcxGridDBColumn;
    tvDoorsClosed_by_Mfg: TcxGridDBColumn;
    tvDoorsSampleDoorStage: TcxGridDBColumn;
    tvDoorsLoggedIn: TcxGridDBColumn;
    tvDoorsShipped: TcxGridDBColumn;
    tvDoorsLoggedInBy: TcxGridDBColumn;
    tvDoorsFinish_Type: TcxGridDBColumn;
    tvDoorsWood_Type: TcxGridDBColumn;
    tvDoorsComments: TcxGridDBColumn;
    tvRequestsJobID: TcxGridDBColumn;
    tvRequestsSampleType: TcxGridDBColumn;
    tvRequestsCCID: TcxGridDBColumn;
    tvFormulasCCID: TcxGridDBColumn;
    tvFormulasJobID: TcxGridDBColumn;
    tvFormulasSampleType: TcxGridDBColumn;
    DoorConstructions1: TMenuItem;
    DoorOutsideEdges1: TMenuItem;
    DoorInsideEdges1: TMenuItem;
    DoorAppliedMoldings1: TMenuItem;
    DoorPanelDetails1: TMenuItem;
    tvRequestsSampleJobID: TcxGridDBColumn;
    tvRequestsDueDate: TcxGridDBColumn;
    DoorProfiles1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);
    procedure WoodTypes2Click(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure btnContractClick(Sender: TObject);
    procedure btnExpandClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvRequestsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvRequestsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFormulasEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdFinishesActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvRequestsDblClick(Sender: TObject);
    procedure tvFormulasDblClick(Sender: TObject);
    procedure tvDoorsDblClick(Sender: TObject);
    procedure DoorConstructions1Click(Sender: TObject);
    procedure DoorOutsideEdges1Click(Sender: TObject);
    procedure DoorInsideEdges1Click(Sender: TObject);
    procedure DoorAppliedMoldings1Click(Sender: TObject);
    procedure DoorPanelDetails1Click(Sender: TObject);
    procedure DoorProfiles1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  frmCustomFinishesMain: TfrmCustomFinishesMain;

implementation

uses ugasBinder, udmCustomFinishes, ufrmCustomFinishesProcessing, ufrmJobSelect,
      ufrmSampleRequest, ufrmCustomFinishesDEF2, ufrmCutTypesDEF, ufrmCustomColorRequest,
      ufrmCustomFinishRequest, ufrmSampleDoorDEF, ufrmDoorConstructionsDEF,
      ufrmDoorOutsideEdgesDEF, ufrmDoorInsideEdgesDEF, ufrmDoorAppliedMoldingsDEF,
      ufrmDoorPanelDetailsDEF, ufrmDoorProfiles;

{$R *.dfm}

procedure TfrmCustomFinishesMain.btnAddNewClick(Sender: TObject);
var
  frmCustomColorRequest: TfrmCustomColorRequest;
begin
  inherited;
  frmCustomColorRequest := TfrmCustomColorRequest.Create(Self);
  try
    frmCustomColorRequest.UserID := gasBinder.UserID;
    frmCustomColorRequest.ShowModal;
  finally
    frmCustomColorRequest.Release;
  end;
end;

procedure TfrmCustomFinishesMain.btnContractClick(Sender: TObject);
begin
  inherited;
  btnCollapseAll.Click;
end;

procedure TfrmCustomFinishesMain.btnExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdFinishes, False, True, True, 'xls');
  end;
end;

procedure TfrmCustomFinishesMain.btnExpandClick(Sender: TObject);
begin
  inherited;
  btnExpandAll.Click;
end;

procedure TfrmCustomFinishesMain.btnNewClick(Sender: TObject);
var
  frmCustomColorRequest: TfrmCustomColorRequest;
begin
  inherited;
  frmCustomColorRequest := TfrmCustomColorRequest.Create(Self);
  try
    frmCustomColorRequest.UserID := gasBinder.UserID;
    frmCustomColorRequest.ShowModal;
  finally
    frmCustomColorRequest.Release;
    qrySampleDoors.Close;
    qrySampleDoors.Open();
    qryRequests.Close;
    qryRequests.Open();
  end;
  btnRefreshGrid.Click;
end;

procedure TfrmCustomFinishesMain.btnPrintClick(Sender: TObject);
begin
  inherited;
  btnPrintGrid.Click;
end;

procedure TfrmCustomFinishesMain.btnRefreshClick(Sender: TObject);
begin
  inherited;
  btnRefreshGrid.Click;
end;

procedure TfrmCustomFinishesMain.btnResetClick(Sender: TObject);
begin
  inherited;
  btnResetGrid.Click;
end;

procedure TfrmCustomFinishesMain.DoorAppliedMoldings1Click(Sender: TObject);
var
  frmDoorAppliedMoldingsDEF: TfrmDoorAppliedMoldingsDEF;
begin
  inherited;
  frmDoorAppliedMoldingsDEF := TfrmDoorAppliedMoldingsDEF.Create(Self);
  try
    frmDoorAppliedMoldingsDEF.ShowModal;
  finally
    frmDoorAppliedMoldingsDEF.Release;
  end;
end;

procedure TfrmCustomFinishesMain.DoorConstructions1Click(Sender: TObject);
var
  frmDoorConstructionsDEF: TfrmDoorConstructionsDEF;
begin
  inherited;
  frmDoorConstructionsDEF := TfrmDoorConstructionsDEF.Create(Self);
  try
    frmDoorConstructionsDEF.ShowModal;
  finally
    frmDoorConstructionsDEF.Release;
  end;
end;

procedure TfrmCustomFinishesMain.DoorInsideEdges1Click(Sender: TObject);
var
  frmDoorInsideEdgesDEF: TfrmDoorInsideEdgesDEF;
begin
  inherited;
  frmDoorInsideEdgesDEF := TfrmDoorInsideEdgesDEF.Create(Self);
  try
    frmDoorInsideEdgesDEF.ShowModal;
  finally
    frmDoorInsideEdgesDEF.Release;
  end;
end;

procedure TfrmCustomFinishesMain.DoorOutsideEdges1Click(Sender: TObject);
var
  frmDoorOutsideEdgesDEF: TfrmDoorOutsideEdgesDEF;
begin
  inherited;
  frmDoorOutsideEdgesDEF := TfrmDoorOutsideEdgesDEF.Create(Self);
  try
    frmDoorOutsideEdgesDEF.ShowModal;
  finally
    frmDoorOutsideEdgesDEF.Release;
  end;
end;

procedure TfrmCustomFinishesMain.DoorPanelDetails1Click(Sender: TObject);
var
  frmDoorPanelDetailsDEF: TfrmDoorPanelDetailsDEF;
begin
  inherited;
  frmDoorPanelDetailsDEF := TfrmDoorPanelDetailsDEF.Create(Self);
  try
    frmDoorPanelDetailsDEF.ShowModal;
  finally
    frmDoorPanelDetailsDEF.Release;
  end;
end;

procedure TfrmCustomFinishesMain.DoorProfiles1Click(Sender: TObject);
var
  frmDoorProfiles: TfrmDoorProfiles;
begin
  inherited;
  frmDoorProfiles := TfrmDoorProfiles.Create(Self);
  try
    frmDoorProfiles.ShowModal;
  finally
    frmDoorProfiles.Release;
  end;
end;

procedure TfrmCustomFinishesMain.FormCreate(Sender: TObject);
begin
  FormRev := '3.0y';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmCustomFinishesMain.FormShow(Sender: TObject);
begin
  inherited;
  qryRequests.Close;
  qryRequests.Open();

  SaveGridtoRegistry(tvRequests);
  SaveGridtoRegistry(tvFormulas);
  SaveGridtoRegistry(tvDoors);
end;

procedure TfrmCustomFinishesMain.grdFinishesActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  inherited;
  if ALevel = lvRequests then
  begin
    if not(qryRequests.Active) then
    begin
      qryRequests.Close;
      qryRequests.Open();
    end;
  end
  else
  if ALevel = lvFormulas then
  begin
    if not(qryFormulas.Active) then
    begin
      qryFormulas.Close;
      qryFormulas.Open();
    end;
  end
  else
  if ALevel = lvDoors then
  begin
    if not(qrySampleDoors.Active) then
    begin
      qrySampleDoors.Close;
      qrySampleDoors.Open();
    end;
  end;
end;

procedure TfrmCustomFinishesMain.tvDoorsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmSampleDoorDEF: TfrmSampleDoorDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvDoors.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvDoors.DataController.GetValue(iRecordID, tvDoorsID.Index));

  frmSampleDoorDEF := TfrmSampleDoorDEF.Create(self);
  try
    frmSampleDoorDEF.JobID := StrToIntDef(sJobID,0);
    frmSampleDoorDEF.UserID := gasBinder.UserID;
    frmSampleDoorDEF.ShowModal;
  finally
    frmSampleDoorDEF.Release;
    qrySampleDoors.Close;
    qrySampleDoors.Open();
    qryRequests.Close;
    qryRequests.Open();
    tvDoors.DataController.Groups.FullExpand;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCustomFinishesMain.tvFormulasDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmCustomFinishRequest : TfrmCustomFinishRequest;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvFormulas.Controller.SelectedRecords[0].RecordIndex;

  frmCustomFinishRequest := TfrmCustomFinishRequest.Create(Self);
  try
    frmCustomFinishRequest.JobID := StrToIntDef(VarToStr(tvFormulas.DataController.GetValue(iRecordID, tvFormulasJobID.Index)),0);
    frmCustomFinishRequest.CustomColor := StrToIntDef(VarToStr(tvFormulas.DataController.GetValue(iRecordID, tvFormulasCustomFinishNumber.Index)),0);
    frmCustomFinishRequest.RequestType := VarToStr(tvFormulas.DataController.GetValue(iRecordID, tvFormulasSampleType.Index));
    frmCustomFinishRequest.FullHeight := true;
    frmCustomFinishRequest.CCID :=  StrToIntDef(VarToStr(tvFormulas.DataController.GetValue(iRecordID, tvFormulasCCID.Index)),0);
    frmCustomFinishRequest.UserID := gasBinder.UserID;;
    frmCustomFinishRequest.ShowModal;
  finally
    frmCustomFinishRequest.Release;
  end;
end;

procedure TfrmCustomFinishesMain.tvFormulasEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvFormulasFormula_Link then AAllow := True;

end;

procedure TfrmCustomFinishesMain.tvRequestsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCustomFinishesMain.tvRequestsDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmCustomFinishRequest : TfrmCustomFinishRequest;
begin
  inherited;
  if tvRequests.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvRequests.Controller.SelectedRecords[0].RecordIndex;

  frmCustomFinishRequest := TfrmCustomFinishRequest.Create(Self);
  try
    frmCustomFinishRequest.JobID := StrToIntDef(VarToStr(tvRequests.DataController.GetValue(iRecordID, tvRequestsJobID.Index)),0);
    frmCustomFinishRequest.CustomColor := StrToIntDef(VarToStr(tvRequests.DataController.GetValue(iRecordID, tvRequestsCustomFinishNumber.Index)),0);
    frmCustomFinishRequest.RequestType := VarToStr(tvRequests.DataController.GetValue(iRecordID, tvRequestsSampleType.Index));
    frmCustomFinishRequest.FullHeight := true;
    frmCustomFinishRequest.CCID :=  StrToIntDef(VarToStr(tvRequests.DataController.GetValue(iRecordID, tvRequestsCCID.Index)),0);
    frmCustomFinishRequest.CAID :=  StrToIntDef(VarToStr(tvRequests.DataController.GetValue(iRecordID, tvRequestsCAID.Index)),0);
    frmCustomFinishRequest.UserID := gasBinder.UserID;;
    frmCustomFinishRequest.ShowModal;
  finally
    frmCustomFinishRequest.Release;
    qrySampleDoors.Close;
    qrySampleDoors.Open();
    qryRequests.Close;
    qryRequests.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomFinishesMain.tvRequestsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmCustomFinishesMain.WoodTypes2Click(Sender: TObject);
var
  frmCutTypesDEF : TfrmCutTypesDEF;
begin
  inherited;
  frmCutTypesDEF := TfrmCutTypesDEF.Create(Self);
  try
    frmCutTypesDEF.ShowModal;
  finally
    frmCutTypesDEF.Release;
  end;
end;

end.
