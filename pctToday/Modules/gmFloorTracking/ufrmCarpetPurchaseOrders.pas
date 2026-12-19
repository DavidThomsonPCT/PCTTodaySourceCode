unit ufrmCarpetPurchaseOrders;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxClasses, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls,
  Vcl.ToolWin, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Data.Win.ADODB, cxTextEdit,
  cxCurrencyEdit, cxCalendar, cxContainer, Vcl.StdCtrls, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxHyperLinkEdit, Vcl.Menus, ShellAPI,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxExtDBEditorLnks, dxPSPrVwAdv,
  dxPSPrVwRibbon;

type
  TfrmCarpetPurchaseOrders = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetFrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryCarpetPOs: TADODataSet;
    dsCarpetPOs: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    edtJobNum: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtSalesInitials: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnAddPO: TButton;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    btnJobFolderLink: TButton;
    JvCaptionPanel1: TJvCaptionPanel;
    grdPO: TcxGrid;
    tvPO: TcxGridDBTableView;
    tvPOJobID: TcxGridDBColumn;
    tvPOJobNumPart: TcxGridDBColumn;
    tvPOInstallPO: TcxGridDBColumn;
    tvPOPO_Num: TcxGridDBColumn;
    tvPOAmount: TcxGridDBColumn;
    tvPOOrder_Reference: TcxGridDBColumn;
    tvPOCost_Date: TcxGridDBColumn;
    tvPODate_Issued: TcxGridDBColumn;
    tvPOIssued_By: TcxGridDBColumn;
    tvPOVendor: TcxGridDBColumn;
    tvPODescription: TcxGridDBColumn;
    tvPOCancelledBy: TcxGridDBColumn;
    tvPOCancelledDate: TcxGridDBColumn;
    tvPOCancelledReason: TcxGridDBColumn;
    tvPOItemCount: TcxGridDBColumn;
    lvPO: TcxGridLevel;
    procedure tvPOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvPOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnAddPOClick(Sender: TObject);
    procedure tvPOCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnJobFolderLinkClick(Sender: TObject);
  private
    FCarpetID: integer;
    FUserID: String;
    FNewPO: boolean;
    FJobID: Integer;
    FEditPO: boolean;
    FPONum: integer;
    procedure GetJobInfo(const aJobID: integer);
    procedure SetApplinaceID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetNewPO(const Value: boolean);
    procedure SetJobID(const Value: Integer);
    procedure SetEditPO(const Value: boolean);
    procedure SetPONum(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property CarpetID: integer read FCarpetID write SetApplinaceID;
    property JobID: Integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property NewPO: boolean read FNewPO write SetNewPO;
    property EditPO: boolean read FEditPO write SetEditPO;
    property PONum: integer read FPONum write SetPONum;
  end;

var
  frmCarpetPurchaseOrders: TfrmCarpetPurchaseOrders;

implementation

{$R *.dfm}

uses udmFloorTracking, uGridOperations;

procedure TfrmCarpetPurchaseOrders.btnAddPOClick(Sender: TObject);
begin
  FNewPO := True;
  Close;
end;

procedure TfrmCarpetPurchaseOrders.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmCarpetPurchaseOrders.FormShow(Sender: TObject);
begin
  FNewPO := False;
  FEditPO := False;
  GetJobInfo(FJobID);

  qryCarpetPOs.Close;
  qryCarpetPOs.Parameters.ParamByName('JobID').Value := FJobID;
  qryCarpetPOs.Open;

  tvPO.DataController.Filter.BeginUpdate;
  try
    tvPO.DataController.Filter.Root.Clear;
    tvPO.DataController.Filter.Root.AddItem
          (tvPOCancelledDate, foEqual,NULL ,'Not Cancelled');
  finally
    tvPO.DataController.Filter.Active := True;
    tvPO.DataController.Filter.EndUpdate;
  end;
  SaveGridToRegistry(tvPO);
end;

procedure TfrmCarpetPurchaseOrders.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmCarpetPurchaseOrders.SetApplinaceID(const Value: integer);
begin
  FCarpetID := Value;
end;

procedure TfrmCarpetPurchaseOrders.SetEditPO(const Value: boolean);
begin
  FEditPO := Value;
end;

procedure TfrmCarpetPurchaseOrders.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmCarpetPurchaseOrders.SetNewPO(const Value: boolean);
begin
  FNewPO := Value;
end;

procedure TfrmCarpetPurchaseOrders.SetPONum(const Value: integer);
begin
  FPONum := Value;
end;

procedure TfrmCarpetPurchaseOrders.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmCarpetPurchaseOrders.tvPOCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  iRecordID : integer;
begin
  Screen.Cursor := crSQLWait;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  iRecordID := tvPO.Controller.SelectedRecords[0].RecordIndex;
  FPONum := StrToIntDef(VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOPO_Num.Index)),0);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'ItemsCount' then
    begin
    end
    else
    begin
      FEditPO := True;
      Close;
    end;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmCarpetPurchaseOrders.tvPOCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCarpetPurchaseOrders.tvPOEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
