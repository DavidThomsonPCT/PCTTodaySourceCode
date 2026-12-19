unit ufrmManagedSelector;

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
  System.Types, dxUIAClasses, cxContainer, cxButtons, cxLabel, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxMaskEdit, cxDropDownEdit, Vcl.Buttons,
  dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmManagedSelector = class(TPCTSecureForm)
    tvManagedSelector: TcxGridDBTableView;
    lvManagedSelector: TcxGridLevel;
    grdManagedSelector: TcxGrid;
    dsResults: TDataSource;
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
    qryResults: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pnlSearch: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    edtJobNum: TcxTextEdit;
    edtLotNumber: TcxTextEdit;
    edtCustomerName: TcxTextEdit;
    btnSearch: TcxButton;
    tvManagedSelectorID: TcxGridDBColumn;
    tvManagedSelectorJobNum: TcxGridDBColumn;
    tvManagedSelectorBuilder: TcxGridDBColumn;
    tvManagedSelectorProjectName: TcxGridDBColumn;
    tvManagedSelectorLot_Num: TcxGridDBColumn;
    tvManagedSelectorCustomer: TcxGridDBColumn;
    tvManagedSelectorLotStatus: TcxGridDBColumn;
    tvManagedSelectorNumberofVersions: TcxGridDBColumn;
    cbBuilder: TcxComboBox;
    cbProjectName: TcxComboBox;
    qryBuilder: TFDQuery;
    qryProjectName: TFDQuery;
    btnClear: TBitBtn;
    tvManagedSelectorProjectOptions: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvManagedSelectorDblClick(Sender: TObject);
    procedure tvManagedSelectorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvManagedSelectorCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbBuilderPropertiesCloseUp(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure cbProjectNamePropertiesCloseUp(Sender: TObject);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManagedSelector: TfrmManagedSelector;

implementation

uses uGasBinder, uGridOperations, udmManagedSelector, ufrmLotSelectionVersions;

{$R *.dfm}

procedure TfrmManagedSelector.btnClearClick(Sender: TObject);
begin
  inherited;
  edtJobNum.Clear;
  cbBuilder.ItemIndex := -1;
  cbProjectName.ItemIndex := -1;
  edtLotNumber.Clear;
  edtCustomerName.Clear;
  qryResults.Close;
end;

procedure TfrmManagedSelector.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdManagedSelector, False, True, True, 'xls');
  end;
end;

procedure TfrmManagedSelector.btnSearchClick(Sender: TObject);
begin
  inherited;
  GetData
end;

procedure TfrmManagedSelector.cbBuilderPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cbProjectName.Properties.Items.Clear;
  qryProjectName.Close;
  qryProjectName.ParamByName('BuilderName').AsString := cbBuilder.Text;
  qryProjectName.Open();
  cbProjectName.Enabled := qryProjectName.RecordCount > 0;
  while not qryProjectName.eof do
  begin
    cbProjectName.Properties.Items.Append(qryProjectName.FieldByName('ProjectName').AsString);
    qryProjectName.Next;
  end;
  qryProjectName.Close;
  btnSearch.Click;
end;

procedure TfrmManagedSelector.cbProjectNamePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  btnSearch.Click;
end;

procedure TfrmManagedSelector.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = VK_RETURN then
  begin
    if Length(TcxTextEdit(Sender).Text) = 0 then
      Perform(WM_NEXTDLGCTL, 0, 0)
    else
    begin
      Perform(WM_NEXTDLGCTL, 0, 0);
      btnSearch.Click;
    end;
  end;
end;

procedure TfrmManagedSelector.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;
end;

procedure TfrmManagedSelector.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvManagedSelector);

  cbBuilder.Properties.Items.Clear;
  qryBuilder.Close;
  qryBuilder.Open();
  while not qryBuilder.eof do
  begin
    cbBuilder.Properties.Items.Append(qryBuilder.FieldByName('Builder').AsString);
    qryBuilder.Next;
  end;
  qryBuilder.Close;

  edtJobNum.SetFocus;
end;

procedure TfrmManagedSelector.GetData;
begin
  qryResults.Close;
  qryResults.ParamByName('JobNum').AsString := edtJobNum.Text;
  qryResults.ParamByName('Builder').AsString := cbBuilder.Text;
  qryResults.ParamByName('ProjectName').AsString := cbProjectName.Text;
  qryResults.ParamByName('LotNumber').AsString := edtLotNumber.Text;
  qryResults.ParamByName('Customer').AsString := edtCustomerName.Text;
  qryResults.Open;
end;


procedure TfrmManagedSelector.tvManagedSelectorCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmManagedSelector.tvManagedSelectorDblClick(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmLotSelectionVersions: TfrmLotSelectionVersions;
begin
  inherited;
  if tvManagedSelector.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvManagedSelector.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvManagedSelector.DataController.GetValue(iRecordID, tvManagedSelectorID.Index));

  frmLotSelectionVersions := TfrmLotSelectionVersions.Create(self);
  try
    frmLotSelectionVersions.JobID := StrToIntDef(sJobID,0);
    frmLotSelectionVersions.UserID := gasBinder.UserID;
    frmLotSelectionVersions.ShowModal;
  finally
    btnClear.Click;
    frmLotSelectionVersions.Release;
  end;
  edtJobNum.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TfrmManagedSelector.tvManagedSelectorEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


