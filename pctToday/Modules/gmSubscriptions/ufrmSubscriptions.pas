unit ufrmSubscriptions;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.ImageList, Vcl.ImgList,
  cxImageList, cxVariants, System.DateUtils, cxDateUtils, dxPScxDBEditorLnks,
  dxPSTextLnk, System.Types, cxGridExportLink, JvCreateProcess, cxBlobEdit,
  cxHyperLinkEdit, dxSpellCheckerCore, dxSpellChecker;

type
  TfrmSubscriptions = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvSubscriptions: TcxGridDBTableView;
    lvSubscriptions: TcxGridLevel;
    grdSubscriptions: TcxGrid;
    dsSubscriptions: TDataSource;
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
    qrySubscriptions: TFDQuery;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    SaveDialog1: TSaveDialog;
    tvSubscriptionsID: TcxGridDBColumn;
    tvSubscriptionsCompany: TcxGridDBColumn;
    tvSubscriptionsProduct: TcxGridDBColumn;
    tvSubscriptionsNotes: TcxGridDBColumn;
    tvSubscriptionsPurchasedDate: TcxGridDBColumn;
    tvSubscriptionsRenewalPeriodID: TcxGridDBColumn;
    tvSubscriptionsRenewalPeriod: TcxGridDBColumn;
    tvSubscriptionsPaymentID: TcxGridDBColumn;
    tvSubscriptionsPaymentRenewal: TcxGridDBColumn;
    tvSubscriptionsAmount: TcxGridDBColumn;
    tvSubscriptionsSeatCount: TcxGridDBColumn;
    tvSubscriptionsAdminUser: TcxGridDBColumn;
    tvSubscriptionsClosedDate: TcxGridDBColumn;
    tvSubscriptionsClosedBy: TcxGridDBColumn;
    tvSubscriptionsClosedReason: TcxGridDBColumn;
    tvSubscriptionsUserCount: TcxGridDBColumn;
    tvSubscriptionsWebSite: TcxGridDBColumn;
    tvSubscriptionsYearlyCost: TcxGridDBColumn;
    ToolButton4: TToolButton;
    btnNew: TToolButton;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Payments1: TMenuItem;
    Periods1: TMenuItem;
    dxSpellChecker1: TdxSpellChecker;
    tvSubscriptionsStatementDescription: TcxGridDBColumn;
    tvSubscriptionsLastRenewedDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSubscriptionsDblClick(Sender: TObject);
    procedure tvSubscriptionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSubscriptionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExportClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure Payments1Click(Sender: TObject);
    procedure Periods1Click(Sender: TObject);
  private
    procedure GetSubscriptions;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSubscriptions: TfrmSubscriptions;

implementation

uses uGasBinder, udmSubscriptions, ufrmSubscriptionsDEF, uGridOperations,
  ufrmSubscriptionPaymentsDEF, ufrmSubscriptionPeriodsDEF;

{$R *.dfm}

procedure TfrmSubscriptions.btnExportClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdSubscriptions, False, True, True, 'xls');
  end;
end;

procedure TfrmSubscriptions.btnNewClick(Sender: TObject);
var
  frmSubscriptionsDEF: TfrmSubscriptionsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmSubscriptionsDEF := TfrmSubscriptionsDEF.Create(Self);
  try
    frmSubscriptionsDEF.ID := 0;
    frmSubscriptionsDEF.UserID := gasBinder.UserID;
    frmSubscriptionsDEF.ShowModal;
  finally
    frmSubscriptionsDEF.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSubscriptions.FormCreate(Sender: TObject);
begin
  FormRev := '1.0i';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmSubscriptions.FormShow(Sender: TObject);
begin
  inherited;
  tvSubscriptions.DataController.Filter.BeginUpdate;
  try
    tvSubscriptions.DataController.Filter.Root.Clear;
    tvSubscriptions.DataController.Filter.Root.AddItem
          (tvSubscriptionsClosedDate, foEqual, NULL ,'Open Subscriptions');
  finally
    tvSubscriptions.DataController.Filter.Active := True;
    tvSubscriptions.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvSubscriptions);
  GetSubscriptions;
end;

procedure TfrmSubscriptions.GetSubscriptions;
begin
  qrySubscriptions.Close;
  qrySubscriptions.Open();
end;

procedure TfrmSubscriptions.Payments1Click(Sender: TObject);
var
  frmSubscriptionPaymentsDEF: TfrmSubscriptionPaymentsDEF;
begin
  inherited;
  frmSubscriptionPaymentsDEF := TfrmSubscriptionPaymentsDEF.Create(Self);
  try
    frmSubscriptionPaymentsDEF.ShowModal;
  finally
    frmSubscriptionPaymentsDEF.Release;
  end;
end;

procedure TfrmSubscriptions.Periods1Click(Sender: TObject);
var
  frmSubscriptionPeriodsDEF: TfrmSubscriptionPeriodsDEF;
begin
  inherited;
  frmSubscriptionPeriodsDEF := TfrmSubscriptionPeriodsDEF.Create(Self);
  try
    frmSubscriptionPeriodsDEF.ShowModal;
  finally
    frmSubscriptionPeriodsDEF.Release;
  end;
end;

procedure TfrmSubscriptions.tvSubscriptionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSubscriptions.tvSubscriptionsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  frmSubscriptionsDEF: TfrmSubscriptionsDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvSubscriptions.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvSubscriptions.DataController.GetValue(iRecordID, tvSubscriptionsID.Index));
      frmSubscriptionsDEF := TfrmSubscriptionsDEF.Create(Self);
      try
        frmSubscriptionsDEF.ID := StrToIntDef(sID,0);
        frmSubscriptionsDEF.UserID := gasBinder.UserID;
        frmSubscriptionsDEF.ShowModal;
      finally
        frmSubscriptionsDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSubscriptions.tvSubscriptionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvSubscriptionsWebSite then AAllow := True;
end;

end.


