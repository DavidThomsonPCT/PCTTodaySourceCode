unit ufrmApplianceCatalogType;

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
  TfrmApplianceCatalogType = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvType: TcxGridDBTableView;
    lvType: TcxGridLevel;
    grdType: TcxGrid;
    dsType: TDataSource;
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
    qryType: TFDQuery;
    tvTypeID: TcxGridDBColumn;
    tvTypeType: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvTypeDblClick(Sender: TObject);
    procedure tvTypeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTypeCustomDrawColumnHeader(Sender: TcxGridTableView;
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
  frmApplianceCatalogType: TfrmApplianceCatalogType;

implementation

uses uGasBinder, udmApplianceCatalogType, ufrmApplianceCatalogTypeDEF,
    uGridOperations;

{$R *.dfm}

procedure TfrmApplianceCatalogType.btnNewClick(Sender: TObject);
var
  frmApplianceCatalogTypeDEF : TfrmApplianceCatalogTypeDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmApplianceCatalogTypeDEF := TfrmApplianceCatalogTypeDEF.Create(self);
  try
    frmApplianceCatalogTypeDEF.ID := 0;
    frmApplianceCatalogTypeDEF.UserID := gasBinder.UserID;
    frmApplianceCatalogTypeDEF.ShowModal;
  finally
    frmApplianceCatalogTypeDEF.Release;
    GetApplicationData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceCatalogType.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmApplianceCatalogType.FormShow(Sender: TObject);
begin
  inherited;

  SaveGridToRegistry(tvType);
  GetApplicationData;
end;

procedure TfrmApplianceCatalogType.GetApplicationData;
begin
  qryType.Close;
  qryType.Open;
end;

procedure TfrmApplianceCatalogType.tvTypeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmApplianceCatalogType.tvTypeDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmApplianceCatalogTypeDEF : TfrmApplianceCatalogTypeDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvType.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvType.DataController.GetValue(iRecordID, tvTypeID.Index));

  frmApplianceCatalogTypeDEF := TfrmApplianceCatalogTypeDEF.Create(self);
  try
    frmApplianceCatalogTypeDEF.ID := StrToIntDef(sID,0);
    frmApplianceCatalogTypeDEF.UserID := gasBinder.UserID;
    frmApplianceCatalogTypeDEF.ShowModal;
  finally
    frmApplianceCatalogTypeDEF.Release;
    GetApplicationData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceCatalogType.tvTypeEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


