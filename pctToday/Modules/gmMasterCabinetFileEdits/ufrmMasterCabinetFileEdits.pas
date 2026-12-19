unit ufrmMasterCabinetFileEdits;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, cxButtons, Winapi.ShellAPI;

type
  TfrmMasterCabinetFileEdits = class(TPCTSecureForm)
    tvEdits: TcxGridDBTableView;
    lvEdits: TcxGridLevel;
    grdEdits: TcxGrid;
    dsEdits: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryEdits: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvEditsID: TcxGridDBColumn;
    tvEditsDescription: TcxGridDBColumn;
    tvEditsLayout: TcxGridDBColumn;
    tvEditsWalls: TcxGridDBColumn;
    tvEditsCabinets: TcxGridDBColumn;
    tvEditsDrawingNotes: TcxGridDBColumn;
    tvEditsJobNum: TcxGridDBColumn;
    tvEditsLoggedBy: TcxGridDBColumn;
    tvEditsLoggedDate: TcxGridDBColumn;
    tvEditsCancelledDate: TcxGridDBColumn;
    tvEditsStage: TcxGridDBColumn;
    tvEditsProjectName: TcxGridDBColumn;
    tvEditsBuilder: TcxGridDBColumn;
    tvEditsVersion: TcxGridDBColumn;
    tvEditsMasterFileOverallStatus: TcxGridDBColumn;
    tvEditsNumberOfPlanAffected: TcxGridDBColumn;
    tvEditsNumberOfLotsAffected: TcxGridDBColumn;
    btnJobSearch: TcxButton;
    tvEditsJobID: TcxGridDBColumn;
    tvEditsMasterCabinetFileID: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    MasterFileEditCategories1: TMenuItem;
    tvEditsCategory: TcxGridDBColumn;
    btnHowTo: TcxButton;
    qryGetHowToLink: TFDQuery;
    tvEditsCompletedDate: TcxGridDBColumn;
    tvEditsPriority: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvEditsDblClick(Sender: TObject);
    procedure tvEditsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvEditsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnJobSearchClick(Sender: TObject);
    procedure MasterFileEditCategories1Click(Sender: TObject);
    procedure btnHowToClick(Sender: TObject);
    procedure tvEditsPriorityStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMasterCabinetFileEdits: TfrmMasterCabinetFileEdits;

implementation

uses uGasBinder, ufrmMasterCabinetFileEditsDEF, uGridOperations, udmMasterCabinetFileEdits,
  ufrmEditsJobSearch, ufrmMasterFileEditsCategoriesDEF;

{$R *.dfm}

procedure TfrmMasterCabinetFileEdits.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdEdits, False, True, True, 'xls');
  end;
end;

procedure TfrmMasterCabinetFileEdits.btnHowToClick(Sender: TObject);
begin
  inherited;
  qryGetHowToLink.Close;
  qryGetHowToLink.Open();
  if (qryGetHowToLink.RecordCount = 1) and (Length(qryGetHowToLink.FieldByName('Value').AsString) > 0) then
    ShellExecute(0, 'open', PChar(qryGetHowToLink.FieldByName('Value').AsString), nil, nil, SW_SHOWNORMAL);
  qryGetHowToLink.Close;
end;

procedure TfrmMasterCabinetFileEdits.btnJobSearchClick(Sender: TObject);
var
  frmEditsJobSearch: TfrmEditsJobSearch;
  frmMasterCabinetFileEditsDEF : TfrmMasterCabinetFileEditsDEF;
  FJobID, FMasterCabinetFileID: integer;
begin
  inherited;
  FJobID := 0;
  frmEditsJobSearch := TfrmEditsJobSearch.Create(Self);
  try
    frmEditsJobSearch.ShowModal;
  finally
    FJobID := frmEditsJobSearch.JobID;
    FMasterCabinetFileID := frmEditsJobSearch.MasterCabinetFileID;
    frmEditsJobSearch.Release;
  end;

  if FJobID <> 0 then
  begin
    frmMasterCabinetFileEditsDEF := TfrmMasterCabinetFileEditsDEF.Create(self);
    try
      frmMasterCabinetFileEditsDEF.ID := 0;
      frmMasterCabinetFileEditsDEF.MasterCabinetFileID := FMasterCabinetFileID;
      frmMasterCabinetFileEditsDEF.JobID := FJobID;
      frmMasterCabinetFileEditsDEF.UserID := gasBinder.UserID;
      frmMasterCabinetFileEditsDEF.ShowModal;
    finally
      frmMasterCabinetFileEditsDEF.Release;
      GetData;
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmMasterCabinetFileEdits.FormCreate(Sender: TObject);
begin
  FormRev := '1.0q';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmMasterCabinetFileEdits.FormShow(Sender: TObject);
begin
  inherited;

  tvEdits.DataController.Filter.BeginUpdate;
  try
    tvEdits.DataController.Filter.Root.Clear;
    tvEdits.DataController.Filter.Root.AddItem(tvEditsCancelledDate, foEqual, NULL, 'Not Cancelled');
  finally
    tvEdits.DataController.Filter.Active := True;
    tvEdits.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvEdits);
  GetData;
end;

procedure TfrmMasterCabinetFileEdits.GetData;
begin
  qryEdits.Close;
  qryEdits.Open();
  btnExpandAll.Click;
end;

procedure TfrmMasterCabinetFileEdits.MasterFileEditCategories1Click(
  Sender: TObject);
var
  frmMasterFileEditsCategoriesDEF: TfrmMasterFileEditsCategoriesDEF;
begin
  inherited;
  frmMasterFileEditsCategoriesDEF := TfrmMasterFileEditsCategoriesDEF.Create(Self);
  try
    frmMasterFileEditsCategoriesDEF.ShowModal;
  finally
    frmMasterFileEditsCategoriesDEF.Release;
  end;
end;

procedure TfrmMasterCabinetFileEdits.tvEditsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMasterCabinetFileEdits.tvEditsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID, sJobID, sMasterCabinetFileID: String;
  frmMasterCabinetFileEditsDEF : TfrmMasterCabinetFileEditsDEF;
begin
  inherited;
  if tvEdits.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvEdits.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvEdits.DataController.GetValue(iRecordID, tvEditsID.Index));
  sJobID := VarToStr(tvEdits.DataController.GetValue(iRecordID, tvEditsJobID.Index));
  sMasterCabinetFileID := VarToStr(tvEdits.DataController.GetValue(iRecordID, tvEditsMasterCabinetFileID.Index));

 frmMasterCabinetFileEditsDEF := TfrmMasterCabinetFileEditsDEF.Create(self);
 try
    frmMasterCabinetFileEditsDEF.ID := StrToIntDef(sID,0);
    frmMasterCabinetFileEditsDEF.MasterCabinetFileID := StrToIntDef(sMasterCabinetFileID,0);
    frmMasterCabinetFileEditsDEF.JobID := StrToIntDef(sJobID,0);
    frmMasterCabinetFileEditsDEF.UserID := gasBinder.UserID;
    frmMasterCabinetFileEditsDEF.ShowModal;
  finally
    frmMasterCabinetFileEditsDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMasterCabinetFileEdits.tvEditsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmMasterCabinetFileEdits.tvEditsPriorityStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'High') then AStyle := dmMasterCabinetFileEdits.styPriorityHigh
  else
  if ContainsText(cellValue, 'Med') then AStyle := dmMasterCabinetFileEdits.styPriorityMedium
  else
  if ContainsText(cellValue, 'Low') then AStyle := dmMasterCabinetFileEdits.styPriorityLow;
end;

end.


