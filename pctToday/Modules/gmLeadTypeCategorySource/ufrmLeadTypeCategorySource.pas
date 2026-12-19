unit ufrmLeadTypeCategorySource;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes;

type
  TfrmLeadTypeCategorySource = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvLeadTypeCategorySource: TcxGridDBTableView;
    lvLeadTypeCategorySource: TcxGridLevel;
    grdLeadTypeCategorySource: TcxGrid;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton2: TToolButton;
    qryLeads: TFDQuery;
    tvLeadTypeCategorySourceLeadTypeID: TcxGridDBColumn;
    tvLeadTypeCategorySourceLeadType: TcxGridDBColumn;
    tvLeadTypeCategorySourceLeadCategoryID: TcxGridDBColumn;
    tvLeadTypeCategorySourceLeadCategory: TcxGridDBColumn;
    tvLeadTypeCategorySourceLeadSource: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    tvLeadTypeCategorySourceUsedCount: TcxGridDBColumn;
    dsLeads: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvLeadTypeCategorySourceEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLeadTypeCategorySourceCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvLeadTypeCategorySourceDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure FormDestroy(Sender: TObject);
    procedure tvLeadTypeCategorySourceTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems0GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure tvLeadTypeCategorySourceTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure tvLeadTypeCategorySourceCellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
    TypeList, CateList : TStringList;
    procedure GetLeadData;
  public
    { Public declarations }
  end;

var
  frmLeadTypeCategorySource: TfrmLeadTypeCategorySource;

implementation

uses uGasBinder, udmLeadTypeCategorySource,
  uGridOperations, ufrmLeadType, ufrmLeadCategory, ufrmLeadSource;

{$R *.dfm}

procedure TfrmLeadTypeCategorySource.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;
end;

procedure TfrmLeadTypeCategorySource.FormDestroy(Sender: TObject);
begin
  inherited;
  TypeList.Free;
  CateList.Free;
end;

procedure TfrmLeadTypeCategorySource.FormShow(Sender: TObject);
begin
  inherited;

  SaveGridToRegistry(tvLeadTypeCategorySource);
  GetLeadData;
  btnExpandAll.Click;
end;

procedure TfrmLeadTypeCategorySource.GetLeadData;
begin
  qryLeads.Close;
  qryLeads.Open;
end;

procedure TfrmLeadTypeCategorySource.tvLeadTypeCategorySourceCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sTypeID, sCategoryID, sCategory : String;
  frmLeadType : TfrmLeadType;
  frmLeadCategory : TfrmLeadCategory;
  frmLeadSource : TfrmLeadSource;
begin
  inherited;
  if tvLeadTypeCategorySource.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvLeadTypeCategorySource.Controller.SelectedRecords[0].RecordIndex;
  Screen.Cursor := crSQLWait;
  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'LeadType' then
      begin
        sTypeID := tvLeadTypeCategorySource.DataController.GetValue(iRecordID, tvLeadTypeCategorySourceLeadTypeID.Index);
        frmLeadType := TfrmLeadType.Create(Self);
        try
          frmLeadType.TypeID := StrToIntDef(sTypeID,0);
          frmLeadType.ShowModal;
        finally
          frmLeadType.Release;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'LeadCategory' then
      begin
        sCategoryID := tvLeadTypeCategorySource.DataController.GetValue(iRecordID, tvLeadTypeCategorySourceLeadCategoryID.Index);
        frmLeadCategory := TfrmLeadCategory.Create(Self);
        try
          frmLeadCategory.CategoryID := StrToIntDef(sCategoryID,0);
          frmLeadCategory.ShowModal;
        finally
          frmLeadCategory.Release;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'LeadSource' then
      begin
        sTypeID := tvLeadTypeCategorySource.DataController.GetValue(iRecordID, tvLeadTypeCategorySourceLeadTypeID.Index);
        sCategoryID := tvLeadTypeCategorySource.DataController.GetValue(iRecordID, tvLeadTypeCategorySourceLeadCategoryID.Index);
        sCategory := tvLeadTypeCategorySource.DataController.GetValue(iRecordID, tvLeadTypeCategorySourceLeadCategory.Index);

        if sCategory = 'Contractor' then MessageDlg('List of Contractors.', mtInformation, [mbOK], 0)
        else
        if ContainsText(sCategory,'Designer') then MessageDlg('List of Designers.', mtInformation, [mbOK], 0)
        else
        if ContainsText(sCategory,'Developer') then MessageDlg('List of Developers.', mtInformation, [mbOK], 0)
        else
        if ContainsText(sCategory,'Permit') then MessageDlg('List of Permit Counties.', mtInformation, [mbOK], 0)
        else
        if ContainsText(sCategory,'Job') then MessageDlg('List of Job Numbers.', mtInformation, [mbOK], 0)
        else
        if ContainsText(sCategory,'Trade') then MessageDlg('List of Trade Partners.', mtInformation, [mbOK], 0)
        else
        begin
          frmLeadSource := TfrmLeadSource.Create(Self);
          try
            frmLeadSource.TypeID := StrToIntDef(sTypeID,0);
            frmLeadSource.CategoryID := StrToIntDef(sCategoryID,0);
            frmLeadSource.ShowModal;
          finally
            frmLeadSource.Release;
          end;
        end;
      end;
    end;
  finally
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLeadTypeCategorySource.tvLeadTypeCategorySourceCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLeadTypeCategorySource.tvLeadTypeCategorySourceDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
var
  I: integer;
begin
  inherited;
  if TypeList = nil then
  begin
    TypeList := TStringList.Create;
    TypeList.Duplicates := dupIgnore;
  end
  else
    TypeList.Clear;

  TypeList.Sorted := True;
  with ASender.DataController do
    for I := 0 to FilteredRecordCount - 1 do
      TypeList.Add(DisplayTexts[FilteredRecordIndex[I], tvLeadTypeCategorySourceLeadType.Index]);

  if CateList = nil then
  begin
    CateList := TStringList.Create;
    CateList.Duplicates := dupIgnore;
  end
  else
    CateList.Clear;

  CateList.Sorted := True;
  with ASender.DataController do
    for I := 0 to FilteredRecordCount - 1 do
      CateList.Add(DisplayTexts[FilteredRecordIndex[I], tvLeadTypeCategorySourceLeadCategory.Index]);
end;

procedure TfrmLeadTypeCategorySource.tvLeadTypeCategorySourceEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmLeadTypeCategorySource.tvLeadTypeCategorySourceTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems0GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if TypeList = nil then
  else
    AText := IntToStr(TypeList.Count);
end;

procedure TfrmLeadTypeCategorySource.tvLeadTypeCategorySourceTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if CateList = nil then
  else
    AText := IntToStr(CateList.Count);
end;

end.




