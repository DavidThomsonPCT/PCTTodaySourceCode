unit ufrmIPAddressList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, Vcl.StdCtrls,
  cxTextEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  Vcl.Menus, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, System.ImageList, Vcl.ImgList, cxImageList,
  Vcl.PlatformDefaultStyleActnCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, cxCalendar,
  System.DateUtils, cxCurrencyEdit, cxHyperLinkEdit, Vcl.ComCtrls,
  Winapi.ShlObj, cxShellCommon, cxListView, cxShellListView, dxCore, cxDateUtils,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxImageComboBox,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxClasses, cxGridLevel, cxGrid, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon;

type
  TfrmIPAddressList = class(TForm)
    qryIPList: TFDQuery;
    dsIPList: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    grdIPList: TcxGrid;
    lvIPList: TcxGridLevel;
    tvIPList: TcxGridDBTableView;
    tvIPListID: TcxGridDBColumn;
    tvIPListDescriptionID: TcxGridDBColumn;
    tvIPListIPStart: TcxGridDBColumn;
    tvIPListIPEnd: TcxGridDBColumn;
    tvIPListServiceCode: TcxGridDBColumn;
    tvIPListIPOld: TcxGridDBColumn;
    tvIPListMACAddress: TcxGridDBColumn;
    tvIPListDNS: TcxGridDBColumn;
    tvIPListServiceTag: TcxGridDBColumn;
    tvIPListSYSTEM: TcxGridDBColumn;
    tvIPListNotes: TcxGridDBColumn;
    tvIPListSwitch: TcxGridDBColumn;
    tvIPListPort: TcxGridDBColumn;
    tvIPListPatch: TcxGridDBColumn;
    tvIPListMIB: TcxGridDBColumn;
    tvIPListAPC: TcxGridDBColumn;
    tvIPListAPCTime1: TcxGridDBColumn;
    tvIPListAPCoff1: TcxGridDBColumn;
    tvIPListPCTNSVer: TcxGridDBColumn;
    tvIPListPRNSRV1: TcxGridDBColumn;
    tvIPListPRNSRV2: TcxGridDBColumn;
    tvIPListAPCList2: TcxGridDBColumn;
    tvIPListAPCTime2: TcxGridDBColumn;
    tvIPListAPCoff2: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton4: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnSetup: TPCTPageSetup;
    ToolButton5: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    ToolButton2: TToolButton;
    imgList: TImageList;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnNewIPList: TToolButton;
    tvIPListUserName: TcxGridDBColumn;
    tvIPListUnfMACAddress: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvIPListDblClick(Sender: TObject);
    procedure tvIPListCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvIPListEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNewIPListClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    procedure OpenLookups;
    procedure GetIPList(const aID : integer);
  public
    { Public declarations }
  end;

var
  frmIPAddressList: TfrmIPAddressList;

implementation

{$R *.dfm}

uses udmAssets, ufrmIPAddress, uGridOperations;

procedure TfrmIPAddressList.btnNewIPListClick(Sender: TObject);
begin
  GetIPList(0);
end;

procedure TfrmIPAddressList.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmIPAddressList.FormShow(Sender: TObject);
begin
  OpenLookups;

  SaveGridToRegistry(tvIPList);
  qryIPList.Close;
  qryIPList.Open();
end;

procedure TfrmIPAddressList.GetIPList(const aID: integer);
var
  frmIPAddress: TfrmIPAddress;
begin
  Screen.Cursor := crSQLWait;
  frmIPAddress := TfrmIPAddress.Create(Self);
  try
    frmIPAddress.ID := aID;
    frmIPAddress.ShowModal;
  finally
    frmIPAddress.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmIPAddressList.OpenLookups;
begin
  dmAssets.qryIPDescription.Close;
  dmAssets.qryIPDescription.Open();
end;

procedure TfrmIPAddressList.tvIPListCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmIPAddressList.tvIPListDblClick(Sender: TObject);
var
  iID, iRecordID : integer;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvIPList.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvIPList.DataController.GetValue(iRecordID, tvIPListID.Index)),0);
  GetIPList(iID);
end;

procedure TfrmIPAddressList.tvIPListEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
