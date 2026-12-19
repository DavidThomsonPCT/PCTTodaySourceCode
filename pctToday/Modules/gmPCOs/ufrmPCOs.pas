unit ufrmPCOs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, cxHyperLinkEdit, cxGridBandedTableView,
  cxGridDBBandedTableView, dxPScxDBEditorLnks, dxPSTextLnk, cxContainer,
  cxMaskEdit, cxDropDownEdit, cxButtons;

type
  TfrmPCOs = class(TPCTSecureForm)
    dsPCOVersions: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryPCOVersions: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Categories1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    ToolButton4: TToolButton;
    TaskItems1: TMenuItem;
    grdPCOs: TcxGrid;
    btvPCOS: TcxGridDBBandedTableView;
    btvPCOSProjectID: TcxGridDBBandedColumn;
    btvPCOSPCOID: TcxGridDBBandedColumn;
    btvPCOSPCONumber: TcxGridDBBandedColumn;
    btvPCOSRequestDate: TcxGridDBBandedColumn;
    btvPCOSRequestCompleteDate: TcxGridDBBandedColumn;
    btvPCOSDescription: TcxGridDBBandedColumn;
    btvPCOSContractAddendum: TcxGridDBBandedColumn;
    btvPCOSApprovedDrawings: TcxGridDBBandedColumn;
    btvPCOSAPCSpecifications: TcxGridDBBandedColumn;
    btvPCOSBuyerOptionsProgram: TcxGridDBBandedColumn;
    btvPCOSMasterCabinetFile: TcxGridDBBandedColumn;
    btvPCOSMasterContract: TcxGridDBBandedColumn;
    btvPCOSFieldMeasureBooks: TcxGridDBBandedColumn;
    lvPCOs: TcxGridLevel;
    btvPCOSProjectName: TcxGridDBBandedColumn;
    btvPCOSBuilderName: TcxGridDBBandedColumn;
    btvPCOSCompleteDate: TcxGridDBBandedColumn;
    btvPCOSOptionsPricing: TcxGridDBBandedColumn;
    Label1: TLabel;
    cbGridView: TcxComboBox;
    qryPCOStatus: TFDQuery;
    btnPlanPCOStatus: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure Categories1Click(Sender: TObject);
    procedure TaskItems1Click(Sender: TObject);
    procedure btvPCOSCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btvPCOSEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btvPCOSCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cbGridViewPropertiesChange(Sender: TObject);
    procedure btnPlanPCOStatusClick(Sender: TObject);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPCOs: TfrmPCOs;

implementation

uses udmPCOs, uGasBinder, ufrmPCOsDEF, uGridOperations, ufrmPCOCategories,
  ufrmPCOTasks, ufrmProjectPlansAmendments, ufrmPlanPCOStatus;

{$R *.dfm}

procedure TfrmPCOs.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdPCOs, False, True, True, 'xls');
  end;
end;

procedure TfrmPCOs.btnPlanPCOStatusClick(Sender: TObject);
var
  frmPlanPCOStatus: TfrmPlanPCOStatus;
begin
  inherited;
  frmPlanPCOStatus := TfrmPlanPCOStatus.Create(Self);
  try
    frmPlanPCOStatus.ShowModal;
  finally
    frmPlanPCOStatus.Release;
  end;
end;

procedure TfrmPCOs.btvPCOSCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBBandedColumn;
  AHitTest: TcxCustomGridHitTest;
  frmPCOsDEF : TfrmPCOsDEF;
  frmProjectPlansAmendments: TfrmProjectPlansAmendments;
  sPCOID, sProjectID: String;
begin
  inherited;
  if btvPCOS.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBBandedColumn;
      iRecordID := btvPCOS.Controller.SelectedRecords[0].RecordIndex;
      sPCOID := VarToStr(btvPCOs.DataController.GetValue(iRecordID, btvPCOSPCOID.Index));
      sProjectID := VarToStr(btvPCOs.DataController.GetValue(iRecordID, btvPCOsProjectID.Index));

      if (AColumn.DataBinding.FieldName = 'ProjectName') or
          (AColumn.DataBinding.FieldName = 'PCONumber') or
           (AColumn.DataBinding.FieldName = 'RequestDate') or
            (AColumn.DataBinding.FieldName = 'RequestCompleteDate') or
             (AColumn.DataBinding.FieldName = 'Description') then
      begin

        frmPCOsDEF := TfrmPCOsDEF.Create(self);
        try
          frmPCOsDEF.PCOID := StrToIntDef(sPCOID,0);
          frmPCOsDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmPCOsDEF.UserID := gasBinder.UserID;
          frmPCOsDEF.ShowModal;
        finally
          frmPCOsDEF.Release;
          GetData;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'ContractAddendum' then
      begin
        frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
        try
          frmProjectPlansAmendments.ProjectID := StrTointDef(sProjectID,0);
          frmProjectPlansAmendments.UserID := gasBinder.UserID;
          frmProjectPlansAmendments.Tab := 'ContractAddendum';
          frmProjectPlansAmendments.ShowModal;
        finally
          frmProjectPlansAmendments.Release;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'ApprovedDrawings' then
      begin
        frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
        try
          frmProjectPlansAmendments.ProjectID := StrTointDef(sProjectID,0);
          frmProjectPlansAmendments.UserID := gasBinder.UserID;
          frmProjectPlansAmendments.Tab := 'ApprovedDrawings';
          frmProjectPlansAmendments.ShowModal;
        finally
          frmProjectPlansAmendments.Release;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'APCSpecifications' then
      begin
        frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
        try
          frmProjectPlansAmendments.ProjectID := StrTointDef(sProjectID,0);
          frmProjectPlansAmendments.UserID := gasBinder.UserID;
          frmProjectPlansAmendments.Tab := 'APCSpecifications';
          frmProjectPlansAmendments.ShowModal;
        finally
          frmProjectPlansAmendments.Release;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'OptionsPricing' then
      begin
        frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
        try
          frmProjectPlansAmendments.ProjectID := StrTointDef(sProjectID,0);
          frmProjectPlansAmendments.UserID := gasBinder.UserID;
          frmProjectPlansAmendments.Tab := 'OptionsPricing';
          frmProjectPlansAmendments.ShowModal;
        finally
          frmProjectPlansAmendments.Release;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'BuyerOptionsProgram' then
      begin
        frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
        try
          frmProjectPlansAmendments.ProjectID := StrTointDef(sProjectID,0);
          frmProjectPlansAmendments.UserID := gasBinder.UserID;
          frmProjectPlansAmendments.Tab := 'BuyerOptionsProgram';
          frmProjectPlansAmendments.ShowModal;
        finally
          frmProjectPlansAmendments.Release;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'MasterCabinetFile' then
      begin
        frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
        try
          frmProjectPlansAmendments.ProjectID := StrTointDef(sProjectID,0);
          frmProjectPlansAmendments.UserID := gasBinder.UserID;
          frmProjectPlansAmendments.Tab := 'MasterCabinetFile';
          frmProjectPlansAmendments.ShowModal;
        finally
          frmProjectPlansAmendments.Release;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'MasterContract' then
      begin
        frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
        try
          frmProjectPlansAmendments.ProjectID := StrTointDef(sProjectID,0);
          frmProjectPlansAmendments.UserID := gasBinder.UserID;
          frmProjectPlansAmendments.Tab := 'MasterContract';
          frmProjectPlansAmendments.ShowModal;
        finally
          frmProjectPlansAmendments.Release;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'FieldMeasureBooks' then
      begin
        frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
        try
          frmProjectPlansAmendments.ProjectID := StrTointDef(sProjectID,0);
          frmProjectPlansAmendments.UserID := gasBinder.UserID;
          frmProjectPlansAmendments.Tab := 'FieldMeasureBooks';
          frmProjectPlansAmendments.ShowModal;
        finally
          frmProjectPlansAmendments.Release;
        end;
      end;
    end;
  finally
    btvPCOS.DataController.Search.Locate(btvPCOSPCOID.Index, sPCOID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPCOs.btvPCOSCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPCOs.btvPCOSEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmPCOs.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmPCOs.FormShow(Sender: TObject);
begin
  inherited;
//  btvPCOs.DataController.Filter.BeginUpdate;
//  try
//    btvPCOs.DataController.Filter.Root.Clear;
//    btvPCOs.DataController.Filter.Root.AddItem(btvPCOSCompleteDate, foEqual, NULL, 'Not Complete');
//  finally
//    btvPCOs.DataController.Filter.Active := True;
//    btvPCOs.DataController.Filter.EndUpdate;
//  end;

  SaveGridToRegistry(btvPCOs);
  GetData;
  cbGridView.ItemIndex := 1;
end;

procedure TfrmPCOs.GetData;
begin
  qryPCOVersions.Close;
  qryPCOVersions.Open();

  qryPCOStatus.Close;
  qryPCOStatus.Open();

  btvPCOS.DataController.Groups.FullExpand
end;

procedure TfrmPCOs.Categories1Click(Sender: TObject);
var
  frmPCOCategories: TfrmPCOCategories;
begin
  inherited;
  frmPCOCategories := TfrmPCOCategories.Create(self);
  try
    frmPCOCategories.ShowModal;
  finally
    frmPCOCategories.Release;
  end;
end;

procedure TfrmPCOs.cbGridViewPropertiesChange(Sender: TObject);
begin
  inherited;
  if cbGridView.ItemIndex = 0 then
    dsPCOVersions.DataSet := qryPCOStatus
  else
    dsPCOVersions.DataSet := qryPCOVersions;

  btvPCOS.DataController.Groups.FullExpand
end;

procedure TfrmPCOs.TaskItems1Click(Sender: TObject);
var
  frmPCOTasks: TfrmPCOTasks;
begin
  inherited;
  frmPCOTasks := TfrmPCOTasks.Create(self);
  try
    frmPCOTasks.ShowModal;
  finally
    frmPCOTasks.Release;
  end;
end;

end.

