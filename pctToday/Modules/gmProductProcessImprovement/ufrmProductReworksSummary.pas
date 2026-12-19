unit ufrmProductReworksSummary;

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
  dxPSPrVwRibbon, cxDBLookupComboBox, cxMemo, System.StrUtils,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses;

type
  TfrmProductReworksSummary = class(TForm)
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
    btnAddRework: TButton;
    dsJobInfo: TDataSource;
    btnJobFolderLink: TButton;
    pnlWorkOrders: TJvCaptionPanel;
    grdWO: TcxGrid;
    tvWO: TcxGridDBTableView;
    lvWO: TcxGridLevel;
    dsProduct: TDataSource;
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
    tvWOReworkDescription: TcxGridDBColumn;
    tvWOReworkID: TcxGridDBColumn;
    Label14: TLabel;
    edtpdPlan: TcxDBTextEdit;
    Label15: TLabel;
    edtElevation: TcxDBTextEdit;
    Label16: TLabel;
    edtLayout: TcxDBTextEdit;
    qryReworkCount: TFDQuery;
    qryJobInfo: TFDQuery;
    qryProductJobExists: TFDQuery;
    qryApplianceWOs: TFDQuery;
    qryCounterTopWOs: TFDQuery;
    qryTileWOs: TFDQuery;
    qryWoodWOs: TFDQuery;
    qryCarpetWOs: TFDQuery;
    qryWindowWOs: TFDQuery;
    qryDesignWOs: TFDQuery;
    procedure tvWOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvWOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnAddReworkClick(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure tvWOProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWODblClick(Sender: TObject);
  private
    FUserID: String;
    FJobID, FWOID: Integer;
    FProductLineID: integer;
    FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    FAccountManager: boolean;
    FOperations: boolean;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetProducts(const aJobID: integer);
//    function ProductJobExists(const aJobID, aProductLineID: integer): boolean;
//    function ReworkCount(const aWOID: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write FJobID;
    property WOID: Integer read FWOID write FWOID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
    property AccountManager: boolean read FAccountManager write FAccountManager;
    property Operations: boolean read FOperations write FOperations;
  end;

var
  frmProductReworksSummary: TfrmProductReworksSummary;

implementation

{$R *.dfm}

uses udmProductReworks, uGridOperations, ugasBinder, ufrmProductReWorkDEF;

procedure TfrmProductReworksSummary.btnAddReworkClick(Sender: TObject);
var
  frmProductReWorkDEF: TfrmProductReWorkDEF;
begin
  Screen.Cursor := crSQLWait;
  frmProductReWorkDEF := TfrmProductReWorkDEF.Create(Self);
  try
    frmProductReWorkDEF.ID := 0;
    frmProductReWorkDEF.WOID := FWOID;
    frmProductReWorkDEF.ProductLineID := FProductLineID;
    frmProductReWorkDEF.JobID := FJobID;
    frmProductReWorkDEF.UserID := FUserID;
    frmProductReWorkDEF.ShowModal;
  finally
    frmProductReWorkDEF.Release;
    GetProducts(FJobID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductReworksSummary.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProductReworksSummary.FormShow(Sender: TObject);
begin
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

  GetProducts(FJobID);

  SaveGridToRegistry(tvWO);
end;

procedure TfrmProductReworksSummary.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmProductReworksSummary.GetProducts(const aJobID: integer);
begin
  if FAppliance then
  begin
    qryApplianceWOs.Close;
    qryApplianceWOs.ParamByName('JobID').Value := aJobID;
    qryApplianceWOs.Open;
  end;

  if FSolidSurface then
  begin
    qryCounterTopWOs.Close;
    qryCounterTopWOs.ParamByName('JobID').Value := aJobID;
    qryCounterTopWOs.Open;
  end;

  if FTile then
  begin
    qryTileWOs.Close;
    qryTileWOs.ParamByName('JobID').Value := aJobID;
    qryTileWOs.Open;
  end;

  if FWood then
  begin
    qryWoodWOs.Close;
    qryWoodWOs.ParamByName('JobID').Value := aJobID;
    qryWoodWOs.Open;
  end;

  if FCarpet then
  begin
    qryCarpetWOs.Close;
    qryCarpetWOs.ParamByName('JobID').Value := aJobID;
    qryCarpetWOs.Open;
  end;

  if FDesign then
  begin
    qryDesignWOs.Close;
    qryDesignWOs.ParamByName('JobID').Value := aJobID;
    qryDesignWOs.Open;
  end;

  if FWindow then
  begin
    qryWindowWOs.Close;
    qryWindowWOs.ParamByName('JobID').Value := aJobID;
    qryWindowWOs.Open;
  end;
//
//  btnReWork.Caption := 'Add Rework ('+IntToStr(ReworkCount(aWONum))+')';
end;

//function TfrmProductReworksSummary.ProductJobExists(const aJobID,
//  aProductLineID: integer): boolean;
//begin
//  Result := False;
//  qryProductJobExists.Close;
//  qryProductJobExists.ParamByName('JobID').Value := aJobID;
//  qryProductJobExists.ParamByName('ProductLineID').Value := aProductLineID;
//  qryProductJobExists.Open;
//  if qryProductJobExists.RecordCount = 1 then
//  begin
//    Result := (qryProductJobExists.FieldByName('JobExists').AsInteger > 0);
//  end;
//  qryProductJobExists.Close;
//end;
//
//function TfrmProductReworksSummary.ReworkCount(const aWOID: integer): integer;
//begin
//  Result := 0;
//  qryReworkCount.Close;
//  qryReworkCount.ParamByName('WOID').Value := aWOID;
//  qryReworkCount.Open;
//  if qryReworkCount.RecordCount = 1 then
//  begin
//    Result := qryReworkCount.FieldByName('ReworkCount').AsInteger;
//  end;
//  qryReworkCount.Close;
//end;

procedure TfrmProductReworksSummary.tvWOCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductReworksSummary.tvWODblClick(Sender: TObject);
var
  iRecordID : integer;
  iReworkID, iWOID, iProductLineID, iJobID: integer;
  frmProductReWorkDEF: TfrmProductReWorkDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvWO.Controller.SelectedRecords[0].RecordIndex;
  iReworkID := StrToIntDef(VarToStr(tvWO.DataController.GetValue(iRecordID, tvWOReworkID.Index)),0);
  iWOID := StrToIntDef(VarToStr(tvWO.DataController.GetValue(iRecordID, tvWOWONum.Index)),0);
  iJobID := StrToIntDef(VarToStr(tvWO.DataController.GetValue(iRecordID, tvWOJobID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvWO.DataController.GetValue(iRecordID, tvWOProductLineID.Index)),0);

  frmProductReworkDEF := TfrmProductReworkDEF.Create(self);
  try
    frmProductReWorkDEF.ID := iReworkID;
    frmProductReWorkDEF.WOID := iWOID;
    frmProductReWorkDEF.ProductLineID := iProductLineID;
    frmProductReWorkDEF.JobID := iJobID;
    frmProductReWorkDEF.UserID := gasBinder.UserID;
    frmProductReWorkDEF.ShowModal;
  finally
    frmProductReworkDEF.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductReworksSummary.tvWOEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProductReworksSummary.tvWOProductLineStylesGetContentStyle(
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

