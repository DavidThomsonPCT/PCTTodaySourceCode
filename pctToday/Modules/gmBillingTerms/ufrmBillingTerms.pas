unit ufrmBillingTerms;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.Actions, Vcl.ActnList, System.UITypes;

type
  TfrmBillingTerms = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvBillingTerms: TcxGridDBTableView;
    lvBillingTerms: TcxGridLevel;
    grdBillingTerms: TcxGrid;
    dsBillingTerms: TDataSource;
    tvBillingTermsID: TcxGridDBColumn;
    tvBillingTermsDescription: TcxGridDBColumn;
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
    datBillingTerms: TFDQuery;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolButton4: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvBillingTermsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure GetBillingTerms;
  public
    { Public declarations }
  end;

var
  frmBillingTerms: TfrmBillingTerms;

implementation

uses uGasBinder, udmBillingTerms, uGridOperations;

{$R *.dfm}

procedure TfrmBillingTerms.acCancelExecute(Sender: TObject);
begin
  inherited;
  datBillingTerms.Cancel;
end;

procedure TfrmBillingTerms.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datBillingTerms.State in [dsEdit, dsinsert] then datBillingTerms.Post;
end;

procedure TfrmBillingTerms.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datBillingTerms.Active and (datBillingTerms.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBillingTerms.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datBillingTerms.State in [dsEdit, dsinsert] then
      begin
        if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
          datBillingTerms.Post
        else
          datBillingTerms.Cancel;
      end;
end;

procedure TfrmBillingTerms.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmBillingTerms.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvBillingTerms);
  GetBillingTerms;
end;

procedure TfrmBillingTerms.GetBillingTerms;
begin
  datBillingTerms.Close;
  datBillingTerms.Open();
end;

procedure TfrmBillingTerms.tvBillingTermsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.


