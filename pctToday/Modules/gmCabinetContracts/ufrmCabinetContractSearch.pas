unit ufrmCabinetContractSearch;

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
  System.Types, dxUIAClasses, cxContainer, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxLabel, cxButtons, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmCabinetContractSearch = class(TPCTSecureForm)
    tvSearchResults: TcxGridDBTableView;
    lvSearchResults: TcxGridLevel;
    grdSearchResults: TcxGrid;
    dsSearch: TDataSource;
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
    qrySearch: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    JvCaptionPanel1: TJvCaptionPanel;
    edtJobNum: TcxTextEdit;
    edtLotNum: TcxTextEdit;
    edtCustomerName: TcxTextEdit;
    cbBuilder: TcxLookupComboBox;
    cbProjectName: TcxLookupComboBox;
    btnSearch: TcxButton;
    btnClear: TcxButton;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxImageList1: TcxImageList;
    tvSearchResultsJobID: TcxGridDBColumn;
    tvSearchResultsJobNum: TcxGridDBColumn;
    tvSearchResultsPart: TcxGridDBColumn;
    tvSearchResultsOwner: TcxGridDBColumn;
    tvSearchResultsBuilder: TcxGridDBColumn;
    tvSearchResultsProjectName: TcxGridDBColumn;
    tvSearchResultsLot_Num: TcxGridDBColumn;
    tvSearchResultsVersionsCount: TcxGridDBColumn;
    tvSearchResultsProjectOptions: TcxGridDBColumn;
    tvSearchResultsSpecHome: TcxGridDBColumn;
    qryBuilders: TFDQuery;
    qryProjects: TFDQuery;
    dsBuillders: TDataSource;
    dsProjects: TDataSource;
    tvSearchResultsProjectID: TcxGridDBColumn;
    tvSearchResultsPlanID: TcxGridDBColumn;
    tvSearchResultsContractAddendumID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSearchResultsDblClick(Sender: TObject);
    procedure tvSearchResultsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSearchResultsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbBuilderPropertiesCloseUp(Sender: TObject);
    procedure edtJobNumExit(Sender: TObject);
  private
    procedure GetSearchResults;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCabinetContractSearch: TfrmCabinetContractSearch;

implementation

uses uGasBinder, uGridOperations, udmCabinetContract, ufrmCabinetContractDEF;

{$R *.dfm}

procedure TfrmCabinetContractSearch.btnClearClick(Sender: TObject);
begin
  inherited;
//  edtJobNum.Clear;
  cbBuilder.Clear;
  cbProjectName.Clear;
  edtLotNum.Clear;
  edtCustomerName.Clear;
  qrySearch.Close;
  edtJobNum.SetFocus;
end;

procedure TfrmCabinetContractSearch.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdSearchResults, False, True, True, 'xls');
  end;
end;

procedure TfrmCabinetContractSearch.btnSearchClick(Sender: TObject);
begin
  inherited;
  GetSearchResults;
end;

procedure TfrmCabinetContractSearch.cbBuilderPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if Length(TcxLookupCombobox(Sender).Text) > 0 then GetSearchResults;
end;

procedure TfrmCabinetContractSearch.edtJobNumExit(Sender: TObject);
begin
  inherited;
  if Length(TcxTextEdit(Sender).Text) > 0 then GetSearchResults;
end;

procedure TfrmCabinetContractSearch.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then GetSearchResults;
end;

procedure TfrmCabinetContractSearch.FormCreate(Sender: TObject);
begin
  FormRev := '0.0f';
  inherited;
end;

procedure TfrmCabinetContractSearch.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvSearchResults);

  qryBuilders.Close;
  qryBuilders.Open();

  qryProjects.Close;
  qryProjects.Open();

  edtJobNum.SetFocus;
end;

procedure TfrmCabinetContractSearch.GetSearchResults;
begin
  qrySearch.Close;
  qrySearch.ParamByName('JobNum').Value := edtJobNum.Text;
  qrySearch.ParamByName('Builder').Value := cbBuilder.Text;
  qrySearch.ParamByName('ProjectName').Value := cbProjectName.Text;
  qrySearch.ParamByName('LotNum').Value := edtLotNum.Text;
  qrySearch.ParamByName('CustomerName').Value := edtCustomerName.Text;
  qrySearch.Open();
end;

procedure TfrmCabinetContractSearch.tvSearchResultsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCabinetContractSearch.tvSearchResultsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sProjectID, sPlanID, sContractAddendumID: String;
  frmCabinetContractDEF : TfrmCabinetContractDEF;
begin
  inherited;
  if tvSearchResults.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvSearchResults.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvSearchResults.DataController.GetValue(iRecordID, tvSearchResultsJobID.Index));
  sProjectID := VarToStr(tvSearchResults.DataController.GetValue(iRecordID, tvSearchResultsProjectID.Index));
  sPlanID := VarToStr(tvSearchResults.DataController.GetValue(iRecordID, tvSearchResultsPlanID.Index));
  sContractAddendumID := VarToStr(tvSearchResults.DataController.GetValue(iRecordID, tvSearchResultsContractAddendumID.Index));

  frmCabinetContractDEF := TfrmCabinetContractDEF.Create(self);
  try
    frmCabinetContractDEF.JobID := StrToIntDef(sJobID,0);
    frmCabinetContractDEF.ProjectID := StrToIntDef(sProjectID,0);
    frmCabinetContractDEF.PlanID := StrToIntDef(sPlanID,0);
    frmCabinetContractDEF.ContractAddendumID := StrToIntDef(sContractAddendumID,0);
    frmCabinetContractDEF.UserID := gasBinder.UserID;
    frmCabinetContractDEF.ShowModal;
  finally
    frmCabinetContractDEF.Release;
    btnClear.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCabinetContractSearch.tvSearchResultsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


