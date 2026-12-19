unit ufrmProductWorkOrders;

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
  dxPSPrVwRibbon, cxDBLookupComboBox, cxMemo, System.StrUtils;

type
  TfrmProductWorkOrders = class(TForm)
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
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryTileWOs: TADODataSet;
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
    btnAddWo: TButton;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    btnJobFolderLink: TButton;
    pnlWorkOrders: TJvCaptionPanel;
    grdWO: TcxGrid;
    tvWO: TcxGridDBTableView;
    lvWO: TcxGridLevel;
    qryWoodWOs: TADODataSet;
    qryCarpetWOs: TADODataSet;
    qryCounterTopWOs: TADODataSet;
    qryApplianceWOs: TADODataSet;
    qryWindowWOs: TADODataSet;
    dsProduct: TDataSource;
    qryProductJobExists: TADODataSet;
    tvWOJobID: TcxGridDBColumn;
    tvWOWONum: TcxGridDBColumn;
    tvWOProductID: TcxGridDBColumn;
    tvWOProductLineID: TcxGridDBColumn;
    tvWOLoginBy: TcxGridDBColumn;
    tvWOLoginDate: TcxGridDBColumn;
    tvWOAssignedToID: TcxGridDBColumn;
    tvWOTypeID: TcxGridDBColumn;
    tvWOComments: TcxGridDBColumn;
    tvWOClosedBy: TcxGridDBColumn;
    tvWOClosedDate: TcxGridDBColumn;
    tvWOProductLine: TcxGridDBColumn;
    tvWONoOfPOs: TcxGridDBColumn;
    tvWONoOfMaterialPOs: TcxGridDBColumn;
    tvWONoOfLaborPOs: TcxGridDBColumn;
    tvWOTotalPOCost: TcxGridDBColumn;
    tvWOMaterialCost: TcxGridDBColumn;
    tvWOLaborCost: TcxGridDBColumn;
    tvWOAssignedTo: TcxGridDBColumn;
    tvWOWOType: TcxGridDBColumn;
    qryDesignWOs: TADODataSet;
    edtLayout: TcxDBTextEdit;
    Label16: TLabel;
    edtElevation: TcxDBTextEdit;
    Label15: TLabel;
    Label14: TLabel;
    edtpdPlan: TcxDBTextEdit;
    tvWOStage: TcxGridDBColumn;
    tvWOCancelledBy: TcxGridDBColumn;
    tvWOCancelledDate: TcxGridDBColumn;
    tvWOCancelledReason: TcxGridDBColumn;
    procedure tvWOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvWOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnAddWoClick(Sender: TObject);
    procedure tvWOCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure tvWOProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FUserID: String;
    FNewWO: boolean;
    FJobID: Integer;
    FEditWO: boolean;
    FWOID: integer;
    FProductLineID: integer;
    FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    FProductJobExists: boolean;
    FAccountManager: boolean;
    FOperations: boolean;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetProducts(const aJobID, aProductLineID: integer);
    function ProductJobExists(const aJobID, aProductLineID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property NewWO: boolean read FNewWO write FNewWO;
    property EditWO: boolean read FEditWO write FEditWO;
    property WOID: integer read FWOID write FWOID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property AccountManager: boolean read FAccountManager write FAccountManager;
    property Operations: boolean read FOperations write FOperations;
  end;

var
  frmProductWorkOrders: TfrmProductWorkOrders;

implementation

{$R *.dfm}

uses udmProductLines, uGridOperations, ugasBinder, ufrmProductWorkOrderDEF;

procedure TfrmProductWorkOrders.btnAddWoClick(Sender: TObject);
var
  frmProductWorkOrderDEF: TfrmProductWorkOrderDEF;
begin
  frmProductWorkOrderDEF := TfrmProductWorkOrderDEF.Create(Self);
  try
    frmProductWorkOrderDEF.JobID := FJobID;
    frmProductWorkOrderDEF.UserID := FUserID;
    frmProductWorkOrderDEF.ProductLineID := FProductLineID;
    frmProductWorkOrderDEF.Operations := FOperations;
    frmProductWorkOrderDEF.AccountManager := FAccountManager;
    frmProductWorkOrderDEF.WOID := 0;
    frmProductWorkOrderDEF.ShowModal;
  finally
    frmProductWorkOrderDEF.Release;
    GetJobInfo(FJobID);
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmProductWorkOrders.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProductWorkOrders.FormShow(Sender: TObject);
begin
  FNewWO := False;
  FEditWO := False;
  GetJobInfo(FJobID);

  FAppliance := FProductLineID = 2;
  FSolidSurface := FProductLineID = 3;
  FTile := FProductLineID = 5;
  FWood := FProductLineID = 6;
  FCarpet := FProductLineID = 7;
  FWindow := FProductLineID = 8;
  FDesign := FProductLineID = 9;

  if FAppliance then dsProduct.DataSet := qryApplianceWOs;
  if FSolidSurface then dsProduct.DataSet := qryCounterTopWOs;
  if FTile then dsProduct.DataSet := qryTileWOs;
  if FWood then dsProduct.DataSet := qryWoodWOs;
  if FCarpet then dsProduct.DataSet := qryCarpetWOs;
  if FDesign then dsProduct.DataSet := qryDesignWOs;
  if FWindow then dsProduct.DataSet := qryWindowWOs;

  if FAppliance then
  begin
    pnlWorkOrders.Caption := 'Appliance';
    pnlWorkOrders.CaptionColor := gasBinder.styAppliance.Color;
  end
  else
  if FSolidSurface then
  begin
    pnlWorkOrders.Caption := 'Solid Surface';
    pnlWorkOrders.CaptionColor := gasBinder.stySolidSurface.Color;
  end
  else
  if FTile then
  begin
    pnlWorkOrders.Caption := 'Tile';
    pnlWorkOrders.CaptionColor := gasBinder.styTile.Color;
  end
  else
  if FWood then
  begin
    pnlWorkOrders.Caption := 'Wood';
    pnlWorkOrders.CaptionColor := gasBinder.styWood.Color;
  end
  else
  if FCarpet then
  begin
    pnlWorkOrders.Caption := 'Carpet';
    pnlWorkOrders.CaptionColor := gasBinder.styCarpet.Color;
  end
  else
  if FWindow then
  begin
    pnlWorkOrders.Caption := 'Window Covering';
    pnlWorkOrders.CaptionColor := gasBinder.styWindow.Color;
  end;

  GetProducts(FJobID, FProductLineID);
  btnExpandAll.Click;

  tvWO.DataController.Filter.BeginUpdate;
  try
    tvWO.DataController.Filter.Root.Clear;
    tvWO.DataController.Filter.Root.AddItem(tvWOCancelledDate, foEqual, NULL ,'Not Cancelled');
  finally
    tvWO.DataController.Filter.Active := True;
    tvWO.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvWO);

  btnAddWO.Enabled := ProductJobExists(FJobID, FProductLineID);
end;

procedure TfrmProductWorkOrders.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmProductWorkOrders.GetProducts(const aJobID, aProductLineID: integer);
begin
  if FAppliance then
  begin
    qryApplianceWOs.Close;
    qryApplianceWOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryApplianceWOs.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
    qryApplianceWOs.Open;
  end;

  if FSolidSurface then
  begin
    qryCounterTopWOs.Close;
    qryCounterTopWOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryCounterTopWOs.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
    qryCounterTopWOs.Open;
  end;

  if FTile then
  begin
    qryTileWOs.Close;
    qryTileWOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryTileWOs.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
    qryTileWOs.Open;
  end;

  if FWood then
  begin
    qryWoodWOs.Close;
    qryWoodWOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryWoodWOs.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
    qryWoodWOs.Open;
  end;

  if FCarpet then
  begin
    qryCarpetWOs.Close;
    qryCarpetWOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryCarpetWOs.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
    qryCarpetWOs.Open;
  end;

  if FDesign then
  begin
    qryDesignWOs.Close;
    qryDesignWOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryDesignWOs.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
    qryDesignWOs.Open;
  end;

  if FWindow then
  begin
    qryWindowWOs.Close;
    qryWindowWOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryWindowWOs.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
    qryWindowWOs.Open;
  end;
end;

function TfrmProductWorkOrders.ProductJobExists(const aJobID,
  aProductLineID: integer): boolean;
begin
  Result := False;
  qryProductJobExists.Close;
  qryProductJobExists.Parameters.ParamByName('JobID').Value := aJobID;
  qryProductJobExists.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryProductJobExists.Open;
  if qryProductJobExists.RecordCount = 1 then
  begin
    Result := (qryProductJobExists.FieldByName('JobExists').AsInteger > 0);
  end;
  qryProductJobExists.Close;
end;

procedure TfrmProductWorkOrders.tvWOCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  iRecordID : integer;
  frmProductWorkOrderDEF: TfrmProductWorkOrderDEF;
begin
  Screen.Cursor := crSQLWait;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  iRecordID := tvWO.Controller.SelectedRecords[0].RecordIndex;
  FWOID := StrToIntDef(VarToStr(tvWO.DataController.GetValue(iRecordID, tvWOWONum.Index)),0);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'ItemsCount' then
    begin
    end
    else
    begin
      frmProductWorkOrderDEF := TfrmProductWorkOrderDEF.Create(Self);
      try
        frmProductWorkOrderDEF.JobID := FJobID;
        frmProductWorkOrderDEF.UserID := FUserID;
        frmProductWorkOrderDEF.ProductLineID := FProductLineID;
        frmProductWorkOrderDEF.Operations := FOperations;
        frmProductWorkOrderDEF.AccountManager := FAccountManager;
        frmProductWorkOrderDEF.WOID := FWOID;
        frmProductWorkOrderDEF.ShowModal;
      finally
        frmProductWorkOrderDEF.Release;
      end;
    end;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductWorkOrders.tvWOCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductWorkOrders.tvWOEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProductWorkOrders.tvWOProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

end.
