unit ufrmOptionsSelector;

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
  System.Types, dxUIAClasses, cxCheckBox;

type
  TfrmOptionsSelector = class(TPCTSecureForm)
    tvOptionsSelector: TcxGridDBTableView;
    lvOptionsSelector: TcxGridLevel;
    grdOptionsSelector: TcxGrid;
    ds: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    qry: TFDQuery;
    tvOptionsSelectorProjectID: TcxGridDBColumn;
    tvOptionsSelectorProjectOptionsPricingProgramID: TcxGridDBColumn;
    tvOptionsSelectorPlanID: TcxGridDBColumn;
    tvOptionsSelectorProjectOptionsID: TcxGridDBColumn;
    tvOptionsSelectorPrice: TcxGridDBColumn;
    tvOptionsSelectorProjectName: TcxGridDBColumn;
    tvOptionsSelectorBuilderID: TcxGridDBColumn;
    tvOptionsSelectorBuilder: TcxGridDBColumn;
    tvOptionsSelectorProgramName: TcxGridDBColumn;
    tvOptionsSelectorJobID: TcxGridDBColumn;
    tvOptionsSelectorJobNum: TcxGridDBColumn;
    tvOptionsSelectorPart: TcxGridDBColumn;
    tvOptionsSelectorQty: TcxGridDBColumn;
    tvOptionsSelectorLocationID: TcxGridDBColumn;
    tvOptionsSelectorPlan: TcxGridDBColumn;
    tvOptionsSelectorLotPrice: TcxGridDBColumn;
    tvOptionsSelectorRevisionID: TcxGridDBColumn;
    tvOptionsSelectorRevisionDescription: TcxGridDBColumn;
    tvOptionsSelectorBillingContact: TcxGridDBColumn;
    tvOptionsSelectorFinalVersionDate: TcxGridDBColumn;
    tvOptionsSelectorLotNum: TcxGridDBColumn;
    tvOptionsSelectorOCIPRequired: TcxGridDBColumn;
    tvOptionsSelectorVersion: TcxGridDBColumn;
    tvOptionsSelectorMarkUp: TcxGridDBColumn;
    tvOptionsSelectorRevisionStatus: TcxGridDBColumn;
    tvOptionsSelectorpd_MeetingRequiredBox: TcxGridDBColumn;
    cbRetailVersion: TCheckBox;
    Button2: TButton;
    tvOptionsSelectorVersionStatusID: TcxGridDBColumn;
    tvOptionsSelectorMainCategory: TcxGridDBColumn;
    tvOptionsSelectorOptionCode: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvOptionsSelectorDblClick(Sender: TObject);
    procedure tvOptionsSelectorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOptionsSelectorCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvOptionsSelectorRevisionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure Button2Click(Sender: TObject);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOptionsSelector: TfrmOptionsSelector;

implementation

uses uGasBinder, uGridOperations, udmOptionsSelector, ufrmLotSelectionVersions,
  ufrmStructuralOptionsAffected;

{$R *.dfm}


procedure TfrmOptionsSelector.Button2Click(Sender: TObject);
var
  frmStructuralOptionsAffected: TfrmStructuralOptionsAffected;
  iRecordID : integer;
  sProjectID : String;
begin
  inherited;
  if tvOptionsSelector.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvOptionsSelector.Controller.SelectedRecords[0].RecordIndex;
  sProjectID := VarToStr(tvOptionsSelector.DataController.GetValue(iRecordID, tvOptionsSelectorProjectID.Index));

  frmStructuralOptionsAffected := TfrmStructuralOptionsAffected.Create(Self);
  try
    frmStructuralOptionsAffected.ProjectID := StrToIntDef(sProjectID,0);
    frmStructuralOptionsAffected.ShowModal;
  finally
    frmStructuralOptionsAffected.Release;
  end;
end;

procedure TfrmOptionsSelector.FormCreate(Sender: TObject);
begin
  FormRev := '0.0v';
  inherited;
end;

procedure TfrmOptionsSelector.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvOptionsSelector);
  GetData;
end;

procedure TfrmOptionsSelector.GetData;
begin
  qry.Close;
  qry.Open;
end;

procedure TfrmOptionsSelector.tvOptionsSelectorCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmOptionsSelector.tvOptionsSelectorDblClick(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmLotSelectionVersions : TfrmLotSelectionVersions;
begin
  inherited;
  if tvOptionsSelector.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvOptionsSelector.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvOptionsSelector.DataController.GetValue(iRecordID, tvOptionsSelectorJobID.Index));

  frmLotSelectionVersions := TfrmLotSelectionVersions.Create(self);
  try
    frmLotSelectionVersions.JobID := StrToIntDef(sJobID,0);
    frmLotSelectionVersions.UserID := gasBinder.UserID;
    frmLotSelectionVersions.ShowModal;
  finally
    frmLotSelectionVersions.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOptionsSelector.tvOptionsSelectorEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmOptionsSelector.tvOptionsSelectorRevisionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Active' then AStyle := dmOptionsSelector .styActive;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Submitted' then AStyle := dmOptionsSelector.stySubmitted;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Customer Approved' then AStyle := dmOptionsSelector.styCustomerApproved;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Builder Approved' then AStyle := dmOptionsSelector.styBuilderApproved;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Cancelled' then AStyle := dmOptionsSelector.styCancelled;
end;

end.


