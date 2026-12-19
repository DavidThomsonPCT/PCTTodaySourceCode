unit ufrmCustomerPaymentApplication;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmCustomerPaymentApplication = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvApplication: TcxGridDBTableView;
    lvApplication: TcxGridLevel;
    grdApplication: TcxGrid;
    dsApplication: TDataSource;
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
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    qryApplication: TFDQuery;
    tvApplicationID: TcxGridDBColumn;
    tvApplicationApplication: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvApplicationDblClick(Sender: TObject);
    procedure tvApplicationEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvApplicationCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetApplicationData;
  public
    { Public declarations }
  end;

var
  frmCustomerPaymentApplication: TfrmCustomerPaymentApplication;

implementation

uses uGasBinder, udmCustomerPaymentApplication, ufrmCustomerPaymentApplicationDEF,
    uGridOperations;

{$R *.dfm}

procedure TfrmCustomerPaymentApplication.btnNewClick(Sender: TObject);
var
  frmCustomerPaymentApplicationDEF : TfrmCustomerPaymentApplicationDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmCustomerPaymentApplicationDEF := TfrmCustomerPaymentApplicationDEF.Create(self);
  try
    frmCustomerPaymentApplicationDEF.ID := 0;
    frmCustomerPaymentApplicationDEF.UserID := gasBinder.UserID;
    frmCustomerPaymentApplicationDEF.ShowModal;
  finally
    frmCustomerPaymentApplicationDEF.Release;
    GetApplicationData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCustomerPaymentApplication.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
end;

procedure TfrmCustomerPaymentApplication.FormShow(Sender: TObject);
begin
  inherited;

  SaveGridToRegistry(tvApplication);
  GetApplicationData;
end;

procedure TfrmCustomerPaymentApplication.GetApplicationData;
begin
  qryApplication.Close;
  qryApplication.Open;
end;

procedure TfrmCustomerPaymentApplication.tvApplicationCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerPaymentApplication.tvApplicationDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmCustomerPaymentApplicationDEF : TfrmCustomerPaymentApplicationDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvApplication.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvApplication.DataController.GetValue(iRecordID, tvApplicationID.Index));

  frmCustomerPaymentApplicationDEF := TfrmCustomerPaymentApplicationDEF.Create(self);
  try
    frmCustomerPaymentApplicationDEF.ID := StrToIntDef(sID,0);
    frmCustomerPaymentApplicationDEF.UserID := gasBinder.UserID;
    frmCustomerPaymentApplicationDEF.ShowModal;
  finally
    frmCustomerPaymentApplicationDEF.Release;
    GetApplicationData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCustomerPaymentApplication.tvApplicationEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


