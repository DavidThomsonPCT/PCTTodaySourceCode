unit ufrmCustomerPaymentMethod;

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
  TfrmCustomerPaymentMethod = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvMethod: TcxGridDBTableView;
    lvMethod: TcxGridLevel;
    grdMethod: TcxGrid;
    dsMethod: TDataSource;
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
    qryMethod: TFDQuery;
    tvMethodID: TcxGridDBColumn;
    tvMethodMethod: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvMethodDblClick(Sender: TObject);
    procedure tvMethodEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMethodCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetMethodData;
  public
    { Public declarations }
  end;

var
  frmCustomerPaymentMethod: TfrmCustomerPaymentMethod;

implementation

uses uGasBinder, udmCustomerPaymentMethod, ufrmCustomerPaymentMethodDEF,
    uGridOperations;

{$R *.dfm}

procedure TfrmCustomerPaymentMethod.btnNewClick(Sender: TObject);
var
  frmCustomerPaymentMethodDEF : TfrmCustomerPaymentMethodDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmCustomerPaymentMethodDEF := TfrmCustomerPaymentMethodDEF.Create(self);
  try
    frmCustomerPaymentMethodDEF.ID := 0;
    frmCustomerPaymentMethodDEF.UserID := gasBinder.UserID;
    frmCustomerPaymentMethodDEF.ShowModal;
  finally
    frmCustomerPaymentMethodDEF.Release;
    GetMethodData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCustomerPaymentMethod.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmCustomerPaymentMethod.FormShow(Sender: TObject);
begin
  inherited;

  SaveGridToRegistry(tvMethod);
  GetMethodData;
end;

procedure TfrmCustomerPaymentMethod.GetMethodData;
begin
  qryMethod.Close;
  qryMethod.Open;
end;

procedure TfrmCustomerPaymentMethod.tvMethodCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerPaymentMethod.tvMethodDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmCustomerPaymentMethodDEF : TfrmCustomerPaymentMethodDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvMethod.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvMethod.DataController.GetValue(iRecordID, tvMethodID.Index));

  frmCustomerPaymentMethodDEF := TfrmCustomerPaymentMethodDEF.Create(self);
  try
    frmCustomerPaymentMethodDEF.ID := StrToIntDef(sID,0);
    frmCustomerPaymentMethodDEF.UserID := gasBinder.UserID;
    frmCustomerPaymentMethodDEF.ShowModal;
  finally
    frmCustomerPaymentMethodDEF.Release;
    GetMethodData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCustomerPaymentMethod.tvMethodEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


