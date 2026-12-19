unit ufrmProductPage;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridCardView, cxGridDBCardView, cxClasses, cxGridLevel, cxGrid, cxTextEdit,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCheckBox, ToolWin,
  PCTPrintPreview, PCTPrint, cxContainer, cxImage, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSContainerLnk, dxPSCore, dxPScxCommon,
  StdCtrls, cxMemo, cxDBEdit, dxGDIPlusClasses, jpeg, cxGridTableView,
  cxGridDBTableView, cxHyperLinkEdit, cxRichEdit, cxDBRichEdit, ShellAPI,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorLnks, dxPScxExtDBEditorLnks,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxGridCustomLayoutView,
  System.UITypes, dxPSPrVwAdv, dxPSPrVwRibbon;

type
  TfrmProductPage = class(TForm)
    Panel1: TPanel;
    dxComponentPrinter1: TdxComponentPrinter;
    pnlLeft: TPanel;
    pnlImage: TJvCaptionPanel;
    imgProduct: TcxImage;
    pnlBasicInfo: TJvCaptionPanel;
    cxGrid12: TcxGrid;
    cxGridDBCardView1: TcxGridDBCardView;
    cxGridDBCardViewRow8: TcxGridDBCardViewRow;
    cxGridDBCardViewRow9: TcxGridDBCardViewRow;
    cxGridDBCardViewRow10: TcxGridDBCardViewRow;
    cxGridDBCardViewRow11: TcxGridDBCardViewRow;
    cxGridDBCardViewRow12: TcxGridDBCardViewRow;
    cxGridLevel12: TcxGridLevel;
    pmOpenPDF: TPopupMenu;
    open1: TMenuItem;
    pnlDepartment: TJvCaptionPanel;
    pnlPurchasing: TJvCaptionPanel;
    cxGrid2: TcxGrid;
    gvVendor: TcxGridDBCardView;
    gvVendorVendor: TcxGridDBCardViewRow;
    gvVendorVendorDescription: TcxGridDBCardViewRow;
    gvVendorVendorPartNum: TcxGridDBCardViewRow;
    gvVendorDist_LeadTime: TcxGridDBCardViewRow;
    cxGridLevel1: TcxGridLevel;
    cxGrid6: TcxGrid;
    gvPurchasing: TcxGridDBCardView;
    gvPurchasingStockItem: TcxGridDBCardViewRow;
    cxGridDBCardViewRow1: TcxGridDBCardViewRow;
    cxGridDBCardViewRow3: TcxGridDBCardViewRow;
    cxGridDBCardViewRow2: TcxGridDBCardViewRow;
    cxGridDBCardViewRow4: TcxGridDBCardViewRow;
    cxGridLevel5: TcxGridLevel;
    pnlTipsTricks: TJvCaptionPanel;
    pnlRequirements: TJvCaptionPanel;
    pnlProductDetails: TJvCaptionPanel;
    gbMaterial: TGroupBox;
    cxGrid3: TcxGrid;
    gvMaterial: TcxGridDBCardView;
    gvMaterialID: TcxGridDBCardViewRow;
    gvMaterialOptionsID: TcxGridDBCardViewRow;
    gvMaterialWood: TcxGridDBCardViewRow;
    cxGridLevel2: TcxGridLevel;
    gbFinish: TGroupBox;
    cxGrid5: TcxGrid;
    gvFinish: TcxGridDBCardView;
    gvFinishID: TcxGridDBCardViewRow;
    gvFinishOptionsID: TcxGridDBCardViewRow;
    gvFinishFinish: TcxGridDBCardViewRow;
    cxGridLevel4: TcxGridLevel;
    gbMeasurements: TGroupBox;
    cxGrid4: TcxGrid;
    gvMeasurements: TcxGridDBCardView;
    gvMeasurementsHeight: TcxGridDBCardViewRow;
    gvMeasurementsWidth: TcxGridDBCardViewRow;
    gvMeasurementsDepth: TcxGridDBCardViewRow;
    cxGridLevel3: TcxGridLevel;
    edhyperlink: TcxDBHyperLinkEdit;
    lblSpecSheet: TLabel;
    memRequirements: TcxDBRichEdit;
    memTips: TcxDBRichEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    pnlPageControl: TPanel;
    TabControl1: TTabControl;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton2: TToolButton;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    lbDept: TLabel;
    procedure FormShow(Sender: TObject);
    procedure TabControl1Change(Sender: TObject);
    procedure gvProductSpecPDFGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure lblSpecSheetClick(Sender: TObject);
    procedure lblSpecSheetMouseEnter(Sender: TObject);
    procedure lblSpecSheetMouseLeave(Sender: TObject);
    procedure cxGridDBCardView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure edhyperlinkEditing(Sender: TObject; var CanEdit: Boolean);
    procedure open1Click(Sender: TObject);
  private
    FOPID: Integer;
    FTitle: String;
    procedure SetOPID(const Value: Integer);
    procedure SetTitle(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    sFilePath, sSpecPath, sTerminology : String;
    property OPID: Integer read FOPID write SetOPID;
    property Title: String read FTitle write SetTitle;
  end;

var
  frmProductPage: TfrmProductPage;

implementation

uses
  ufrmProductCatalog, udmProductCatalog, pctUserClass, uAssocExec, clipbrd,
  ugasBinder;

{$R *.dfm}

procedure TfrmProductPage.cxGridDBCardView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var AFormat: Word;
    AData: THandle;
    iItemIndex, iRecordID : Integer;
begin
  Screen.Cursor := crHourGlass;
  if AButton = mbLeft then
  begin
    iItemIndex:= ACellViewInfo.Item.Index;
    if ((UpperCase(TcxGridDBTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'TERMINOLOGY')) then
    begin
      if (sTerminology <> '') then ClipBoard.AsText := sTerminology;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductPage.edhyperlinkEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  if pctuser.Seclvl = 111 then CanEdit := True else CanEdit := False;
end;

procedure TfrmProductPage.FormShow(Sender: TObject);
var
  sAppServer : String;
begin
  sAppServer := gasBinder.sAppServerName;

  sSpecPath := dmProductCatalog.GetSpecsPath + IntToStr(FOPID) + '.pdf';
//    '\\'+sAppServer+'\Sales Share\Catalog\Product Catalog\Specs\' + sOPID + '.pdf';
  if FileExists(sSpecPath) then lblSpecSheet.Enabled := True else lblSpecSheet.Enabled := False;

  sFilePath := dmProductCatalog.GetCatalogPath  + IntToStr(FOPID) + '.jpg';
//    '\\'+sAppServer+'\Sales Share\Catalog\Product Catalog\Photos\' + sOPID + '.jpg';
  if FileExists(sFilePath) then imgProduct.Picture.LoadFromFile(sFilePath);

  Self.Caption := 'Product Page for: ' + FTitle;
  TabControl1Change(self);
end;

procedure TfrmProductPage.gvProductSpecPDFGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  AText := ExtractFileName(sSpecPath);
end;

procedure TfrmProductPage.lblSpecSheetClick(Sender: TObject);
var AE: TAssocExec;
begin
  if lblSpecSheet.Enabled = False then exit;

  Screen.Cursor := crHourGlass;
  ShellExecute(Handle,'open', PChar(sSpecPath), nil, nil, SW_SHOWNORMAL);
  Screen.Cursor := crDefault;
end;

procedure TfrmProductPage.lblSpecSheetMouseEnter(Sender: TObject);
begin
  Screen.Cursor := crHandPoint;
  (Sender AS TLabel).Hint := sSpecPath;
end;

procedure TfrmProductPage.lblSpecSheetMouseLeave(Sender: TObject);
begin
  (Sender AS TLabel).Hint := '';
  Screen.Cursor := crDefault;
end;

procedure TfrmProductPage.open1Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  ShellExecute(Handle,'open', PChar(sSpecPath), nil, nil, SW_SHOWNORMAL);
  Screen.Cursor := crDefault;
end;

procedure TfrmProductPage.SetOPID(const Value: Integer);
begin
  FOPID := Value;
end;

procedure TfrmProductPage.SetTitle(const Value: String);
begin
  FTitle := Value;
end;

procedure TfrmProductPage.TabControl1Change(Sender: TObject);
begin
  TabControl1.SetFocus;

  if TabControl1.TabIndex = 0 then
  begin
//    pnlDepartment.Caption := 'Department';
    lbDept.Caption := 'Department';
    edhyperlink.Visible := False;
    pnlPurchasing.Visible := False;
    pnlProductDetails.Align := alTop;
    pnlRequirements.Align := alClient;
    pnlTipsTricks.Align := alBottom;
    pnlPurchasing.Align := alBottom;
  end
  else
  if TabControl1.TabIndex = 1 then
  begin
//    pnlDepartment.Caption := 'Engineering';
    lbDept.Caption := 'Engineering';
    edhyperlink.Visible := True;
    pnlPurchasing.Visible := True;
    pnlTipsTricks.Align := alTop;
    pnlProductDetails.Align := alTop;
    pnlRequirements.Align := alClient;
    pnlTipsTricks.Align := alBottom;
    pnlPurchasing.Align := alBottom;
  end;

  with dmProductCatalog.qryProduct do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM OptionsPricing WHERE OPID = '+IntToStr(FOPID)+' ');
    Open;
    sTerminology := FieldValues['Terminology'];
  end;

  with dmProductCatalog.qryWood do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM OptionsPricing_WoodMain WHERE OptionsID = '+IntToStr(FOPID)+' ');
    Open;
  end;

  with dmProductCatalog.qryFinish do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM OptionsPricing_FinishMain WHERE OptionsID = '+IntToStr(FOPID)+' ');
    Open;
  end;

  with dmProductCatalog.qryTips do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM OptionsPricing_Tips WHERE ProductID = '+IntToStr(FOPID)+' ');
    Open;
  end;

  with dmProductCatalog.qryMisc do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM OptionsPricing_Misc WHERE ProductID = '+IntToStr(FOPID)+' ORDER BY Sort ');
    Open;
  end;

end;


end.
