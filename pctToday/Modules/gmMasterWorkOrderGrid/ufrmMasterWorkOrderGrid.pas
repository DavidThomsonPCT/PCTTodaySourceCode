unit ufrmMasterWorkOrderGrid;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.ImageList, Vcl.ImgList,
  cxImageList, cxVariants, System.DateUtils, cxDateUtils, dxPScxDBEditorLnks,
  dxPSTextLnk, System.Types, cxGridExportLink, JvCreateProcess, cxMemo,
  cxTimeEdit, cxHyperLinkEdit, dxPSLbxLnk, System.IniFiles;

type
  TfrmMasterWorkOrderGrid = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvProcessView: TcxGridDBTableView;
    lvProcessView: TcxGridLevel;
    grdMasterWorkOrderGrid: TcxGrid;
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
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    SaveDialog1: TSaveDialog;
    tvProcessViewJobID: TcxGridDBColumn;
    tvProcessViewJobNum: TcxGridDBColumn;
    tvProcessViewPart: TcxGridDBColumn;
    tvProcessViewWONum: TcxGridDBColumn;
    tvProcessViewProductlineID: TcxGridDBColumn;
    tvProcessViewProductline: TcxGridDBColumn;
    tvProcessViewContractor: TcxGridDBColumn;
    tvProcessViewJobName: TcxGridDBColumn;
    tvProcessViewJobLocation: TcxGridDBColumn;
    tvProcessViewCabinetSalesRep: TcxGridDBColumn;
    tvProcessViewDescription: TcxGridDBColumn;
    tvProcessViewWOTypeClass: TcxGridDBColumn;
    tvProcessViewRegion: TcxGridDBColumn;
    tvProcessViewTargetShopDate: TcxGridDBColumn;
    tvProcessViewReceivedDate: TcxGridDBColumn;
    tvProcessViewBinNum: TcxGridDBColumn;
    tvProcessViewAppointmentDate: TcxGridDBColumn;
    tvProcessViewAppointmentTime: TcxGridDBColumn;
    tvProcessViewStopNum: TcxGridDBColumn;
    tvProcessViewTechnician: TcxGridDBColumn;
    tvProcessViewQuantityParts: TcxGridDBColumn;
    tvProcessViewNumberOfPOs: TcxGridDBColumn;
    tvProcessViewJobFolderLink: TcxGridDBColumn;
    tvProcessViewGreenFolderPDF: TcxGridDBColumn;
    tvProcessViewCompleteDate: TcxGridDBColumn;
    tvProcessViewCancelledDate: TcxGridDBColumn;
    tvProcessViewStage: TcxGridDBColumn;
    tvProcessViewKeyField: TcxGridDBColumn;
    tvProcessViewProductID: TcxGridDBColumn;
    qryProcessView: TFDQuery;
    dsProcessView: TDataSource;
    lvJobView: TcxGridLevel;
    tvJobView: TcxGridDBTableView;
    lvSchedule: TcxGridLevel;
    tvSchedule: TcxGridDBTableView;
    qryJobView: TFDQuery;
    dsJobView: TDataSource;
    tvJobViewJobID: TcxGridDBColumn;
    tvJobViewJobNum: TcxGridDBColumn;
    tvJobViewPart: TcxGridDBColumn;
    tvJobViewContractor: TcxGridDBColumn;
    tvJobViewJobName: TcxGridDBColumn;
    tvJobViewJobLocation: TcxGridDBColumn;
    tvJobViewCabinetSalesRep: TcxGridDBColumn;
    tvJobViewJobFolderLink: TcxGridDBColumn;
    tvJobViewCommitted_Delivery_Date: TcxGridDBColumn;
    qrySchedule: TFDQuery;
    dsSchedule: TDataSource;
    tvScheduleJobID: TcxGridDBColumn;
    tvScheduleJobNum: TcxGridDBColumn;
    tvSchedulePart: TcxGridDBColumn;
    tvScheduleWONum: TcxGridDBColumn;
    tvScheduleProductlineID: TcxGridDBColumn;
    tvScheduleProductline: TcxGridDBColumn;
    tvScheduleContractor: TcxGridDBColumn;
    tvScheduleJobName: TcxGridDBColumn;
    tvScheduleJobLocation: TcxGridDBColumn;
    tvScheduleCabinetSalesRep: TcxGridDBColumn;
    tvScheduleDescription: TcxGridDBColumn;
    tvScheduleWOTypeClass: TcxGridDBColumn;
    tvScheduleRegion: TcxGridDBColumn;
    tvScheduleTargetShopDate: TcxGridDBColumn;
    tvScheduleReceivedDate: TcxGridDBColumn;
    tvScheduleBinNum: TcxGridDBColumn;
    tvScheduleAppointmentDate: TcxGridDBColumn;
    tvScheduleAppointmentTime: TcxGridDBColumn;
    tvScheduleStopNum: TcxGridDBColumn;
    tvScheduleTechnician: TcxGridDBColumn;
    tvScheduleQuantityParts: TcxGridDBColumn;
    tvScheduleNumberOfPOs: TcxGridDBColumn;
    tvScheduleJobFolderLink: TcxGridDBColumn;
    tvScheduleGreenFolderPDF: TcxGridDBColumn;
    tvScheduleCompleteDate: TcxGridDBColumn;
    tvScheduleCancelledDate: TcxGridDBColumn;
    tvScheduleStage: TcxGridDBColumn;
    tvScheduleKeyField: TcxGridDBColumn;
    tvScheduleProductID: TcxGridDBColumn;
    tvProcessViewWOID: TcxGridDBColumn;
    tvScheduleWOID: TcxGridDBColumn;
    tvProcessViewLoginBy: TcxGridDBColumn;
    tvProcessViewLoginDate: TcxGridDBColumn;
    tvScheduleLoginDate: TcxGridDBColumn;
    tvScheduleLoginBy: TcxGridDBColumn;
    tvJobViewOpenWOCount: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvProcessViewDblClick(Sender: TObject);
    procedure tvProcessViewEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProcessViewCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExportClick(Sender: TObject);
    procedure tvWOsProductlineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobViewEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdMasterWorkOrderGridActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvJobViewDblClick(Sender: TObject);
    procedure tvScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvScheduleDblClick(Sender: TObject);
    procedure tvScheduleDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
  private
    FBarCodePrinter: String;
    FWorkOrderPrinter: String;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMasterWorkOrderGrid: TfrmMasterWorkOrderGrid;

implementation

uses uGasBinder, udmMasterWorkOrderGrid, uGridOperations, ufrmProductWorkOrderDEF,
  ufrmWorkOrderDEF, ufrmWOSummary, uGridComparisons;

{$R *.dfm}

procedure TfrmMasterWorkOrderGrid.btnExportClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdMasterWorkOrderGrid, False, True, True, 'xls');
  end;
end;

procedure TfrmMasterWorkOrderGrid.FormCreate(Sender: TObject);
begin
  FormRev := '1.0k';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmMasterWorkOrderGrid.FormShow(Sender: TObject);
var
  iniFile : TIniFile;
  iniFileName : String;
begin
  inherited;
  iniFileName := ExtractFilePath(Application.ExeName) + ExtractFileName(Application.ExeName);
  iniFileName := ChangeFileExt(iniFileName, '.ini');
  if FileExists(iniFileName) then
  begin
    iniFile := TiniFile.Create(iniFileName);
    FWorkOrderPrinter := iniFile.ReadString('Printers','WorkOrder','Error');
    FBarCodePrinter := iniFile.ReadString('Printers','BarCode','Error');
    iniFile.Free;
  end;
  btnExpandAll.Click;

  tvProcessView.DataController.Filter.BeginUpdate;
  try
    tvProcessView.DataController.Filter.Root.Clear;
    tvProcessView.DataController.Filter.Root.AddItem
          (tvProcessViewStage, foNotEqual,'5 - Complete','5 - Complete');
    tvProcessView.DataController.Filter.Root.AddItem
          (tvProcessViewStage, foNotEqual,'6 - Cancelled','6 - Cancelled');
  finally
    tvProcessView.DataController.Filter.Active := True;
    tvProcessView.DataController.Filter.EndUpdate;
  end;

  tvSchedule.DataController.Filter.BeginUpdate;
  try
    tvSchedule.DataController.Filter.Root.Clear;
    tvSchedule.DataController.Filter.Root.AddItem
          (tvScheduleStage, foNotEqual,'5 - Complete','5 - Complete');
    tvSchedule.DataController.Filter.Root.AddItem
          (tvScheduleStage, foNotEqual,'6 - Cancelled','6 - Cancelled');
  finally
    tvSchedule.DataController.Filter.Active := True;
    tvSchedule.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvProcessView);
  GetData;
end;

procedure TfrmMasterWorkOrderGrid.GetData;
begin
  qryProcessView.Close;
  qryProcessView.Open();
end;

procedure TfrmMasterWorkOrderGrid.grdMasterWorkOrderGridActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  inherited;
  if ALevel = lvProcessView then
  begin
    if not(qryProcessView.Active) then
    begin
      qryProcessView.Close;
      qryProcessView.Open();
    end;
  end
  else
  if ALevel = lvJobView then
  begin
    if not(qryJobView.Active) then
    begin
      qryJobView.Close;
      qryJobView.Open();
    end;
  end
  else
  if ALevel = lvSchedule then
  begin
    if not(qrySchedule.Active) then
    begin
      qrySchedule.Close;
      qrySchedule.Open();
    end;
  end;
end;

procedure TfrmMasterWorkOrderGrid.tvJobViewDblClick(Sender: TObject);
var
  iRecordID, iJobID: Integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmWOSummary: TfrmWOSummary;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvJobView.Controller.SelectedRecords[0].RecordIndex;
      iJobID := StrToIntDef(VarToStr(tvJobView.DataController.GetValue(iRecordID, tvJobViewJobID.Index)),0);
      frmWOSummary := TfrmWOSummary.Create(Self);
      try
        frmWOSummary.JobID := iJobID;
        frmWOSummary.WorkOrderPrinter := FWorkOrderPrinter;
        frmWOSummary.BarCodePrinter := FBarCodePrinter;
        frmWOSummary.ShowModal;
      finally
        frmWOSummary.Release;
      end;
    end;
  end;
end;

procedure TfrmMasterWorkOrderGrid.tvJobViewEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvJobViewJobFolderLink then AAllow := True;
end;

procedure TfrmMasterWorkOrderGrid.tvProcessViewCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMasterWorkOrderGrid.tvProcessViewDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sKeyField: String;
  FProductID, FJobID, FProductLineID, FWOID: integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmProductWorkOrderDEF: TfrmProductWorkOrderDEF;
  frmWorkOrderDEF: TfrmWorkOrderDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvProcessView.Controller.SelectedRecords[0].RecordIndex;
      sKeyField := VarToStr(tvProcessView.DataController.GetValue(iRecordID, tvProcessViewKeyField.Index));
      if ContainsText(sKeyField,'CWO') then
      begin
        FJobID := StrToIntDef(VarToStr(tvProcessView.DataController.GetValue(iRecordID, tvProcessViewJobID.Index)),0);
        FWOID := StrToIntDef(VarToStr(tvProcessView.DataController.GetValue(iRecordID, tvProcessViewWOID.Index)),0);
        frmWorkOrderDEF := TfrmWorkOrderDEF.Create(Self);
        try
          frmWorkOrderDEF.WOID := FWOID;
          frmWorkOrderDEF.JobID := FJobID;
          frmWorkOrderDEF.WorkOrderPrinter := FWorkOrderPrinter;
          frmWorkOrderDEF.BarCodePrinter := FBarCodePrinter;
          frmWorkOrderDEF.UserID := gasBinder.UserID;
          frmWorkOrderDEf.ShowModal;
        finally
          frmWorkOrderDEF.Release;
        end;
      end
      else
      begin
        FProductID := StrToIntDef(VarToStr(tvProcessView.DataController.GetValue(iRecordID, tvProcessViewProductID.Index)),0);
        FJobID := StrToIntDef(VarToStr(tvProcessView.DataController.GetValue(iRecordID, tvProcessViewJobID.Index)),0);
        FProductLineID := StrToIntDef(VarToStr(tvProcessView.DataController.GetValue(iRecordID, tvProcessViewProductLineID.Index)),0);
        FWOID := StrToIntDef(VarToStr(tvProcessView.DataController.GetValue(iRecordID, tvProcessViewWONum.Index)),0);

        frmProductWorkOrderDEF := TfrmProductWorkOrderDEF.Create(Self);
        try
          frmProductWorkOrderDEF.ProductID := FProductID;
          frmProductWorkOrderDEF.JobID := FJobID;
          frmProductWorkOrderDEF.UserID := gasBinder.UserID;
          frmProductWorkOrderDEF.ProductLineID := FProductLineID;
          frmProductWorkOrderDEF.Operations := True;
      //    frmProductWorkOrderDEF.AccountManager := FAccountManager;
          frmProductWorkOrderDEF.WOID := FWOID;
          frmProductWorkOrderDEF.ShowModal;
        finally
          frmProductWorkOrderDEF.Release;
          btnRefreshGrid.Click;
        end;
      end;
    end
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMasterWorkOrderGrid.tvProcessViewEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvProcessViewJobFolderLink) or
      (AItem = tvProcessViewGreenFolderPDF) then
  begin
    AAllow := True;
  end;
end;

procedure TfrmMasterWorkOrderGrid.tvScheduleDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
	iCompare: Integer;
begin
  inherited;
	CompareGridNullToBottom
    (tvSchedule, ADataController, ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare);
	Compare:= iCompare;
end;

procedure TfrmMasterWorkOrderGrid.tvScheduleDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sKeyField: String;
  FProductID, FJobID, FProductLineID, FWOID: integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmProductWorkOrderDEF: TfrmProductWorkOrderDEF;
  frmWorkOrderDEF: TfrmWorkOrderDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvSchedule.Controller.SelectedRecords[0].RecordIndex;
      sKeyField := VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleKeyField.Index));
      if ContainsText(sKeyField,'CWO') then
      begin
        FJobID := StrToIntDef(VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleJobID.Index)),0);
        FWOID := StrToIntDef(VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleWOID.Index)),0);
        frmWorkOrderDEF := TfrmWorkOrderDEF.Create(Self);
        try
          frmWorkOrderDEF.WOID := FWOID;
          frmWorkOrderDEF.JobID := FJobID;
          frmWorkOrderDEF.WorkOrderPrinter := FWorkOrderPrinter;
          frmWorkOrderDEF.BarCodePrinter := FBarCodePrinter;
          frmWorkOrderDEF.UserID := gasBinder.UserID;
          frmWorkOrderDEf.ShowModal;
        finally
          frmWorkOrderDEF.Release;
        end;
      end
      else
      begin
        FProductID := StrToIntDef(VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleProductID.Index)),0);
        FJobID := StrToIntDef(VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleJobID.Index)),0);
        FProductLineID := StrToIntDef(VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleProductLineID.Index)),0);
        FWOID := StrToIntDef(VarToStr(tvSchedule.DataController.GetValue(iRecordID, tvScheduleWONum.Index)),0);

        frmProductWorkOrderDEF := TfrmProductWorkOrderDEF.Create(Self);
        try
          frmProductWorkOrderDEF.ProductID := FProductID;
          frmProductWorkOrderDEF.JobID := FJobID;
          frmProductWorkOrderDEF.UserID := gasBinder.UserID;
          frmProductWorkOrderDEF.ProductLineID := FProductLineID;
          frmProductWorkOrderDEF.Operations := True;
      //    frmProductWorkOrderDEF.AccountManager := FAccountManager;
          frmProductWorkOrderDEF.WOID := FWOID;
          frmProductWorkOrderDEF.ShowModal;
        finally
          frmProductWorkOrderDEF.Release;
          btnRefreshGrid.Click;
        end;
      end;
    end
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMasterWorkOrderGrid.tvScheduleEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvScheduleJobFolderLink) or
      (AItem = tvScheduleGreenFolderPDF) then
  begin
    AAllow := True;
  end;
end;

procedure TfrmMasterWorkOrderGrid.tvWOsProductlineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

end.

