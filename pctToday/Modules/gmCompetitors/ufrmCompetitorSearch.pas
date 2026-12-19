unit ufrmCompetitorSearch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit,
  Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView, cxVariants,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCustomListBox, cxCheckListBox,
  cxDBCheckListBox, cxGroupBox, cxCheckGroup, cxHyperLinkEdit, ShellAPI,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  System.ImageList, Vcl.ImgList, cxImageList, Vcl.ComCtrls, Vcl.ToolWin,
  cxButtonEdit, cxDBEdit, Vcl.Menus, System.StrUtils, dxUIAClasses;

type
  TfrmCompetitorSearch = class(TForm)
    pnlSearch: TJvCaptionPanel;
    pnlContractors: TJvCaptionPanel;
    Label2: TLabel;
    edtCompanyName: TcxTextEdit;
    edtOwnerName: TcxTextEdit;
    Label3: TLabel;
    tvCompetitors: TcxGridDBTableView;
    lvCompetitors: TcxGridLevel;
    grdCompetitors: TcxGrid;
    dsCompetitors: TDataSource;
    tvCompetitorsID: TcxGridDBColumn;
    tvCompetitorsCompanyName: TcxGridDBColumn;
    tvCompetitorsMainAddress: TcxGridDBColumn;
    tvCompetitorsCity: TcxGridDBColumn;
    tvCompetitorsState: TcxGridDBColumn;
    tvCompetitorsZip: TcxGridDBColumn;
    tvCompetitorsOwnerName: TcxGridDBColumn;
    tvCompetitorsProductLine: TcxGridDBColumn;
    tvCompetitorsWebSiteURL: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    Label5: TLabel;
    edtLocation: TcxLookupComboBox;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    pnlToolBar: TPanel;
    cbProductLine: TcxLookupComboBox;
    btnAddNewCompetitor: TButton;
    btnClearSearch: TButton;
    Label7: TLabel;
    qryProductLine: TADODataSet;
    dsProductLine: TDataSource;
    qryCSLB: TADODataSet;
    qryCompetitors: TADODataSet;
    btnWebBrowser: TButton;
    procedure tvCompetitorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCompetitorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure ckgCustomerTypePropertiesChange(Sender: TObject);
    procedure tvCompetitorsDblClick(Sender: TObject);
    procedure edtLicenseNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtOwnerNameExit(Sender: TObject);
    procedure edtOwnerPropertiesChange(Sender: TObject);
    procedure btnAddNewCompetitorClick(Sender: TObject);
    procedure btnClearSearchClick(Sender: TObject);
    procedure tvContractorsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure edtAddressKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtContractorCityDblClick(Sender: TObject);
    procedure edtContractorNameDblClick(Sender: TObject);
    procedure edtOwnerNameDblClick(Sender: TObject);
    procedure cbRemoveClick(Sender: TObject);
    procedure cbProductLinePropertiesCloseUp(Sender: TObject);
    procedure edtCompanyNameExit(Sender: TObject);
    procedure edtLocationExit(Sender: TObject);
    procedure edtLocationPropertiesChange(Sender: TObject);
    procedure edtCompanyNamePropertiesChange(Sender: TObject);
    procedure btnWebBrowserClick(Sender: TObject);
    procedure tvCompetitorsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    AItemList: TcxFilterCriteriaItemList;
    FCompetitorID: integer;
    FUserID: String;
    procedure GetSearchResults;
    procedure TypeFilter;
    procedure SetCompetitorID(const Value: integer);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property CompetitorID: integer read FCompetitorID write SetCompetitorID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmCompetitorSearch: TfrmCompetitorSearch;

implementation

{$R *.dfm}

uses ufrmCompetitorNew, udmCompetitors, uGridComparisons, ufrmCompetitorDEF;

procedure TfrmCompetitorSearch.btnAddNewCompetitorClick(Sender: TObject);
var
  frmCompetitorNew: TfrmCompetitorNew;
  frmCompetitorDEF: TfrmCompetitorDEF;
begin
  FCompetitorID := 0;
  frmCompetitorNew := TfrmCompetitorNew.Create(Self);
  try
    frmCompetitorNew.UserID := FUserID;
    frmCompetitorNew.ShowModal;
    FCompetitorID := frmCompetitorNew.CompetitorID;
  finally
    frmCompetitorNew.Release;
  end;

  if FCompetitorID > 0 then
  begin
    frmCompetitorDEF := TfrmCompetitorDEF.Create(self);
    try
      frmCompetitorDEF.UserID := FUserID;
      frmCompetitorDEF.CompetitorID := FCompetitorID;
      frmCompetitorDEF.ShowModal;
    finally
      frmCompetitorDEF.Release;
    end;
  end;
end;

procedure TfrmCompetitorSearch.btnClearSearchClick(Sender: TObject);
begin
  cbProductLine.ItemIndex := -1;
  edtCompanyName.Clear;
  edtLocation.Clear;
  edtOwnerName.Clear;
  GetSearchResults;
end;

procedure TfrmCompetitorSearch.btnWebBrowserClick(Sender: TObject);
begin
  ShellExecute(self.WindowHandle, 'open',
    PChar('www.google.com'), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmCompetitorSearch.cbProductLinePropertiesCloseUp(Sender: TObject);
begin
  TypeFilter;
end;

procedure TfrmCompetitorSearch.cbRemoveClick(Sender: TObject);
begin
  GetSearchResults;
end;

procedure TfrmCompetitorSearch.ckgCustomerTypePropertiesChange(Sender: TObject);
begin
  TypeFilter;
end;

procedure TfrmCompetitorSearch.edtAddressKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  GetSearchResults;
end;

procedure TfrmCompetitorSearch.edtContractorNameDblClick(Sender: TObject);
begin
  edtCompanyName.Text := (Sender as TcxDBTextEdit).Text;
end;

procedure TfrmCompetitorSearch.edtLicenseNumberKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    GetSearchResults;
  end;
end;

procedure TfrmCompetitorSearch.edtLocationExit(Sender: TObject);
begin
  if Length(edtLocation.Text) > 0 then GetSearchResults;
end;

procedure TfrmCompetitorSearch.edtLocationPropertiesChange(Sender: TObject);
begin
  if Length(edtLocation.Text) > 0 then
    edtLocation.Style.Color := clSkyBlue
  else
    edtLocation.Style.Color := dmCompetitors.styNoSearch.Color;
end;

procedure TfrmCompetitorSearch.edtOwnerNameExit(Sender: TObject);
begin
  if length(edtOwnerName.Text) > 0 then GetSearchResults;
  GetSearchResults;
end;

procedure TfrmCompetitorSearch.edtOwnerNameDblClick(Sender: TObject);
begin
  edtOwnerName.Text := (Sender as TcxDBTextEdit).Text;
  GetSearchResults;
end;

procedure TfrmCompetitorSearch.edtOwnerPropertiesChange(Sender: TObject);
begin
  if Length(edtOwnerName.Text) > 0 then
    edtOwnerName.Style.Color := clSkyBlue
  else
    edtOwnerName.Style.Color := dmCompetitors.styNoSearch.Color;
end;

procedure TfrmCompetitorSearch.edtCompanyNameExit(Sender: TObject);
begin
  if length(edtCompanyName.Text) > 0 then GetSearchResults;
end;

procedure TfrmCompetitorSearch.edtCompanyNamePropertiesChange(Sender: TObject);
begin
  GetSearchResults;
  if Length(edtCompanyName.Text) > 0 then
    edtCompanyName.Style.Color := clSkyBlue
  else
    edtCompanyName.Style.Color := dmCompetitors.styNoSearch.Color;
end;

procedure TfrmCompetitorSearch.edtContractorCityDblClick(Sender: TObject);
begin
  edtLocation.Text := (Sender as TcxDBTextEdit).Text;
  GetSearchResults;
end;

procedure TfrmCompetitorSearch.FormShow(Sender: TObject);
begin
  FCompetitorID := 0;

  qryProductLine.Close;
  qryProductLine.Open;

  qryCities.Close;
  qryCities.Open;

  GetSearchResults;
  cbProductLine.SetFocus;
end;

procedure TfrmCompetitorSearch.GetSearchResults;
var
  sProductLine, sBusiness, sCity, sOwner: String;
begin
  sProductLine := StringReplace(cbProductLine.Text,' ','',[rfReplaceAll]);
  sBusiness := StringReplace(edtCompanyName.Text,' ','',[rfReplaceAll]);
  sCity := StringReplace(edtLocation.Text,' ','',[rfReplaceAll]);
  sOwner := StringReplace(edtOwnerName.Text,' ','',[rfReplaceAll]);

  sProductLine := StringReplace(sProductLine,',','',[rfReplaceAll]);
  sBusiness := StringReplace(sBusiness,',','',[rfReplaceAll]);
  sCity := StringReplace(sCity,',','',[rfReplaceAll]);
  sOwner := StringReplace(sOwner,',','',[rfReplaceAll]);

  sProductLine := StringReplace(sProductLine,'.','',[rfReplaceAll]);
  sBusiness := StringReplace(sBusiness,'.','',[rfReplaceAll]);
  sCity := StringReplace(sCity,'.','',[rfReplaceAll]);
  sOwner := StringReplace(sOwner,'.','',[rfReplaceAll]);

  qryCompetitors.Close;
  qryCompetitors.Parameters.ParamByName('ProductLine').Value := sProductLine;
  qryCompetitors.Parameters.ParamByName('Name').Value := sBusiness;
  qryCompetitors.Parameters.ParamByName('Location').Value := sCity;
  qryCompetitors.Parameters.ParamByName('Owner').Value := sOwner;
  qryCompetitors.Open;
end;

procedure TfrmCompetitorSearch.SetCompetitorID(const Value: integer);
begin
  FCompetitorID := Value;
end;

procedure TfrmCompetitorSearch.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmCompetitorSearch.tvCompetitorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCompetitorSearch.tvContractorsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  iCompare: Integer;
begin
  CompareGridNullToBottom
    (tvCompetitors, ADataController,
      ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare);
  Compare:= iCompare;
end;

procedure TfrmCompetitorSearch.tvCompetitorsDblClick(Sender: TObject);
var
  iRecordID, iCompetitorID : Integer;
  FBookMark : TBookmark;
  frmCompetitorDEF: TfrmCompetitorDEF;
begin
  inherited;
  if tvCompetitors.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  FBookMark := TcxGridDBTableView(grdCompetitors.ActiveView).DataController.DataSet.BookMark;

  iRecordID:= tvCompetitors.Controller.SelectedRecords[0].RecordIndex;
  iCompetitorID := tvCompetitors.DataController.GetValue(iRecordID, tvCompetitorsID.Index);

  frmCompetitorDEF := TfrmCompetitorDEF.Create(Self);
  try
    frmCompetitorDEF.CompetitorID := iCompetitorID;
    frmCompetitorDEF.UserID := FUserID;
    frmCompetitorDEF.ShowModal;
  finally
    frmCompetitorDEF.Release;
    qryCompetitors.Close;
    qryCompetitors.Open;

    TcxGridDBTableView(grdCompetitors.ActiveView).DataController.DataSet.BookMark := FBookMark;

    if tvCompetitors.DataController.Search.Locate(tvCompetitorsID.Index, IntToStr(iCompetitorID)) then
    begin
      if not(tvCompetitors.Controller.FocusedRow.IsData) then
      begin
        tvCompetitors.Controller.FocusedRow.Expand(false);
        tvCompetitors.Controller.GoToNext(False);
      end;
    end
    else
    begin
      tvCompetitors.Controller.GoToNext(true);
      tvCompetitors.Controller.FocusedRow.Expand(false);
    end;
    tvCompetitors.Controller.MakeFocusedRecordVisible;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCompetitorSearch.tvCompetitorsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvCompetitorsWebSiteURL then AAllow := True;
end;

procedure TfrmCompetitorSearch.tvCompetitorsProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := dmCompetitors.styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := dmCompetitors.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := dmCompetitors.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := dmCompetitors.styTile;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := dmCompetitors.styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := dmCompetitors.styWindow;
end;

procedure TfrmCompetitorSearch.TypeFilter;
begin
  tvCompetitors.DataController.Filter.BeginUpdate;
  try
    tvCompetitors.DataController.Filter.Root.Clear;
    AItemList := tvCompetitors.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvCompetitorsProductLine, foEqual, cbProductLine.Text, cbProductLine.Text);
  finally
    tvCompetitors.DataController.Filter.Active := True;
    tvCompetitors.DataController.Filter.EndUpdate;
  end;
end;

end.
