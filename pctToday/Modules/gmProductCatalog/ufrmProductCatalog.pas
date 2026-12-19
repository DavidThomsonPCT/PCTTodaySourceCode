unit ufrmProductCatalog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxStyles, dxSkinsCore, cxImage,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit,
  StdCtrls, DBCtrls, cxCurrencyEdit, cxContainer, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxHyperLinkEdit, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  PCTPrintPreview, PCTPrint, cxLookAndFeelPainters, cxButtons, cxLookAndFeels,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorLnks,
  dxPScxExtDBEditorLnks, dxPScxEditorProducers, dxPScxExtEditorProducers,
  Data.Win.ADODB, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmProductCatalog = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    pnlSearch: TJvCaptionPanel;
    pnlResults: TJvCaptionPanel;
    gvResults: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvResultsOPID: TcxGridDBColumn;
    gvResultsType: TcxGridDBColumn;
    gvResultsCategory: TcxGridDBColumn;
    gvResultsTerminology: TcxGridDBColumn;
    gvResultsDescription: TcxGridDBColumn;
    gvResultsListPrice: TcxGridDBColumn;
    gvResultsVendor: TcxGridDBColumn;
    gbTypeCategory: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    GroupBox2: TGroupBox;
    cbType: TcxComboBox;
    cbCategory: TcxComboBox;
    cbVendor: TcxComboBox;
    gvResultsImage: TcxGridDBColumn;
    gvResultsImagePath: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    GroupBox1: TGroupBox;
    edSearch: TcxTextEdit;
    btnClear: TcxButton;
    btnSearch: TcxButton;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton2: TToolButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure LoadData;
    procedure LoadVendorData;
    procedure cbCategoryEnter(Sender: TObject);
    procedure cbTypeEnter(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure cbTypePropertiesCloseUp(Sender: TObject);
    procedure cbCategoryPropertiesCloseUp(Sender: TObject);
    procedure cbVendorEnter(Sender: TObject);
    procedure LoadPictures(ADataController: TcxCustomDataController;
  AFileNameColumnIndex, APictureColumnIndex: Integer);
    procedure UpdateRecordPicture(ADataController: TcxCustomDataController;
  ARecordIndex, AFileNameColumnIndex, APictureColumnIndex: Integer);
    procedure UpdateRecordPictureByFileName(ADataController: TcxCustomDataController;
  AFileName: string; ARecordIndex, APictureColumnIndex: Integer);
    procedure cbVendorPropertiesCloseUp(Sender: TObject);
    procedure gvResultsDblClick(Sender: TObject);
    procedure edSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnSearchClick(Sender: TObject);
    procedure edSearchEnter(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
    FPhotoPath: String;
  public
    { Public declarations }
    sType, sCategory, sVendor : String;
  end;

var
  frmProductCatalog: TfrmProductCatalog;

implementation

uses udmProductCatalog, ufrmProductPage, ugasBinder;

{$R *.dfm}

procedure TfrmProductCatalog.btnClearClick(Sender: TObject);
begin
  inherited;
  cbType.Clear;
  cbCategory.Clear;
  cbVendor.Clear;
  edSearch.Clear;
  dmProductCatalog.qryGrid.Close;
end;

procedure TfrmProductCatalog.cbCategoryEnter(Sender: TObject);
begin
  inherited;
  sType := cbType.Text;
  cbCategory.Clear;
  cbCategory.Properties.Items.Clear;
  cbVendor.Clear;
  with dmProductCatalog.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT OP_Category FROM OptionsPricing_Category WHERE OP_TypeID = '''+sType+''' ORDER BY OP_Category');
    Open;
    while not Eof do
    begin
      cbCategory.Properties.Items.Add(FieldByName('OP_Category').AsString);
      Next;
    end;    // while
  end;
end;

procedure TfrmProductCatalog.cbCategoryPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  LoadData;
  Toolbar1.SetFocus;
end;

procedure TfrmProductCatalog.cbTypeEnter(Sender: TObject);
begin
  inherited;
  cbType.Clear;
  cbType.Properties.Items.Clear;
  cbCategory.Clear;
  cbCategory.Properties.Items.Clear;
  cbVendor.Clear;
  with dmProductCatalog.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT Type FROM OptionsPricing_Type ORDER BY Type');
    Open;
    while not Eof do begin
      cbType.Properties.Items.Add(FieldByName('Type').AsString);
      Next;
    end;    // while
  end;
end;

procedure TfrmProductCatalog.cbTypePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  LoadData;
  cbCategory.SetFocus;
end;

procedure TfrmProductCatalog.cbVendorEnter(Sender: TObject);
begin
  inherited;
  cbVendor.Clear;
  cbVendor.Properties.Items.Clear;
  cbType.Clear;
  cbCategory.Clear;
  with dmProductCatalog.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT OP_Vendor FROM OptionsPricing_Vendor ORDER BY OP_Vendor');
    Open;
    while not Eof do begin
      cbVendor.Properties.Items.Add(FieldByName('OP_Vendor').AsString);
      Next;
    end;    // while
  end;
end;

procedure TfrmProductCatalog.cbVendorPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  LoadVendorData;
  Toolbar1.SetFocus;
end;

procedure TfrmProductCatalog.btnSearchClick(Sender: TObject);
var
  sKeyword : String;
begin
  inherited;
  screen.Cursor := crHourglass;
  sKeyword  := edSearch.Text;
  sKeyword := '%' + sKeyword+ '%';
  with dmProductCatalog.qryGrid do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM OptionsPricing WHERE ((Description like '''+sKeyword+''') AND (Discontinued is NULL)) ');
    Open;
  end;
  Screen.Cursor := crDefault;

  LoadPictures(gvResults.DataController, gvResultsImagePath.Index, gvResultsImage.Index);
end;

procedure TfrmProductCatalog.edSearchEnter(Sender: TObject);
begin
  inherited;
  edSearch.Clear;
  cbType.Clear;
  cbType.Properties.Items.Clear;
  cbCategory.Clear;
  cbCategory.Properties.Items.Clear;
  cbVendor.Clear;
end;

procedure TfrmProductCatalog.edSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then btnSearch.Click;
end;

procedure TfrmProductCatalog.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
end;

procedure TfrmProductCatalog.LoadPictures(ADataController: TcxCustomDataController;
  AFileNameColumnIndex, APictureColumnIndex: Integer);
var
  I: Integer;
begin
  ADataController.BeginUpdate;
  try
    for I := 0 to ADataController.RecordCount - 1 do
      UpdateRecordPicture(ADataController, I, AFileNameColumnIndex,
        APictureColumnIndex);
  finally
    ADataController.EndUpdate;
  end;
end;

procedure TfrmProductCatalog.UpdateRecordPicture(ADataController: TcxCustomDataController;
  ARecordIndex, AFileNameColumnIndex, APictureColumnIndex: Integer);
begin
  UpdateRecordPictureByFileName(ADataController,
    ADataController.Values[ARecordIndex, AFileNameColumnIndex],
    ARecordIndex, APictureColumnIndex);
end;

procedure TfrmProductCatalog.FormShow(Sender: TObject);
begin
  inherited;
  frmProductCatalog.SetFocus;
  dmProductCatalog.qryType.Open;

  FPhotoPath := dmproductCatalog.GetCatalogPath();
end;

procedure TfrmProductCatalog.gvResultsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmProductPage : TfrmProductPage;
  sOPID, sTitle : String;
begin
  inherited;

  iRecordID := gvResults.Controller.SelectedRecords[0].RecordIndex;
  sOPID     := gvResults.DataController.GetValue(iRecordID, gvResultsOPID.Index);
  sTitle    := gvResults.DataController.GetValue(iRecordID, gvResultsTerminology.Index);

  Screen.Cursor := crHourglass;
  try
    frmProductPage := TfrmProductPage.Create(Self);
    frmProductPage.OPID   := StrToIntDef(sOPID,0);
    frmProductPage.Title  := sTitle;
    frmProductPage.ShowModal;
  finally
    frmProductPage.Release;
    gvResults.DataController.DataSet.Locate('OPID', sOPID,[]);
  end;

  LoadPictures(gvResults.DataController, gvResultsImagePath.Index,
    gvResultsImage.Index);

  Screen.Cursor := crDefault;
end;

procedure TfrmProductCatalog.UpdateRecordPictureByFileName(ADataController: TcxCustomDataController;
  AFileName: string; ARecordIndex, APictureColumnIndex: Integer);
var
  AValue: ansistring;
  APicture: TPicture;
  sAppServer: String;
begin
  sAppServer := gasBinder.sAppServerName;
  AFileName := FPhotoPath+AFileName + '.jpg';

  if FileExists(aFileName) then
  begin
    APicture := TPicture.Create;
    try
      APicture.LoadFromFile(AFileName);
      SavePicture(APicture, AValue);
    finally
      FreeAndNil(APicture);
    end;
  end
  else
    AValue := '';
  ADataController.Values[ARecordIndex, APictureColumnIndex] := AValue;
end;

procedure TfrmProductCatalog.LoadData;
begin
  Screen.Cursor := crHourglass;
  sType := VarNullToString(cbType.Text);
  sCategory := VarNullToString(cbCategory.Text);
  with dmProductCatalog.qryGrid do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM OptionsPricing WHERE Type = '''+sType+''' AND Discontinued IS NULL');
    if sCategory <> '' then sql.Add(' AND Category = '''+sCategory+''' ORDER BY Type, Category');
    Open;
  end;
  Screen.Cursor := crDefault;

  LoadPictures(gvResults.DataController, gvResultsImagePath.Index,
    gvResultsImage.Index);
end;

function TfrmProductCatalog.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmProductCatalog.LoadVendorData;
begin
  Screen.Cursor := crHourglass;
  sVendor     := cbVendor.Text;
  with dmProductCatalog.qryGrid do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM OptionsPricing WHERE Vendor = '''+sVendor+''' AND Discontinued IS NULL ORDER BY Type, Category');
    Open;
  end;
  Screen.Cursor := crDefault;
end;

end.
