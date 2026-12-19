unit ufrmCompanyOptions;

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
  System.Types, dxUIAClasses, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmCompanyOptions = class(TPCTSecureForm)
    tvCompanyOptions: TcxGridDBTableView;
    lvCompanyOptions: TcxGridLevel;
    grdCompanyOptions: TcxGrid;
    dsOptions: TDataSource;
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
    qryOptions: TFDQuery;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvCompanyOptionsOptionID: TcxGridDBColumn;
    tvCompanyOptionsOptionCode: TcxGridDBColumn;
    tvCompanyOptionsDescription: TcxGridDBColumn;
    tvCompanyOptionsLevelID: TcxGridDBColumn;
    tvCompanyOptionsSubCategoryID: TcxGridDBColumn;
    tvCompanyOptionsSubCategory: TcxGridDBColumn;
    tvCompanyOptionsMainCategory: TcxGridDBColumn;
    tvCompanyOptionsGeneralCategory: TcxGridDBColumn;
    btnAdd: TButton;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    GeneralCategories1: TMenuItem;
    MainCategories1: TMenuItem;
    SubCategories1: TMenuItem;
    AllCategories1: TMenuItem;
    tvCompanyOptionsCategoriesID: TcxGridDBColumn;
    tvCompanyOptionsInactiveDate: TcxGridDBColumn;
    tvCompanyOptionsGeneralSort: TcxGridDBColumn;
    tvCompanyOptionsMainSort: TcxGridDBColumn;
    tvCompanyOptionsPMSortOrder: TcxGridDBColumn;
    tvCompanyOptionsSelectorSortOrder: TcxGridDBColumn;
    tvCompanyOptionsSubSort: TcxGridDBColumn;
    tvCompanyOptionsGeneralCategoryID: TcxGridDBColumn;
    tvCompanyOptionsMainCategoryID: TcxGridDBColumn;
    tvCompanyOptionsSelectedOptionsCount: TcxGridDBColumn;
    tvCompanyOptionsProjectOptionsCount: TcxGridDBColumn;
    tvCompanyOptionsBuilderOptionsCount: TcxGridDBColumn;
    tvCompanyOptionsPurpose: TcxGridDBColumn;
    N1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvCompanyOptionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCompanyOptionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure MainCategories1Click(Sender: TObject);
    procedure SubCategories1Click(Sender: TObject);
    procedure GeneralCategories1Click(Sender: TObject);
    procedure AllCategories1Click(Sender: TObject);
    procedure tvCompanyOptionsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCompanyOptions: TfrmCompanyOptions;

implementation

uses udmCompanyOptions, uGasBinder, ufrmCompanyOptionsDEF, uGridOperations,
  ufrmOptionsGeneralCategories, ufrmOptionsMainCategories, ufrmOptionsSubCategories,
  ufrmOptionsCategoriesAll, ufrmSelectedOptions, ufrmBuilderOptions, ufrmProjectOptions;

{$R *.dfm}

procedure TfrmCompanyOptions.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdCompanyOptions, False, True, True, 'xls');
  end;
end;

procedure TfrmCompanyOptions.AllCategories1Click(Sender: TObject);
var
  frmOptionsCategoriesAll: TfrmOptionsCategoriesAll;
begin
  inherited;
  frmOptionsCategoriesAll := TfrmOptionsCategoriesAll.Create(Self);
  try
    frmOptionsCategoriesAll.UserID := gasBinder.UserID;
    frmOptionsCategoriesAll.ShowModal;
  finally
    frmOptionsCategoriesAll.Release;
  end;
end;

procedure TfrmCompanyOptions.btnAddClick(Sender: TObject);
var
  frmCompanyOptionsDEF : TfrmCompanyOptionsDEF;
begin
  inherited;
  frmCompanyOptionsDEF := TfrmCompanyOptionsDEF.Create(self);
  try
    frmCompanyOptionsDEF.OptionID := 0;
    frmCompanyOptionsDEF.UserID := gasBinder.UserID;
    frmCompanyOptionsDEF.ShowModal;
  finally
    frmCompanyOptionsDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCompanyOptions.FormCreate(Sender: TObject);
begin
  FormRev := '1.0r';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmCompanyOptions.FormShow(Sender: TObject);
begin
  inherited;
  tvCompanyOptions.DataController.Filter.BeginUpdate;
  try
    tvCompanyOptions.DataController.Filter.Root.Clear;
    tvCompanyOptions.DataController.Filter.Root.AddItem
          (tvCompanyOptionsInactiveDate, foEqual, NULL,'Active');
  finally
    tvCompanyOptions.DataController.Filter.Active := True;
    tvCompanyOptions.DataController.Filter.EndUpdate;
  end;
  SaveGridToRegistry(tvCompanyOptions);
  GetData;
end;

procedure TfrmCompanyOptions.GeneralCategories1Click(Sender: TObject);
var
  frmOptionsGeneralCategories: TfrmOptionsGeneralCategories;
begin
  inherited;
  frmOptionsGeneralCategories := TfrmOptionsGeneralCategories.Create(Self);
  try
    frmOptionsGeneralCategories.UserID := gasBinder.UserID;
    frmOptionsGeneralCategories.ShowModal;
  finally
    frmOptionsGeneralCategories.Release;
  end;
end;

procedure TfrmCompanyOptions.GetData;
begin
  qryOptions.Close;
  qryOptions.Open();
end;

procedure TfrmCompanyOptions.MainCategories1Click(Sender: TObject);
var
  frmOptionsMainCategories: TfrmOptionsMainCategories;
begin
  inherited;
  frmOptionsMainCategories := TfrmOptionsMainCategories.Create(Self);
  try
    frmOptionsMainCategories.UserID := gasBinder.UserID;
    frmOptionsMainCategories.ShowModal;
  finally
    frmOptionsMainCategories.Release;
  end;
end;

procedure TfrmCompanyOptions.SubCategories1Click(Sender: TObject);
var
  frmOptionsSubCategories: TfrmOptionsSubCategories;
begin
  inherited;
  frmOptionsSubCategories := TfrmOptionsSubCategories.Create(Self);
  try
    frmOptionsSubCategories.UserID := gasBinder.UserID;
    frmOptionsSubCategories.ShowModal;
  finally
    frmOptionsSubCategories.Release;
  end;
end;

procedure TfrmCompanyOptions.tvCompanyOptionsCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sOptionID: String;
  frmCompanyOptionsDEF : TfrmCompanyOptionsDEF;
  frmSelectedOptions: TfrmSelectedOptions;
  frmBuilderOptions: TfrmBuilderOptions;
  frmProjectOptions: TfrmProjectOptions;
begin
  inherited;
  if tvCompanyOptions.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvCompanyOptions.Controller.SelectedRecords[0].RecordIndex;
  sOptionID := VarToStr(tvCompanyOptions.DataController.GetValue(iRecordID, tvCompanyOptionsOptionID.Index));
  Screen.Cursor := crSQLWait;

  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'SelectedOptionsCount' then
      begin
        frmSelectedOptions := TfrmSelectedOptions.Create(Self);
        try
          frmSelectedOptions.OptionsID := StrToIntDef(sOptionID,0);
          frmSelectedOptions.ShowModal;
        finally
          frmSelectedOptions.Free;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'BuilderOptionsCount' then
      begin
        frmBuilderOptions := TfrmBuilderOptions.Create(Self);
        try
          frmBuilderOptions.OptionsID := StrToIntDef(sOptionID,0);
          frmBuilderOptions.ShowModal;
        finally
          frmBuilderOptions.Free;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'ProjectOptionsCount' then
      begin
        frmProjectOptions := TfrmProjectOptions.Create(Self);
        try
          frmProjectOptions.OptionsID := StrToIntDef(sOptionID,0);
          frmProjectOptions.ShowModal;
        finally
          frmProjectOptions.Free;
        end;
      end
      else
      begin
        frmCompanyOptionsDEF := TfrmCompanyOptionsDEF.Create(self);
        try
          frmCompanyOptionsDEF.OptionID := StrToIntDef(sOptionID,0);
          frmCompanyOptionsDEF.UserID := gasBinder.UserID;
          frmCompanyOptionsDEF.ShowModal;
        finally
          frmCompanyOptionsDEF.Release;
          GetData;
          Screen.Cursor := crDefault;
        end;
      end;
      tvCompanyOptions.DataController.Search.Locate(tvCompanyOptionsOptionID.Index, sOptionID);
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCompanyOptions.tvCompanyOptionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCompanyOptions.tvCompanyOptionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.




