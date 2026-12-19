unit ufrmPhoneList;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxLabel,
  dxBarBuiltInMenu, cxPC, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxDBEdit,
  dxUIAClasses, cxHyperLinkEdit, frxClass, frxDBSet, frCoreClasses;

type
  TfrmPhoneList = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    ToolButton3: TToolButton;
    ToolButton2: TToolButton;
    cxStyleRepository1: TcxStyleRepository;
    styJobTitle: TcxStyle;
    styPhoneOdd: TcxStyle;
    styHeader: TcxStyle;
    qryAux: TFDQuery;
    dsAux: TDataSource;
    cxPageControl1: TcxPageControl;
    tsEmployeeExt: TcxTabSheet;
    pnlRight: TPanel;
    Panel2: TPanel;
    grdAux: TcxGrid;
    tvAux: TcxGridDBTableView;
    tvAuxID: TcxGridDBColumn;
    tvAuxDescription: TcxGridDBColumn;
    tvAuxExtension: TcxGridDBColumn;
    tvAuxPhone: TcxGridDBColumn;
    lvAux: TcxGridLevel;
    pnlLeft: TPanel;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    tsPDSCellPhone: TcxTabSheet;
    tvCell1: TcxGridDBTableView;
    lvCell1: TcxGridLevel;
    grdCell1: TcxGrid;
    tvCell2: TcxGridDBTableView;
    lvCell2: TcxGridLevel;
    grdCell2: TcxGrid;
    tvCell3: TcxGridDBTableView;
    lvCell3: TcxGridLevel;
    grdCell3: TcxGrid;
    qryCell1: TFDQuery;
    dsCell1: TDataSource;
    qryCell2: TFDQuery;
    dsCell2: TDataSource;
    qryCell3: TFDQuery;
    dsCell3: TDataSource;
    tvCell1EmployeeID: TcxGridDBColumn;
    tvCell1LocationID: TcxGridDBColumn;
    tvCell1CellPhone: TcxGridDBColumn;
    tvCell1FullName: TcxGridDBColumn;
    tvCell1JobTitle: TcxGridDBColumn;
    tvCell2EmployeeID: TcxGridDBColumn;
    tvCell2LocationID: TcxGridDBColumn;
    tvCell2CellPhone: TcxGridDBColumn;
    tvCell2FullName: TcxGridDBColumn;
    tvCell2JobTitle: TcxGridDBColumn;
    tvCell3EmployeeID: TcxGridDBColumn;
    tvCell3LocationID: TcxGridDBColumn;
    tvCell3CellPhone: TcxGridDBColumn;
    tvCell3FullName: TcxGridDBColumn;
    tvCell3JobTitle: TcxGridDBColumn;
    tsPDS: TcxTabSheet;
    tvPDS: TcxGridDBTableView;
    lvPDS: TcxGridLevel;
    grdPDS: TcxGrid;
    qryPDSPhoneList: TFDQuery;
    dsPDSPhoneList: TDataSource;
    tvPDSEmployeeID: TcxGridDBColumn;
    tvPDSLocationID: TcxGridDBColumn;
    tvPDSFullName: TcxGridDBColumn;
    tvPDSDeskPhone: TcxGridDBColumn;
    tvPDSExtension: TcxGridDBColumn;
    tvPDSCellPhone: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxHyperLinkEdit1: TcxHyperLinkEdit;
    grdPhoneList1: TcxGrid;
    tvPhoneList1: TcxGridDBTableView;
    tvPhoneList1EmployeeID1: TcxGridDBColumn;
    tvPhoneList1Extension1: TcxGridDBColumn;
    tvPhoneList1FullName1: TcxGridDBColumn;
    tvPhoneList1JobTitle1: TcxGridDBColumn;
    tvPhoneList1EmployeeID2: TcxGridDBColumn;
    tvPhoneList1Extension2: TcxGridDBColumn;
    tvPhoneList1FullName2: TcxGridDBColumn;
    tvPhoneList1JobTitle2: TcxGridDBColumn;
    lvPhoneList1: TcxGridLevel;
    qryBrentWoodPhoneList: TFDQuery;
    dsBrentWoodPhoneList: TDataSource;
    cxTabSheet1: TcxTabSheet;
    JvCaptionPanel1: TJvCaptionPanel;
    qryFind: TFDQuery;
    dsFind: TDataSource;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1EmployeeID: TcxGridDBColumn;
    cxGrid1DBTableView1LocationID: TcxGridDBColumn;
    cxGrid1DBTableView1Extension: TcxGridDBColumn;
    cxGrid1DBTableView1CellPhone: TcxGridDBColumn;
    cxGrid1DBTableView1DeskPhone: TcxGridDBColumn;
    cxGrid1DBTableView1FullName: TcxGridDBColumn;
    cxGrid1DBTableView1JobTitle: TcxGridDBColumn;
    cxGrid1DBTableView1Department: TcxGridDBColumn;
    Button1: TButton;
    frxReport1: TfrxReport;
    frxDBDataset1: TfrxDBDataset;
    frxBrentWoodPhoneList: TfrxReport;
    frxDBBrentWoodPhoneList: TfrxDBDataset;
    frxReport2: TfrxReport;
    frxDBCell: TfrxDBDataset;
    qryCell: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPhoneList1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPhoneList1CustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);

  private
    { Private declarations }
    procedure GetPhoneList;
  public
    { Public declarations }
  end;

var
  frmPhoneList: TfrmPhoneList;

implementation

uses uGasBinder, udmPhoneList, uGridOperations;

{$R *.dfm}

procedure TfrmPhoneList.FormCreate(Sender: TObject);
begin
  FormRev := '0.0m';
  inherited;
end;

procedure TfrmPhoneList.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvPhoneList1);
  GetPhoneList;

  cxPageControl1.ActivePageIndex := 0;
end;

procedure TfrmPhoneList.GetPhoneList;
begin
  qryBrentWoodPhoneList.Close;
  qryBrentWoodPhoneList.Open();

  qryCell1.Close;
  qryCell1.Open();
  qryCell2.Close;
  qryCell2.Open();
  qryCell3.Close;
  qryCell3.Open();

  qryPDSPhoneList.Close;
  qryPDSPhoneList.Open();

  qryAux.Close;
  qryAux.Open();

  qryFind.Close;
  qryFind.Open();
end;

procedure TfrmPhoneList.tvPhoneList1CustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPhoneList.tvPhoneList1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.




