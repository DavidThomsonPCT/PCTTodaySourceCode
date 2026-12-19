unit ufrmCustomMaterialRequest;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxMemo;

type
  TfrmCustomMaterialRequest = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvRequest: TcxGridDBTableView;
    lvRequest: TcxGridLevel;
    grdRequest: TcxGrid;
    dsRequest: TDataSource;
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
    qryRequest: TFDQuery;
    tvRequestRequestID: TcxGridDBColumn;
    tvRequestJobID: TcxGridDBColumn;
    tvRequestRequestTypeID: TcxGridDBColumn;
    tvRequestRequestType: TcxGridDBColumn;
    tvRequestProductLineID: TcxGridDBColumn;
    tvRequestVendorID: TcxGridDBColumn;
    tvRequestMaterialType: TcxGridDBColumn;
    tvRequestMaterialDescription: TcxGridDBColumn;
    tvRequestSquareFoot: TcxGridDBColumn;
    tvRequestComments: TcxGridDBColumn;
    tvRequestPriceNeededDate: TcxGridDBColumn;
    tvRequestSampleNeededDate: TcxGridDBColumn;
    tvRequestRequestIssuedBy: TcxGridDBColumn;
    tvRequestRequestIssuedDate: TcxGridDBColumn;
    tvRequestSentToVendorBy: TcxGridDBColumn;
    tvRequestSentToVendorDate: TcxGridDBColumn;
    tvRequestAckByVendorBy: TcxGridDBColumn;
    tvRequestAckByVendorDate: TcxGridDBColumn;
    tvRequestCompleteBy: TcxGridDBColumn;
    tvRequestCompleteDate: TcxGridDBColumn;
    tvRequestReceivedBy: TcxGridDBColumn;
    tvRequestReceivedDate: TcxGridDBColumn;
    tvRequestDeliveryToCustomerBy: TcxGridDBColumn;
    tvRequestDeliveryToCustomerDate: TcxGridDBColumn;
    tvRequestCancelledBy: TcxGridDBColumn;
    tvRequestCancelledDate: TcxGridDBColumn;
    tvRequestCancelledReason: TcxGridDBColumn;
    tvRequestWebURL: TcxGridDBColumn;
    tvRequestJobNum: TcxGridDBColumn;
    tvRequestPart: TcxGridDBColumn;
    tvRequestContractor: TcxGridDBColumn;
    tvRequestJob_Name: TcxGridDBColumn;
    tvRequestJob_Location: TcxGridDBColumn;
    tvRequestStreet_Num: TcxGridDBColumn;
    tvRequestStreet_Name: TcxGridDBColumn;
    tvRequestZip: TcxGridDBColumn;
    tvRequestStage: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvRequestDblClick(Sender: TObject);
    procedure tvRequestEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRequestCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);

  private
    { Private declarations }
    procedure GetRequestData;
  public
    { Public declarations }
  end;

var
  frmCustomMaterialRequest: TfrmCustomMaterialRequest;

implementation

uses uGasBinder, udmCustomMaterialRequest, ufrmCustomMaterialRequestDEF, uGridOperations;

{$R *.dfm}

procedure TfrmCustomMaterialRequest.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmCustomMaterialRequest.FormShow(Sender: TObject);
begin
  inherited;

  tvRequest.DataController.Filter.BeginUpdate;
  try
    tvRequest.DataController.Filter.Root.Clear;
    tvRequest.DataController.Filter.Root.AddItem(tvRequestStage, foNotEqual, '6 - Custom Material Delivered to Customer', '6 - Custom Material Delivered to Customer');
    tvRequest.DataController.Filter.Root.AddItem(tvRequestStage, foNotEqual, '7 - Cancelled', '7 - Cancelled');
  finally
    tvRequest.DataController.Filter.Active := True;
    tvRequest.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvRequest);
  GetRequestData;
  btnExpandAll.Click;
end;

procedure TfrmCustomMaterialRequest.GetRequestData;
begin
  qryRequest.Close;
  qryRequest.Open;
end;

procedure TfrmCustomMaterialRequest.tvRequestCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomMaterialRequest.tvRequestDblClick(Sender: TObject);
var
  iRecordID : integer;
  iRequestID, iJobID: Integer;
  frmCustomMaterialRequestDEF : TfrmCustomMaterialRequestDEF;
begin
  inherited;
  if tvRequest.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvRequest.Controller.SelectedRecords[0].RecordIndex;
  iRequestID := StrToIntDef(VarToStr(tvRequest.DataController.GetValue(iRecordID, tvRequestRequestID.Index)),0);
  iJobID := StrToIntDef(VarToStr(tvRequest.DataController.GetValue(iRecordID, tvRequestJobID.Index)),0);

  frmCustomMaterialRequestDEF := TfrmCustomMaterialRequestDEF.Create(self);
  try
    frmCustomMaterialRequestDEF.RequestID := iRequestID;
    frmCustomMaterialRequestDEF.JobID := iJobID;
    frmCustomMaterialRequestDEF.UserID := gasBinder.UserID;
    frmCustomMaterialRequestDEF.ShowModal;
  finally
    frmCustomMaterialRequestDEF.Release;
    GetRequestData;
    btnExpandAll.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCustomMaterialRequest.tvRequestEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.




