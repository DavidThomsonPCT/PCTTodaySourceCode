unit ufrmCustomerPayments;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxBlobEdit, dxUIAClasses;

type
  TfrmCustomerPayments = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvCustomerPayments: TcxGridDBTableView;
    lvCustomerPayments: TcxGridLevel;
    grdCustomerPayments: TcxGrid;
    dsPayments: TDataSource;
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
    qryPayments: TFDQuery;
    tvCustomerPaymentsID: TcxGridDBColumn;
    tvCustomerPaymentsProductLineID: TcxGridDBColumn;
    tvCustomerPaymentsPaymentReceived: TcxGridDBColumn;
    tvCustomerPaymentsPaymentMethodID: TcxGridDBColumn;
    tvCustomerPaymentsNotes: TcxGridDBColumn;
    tvCustomerPaymentsLoggedBy: TcxGridDBColumn;
    tvCustomerPaymentsLoggedDate: TcxGridDBColumn;
    tvCustomerPaymentsMethod: TcxGridDBColumn;
    tvCustomerPaymentsProductLine: TcxGridDBColumn;
    tvCustomerPaymentsProductID: TcxGridDBColumn;
    tvCustomerPaymentsPaymentAmount: TcxGridDBColumn;
    GroupBox1: TGroupBox;
    edtJobSearch: TEdit;
    tvCustomerPaymentsJobNum: TcxGridDBColumn;
    tvCustomerPaymentsAmount: TcxGridDBColumn;
    tvCustomerPaymentsReceived: TcxGridDBColumn;
    tvCustomerPaymentsReference: TcxGridDBColumn;
    tvCustomerPaymentsSupportDocument: TcxGridDBColumn;
    tvCustomerPaymentsComments: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCustomerPaymentsDblClick(Sender: TObject);
    procedure tvCustomerPaymentsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCustomerPaymentsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure GetPayments;
    procedure JobSearch(const aSearch: String);
  public
    { Public declarations }
  end;

var
  frmCustomerPayments: TfrmCustomerPayments;

implementation

uses uGasBinder, udmCustomerPayments, ufrmCustomerPaymentSummary, uGridOperations,
  ufrmFindJobPayments;

{$R *.dfm}

procedure TfrmCustomerPayments.edtJobSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

procedure TfrmCustomerPayments.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;
end;

procedure TfrmCustomerPayments.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvCustomerPayments);
  GetPayments;
end;

procedure TfrmCustomerPayments.GetPayments;
begin
  qryPayments.Close;
  qryPayments.Open;
end;

procedure TfrmCustomerPayments.JobSearch(const aSearch: String);
var
  iJobNum: Integer;
  frmCustomerPaymentSummary : TfrmCustomerPaymentSummary;
begin
  Screen.Cursor := crSQLWait;
  if FindJobPayments(edtJobSearch.Text, iJobNum) then
  begin
    frmCustomerPaymentSummary := TfrmCustomerPaymentSummary.Create(self);
    try
      frmCustomerPaymentSummary.JobNum := iJobNum;
      frmCustomerPaymentSummary.UserID := gasBinder.UserID;
      frmCustomerPaymentSummary.ShowModal;
    finally
      frmCustomerPaymentSummary.Release;
      GetPayments;
      Screen.Cursor := crDefault;
    end;
  end;
  Screen.Cursor := crDefault;
  btnRefreshGrid.Click;
end;

procedure TfrmCustomerPayments.tvCustomerPaymentsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerPayments.tvCustomerPaymentsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sPaymentID, sJobNum: String;
  frmCustomerPaymentSummary : TfrmCustomerPaymentSummary;
begin
  inherited;
  if tvCustomerPayments.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  iRecordID := tvCustomerPayments.Controller.SelectedRecords[0].RecordIndex;
  sPaymentID := VarToStr(tvCustomerPayments.DataController.GetValue(iRecordID, tvCustomerPaymentsID.Index));
  sJobNum := VarToStr(tvCustomerPayments.DataController.GetValue(iRecordID, tvCustomerPaymentsJobNum.Index));

  frmCustomerPaymentSummary := TfrmCustomerPaymentSummary.Create(self);
  try
    frmCustomerPaymentSummary.JobNum := StrToIntDef(sJobNum,0);
    frmCustomerPaymentSummary.UserID := gasBinder.UserID;
    frmCustomerPaymentSummary.ShowModal;
  finally
    frmCustomerPaymentSummary.Release;
    GetPayments;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCustomerPayments.tvCustomerPaymentsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.




