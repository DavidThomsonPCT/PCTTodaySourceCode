unit ufrmProductPurchaseOrders;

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
  dxPSPrVwRibbon, cxMaskEdit, cxDropDownEdit, cxCheckBox, cxMemo, cxButtonEdit,
  System.UITypes, cxEditRepositoryItems, cxImageComboBox, dxUIAClasses;

type
  TfrmProductPurchaseOrders = class(TForm)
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
    qryTilePOs: TADODataSet;
    pnlJobInfo: TJvCaptionPanel;
    edtJobNum: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtSalesInitials: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnAddPO: TButton;
    qryTileJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    btnJobFolderLink: TButton;
    pnlPurchaseOrders: TJvCaptionPanel;
    grdPO: TcxGrid;
    tvPO: TcxGridDBTableView;
    tvPOJobID: TcxGridDBColumn;
    tvPOJobNumPart: TcxGridDBColumn;
    tvPOInstallPO: TcxGridDBColumn;
    tvPOPONum: TcxGridDBColumn;
    tvPOAmount: TcxGridDBColumn;
    tvPOOrderReference: TcxGridDBColumn;
    tvPOCostDate: TcxGridDBColumn;
    tvPODateIssued: TcxGridDBColumn;
    tvPOIssuedBy: TcxGridDBColumn;
    tvPOVendor: TcxGridDBColumn;
    tvPODescription: TcxGridDBColumn;
    tvPOCancelledBy: TcxGridDBColumn;
    tvPOCancelledDate: TcxGridDBColumn;
    tvPOCancelledReason: TcxGridDBColumn;
    tvPOItemCount: TcxGridDBColumn;
    lvPO: TcxGridLevel;
    qryWoodPOs: TADODataSet;
    qryCarpetPOs: TADODataSet;
    qryCounterTopPOs: TADODataSet;
    qryAppliancePOs: TADODataSet;
    qryWindowPOs: TADODataSet;
    dsProduct: TDataSource;
    qryProductJobExists: TADODataSet;
    Label3: TLabel;
    edtStage: TcxDBTextEdit;
    Label4: TLabel;
    edtFinalizedAmount: TcxDBCurrencyEdit;
    edtStageDate: TcxDBDateEdit;
    Label6: TLabel;
    Label7: TLabel;
    edtFinalizedDate: TcxDBDateEdit;
    edtSquareFoot: TcxDBCurrencyEdit;
    Label8: TLabel;
    Label9: TLabel;
    edtPricePerUOM: TcxDBCurrencyEdit;
    Label10: TLabel;
    edtTotalPOAmount: TcxDBCurrencyEdit;
    Label11: TLabel;
    edtMargin: TcxDBCurrencyEdit;
    qryWoodJobInfo: TADODataSet;
    qryCarpetJobInfo: TADODataSet;
    qryApplianceJobInfo: TADODataSet;
    qryCounterTopJobInfo: TADODataSet;
    qryWindowJobInfo: TADODataSet;
    tvPOPOStage: TcxGridDBColumn;
    tvPOPOStageDate: TcxGridDBColumn;
    tvPOPaidDate: TcxGridDBColumn;
    Label12: TLabel;
    Label13: TLabel;
    edtInHouseBy: TcxDBTextEdit;
    updInHouse: TADOCommand;
    tvPOPONumMain: TcxGridDBColumn;
    tvPOSplitNumber: TcxGridDBColumn;
    cbInhouseLabor: TcxComboBox;
    qryWOInfo: TADODataSet;
    dsWOInfo: TDataSource;
    tvPOAssign: TcxGridDBColumn;
    tvPOWOID: TcxGridDBColumn;
    updPOAssign: TADOCommand;
    cxEditRepository1: TcxEditRepository;
    cxEditRepositoryAssign: TcxEditRepositoryButtonItem;
    cxEditRepositoryUnassign: TcxEditRepositoryButtonItem;
    tvPOSplitCount: TcxGridDBColumn;
    updPOUnassign: TADOCommand;
    Label17: TLabel;
    edtContractor: TcxDBTextEdit;
    btnViewWO: TButton;
    tvPOProductID: TcxGridDBColumn;
    tvPOCompleteDate: TcxGridDBColumn;
    Label14: TLabel;
    edtPlan: TcxDBTextEdit;
    Label15: TLabel;
    edtElevation: TcxDBTextEdit;
    Label16: TLabel;
    edtLayout: TcxDBTextEdit;
    qryIsLatePO: TADODataSet;
    lbAddPO: TLabel;
    Label18: TLabel;
    edtSalesTaxAmount: TcxDBCurrencyEdit;
    btnMiscCharge: TButton;
    tvPOWOMiscCharge: TcxGridDBColumn;
    qryMiscChargeCount: TADODataSet;
    qryWOCount: TADODataSet;
    tvPOMaterialDeliveredDate: TcxGridDBColumn;
    tvPOInstallCompleteDate: TcxGridDBColumn;
    tvPOMaterialReceivedDate: TcxGridDBColumn;
    qryDesignPOs: TADODataSet;
    qryDesignJobInfo: TADODataSet;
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
    procedure cbInhouseLaborPropertiesChange(Sender: TObject);
    procedure tvPOAssignPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvPOAssignGetProperties(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure cxEditRepositoryEnabledPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure cxEditRepositoryUnassignPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnViewWOClick(Sender: TObject);
    procedure btnMiscChargeClick(Sender: TObject);
  private
    FUserID: String;
    FNewPO: boolean;
    FJobID: Integer;
    FEditPO: boolean;
    FProductLineID: integer;
    FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    FProductJobExists: boolean;
    FLoading: boolean;
    FPONum: integer;
    FOperations: boolean;
    FWOID: integer;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetProducts(const aJobID: integer);
    function ProductJobExists(const aJobID, aProductLineID: integer): boolean;
    function IsLatePO(const aJobID, aProductLineID: integer): boolean;
    function GetMiscChargeCount(const aJobID: integer): integer;
    function GetWOCount(const aJobID: integer): integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: Integer read FJobID write FJobID;
    property PONum: integer read FPONum write FPONum;
    property UserID: String read FUserID write FUserID;
    property NewPO: boolean read FNewPO write FNewPO;
    property EditPO: boolean read FEditPO write FEditPO;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property Operations: boolean read FOperations write FOperations;
    property WOID: integer read FWOID write FWOID;
  end;

var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;

implementation

{$R *.dfm}

uses udmProductLines, uGridOperations, ugasBinder, ufrmProductPurchaseOrderDEF,
  ufrmProductWorkOrders, ufrmLatePOReason, ufrmAppliancePOItems;

procedure TfrmProductPurchaseOrders.btnAddPOClick(Sender: TObject);
var
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
  frmLatePOReason: TfrmLatePOReason;
begin
  if IsLatePO(FJobID, FProductLineID) then
  begin
    frmLatePOReason := TfrmLatePOReason.Create(Self);
    try
      frmLatePOReason.UserID := FUserID;
      frmLatePOReason.PONum := FPONum;
      frmLatePOReason.ShowModal;
    finally
      if frmLatePOReason.ModalResult = mrOk then
      begin
        Screen.Cursor := crSQLWait;
        frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
        try
          frmProductPurchaseOrderDEF.JobID := FJobID;
          frmProductPurchaseOrderDEF.UserID := FUserID;
          frmProductPurchaseOrderDEF.ProductLineID := FProductLineID;
          frmProductPurchaseOrderDEF.PONum := 0;
          frmProductPurchaseOrderDEF.WOID := FWOID;
          frmProductPurchaseOrderDEF.Operations := FOperations;
          frmProductPurchaseOrderDEF.LatePOBy := frmLatePOReason.LatePOBy;
          frmProductPurchaseOrderDEF.LatePODate := frmLatePOReason.LatePODate;
          frmProductPurchaseOrderDEF.LatePOReason := frmLatePOReason.LatePOReason;
          frmProductPurchaseOrderDEF.LatePOReasonID := frmLatePOReason.LatePOReasonID;
          frmProductPurchaseOrderDEF.ShowModal;
        finally
          frmProductPurchaseOrderDEF.Release;
          GetJobInfo(FJobID);
          GetProducts(FJobID);
          Screen.Cursor := crDefault;
        end;
      end;
      frmLatePOReason.Release;
   end;
end
  else
    begin
    Screen.Cursor := crSQLWait;
    frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
    try
      frmProductPurchaseOrderDEF.JobID := FJobID;
      frmProductPurchaseOrderDEF.UserID := FUserID;
      frmProductPurchaseOrderDEF.ProductLineID := FProductLineID;
      frmProductPurchaseOrderDEF.PONum := 0;
      frmProductPurchaseOrderDEF.WOID := FWOID;
      frmProductPurchaseOrderDEF.Operations := FOperations;
      frmProductPurchaseOrderDEF.ShowModal;
    finally
      frmProductPurchaseOrderDEF.Release;
      GetJobInfo(FJobID);
      GetProducts(FJobID);
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmProductPurchaseOrders.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(dsJobInfo.DataSet.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProductPurchaseOrders.btnViewWOClick(Sender: TObject);
var
  frmProductWorkOrders: TfrmProductWorkOrders;
begin
  Screen.Cursor := crHourglass;

  frmProductWorkOrders := TfrmProductWorkOrders.Create(Self);
  try
    frmProductWorkOrders.JobID := FJobID;
    frmProductWorkOrders.ProductLineID := FProductLineID;
    frmProductWorkOrders.UserID := FUserID;
    frmProductWorkOrders.Operations := FOperations;
    frmProductWorkOrders.ShowModal;
  finally
    frmProductWorkOrders.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductPurchaseOrders.btnMiscChargeClick(Sender: TObject);
begin
  tvPO.DataController.Filter.BeginUpdate;
  try
    tvPO.DataController.Filter.Root.Clear;
    tvPO.DataController.Filter.Root.AddItem(tvPOCancelledDate, foEqual,NULL ,'Not Cancelled');
  finally
    tvPO.DataController.Filter.Active := True;
    tvPO.DataController.Filter.EndUpdate;
  end;
  tvPO.DataController.Groups.FullExpand;
end;

procedure TfrmProductPurchaseOrders.cbInhouseLaborPropertiesChange(
  Sender: TObject);
var
  FChecked: boolean;
begin
  if FLoading then exit;
  if cbInHouseLabor.Text = 'Yes' then FChecked := True;
  if cbInHouseLabor.Text = 'No' then FChecked := False;

  updInHouse.Parameters.ParamByName('JobID').Value := FJobID;
  updInHouse.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
  updInHouse.Parameters.ParamByName('Checked').Value := FChecked;
  updInHouse.Parameters.ParamByName('UserID').Value := FUserID;
  updInHouse.Execute;

  GetJobInfo(FJobID);
  GetProducts(FJobID);
end;

procedure TfrmProductPurchaseOrders.cxEditRepositoryEnabledPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID, iPONum: integer;
begin
  iRecordID := tvPO.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOPONum.Index)),0);

  if (MessageDlg('Assign this Purchase Order to the Work Order?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    updPOAssign.Parameters.ParamByName('WOID').Value := FWOID;
    updPOAssign.Parameters.ParamByName('PONum').Value := iPONum;
    updPOAssign.Execute;
    GetJobInfo(FJobID);
    GetProducts(FJobID);
  end;
end;

procedure TfrmProductPurchaseOrders.cxEditRepositoryUnassignPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID, iPONum : integer;
begin
  iRecordID := tvPO.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOPONum.Index)),0);

  if (MessageDlg('Unassign this Purchase Order to the Work Order?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    updPOUnassign.Parameters.ParamByName('PONum').Value := iPONum;
    updPOUnassign.Execute;
    GetJobInfo(FJobID);
    GetProducts(FJobID);
  end;
end;

procedure TfrmProductPurchaseOrders.FormShow(Sender: TObject);
begin
  FNewPO := False;
  FEditPO := False;

  FAppliance := FProductLineID = 2;
  FSolidSurface := FProductLineID = 3;
  FTile := FProductLineID = 5;
  FWood := FProductLineID = 6;
  FCarpet := FProductLineID = 7;
  FWindow := FProductLineID = 8;
  FDesign := FProductLineID = 9;

  if FAppliance then dsJobInfo.DataSet := qryApplianceJobInfo;
  if FSolidSurface then dsJobInfo.DataSet := qryCounterTopJobInfo;
  if FTile then dsJobInfo.DataSet := qryTileJobInfo;
  if FWood then dsJobInfo.DataSet := qryWoodJobInfo;
  if FCarpet then dsJobInfo.DataSet := qryCarpetJobInfo;
  if FWindow then dsJobInfo.DataSet := qryWindowJobInfo;
  if FDesign then dsJobInfo.DataSet := qryDesignJobInfo;

  if FAppliance then dsProduct.DataSet := qryAppliancePOs;
  if FSolidSurface then dsProduct.DataSet := qryCounterTopPOs;
  if FTile then dsProduct.DataSet := qryTilePOs;
  if FWood then dsProduct.DataSet := qryWoodPOs;
  if FCarpet then dsProduct.DataSet := qryCarpetPOs;
  if FWindow then dsProduct.DataSet := qryWindowPOs;
  if FDesign then dsProduct.DataSet := qryDesignPOs;

  if FAppliance then
  begin
    pnlPurchaseOrders.Caption := 'Appliance';
    pnlPurchaseOrders.CaptionColor := gasBinder.styAppliance.Color;
  end
  else
  if FSolidSurface then
  begin
    pnlPurchaseOrders.Caption := 'Solid Surface';
    pnlPurchaseOrders.CaptionColor := gasBinder.stySolidSurface.Color;
  end
  else
  if FTile then
  begin
    pnlPurchaseOrders.Caption := 'Tile';
    pnlPurchaseOrders.CaptionColor := gasBinder.styTile.Color;
  end
  else
  if FWood then
  begin
    pnlPurchaseOrders.Caption := 'Wood';
    pnlPurchaseOrders.CaptionColor := gasBinder.styWood.Color;
  end
  else
  if FCarpet then
  begin
    pnlPurchaseOrders.Caption := 'Carpet';
    pnlPurchaseOrders.CaptionColor := gasBinder.styCarpet.Color;
  end
  else
  if FWindow then
  begin
    pnlPurchaseOrders.Caption := 'Window Covering';
    pnlPurchaseOrders.CaptionColor := gasBinder.styWindow.Color;
  end
  else
  if FDesign then
  begin
    pnlPurchaseOrders.Caption := 'Design Services';
    pnlPurchaseOrders.CaptionColor := gasBinder.styWindow.Color;
  end;

  tvPO.DataController.Filter.BeginUpdate;
  try
    tvPO.DataController.Filter.Root.Clear;
    tvPO.DataController.Filter.Root.AddItem(tvPOCancelledDate, foEqual,NULL ,'Not Cancelled');
    tvPO.DataController.Filter.Root.AddItem(tvPOWOMiscCharge, foNotEqual,'Yes' ,'Misc. Charge');
  finally
    tvPO.DataController.Filter.Active := True;
    tvPO.DataController.Filter.EndUpdate;
  end;
  tvPO.DataController.Groups.FullExpand;
  SaveGridToRegistry(tvPO);

  GetJobInfo(FJobID);
  GetProducts(FJobID);
  btnAddPO.Enabled := ProductJobExists(FJobID, FProductLineID);
  btnAddPO.Enabled := (dsProduct.DataSet.FieldByName('InstallInspected_Complete').IsNull) or (FWOID <> 0);
  lbAddPO.Visible  := not((dsProduct.DataSet.FieldByName('InstallInspected_Complete').IsNull) or (FWOID <> 0));
  btnExpandAll.Click;

  if FWOID <> 0 then
  begin
    qryWOInfo.Close;
    qryWOInfo.Parameters.ParamByName('WOID').Value := FWOID;
    qryWOInfo.Open;
    tvPOAssign.Visible := True;
    tvPOWOID.Visible := True;
  end
  else
  begin
    tvPOAssign.Visible := False;
    tvPOWOID.Visible := False;
    tvPODescription.Width := tvPODescription.Width + tvPOAssign.Width + tvPOWOID.Width;
  end;
end;

procedure TfrmProductPurchaseOrders.GetJobInfo(const aJobID: integer);
begin
  FLoading := True;
  if FAppliance then
  begin
    qryApplianceJobInfo.Close;
    qryApplianceJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
    qryApplianceJobInfo.Open;
  end;

  if FSolidSurface then
  begin
    qryCounterTopJobInfo.Close;
    qryCounterTopJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
    qryCounterTopJobInfo.Open;
  end;

  if FTile then
  begin
    qryTileJobInfo.Close;
    qryTileJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
    qryTileJobInfo.Open;
  end;

  if FWood then
  begin
    qryWoodJobInfo.Close;
    qryWoodJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
    qryWoodJobInfo.Open;
  end;

  if FCarpet then
  begin
    qryCarpetJobInfo.Close;
    qryCarpetJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
    qryCarpetJobInfo.Open;
  end;

  if FWindow then
  begin
    qryWindowJobInfo.Close;
    qryWindowJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
    qryWindowJobInfo.Open;
  end;

  if FDesign then
  begin
    qryDesignJobInfo.Close;
    qryDesignJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
    qryDesignJobInfo.Open;
  end;

  if dsJobInfo.DataSet.FieldByName('Margin').AsFloat < 25 then edtMargin.StyleDisabled.Color := dmProductLines.styRed.Color;
  if dsJobInfo.DataSet.FieldByName('InHouseLabor').IsNull then
    cbInHouseLabor.ItemIndex := 0
  else
  if dsJobInfo.DataSet.FieldByName('InHouseLabor').AsBoolean = False then cbInHouseLabor.ItemIndex := 1
  else
  if dsJobInfo.DataSet.FieldByName('InHouseLabor').AsBoolean = True  then cbInHouseLabor.ItemIndex := 2;

  btnMiscCharge.Caption := 'View WO Misc. Charge ('+IntToStr(GetMiscChargeCount(FJobID))+')';
  btnViewWO.Caption := 'View WO''s  ('+IntToStr(GetWOCount(FJobID))+')';

  FLoading := False;
end;

function TfrmProductPurchaseOrders.GetMiscChargeCount(
  const aJobID: integer): integer;
begin
  Result := 0;
  qryMiscChargeCount.Close;
  qryMiscChargeCount.Parameters.ParamByName('JobID').Value := aJobID;
  qryMiscChargeCount.Open;
  if qryMiscChargeCount.RecordCount = 1 then
    Result := qryMiscChargeCount.FieldByName('MiscChargeCount').AsInteger;
  qryMiscChargeCount.Close;
end;

procedure TfrmProductPurchaseOrders.GetProducts(const aJobID: integer);
begin
  if FAppliance then
  begin
    qryAppliancePOs.Close;
    qryAppliancePOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryAppliancePOs.Open;
  end;

  if FSolidSurface then
  begin
    qryCounterTopPOs.Close;
    qryCounterTopPOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryCounterTopPOs.Open;
  end;

  if FTile then
  begin
    qryTilePOs.Close;
    qryTilePOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryTilePOs.Open;
  end;

  if FWood then
  begin
    qryWoodPOs.Close;
    qryWoodPOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryWoodPOs.Open;
  end;

  if FCarpet then
  begin
    qryCarpetPOs.Close;
    qryCarpetPOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryCarpetPOs.Open;
  end;

  if FWindow then
  begin
    qryWindowPOs.Close;
    qryWindowPOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryWindowPOs.Open;
  end;

  if FDesign then
  begin
    qryDesignPOs.Close;
    qryDesignPOs.Parameters.ParamByName('JobID').Value := aJobID;
    qryDesignPOs.Open;
  end;
end;

function TfrmProductPurchaseOrders.GetWOCount(const aJobID: integer): integer;
begin
  Result := 0;
  qryWOCount.Close;
  qryWOCount.Parameters.ParamByName('JobID').Value := aJobID;
  qryWOCount.Open;
  if qryWOCount.RecordCount = 1 then
    Result := qryWOCount.FieldByName('WOCount').AsInteger;
  qryWOCount.Close;
end;

function TfrmProductPurchaseOrders.IsLatePO(const aJobID,
  aProductLineID: integer): boolean;
begin
  Result := False;
  qryIsLatePO.Close;
  qryIsLatePO.Parameters.ParamByName('JobID').Value := aJobID;
  qryIsLatePO.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryIsLatePO.Open;
  if qryIsLatePO.RecordCount = 1 then
    Result := not(qryIsLatePO.FieldByName('OrderComplete_Date').IsNull);
  qryIsLatePO.Close;
end;

function TfrmProductPurchaseOrders.ProductJobExists(const aJobID,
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

procedure TfrmProductPurchaseOrders.tvPOAssignGetProperties(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
var
  sWOID: String;
  iRecordID: Integer;
begin
  inherited;
  iRecordID := ARecord.RecordIndex;
  sWOID := VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOWOID.Index));
  if (Length(sWOID) <> 0) and (sWOID <> '0') then
    AProperties := cxEditRepositoryUnassign.Properties
  else
    AProperties := cxEditRepositoryAssign.Properties;
end;

procedure TfrmProductPurchaseOrders.tvPOAssignPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID, iPONum, iWOID : integer;
begin
  iRecordID := tvPO.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOPONum.Index)),0);
  iWOID := StrToIntDef(VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOWOID.Index)),0);

  if iWOID <> 0 then
  begin
    MessageDlg('PO Already Assigned.', mtError, [mbOK], 0);
    exit;
  end;

  if (MessageDlg('Assign this Purchase Order to the Work Order?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    updPOAssign.Parameters.ParamByName('WOID').Value := FWOID;
    updPOAssign.Parameters.ParamByName('PONum').Value := iPONum;
    updPOAssign.Execute;
    GetJobInfo(FJobID);
    GetProducts(FJobID);
  end;
end;

procedure TfrmProductPurchaseOrders.tvPOCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  iRecordID, iPONumMain : integer;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
  frmAppliancePOItems: TfrmAppliancePOItems;
  FBookMark : TBookmark;
begin
  Screen.Cursor := crSQLWait;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  iRecordID := tvPO.Controller.SelectedRecords[0].RecordIndex;
  FPONum := StrToIntDef(VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOPONum.Index)),0);
  iPONumMain := StrToIntDef(VarToStr(tvPO.DataController.GetValue(iRecordID, tvPOPONumMain.Index)),0);

  if AHitTest is TcxGridRecordHitTest then
  begin
    FBookMark := TcxGridDBTableView(grdPO.ActiveView).DataController.DataSet.BookMark;
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'ItemsCount' then
    begin
      frmAppliancePOItems := TfrmAppliancePOItems.Create(Self);
      try
        frmAppliancePOItems.UserID := FUserID;
        frmAppliancePOItems.PONum := FPONum;
        frmAppliancePOItems.ShowModal;
      finally
        frmAppliancePOItems.Release;
      end;
    end
    else
    begin
      frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
      try
        frmProductPurchaseOrderDEF.JobID := FJobID;
        frmProductPurchaseOrderDEF.UserID := FUserID;
        frmProductPurchaseOrderDEF.ProductLineID := FProductLineID;
        frmProductPurchaseOrderDEF.PONum := FPONum;
        frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
        frmProductPurchaseOrderDEF.Operations := FOperations;
        frmProductPurchaseOrderDEF.ShowModal;
      finally
        frmProductPurchaseOrderDEF.Release;
      end;
    end;
  end;
  TcxGridDBTableView(grdPO.ActiveView).DataController.DataSet.BookMark := FBookMark;
  tvPO.DataController.Search.Locate(tvPOPONum.Index, IntToStr(FPONum));
  GetJobInfo(FJobID);
  GetProducts(FJobID);

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductPurchaseOrders.tvPOCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductPurchaseOrders.tvPOEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvPOAssign) then AAllow := True;
end;

end.
