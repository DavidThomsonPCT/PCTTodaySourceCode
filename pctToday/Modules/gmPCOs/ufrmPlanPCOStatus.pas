unit ufrmPlanPCOStatus;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxCurrencyEdit, cxTextEdit, dxPSCore, dxPScxCommon, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxDBLookupComboBox, Vcl.Menus, System.UITypes;

type
  TfrmPlanPCOStatus = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    ToolButton1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    tvStatus: TcxGridDBTableView;
    lvStatus: TcxGridLevel;
    grdStatus: TcxGrid;
    dxComponentPrinter1: TdxComponentPrinter;
    datStatus: TFDQuery;
    dsStatus: TDataSource;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvStatusPCOID: TcxGridDBColumn;
    tvStatusPCONumber: TcxGridDBColumn;
    tvStatusProjectID: TcxGridDBColumn;
    tvStatusProjectName: TcxGridDBColumn;
    tvStatusPlanID: TcxGridDBColumn;
    tvStatusPlan: TcxGridDBColumn;
    tvStatusPCOStatus: TcxGridDBColumn;
    tvStatusContractAddendum: TcxGridDBColumn;
    tvStatusApprovedDrawings: TcxGridDBColumn;
    tvStatusApprovedDrawingsID: TcxGridDBColumn;
    tvStatusPlanApprovedDrawingsID: TcxGridDBColumn;
    tvStatusAPCSpecifications: TcxGridDBColumn;
    tvStatusOptionsPricing: TcxGridDBColumn;
    tvStatusBuyerOptions: TcxGridDBColumn;
    tvStatusMasterCabinetFiles: TcxGridDBColumn;
    tvStatusMasterContract: TcxGridDBColumn;
    tvStatusFieldMeasureBooks: TcxGridDBColumn;
    tvStatusRowID: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Modules2: TMenuItem;
    qryPCOStatus: TFDQuery;
    tvStatusPCOStatusID: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styPCOStatus: TcxStyle;
    tvStatusContractAddendumID: TcxGridDBColumn;
    tvStatusPlanContractAddendumID: TcxGridDBColumn;
    tvStatusAPCSpecificationsID: TcxGridDBColumn;
    tvStatusPlanAPCSpecificationsID: TcxGridDBColumn;
    tvStatusOptionsPricingID: TcxGridDBColumn;
    tvStatusPlanOptionsPricingID: TcxGridDBColumn;
    tvStatusBuyerOptionsProgramID: TcxGridDBColumn;
    tvStatusPlanBuyerOptionsProgramID: TcxGridDBColumn;
    tvStatusMasterCabinetFileID: TcxGridDBColumn;
    tvStatusPlanMasterCabinetFileID: TcxGridDBColumn;
    tvStatusMasterContractID: TcxGridDBColumn;
    tvStatusPlanMasterContractID: TcxGridDBColumn;
    tvStatusFieldMeasureBooksID: TcxGridDBColumn;
    tvStatusPlanFieldMeasureBooksID: TcxGridDBColumn;
    tvStatusMerchandisingDrawings: TcxGridDBColumn;
    tvStatusMerchandisingDrawingsID: TcxGridDBColumn;
    tvStatusPlanMerchandisingDrawingsID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvStatusEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvStatusCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvStatusPCOStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvStatusCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure Modules2Click(Sender: TObject);
    procedure tvStatusMerchandisingDrawingsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    procedure GetStatus;
    function GetStatusColor(const aDescription: String): integer;
  public
    { Public declarations }
  end;

var
  frmPlanPCOStatus: TfrmPlanPCOStatus;

implementation

{$R *.dfm}

uses udmPCOs, ufrmChangeLogProjectPlanOverallStatus, ugasBinder,
  ufrmChangeLogPCOStatus, ufrmPlanRooms, ufrmPCOStatus;

procedure TfrmPlanPCOStatus.FormShow(Sender: TObject);
begin
  qryPCOStatus.Close;
  qryPCOStatus.Open();
  GetStatus;
end;

procedure TfrmPlanPCOStatus.GetStatus;
begin
  datStatus.Close;
  datStatus.Open();
  tvStatus.DataController.Groups.FullExpand;
end;

function TfrmPlanPCOStatus.GetStatusColor(const aDescription: String): integer;
begin
  Result := clDefault;
  if qryPCOStatus.Locate('Description',aDescription,[]) then
    Result := StrToInt(qryPCOStatus.FieldByName('HexColor').AsString);
end;

procedure TfrmPlanPCOStatus.Modules2Click(Sender: TObject);
var
  frmPCOStatus: TfrmPCOStatus;
begin
  frmPCOStatus := TfrmPCOStatus.Create(self);
  try
    frmPCOStatus.ShowModal;
  finally
    frmPCOStatus.Release;
    qryPCOStatus.Open();
    GetStatus;
  end;
end;

procedure TfrmPlanPCOStatus.tvStatusCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sRowID, sProjectID, sPCOID, sPlanID, sPlan: String;
  frmChangeLogProjectPlanOverallStatus: TfrmChangeLogProjectPlanOverallStatus;
begin
  iRecordID := tvStatus.Controller.SelectedRecords[0].RecordIndex;

  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'PCOStatus' then
      begin
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPCOID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPCOID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        frmChangeLogProjectPlanOverallStatus := TfrmChangeLogProjectPlanOverallStatus.Create(Self);
        try
          frmChangeLogProjectPlanOverallStatus.ProjectID := StrToIntDef(sProjectID,0);
          frmChangeLogProjectPlanOverallStatus.PCOID := StrToIntDef(sPCOID,0);
          frmChangeLogProjectPlanOverallStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogProjectPlanOverallStatus.Plan := sPlan;
          frmChangeLogProjectPlanOverallStatus.UserID := gasBinder.UserID;
          frmChangeLogProjectPlanOverallStatus.ShowModal;
        finally
          frmChangeLogProjectPlanOverallStatus.Release;
          GetStatus;
        end;
        tvStatus.DataController.Search.Locate(tvStatusRowID.Index, sRowID);
        ToolBar1.SetFocus;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPlanPCOStatus.tvStatusCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmChangeLogPCOStatus: TfrmChangeLogPCOStatus;
  frmPlanRooms: TfrmPlanRooms;
  sID, sRowID, sProjectID, sPlanID, sPlan, sPlanContractAddendumID: String;
begin
  if tvStatus.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvStatus.Controller.SelectedRecords[0].RecordIndex;
  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;

      {$region 'Base House Contracts'}
      if AColumn.DataBinding.FieldName = 'ContractAddendum' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusContractAddendumID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));
        sPlanContractAddendumID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanContractAddendumID.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Base House Contracts Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmPlanRooms := TfrmPlanRooms.Create(self);
        try
          frmPlanRooms.ProjectID := StrToIntDef(sProjectID,0);
          frmPlanRooms.PlanID := StrTointDef(sPlanID,0);
          frmPlanRooms.ContractAddendumID := StrToIntDef(sID,0);
          frmPlanRooms.PlansContractAddendumID := StrToIntDEf(sPlanContractAddendumID,0);
          frmPlanRooms.UserID := gasBinder.UserID;
          frmPlanRooms.ShowModal;
        finally
          frmPlanRooms.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'Approved Drawings'}
      if AColumn.DataBinding.FieldName = 'ApprovedDrawings' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanApprovedDrawingsID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Approved Drawings Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Approved Drawings';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := gasBinder.UserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'Merchandising Drawings'}
      if AColumn.DataBinding.FieldName = 'MerchandisingDrawings' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanMerchandisingDrawingsID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Merchandising Drawings Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Merchandising Drawings';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := gasBinder.UserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'APC Specifications}
      if AColumn.DataBinding.FieldName = 'APCSpecifications' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanAPCSpecificationsID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('APC Specifications Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'APC Specifications';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := gasBinder.UserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'Options Pricing'}
      if AColumn.DataBinding.FieldName = 'OptionsPricing' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanOptionsPricingID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Option Pricing Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Options Pricing';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := gasBinder.UserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'Buyer Options'}
      if AColumn.DataBinding.FieldName = 'BuyerOptions' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanBuyerOptionsProgramID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Buyer Options Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Buyer Options';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := gasBinder.UserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region 'Master Cabinet Files'}
      if AColumn.DataBinding.FieldName = 'MasterCabinetFiles' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanMasterCabinetFileID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Master Cabinet Files Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Master Cabinet File';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := gasBinder.UserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else      {$endregion}

      {$region 'Master Contact'}
      if AColumn.DataBinding.FieldName = 'MasterContract' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanMasterContractID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Master Contracts Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Master Contract';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := gasBinder.UserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end
      else
      {$endregion}

      {$region ' Field Measure Books'}
      if AColumn.DataBinding.FieldName = 'FieldMeasureBooks' then
      begin
        sID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanFieldMeasureBooksID.Index));
        sRowID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusRowID.Index));
        sProjectID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusProjectID.Index));
        sPlanID := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlanID.Index));
        sPlan := VarToStr(tvStatus.DataController.GetValue(iRecordID, tvStatusPlan.Index));

        if Length(sID) = 0 then
        begin
          MessageDlg('No Field Measures Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmChangeLogPCOStatus := TfrmChangeLogPCOStatus.Create(self);
        try
          frmChangeLogPCOStatus.Category := 'Field Measure Books';
          frmChangeLogPCOStatus.ID := StrToIntDef(sID,0);
          frmChangeLogPCOStatus.UserID := gasBinder.UserID;
          frmChangeLogPCOStatus.PlanID := StrToIntDef(sPlanID,0);
          frmChangeLogPCOStatus.Plan := sPlan;
          frmChangeLogPCOStatus.ShowModal;
        finally
          frmChangeLogPCOStatus.Release;
          GetStatus;
        end;
      end;
      {$endregion}

      tvStatus.DataController.Search.Locate(tvStatusRowID.Index, sRowID);
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPlanPCOStatus.tvStatusEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvStatusPCOStatus then AAllow := True;
end;

procedure TfrmPlanPCOStatus.tvStatusMerchandisingDrawingsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  styPCOStatus.Color := GetStatusColor(VarToStr(ARecord.Values[Aitem.Index]));
  AStyle := styPCOStatus;
end;

procedure TfrmPlanPCOStatus.tvStatusPCOStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  styPCOStatus.Color := GetStatusColor(VarToStr(ARecord.Values[Aitem.Index]));
  AStyle := styPCOStatus;
end;

end.
