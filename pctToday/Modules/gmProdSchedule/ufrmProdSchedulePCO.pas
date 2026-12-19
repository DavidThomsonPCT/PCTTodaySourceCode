unit ufrmProdSchedulePCO;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxCalendar, cxMemo,
  cxCurrencyEdit, cxCheckBox, cxDBLookupComboBox, cxHyperLinkEdit,
  cxImageComboBox, cxDropDownEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridExportLink, dxPScxDBEditorLnks, dxPSTextLnk, System.UITypes,
  System.StrUtils;

type
  TfrmProdSchedulePCO = class(TForm)
    qryPCOs: TADODataSet;
    dsPCOs: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    btnSep1: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreView: TPCTPrintPreview;
    btnPrintSetUp: TPCTPageSetup;
    btnSep2: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    btnSep3: TToolButton;
    btnExport: TToolButton;
    btnSep4: TToolButton;
    grdPCOs: TcxGrid;
    tvPCOs: TcxGridDBTableView;
    tvPCOsBuilderID: TcxGridDBColumn;
    tvPCOsBuilder: TcxGridDBColumn;
    tvPCOsProjectID: TcxGridDBColumn;
    tvPCOsProjectName: TcxGridDBColumn;
    tvPCOsManagedSelfManaged: TcxGridDBColumn;
    tvPCOsPCOID: TcxGridDBColumn;
    tvPCOsPCO: TcxGridDBColumn;
    tvPCOsPCONumber: TcxGridDBColumn;
    tvPCOsPCODescription: TcxGridDBColumn;
    tvPCOsPCORequestedDate: TcxGridDBColumn;
    tvPCOsPlanID: TcxGridDBColumn;
    tvPCOsPlan: TcxGridDBColumn;
    tvPCOsNumberOfAssignedJobs: TcxGridDBColumn;
    tvPCOsNumberOfProcessedJobs: TcxGridDBColumn;
    tvPCOsNumberOfUnProcessedJobs: TcxGridDBColumn;
    tvPCOsPlanOverAllStatus: TcxGridDBColumn;
    tvPCOsOverallStatusComments: TcxGridDBColumn;
    tvPCOsOverallStatusBy: TcxGridDBColumn;
    tvPCOsOverallStatusDate: TcxGridDBColumn;
    tvPCOsPCOStatusID: TcxGridDBColumn;
    tvPCOsContractAddendumID: TcxGridDBColumn;
    tvPCOsProjectPlansContractAddendumID: TcxGridDBColumn;
    tvPCOsPCOContractAddendumComments: TcxGridDBColumn;
    tvPCOsOldAmount: TcxGridDBColumn;
    tvPCOsNetChange: TcxGridDBColumn;
    tvPCOsBaseHouseAmount: TcxGridDBColumn;
    tvPCOsContractAddendum: TcxGridDBColumn;
    tvPCOsContractAddendumComments: TcxGridDBColumn;
    tvPCOsContractAddendumLoggedBy: TcxGridDBColumn;
    tvPCOsContractAddendumLoggedDate: TcxGridDBColumn;
    tvPCOsCancelledDate: TcxGridDBColumn;
    tvPCOsOptionsPricingID: TcxGridDBColumn;
    tvPCOsPCOOptionsPricingComments: TcxGridDBColumn;
    tvPCOsOptionsPricing: TcxGridDBColumn;
    tvPCOsOptionsPricingComments: TcxGridDBColumn;
    tvPCOsOptionsPricingLoggedBy: TcxGridDBColumn;
    tvPCOsOptionsPricingLoggedDate: TcxGridDBColumn;
    tvPCOsApprovedDrawingsID: TcxGridDBColumn;
    tvPCOsPCOApprovedDrawingsComments: TcxGridDBColumn;
    tvPCOsApprovedDrawings: TcxGridDBColumn;
    tvPCOsApprovedDrawingsComments: TcxGridDBColumn;
    tvPCOsApprovedDrawingsLoggedBy: TcxGridDBColumn;
    tvPCOsApprovedDrawingsLoggedDate: TcxGridDBColumn;
    tvPCOsMerchandisingDrawingsID: TcxGridDBColumn;
    tvPCOsPCOMerchandisingDrawingsComments: TcxGridDBColumn;
    tvPCOsMerchandisingDrawings: TcxGridDBColumn;
    tvPCOsMerchandisingDrawingsComments: TcxGridDBColumn;
    tvPCOsMerchandisingDrawingsLoggedBy: TcxGridDBColumn;
    tvPCOsMerchandisingDrawingsLoggedDate: TcxGridDBColumn;
    tvPCOsAPCSpecificationsID: TcxGridDBColumn;
    tvPCOsPCOAPCSpecificationsComments: TcxGridDBColumn;
    tvPCOsAPCSpecifications: TcxGridDBColumn;
    tvPCOsAPCSpecificationsComments: TcxGridDBColumn;
    tvPCOsAPCSpecificationsLoggedBy: TcxGridDBColumn;
    tvPCOsAPCSpecificationsLoggedDate: TcxGridDBColumn;
    tvPCOsBuyerOptionsProgramID: TcxGridDBColumn;
    tvPCOsPCOBuyerOptionsComments: TcxGridDBColumn;
    tvPCOsBuyerOptions: TcxGridDBColumn;
    tvPCOsBuyerOptionsComments: TcxGridDBColumn;
    tvPCOsBuyerOptionsLoggedBy: TcxGridDBColumn;
    tvPCOsBuyerOptionsLoggedDate: TcxGridDBColumn;
    tvPCOsMasterCabinetFileID: TcxGridDBColumn;
    tvPCOsPCOMasterCabinetFileComments: TcxGridDBColumn;
    tvPCOsMasterCabinetFile: TcxGridDBColumn;
    tvPCOsMasterCabinetFileComments: TcxGridDBColumn;
    tvPCOsMasterCabinetFileLoggedBy: TcxGridDBColumn;
    tvPCOsMasterCabinetFileLoggedDate: TcxGridDBColumn;
    tvPCOsMasterContractID: TcxGridDBColumn;
    tvPCOsPCOMasterContractComments: TcxGridDBColumn;
    tvPCOsMasterContracts: TcxGridDBColumn;
    tvPCOsMasterContractsComments: TcxGridDBColumn;
    tvPCOsMasterContractsLoggedBy: TcxGridDBColumn;
    tvPCOsMasterContractsLoggedDate: TcxGridDBColumn;
    tvPCOsFieldMeasureBooksID: TcxGridDBColumn;
    tvPCOsPCOFieldMeasureBooksComments: TcxGridDBColumn;
    tvPCOsFieldMeasureBooks: TcxGridDBColumn;
    tvPCOsFieldMeasureBooksComments: TcxGridDBColumn;
    tvPCOsFieldMeasureBooksLoggedBy: TcxGridDBColumn;
    tvPCOsFieldMeasureBooksLoggedDate: TcxGridDBColumn;
    tvPCOsEditsCount: TcxGridDBColumn;
    tvPCOsPCOCompleteDate: TcxGridDBColumn;
    lvPCOs: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    cxStyleRepository1: TcxStyleRepository;
    styPCOStatus: TcxStyle;
    qryPCOStatus: TADODataSet;
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure tvPCOsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPCOsDblClick(Sender: TObject);
    procedure tvPCOsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPCOsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvPCOsContractAddendumStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FUserID: String;
    procedure GetPCOs;
    function GetStatusColor(const aDescription: String): integer;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProdSchedulePCO: TfrmProdSchedulePCO;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmCategoryPCOStatusDEF, ufrmPCOsDEF;

procedure TfrmProdSchedulePCO.btnExportClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdPCOs, False, True, True, 'xls');
  end;
end;

procedure TfrmProdSchedulePCO.FormShow(Sender: TObject);
begin
  tvPCOs.DataController.Filter.BeginUpdate;
  try
    tvPCOs.DataController.Filter.Root.Clear;
    tvPCOs.DataController.Filter.Root.AddItem(tvPCOsPCOCompleteDate, foEqual,NULL, 'Not Complete');
    tvPCOs.DataController.Filter.Root.AddItem(tvPCOsCancelledDate, foEqual,NULL, 'Not Cancelled');
  finally
    tvPCOs.DataController.Filter.Active := True;
    tvPCOs.DataController.Filter.EndUpdate;
  end;

  qryPCOStatus.Close;
  qryPCOStatus.Open();

  GetPCOs;

  btnExpand.Click;
end;

procedure TfrmProdSchedulePCO.GetPCOs;
begin
  qryPCOs.Close;
  qryPCOs.Open;
end;

function TfrmProdSchedulePCO.GetStatusColor(
  const aDescription: String): integer;
begin
  Result := clDefault;
  if qryPCOStatus.Locate('Description',aDescription,[]) then
    Result := StrToInt(qryPCOStatus.FieldByName('HexColor').AsString);
end;

procedure TfrmProdSchedulePCO.tvPCOsCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sCategoryID, sProjectID, sPCOID, sPlanID: String;
begin
  if tvPCOs.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvPCOs.Controller.SelectedRecords[0].RecordIndex;
  sPlanID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPlanID.Index));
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
        sCategoryID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsContractAddendumID.Index));
        sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
        sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));

        if Length(sCategoryID) = 0 then
        begin
          MessageDlg('No Base House Contracts Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmCategoryPCOStatusDEF := TfrmCategoryPCOStatusDEF.Create(Self);
        try
          frmCategoryPCOStatusDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmCategoryPCOStatusDEF.PCOID := StrToIntDef(sPCOID,0);
          frmCategoryPCOStatusDEF.CategoryID := StrToIntDef(sCategoryID,0);
          frmCategoryPCOStatusDEF.Category := 'Base House Contract';
          frmCategoryPCOStatusDEF.UserID := FUserID;
          frmCategoryPCOStatusDEF.ShowModal
        finally
          frmCategoryPCOStatusDEF.Free;
        end;
      end
      else
      {$endregion}

      {$region 'Approved Drawings'}
      if AColumn.DataBinding.FieldName = 'ApprovedDrawings' then
      begin
        sCategoryID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsApprovedDrawingsID.Index));
        sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
        sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));

        if Length(sCategoryID) = 0 then
        begin
          MessageDlg('No Approved Drawings Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmCategoryPCOStatusDEF := TfrmCategoryPCOStatusDEF.Create(Self);
        try
          frmCategoryPCOStatusDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmCategoryPCOStatusDEF.PCOID := StrToIntDef(sPCOID,0);
          frmCategoryPCOStatusDEF.CategoryID := StrToIntDef(sCategoryID,0);
          frmCategoryPCOStatusDEF.Category := 'Approved Drawings';
          frmCategoryPCOStatusDEF.UserID := FUserID;
          frmCategoryPCOStatusDEF.ShowModal
        finally
          frmCategoryPCOStatusDEF.Free;
        end;
      end
      else
      {$endregion}

      {$region 'Merchandising Drawings'}
      if AColumn.DataBinding.FieldName = 'MerchandisingDrawings' then
      begin
        sCategoryID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsMerchandisingDrawingsID.Index));
        sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
        sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));

        if Length(sCategoryID) = 0 then
        begin
          MessageDlg('No Merchandising Drawings Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmCategoryPCOStatusDEF := TfrmCategoryPCOStatusDEF.Create(Self);
        try
          frmCategoryPCOStatusDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmCategoryPCOStatusDEF.PCOID := StrToIntDef(sPCOID,0);
          frmCategoryPCOStatusDEF.CategoryID := StrToIntDef(sCategoryID,0);
          frmCategoryPCOStatusDEF.Category := 'Merchandising Drawings';
          frmCategoryPCOStatusDEF.UserID := FUserID;
          frmCategoryPCOStatusDEF.ShowModal
        finally
          frmCategoryPCOStatusDEF.Free;
        end;
      end
      else
      {$endregion}

      {$region 'APC Specifications}
      if AColumn.DataBinding.FieldName = 'APCSpecifications' then
      begin
        sCategoryID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsAPCSpecificationsID.Index));
        sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
        sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));

        if Length(sCategoryID) = 0 then
        begin
          MessageDlg('APC Specifications Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmCategoryPCOStatusDEF := TfrmCategoryPCOStatusDEF.Create(Self);
        try
          frmCategoryPCOStatusDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmCategoryPCOStatusDEF.PCOID := StrToIntDef(sPCOID,0);
          frmCategoryPCOStatusDEF.CategoryID := StrToIntDef(sCategoryID,0);
          frmCategoryPCOStatusDEF.Category := 'APC Specifications';
          frmCategoryPCOStatusDEF.UserID := FUserID;
          frmCategoryPCOStatusDEF.ShowModal
        finally
          frmCategoryPCOStatusDEF.Free;
        end;
      end
      else
      {$endregion}

      {$region 'Options Pricing'}
      if AColumn.DataBinding.FieldName = 'OptionsPricing' then
      begin
        sCategoryID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsOptionsPricingID.Index));
        sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
        sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));

        if Length(sCategoryID) = 0 then
        begin
          MessageDlg('No Option Pricing Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmCategoryPCOStatusDEF := TfrmCategoryPCOStatusDEF.Create(Self);
        try
          frmCategoryPCOStatusDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmCategoryPCOStatusDEF.PCOID := StrToIntDef(sPCOID,0);
          frmCategoryPCOStatusDEF.CategoryID := StrToIntDef(sCategoryID,0);
          frmCategoryPCOStatusDEF.Category := 'Options Pricing';
          frmCategoryPCOStatusDEF.UserID := FUserID;
          frmCategoryPCOStatusDEF.ShowModal
        finally
          frmCategoryPCOStatusDEF.Free;
        end;
      end
      else
      {$endregion}

      {$region 'Buyer Options'}
      if AColumn.DataBinding.FieldName = 'BuyerOptions' then
      begin
        sCategoryID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsBuyerOptionsProgramID.Index));
        sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
        sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));

        if Length(sCategoryID) = 0 then
        begin
          MessageDlg('No Buyer Options Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmCategoryPCOStatusDEF := TfrmCategoryPCOStatusDEF.Create(Self);
        try
          frmCategoryPCOStatusDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmCategoryPCOStatusDEF.PCOID := StrToIntDef(sPCOID,0);
          frmCategoryPCOStatusDEF.CategoryID := StrToIntDef(sCategoryID,0);
          frmCategoryPCOStatusDEF.Category := 'Buyer Options Catalog';
          frmCategoryPCOStatusDEF.UserID := FUserID;
          frmCategoryPCOStatusDEF.ShowModal
        finally
          frmCategoryPCOStatusDEF.Free;
        end;
      end
      else
      {$endregion}

      {$region 'Master Cabinet Files'}
      if AColumn.DataBinding.FieldName = 'MasterCabinetFile' then
      begin
        sCategoryID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsMasterCabinetFileID.Index));
        sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
        sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));

        if Length(sCategoryID) = 0 then
        begin
          MessageDlg('No Master Cabinet Files Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmCategoryPCOStatusDEF := TfrmCategoryPCOStatusDEF.Create(Self);
        try
          frmCategoryPCOStatusDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmCategoryPCOStatusDEF.PCOID := StrToIntDef(sPCOID,0);
          frmCategoryPCOStatusDEF.CategoryID := StrToIntDef(sCategoryID,0);
          frmCategoryPCOStatusDEF.Category := 'Master Cabinet File';
          frmCategoryPCOStatusDEF.UserID := FUserID;
          frmCategoryPCOStatusDEF.ShowModal
        finally
          frmCategoryPCOStatusDEF.Free;
        end;
      end
      else
      {$endregion}

      {$region 'Master Contract'}
      if AColumn.DataBinding.FieldName = 'MasterContracts' then
      begin
        sCategoryID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsMasterContractID.Index));
        sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
        sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));

        if Length(sCategoryID) = 0 then
        begin
          MessageDlg('No Master Contracts Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmCategoryPCOStatusDEF := TfrmCategoryPCOStatusDEF.Create(Self);
        try
          frmCategoryPCOStatusDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmCategoryPCOStatusDEF.PCOID := StrToIntDef(sPCOID,0);
          frmCategoryPCOStatusDEF.CategoryID := StrToIntDef(sCategoryID,0);
          frmCategoryPCOStatusDEF.Category := 'Master Contract';
          frmCategoryPCOStatusDEF.UserID := FUserID;
          frmCategoryPCOStatusDEF.ShowModal
        finally
          frmCategoryPCOStatusDEF.Free;
        end;
      end
      else
      {$endregion}

      {$region 'Field Measure Books'}
      if AColumn.DataBinding.FieldName = 'FieldMeasureBooks' then
      begin
        sCategoryID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsFieldMeasureBooksID.Index));
        sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
        sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));

        if Length(sCategoryID) = 0 then
        begin
          MessageDlg('No Field Measures Available.', mtInformation, [mbOK], 0);
          Screen.Cursor := crDefault;
          Exit;
        end;

        frmCategoryPCOStatusDEF := TfrmCategoryPCOStatusDEF.Create(Self);
        try
          frmCategoryPCOStatusDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmCategoryPCOStatusDEF.PCOID := StrToIntDef(sPCOID,0);
          frmCategoryPCOStatusDEF.CategoryID := StrToIntDef(sCategoryID,0);
          frmCategoryPCOStatusDEF.Category := 'Field Measure Books';
          frmCategoryPCOStatusDEF.UserID := FUserID;
          frmCategoryPCOStatusDEF.ShowModal
        finally
          frmCategoryPCOStatusDEF.Free;
        end;
      end
      else
      {$endregion}

      begin
        sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
        sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));
        frmPCOsDEF := TfrmPCOsDEF.Create(self);
        try
          frmPCOsDEF.PCOID := StrToIntDef(sPCOID,0);
          frmPCOsDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmPCOsDEF.UserID := FUserID;
          frmPCOsDEF.ShowModal;
        finally
          frmPCOsDEF.Free;
        end;
      end;

//      tvPCOs.DataController.Search.Locate(tvPCOsPlanID.Index, sPlanID);
    end;
  finally
    GetPCOs;
    tvPCOs.DataController.Groups.FullExpand;
    tvPCOs.DataController.Search.Locate(tvPCOsPlanID.Index, sPlanID);
    Screen.Cursor := crDefault;
  end;

end;

procedure TfrmProdSchedulePCO.tvPCOsContractAddendumStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue, sStatus: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  sStatus := '';
  if ContainsText(cellValue,'Approved') then sStatus := 'Approved'
  else
  if ContainsText(cellValue,'Complete') then sStatus := 'Complete'
  else
  if ContainsText(cellValue,'Request') then sStatus := 'Requested';

  styPCOStatus.Color := GetStatusColor(sStatus);
  AStyle := styPCOStatus;
end;

procedure TfrmProdSchedulePCO.tvPCOsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmProdSchedulePCO.tvPCOsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sCategoryID, sProjectID, sPCOID, sPlanID: String;
  frmCategoryPCOStatusDEF: TfrmCategoryPCOStatusDEF;
begin
  if tvPCOs.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvPCOs.Controller.SelectedRecords[0].RecordIndex;
  sPlanID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPlanID.Index));
  sCategoryID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsContractAddendumID.Index));
  sProjectID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsProjectID.Index));
  sPCOID := VarToStr(tvPCOs.DataController.GetValue(iRecordID, tvPCOsPCOID.Index));

  if Length(sCategoryID) = 0 then
  begin
    MessageDlg('No Base House Contracts Available.', mtInformation, [mbOK], 0);
    Screen.Cursor := crDefault;
    Exit;
  end;

  frmCategoryPCOStatusDEF := TfrmCategoryPCOStatusDEF.Create(Self);
  try
    frmCategoryPCOStatusDEF.ProjectID := StrToIntDef(sProjectID,0);
    frmCategoryPCOStatusDEF.PCOID := StrToIntDef(sPCOID,0);
    frmCategoryPCOStatusDEF.CategoryID := StrToIntDef(sCategoryID,0);
    frmCategoryPCOStatusDEF.Category := 'Base House Contract';
    frmCategoryPCOStatusDEF.UserID := FUserID;
    frmCategoryPCOStatusDEF.ShowModal
  finally
    frmCategoryPCOStatusDEF.Release;
    GetPCOs;
    tvPCOs.DataController.Groups.FullExpand;
    tvPCOs.DataController.Search.Locate(tvPCOsPlanID.Index, sPlanID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProdSchedulePCO.tvPCOsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
