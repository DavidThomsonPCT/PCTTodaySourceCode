unit ufrmProductLineAuditTemplate;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxMemo,
  cxDropDownEdit, cxImageComboBox, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxCurrencyEdit, cxCalendar, cxHyperLinkEdit, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts;

type
  TfrmProductLineAuditTemplate = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnNew: TToolButton;
    ToolButton5: TToolButton;
    tvTemplate: TcxGridDBTableView;
    lvTemplate: TcxGridLevel;
    grdTemplate: TcxGrid;
    qryTemplate: TADODataSet;
    dsTemplate: TDataSource;
    tvTemplateID: TcxGridDBColumn;
    tvTemplateDescription: TcxGridDBColumn;
    tvTemplateExplaination: TcxGridDBColumn;
    tvTemplateStage: TcxGridDBColumn;
    tvTemplateSortOrder: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvTemplateProductLine: TcxGridDBColumn;
    tvTemplateEffectiveDate: TcxGridDBColumn;
    tvTemplateClosedDate: TcxGridDBColumn;
    tvTemplateLinkToDoc: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvTemplateDblClick(Sender: TObject);
    procedure tvTemplateCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTemplateEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTemplateProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProductLineAuditTemplate: TfrmProductLineAuditTemplate;

implementation

uses uGasBinder, udmProductLineAuditTemplate, ufrmProductLineAuditTemplateDEF,
  uGridOperations;

{$R *.dfm}

procedure TfrmProductLineAuditTemplate.btnNewClick(Sender: TObject);
var
  frmProductLineAuditTemplateDEF: TfrmProductLineAuditTemplateDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmProductLineAuditTemplateDEF := TfrmProductLineAuditTemplateDEF.Create(self);
  try
    frmProductLineAuditTemplateDEF.ID := -1;
    frmProductLineAuditTemplateDEF.UserID := gasBinder.UserID;
    frmProductLineAuditTemplateDEF.ShowModal;
  finally
    frmProductLineAuditTemplateDEF.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLineAuditTemplate.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;
end;

procedure TfrmProductLineAuditTemplate.FormShow(Sender: TObject);
begin
  inherited;
  tvTemplate.DataController.Filter.BeginUpdate;
  try
    tvTemplate.DataController.Filter.Root.Clear;
    tvTemplate.DataController.Filter.Root.AddItem
          (tvTemplateClosedDate, foEqual, NULL ,'Not Closed');
  finally
    tvTemplate.DataController.Filter.Active := True;
    tvTemplate.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvTemplate);

  qryTemplate.Close;
  qryTemplate.Open;
end;

procedure TfrmProductLineAuditTemplate.tvTemplateCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductLineAuditTemplate.tvTemplateDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLineAuditTemplateDEF: TfrmProductLineAuditTemplateDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      try
        frmProductLineAuditTemplateDEF := TfrmProductLineAuditTemplateDEF.Create(self);

        iRecordID := tvTemplate.Controller.SelectedRecords[0].RecordIndex;

        frmProductLineAuditTemplateDEF.ID := tvTemplate.DataController.GetValue(iRecordID, tvTemplateID.Index);
        frmProductLineAuditTemplateDEF.UserID := gasBinder.UserID;
        frmProductLineAuditTemplateDEF.ShowModal;
      finally
        frmProductLineAuditTemplateDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLineAuditTemplate.tvTemplateEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvTemplateLinkToDoc then AAllow := True;
end;

procedure TfrmProductLineAuditTemplate.tvTemplateProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Design')) then aStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Floor')) then aStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window')) then aStyle := gasBinder.styWindow;
end;

end.

