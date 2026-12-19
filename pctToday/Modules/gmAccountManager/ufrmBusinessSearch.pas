unit ufrmBusinessSearch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit,
  Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView, cxVariants,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCustomListBox, cxCheckListBox,
  cxDBCheckListBox, cxGroupBox, cxCheckGroup, cxHyperLinkEdit, ShellAPI,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  System.ImageList, Vcl.ImgList, cxImageList, Vcl.ComCtrls, Vcl.ToolWin,
  cxButtonEdit, cxDBEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxUIAClasses;

type
  TfrmBusinessSearch = class(TForm)
    pnlSearch: TJvCaptionPanel;
    pnlContractors: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    edtBusinessName: TcxTextEdit;
    edtOwner: TcxTextEdit;
    Label3: TLabel;
    tvContractors: TcxGridDBTableView;
    lvContractors: TcxGridLevel;
    grdContractors: TcxGrid;
    Label4: TLabel;
    edtAddress: TcxTextEdit;
    dsContractors: TDataSource;
    tvContractorsID: TcxGridDBColumn;
    tvContractorsLicenseNumber: TcxGridDBColumn;
    tvContractorsName: TcxGridDBColumn;
    tvContractorsMainAddress: TcxGridDBColumn;
    tvContractorsCity: TcxGridDBColumn;
    tvContractorsState: TcxGridDBColumn;
    tvContractorsZip: TcxGridDBColumn;
    tvContractorsOwner: TcxGridDBColumn;
    tvContractorsBusinessType: TcxGridDBColumn;
    tvContractorsAcctStatus: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    Label5: TLabel;
    edtCity: TcxLookupComboBox;
    dsCities: TDataSource;
    tvContractorsStreetNumber: TcxGridDBColumn;
    Label6: TLabel;
    edtStreetNumber: TcxTextEdit;
    pnlToolBar: TPanel;
    tvContractorsLinkToPermit: TcxGridDBColumn;
    cbBusinessType: TcxLookupComboBox;
    btnAddNewBusiness: TButton;
    btnSearchLicense: TButton;
    btnClearSearch: TButton;
    Label7: TLabel;
    edtLicenseNumber: TcxTextEdit;
    pnlPermitInfo: TJvCaptionPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    edtLicense: TcxDBTextEdit;
    edtContractorCity: TcxDBTextEdit;
    edtContractorStreetName: TcxDBTextEdit;
    edtContractorName: TcxDBTextEdit;
    edtOwnerName: TcxDBTextEdit;
    dsPermitInfo: TDataSource;
    edtContractorStreetNumber: TcxDBTextEdit;
    Label13: TLabel;
    dsBusinessType: TDataSource;
    cbRemove: TCheckBox;
    btnSearchName: TButton;
    qryCities: TFDQuery;
    qryContractors: TFDQuery;
    qryCSLB: TFDQuery;
    qryPermitInfo: TFDQuery;
    qryBusinessType: TFDQuery;
    procedure tvContractorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContractorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure ckgCustomerTypePropertiesChange(Sender: TObject);
    procedure tvContractorsDblClick(Sender: TObject);
    procedure edtCityPropertiesCloseUp(Sender: TObject);
    procedure edtLicenseNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtLicenseNumberExit(Sender: TObject);
    procedure edtStreetNumberExit(Sender: TObject);
    procedure edtOwnerExit(Sender: TObject);
    procedure edtOwnerPropertiesChange(Sender: TObject);
    procedure edtLicenseNumberPropertiesChange(Sender: TObject);
    procedure edtBusinessNamePropertiesChange(Sender: TObject);
    procedure edtStreetNumberPropertiesChange(Sender: TObject);
    procedure edtAddressPropertiesChange(Sender: TObject);
    procedure edtCityPropertiesChange(Sender: TObject);
    procedure tvContractorsLinkToPermitPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnAddNewBusinessClick(Sender: TObject);
    procedure btnSearchLicenseClick(Sender: TObject);
    procedure btnClearSearchClick(Sender: TObject);
    procedure tvContractorsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure edtAddressKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtLicenseDblClick(Sender: TObject);
    procedure edtContractorCityDblClick(Sender: TObject);
    procedure edtContractorStreetNumberDblClick(Sender: TObject);
    procedure edtContractorStreetNameDblClick(Sender: TObject);
    procedure edtContractorNameDblClick(Sender: TObject);
    procedure edtOwnerNameDblClick(Sender: TObject);
    procedure cbBusinessTypePropertiesCloseUp(Sender: TObject);
    procedure cbRemoveClick(Sender: TObject);
    procedure btnSearchNameClick(Sender: TObject);
  private
    { Private declarations }
    AItemList: TcxFilterCriteriaItemList;
    FLicenseNumber: String;
    FContractorID: integer;
    FShowLinkButton: boolean;
    FUserID: String;
    FPermitID: integer;
    FCallingApp: String;
    procedure GetSearchResults;
    procedure TypeFilter;
    procedure SetLicenseNumber(const Value: String);
    procedure SetContractorID(const Value: integer);
    procedure SetShowLinkButton(const Value: boolean);
    procedure SetUserID(const Value: String);
    procedure SetPermitID(const Value: integer);
    function GetLicenseSite(const aLicenseNumber: String): String;
    function GetNameSite(const aBusinessName: String): String;
  public
    { Public declarations }
    property LicenseNumber: String read FLicenseNumber write SetLicenseNumber;
    property ContractorID: integer read FContractorID write SetContractorID;
    property ShowLinkButton: boolean read FShowLinkButton write SetShowLinkButton;
    property UserID: String read FUserID write SetUserID;
    property PermitID: integer read FPermitID write SetPermitID;
    property CallingApp: String read FCallingApp write FCallingApp;
  end;

var
  frmBusinessSearch: TfrmBusinessSearch;

implementation

{$R *.dfm}

uses ufrmNewBusiness, ufrmLeadsDataEntry, udmAccountManager, uGridComparisons;

procedure TfrmBusinessSearch.btnAddNewBusinessClick(Sender: TObject);
var
  frmNewBusiness: TfrmNewBusiness;
  FContractorName: String;
begin
  FContractorID := 0;
  frmNewBusiness := TfrmNewBusiness.Create(Self);
  try
    frmNewBusiness.UserID := FUserID;
    frmNewBusiness.PermitID := FPermitID;
    frmNewBusiness.CallingApp := FCallingApp;
    frmNewBusiness.ShowModal;
    FContractorID := frmNewBusiness.ContractorID;
    FContractorName := frmNewBusiness.ContractorName;
  finally
    frmNewBusiness.Release;
  end;

  if FContractorID > 0 then
  begin
    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);
    try
      frmLeadsDataEntry.SelectedContractor := FContractorName;
      frmLeadsDataEntry.iContractorID := FContractorID;
      frmLeadsDataEntry.sContractor := FContractorName;
      frmLeadsDataEntry.ProductLine := 'AccountManager';
      frmLeadsDataEntry.AsBusiness := 'Contractor';
      frmLeadsDataEntry.ShowModal;
    finally
      FreeAndNil(frmLeadsDataEntry);
    end;
  end;
end;

procedure TfrmBusinessSearch.btnClearSearchClick(Sender: TObject);
var
  I: Integer;
begin
  edtLicenseNumber.Clear;
  edtBusinessName.Clear;
  edtStreetNumber.Clear;
  edtAddress.Clear;
  edtCity.Clear;
  edtOwner.Clear;
  cbBusinessType.ItemIndex := -1;

  GetSearchResults;
end;

procedure TfrmBusinessSearch.btnSearchLicenseClick(Sender: TObject);
var
  URL: String;
begin
  edtLicenseNumber.SelectAll;
  edtLicenseNumber.CopyToClipboard;

  URL := GetLicenseSite(edtLicenseNumber.Text);

  ShellExecute(self.WindowHandle, 'open',
    PChar(URL), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmBusinessSearch.btnSearchNameClick(Sender: TObject);
var
  URL: String;
begin
  edtLicenseNumber.SelectAll;
  edtLicenseNumber.CopyToClipboard;

  URL := GetNameSite(edtBusinessName.Text);

  ShellExecute(self.WindowHandle, 'open',
    PChar(URL), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmBusinessSearch.cbBusinessTypePropertiesCloseUp(Sender: TObject);
begin
  edtLicenseNumber.Enabled := cbBusinessType.Text = 'Contractor';
  TypeFilter;
end;

procedure TfrmBusinessSearch.cbRemoveClick(Sender: TObject);
begin
  GetSearchResults;
end;

procedure TfrmBusinessSearch.ckgCustomerTypePropertiesChange(Sender: TObject);
begin
  TypeFilter;
end;

procedure TfrmBusinessSearch.edtAddressKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtAddressPropertiesChange(Sender: TObject);
begin
  if Length(edtAddress.Text) > 0 then
    edtAddress.Style.Color := clSkyBlue
  else
    edtAddress.Style.Color := dmAccountManager.styNoSearch.Color;
end;

procedure TfrmBusinessSearch.edtBusinessNamePropertiesChange(Sender: TObject);
begin
  GetSearchResults;
  if Length(edtBusinessName.Text) > 0 then
    edtBusinessName.Style.Color := clSkyBlue
  else
    edtBusinessName.Style.Color := dmAccountManager.styNoSearch.Color;
end;

procedure TfrmBusinessSearch.edtCityPropertiesChange(Sender: TObject);
begin
  if Length(edtCity.Text) > 0 then
    edtCity.Style.Color := clSkyBlue
  else
    edtCity.Style.Color := dmAccountManager.styNoSearch.Color;
end;

procedure TfrmBusinessSearch.edtCityPropertiesCloseUp(Sender: TObject);
begin
  if Length(edtCity.Text) > 0 then GetSearchResults;
end;

procedure TfrmBusinessSearch.edtContractorNameDblClick(Sender: TObject);
begin
  edtBusinessName.Text := (Sender as TcxDBTextEdit).Text;
end;

procedure TfrmBusinessSearch.edtLicenseDblClick(Sender: TObject);
begin
  edtLicenseNumber.Text := (Sender as TcxDBTextEdit).Text;
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtLicenseNumberExit(Sender: TObject);
begin
  if length(edtLicenseNumber.Text) > 0 then GetSearchResults;
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtLicenseNumberKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    GetSearchResults;
  end;
end;

procedure TfrmBusinessSearch.edtLicenseNumberPropertiesChange(
  Sender: TObject);
begin
  if Length(edtLicenseNumber.Text) > 0 then
    edtLicenseNumber.Style.Color := clSkyBlue
  else
    edtLicenseNumber.Style.Color := dmAccountManager.styNoSearch.Color;
end;

procedure TfrmBusinessSearch.edtOwnerExit(Sender: TObject);
begin
  if length(edtOwner.Text) > 0 then GetSearchResults;
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtOwnerNameDblClick(Sender: TObject);
begin
  edtOwner.Text := (Sender as TcxDBTextEdit).Text;
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtOwnerPropertiesChange(Sender: TObject);
begin
  if Length(edtOwner.Text) > 0 then
    edtOwner.Style.Color := clSkyBlue
  else
    edtOwner.Style.Color := dmAccountManager.styNoSearch.Color;
end;

procedure TfrmBusinessSearch.edtContractorCityDblClick(Sender: TObject);
begin
  edtCity.Text := (Sender as TcxDBTextEdit).Text;
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtContractorStreetNameDblClick(Sender: TObject);
begin
  edtAddress.Text := (Sender as TcxDBTextEdit).Text;
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtContractorStreetNumberDblClick(Sender: TObject);
begin
  edtStreetNumber.Text := (Sender as TcxDBTextEdit).Text;
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtStreetNumberExit(Sender: TObject);
begin
  if length(edtStreetNumber.Text) > 0 then GetSearchResults;
end;

procedure TfrmBusinessSearch.edtStreetNumberPropertiesChange(Sender: TObject);
begin
  if Length(edtStreetNumber.Text) > 0 then
    edtStreetNumber.Style.Color := clSkyBlue
  else
    edtStreetNumber.Style.Color := dmAccountManager.styNoSearch.Color;
end;

procedure TfrmBusinessSearch.FormShow(Sender: TObject);
begin
  FContractorID := 0;

  qryBusinessType.Close;
  qryBusinessType.Open;

  qryCities.Close;
  qryCities.Open;

  pnlPermitInfo.Visible := FPermitID > 0;

  if FPermitID > 0 then
  begin
    qryPermitInfo.Close;
    qryPermitInfo.ParamByName('PermitID').Value := FPermitID;
    qryPermitInfo.Open;
  end;

  tvContractorsLinkToPermit.Visible := FShowLinkButton;

//  if Length(FLicenseNumber) > 0 then
//  begin
//    edtLicenseNumber.Text := FLicenseNumber;
//  end;

  GetSearchResults;
  cbBusinessType.SetFocus;
end;

function TfrmBusinessSearch.GetLicenseSite(
  const aLicenseNumber: String): String;
begin
  Result := '';
  if Length(aLicenseNumber) = 0 then
  begin
    qryCSLB.Close;
    qryCSLB.ParamByName('Name').Value := 'LicenseSite';
    qryCSLB.Open;
    if (qryCSLB.RecordCount = 1) and (Length(qrycslb.FieldByName('Value').AsString) > 0) then
      Result := qrycslb.FieldByName('Value').AsString;
    qryCSLB.Close;
  end
  else
  begin
    qryCSLB.Close;
    qryCSLB.ParamByName('Name').Value := 'LicenseSiteLicenseNumber';
    qryCSLB.Open;
    if (qryCSLB.RecordCount = 1) and (Length(qrycslb.FieldByName('Value').AsString) > 0) then
      Result := qrycslb.FieldByName('Value').AsString+aLicenseNumber ;
    qryCSLB.Close;
  end;
end;

function TfrmBusinessSearch.GetNameSite(const aBusinessName: String): String;
begin
  Result := '';
  if Length(aBusinessName) = 0 then
  begin
    qryCSLB.Close;
    qryCSLB.ParamByName('Name').Value := 'LicenseSite';
    qryCSLB.Open;
    if (qryCSLB.RecordCount = 1) and (Length(qrycslb.FieldByName('Value').AsString) > 0) then
      Result := qrycslb.FieldByName('Value').AsString;
    qryCSLB.Close;
  end
  else
  begin
    qryCSLB.Close;
    qryCSLB.ParamByName('Name').Value := 'LicenseSiteName';
    qryCSLB.Open;
    if (qryCSLB.RecordCount = 1) and (Length(qrycslb.FieldByName('Value').AsString) > 0) then
      Result := StringReplace(qrycslb.FieldByName('Value').AsString,'<name>',StringReplace(aBusinessName, ' ', '+',[rfReplaceAll]),[]);

    qryCSLB.Close;
  end;

end;

procedure TfrmBusinessSearch.GetSearchResults;
var
  sLicense, sBusiness, sStrNumber, sStrAddress, sCity, sOwner: String;
begin
  if cbRemove.Checked then
  begin
    sLicense := StringReplace(edtLicenseNumber.Text,' ','',[rfReplaceAll]);
    sBusiness := StringReplace(edtBusinessName.Text,' ','',[rfReplaceAll]);
    sStrNumber := StringReplace(edtStreetNumber.Text,' ','',[rfReplaceAll]);
    sStrAddress := StringReplace(edtAddress.Text,' ','',[rfReplaceAll]);
    sCity := StringReplace(edtCity.Text,' ','',[rfReplaceAll]);
    sOwner := StringReplace(edtOwner.Text,' ','',[rfReplaceAll]);

    sLicense := StringReplace(sLicense,',','',[rfReplaceAll]);
    sBusiness := StringReplace(sBusiness,',','',[rfReplaceAll]);
    sStrNumber := StringReplace(sStrNumber,',','',[rfReplaceAll]);
    sStrAddress := StringReplace(sStrAddress,',','',[rfReplaceAll]);
    sCity := StringReplace(sCity,',','',[rfReplaceAll]);
    sOwner := StringReplace(sOwner,',','',[rfReplaceAll]);

    sLicense := StringReplace(sLicense,'.','',[rfReplaceAll]);
    sBusiness := StringReplace(sBusiness,'.','',[rfReplaceAll]);
    sStrNumber := StringReplace(sStrNumber,'.','',[rfReplaceAll]);
    sStrAddress := StringReplace(sStrAddress,'.','',[rfReplaceAll]);
    sCity := StringReplace(sCity,'.','',[rfReplaceAll]);
    sOwner := StringReplace(sOwner,'.','',[rfReplaceAll]);
  end
  else
  begin
    sLicense := edtLicenseNumber.Text;
    sBusiness := edtBusinessName.Text;
    sStrNumber := edtStreetNumber.Text;
    sStrAddress := edtAddress.Text;
    sCity := edtCity.Text;
    sOwner := edtOwner.Text;
  end;

  qryContractors.Close;
  qryContractors.ParamByName('Spaces').Value := cbRemove.Checked;
  qryContractors.ParamByName('License').Value := sLicense;
  qryContractors.ParamByName('Name').Value := sBusiness;
  qryContractors.ParamByName('STRNumber').Value := sStrNumber;
  qryContractors.ParamByName('Address').Value := sStrAddress;
  qryContractors.ParamByName('City').Value := sCity;
  qryContractors.ParamByName('Owner').Value := sOwner;
  qryContractors.Open;
end;

procedure TfrmBusinessSearch.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmBusinessSearch.SetLicenseNumber(const Value: String);
begin
  FLicenseNumber := Value;
end;

procedure TfrmBusinessSearch.SetPermitID(const Value: integer);
begin
  FPermitID := Value;
end;

procedure TfrmBusinessSearch.SetShowLinkButton(const Value: boolean);
begin
  FShowLinkButton := Value;
end;

procedure TfrmBusinessSearch.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmBusinessSearch.tvContractorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBusinessSearch.tvContractorsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  iCompare: Integer;
begin
    CompareGridNullToBottom(tvContractors, ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare);
    Compare:= iCompare;
end;

procedure TfrmBusinessSearch.tvContractorsDblClick(Sender: TObject);
var
  iRecordID, iContractorID : Integer;
  sContractor : String;
  FBookMark : TBookmark;
begin
  inherited;
  if tvContractors.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  FBookMark := TcxGridDBTableView(grdContractors.ActiveView).DataController.DataSet.BookMark;

  iRecordID:= tvContractors.Controller.SelectedRecords[0].RecordIndex;
  iContractorID := tvContractors.DataController.GetValue(iRecordID, tvContractorsID.Index);
  sContractor := tvContractors.DataController.GetValue(iRecordID, tvContractorsName.Index);

  if frmLeadsDataEntry = nil then
    Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);
  try
    frmLeadsDataEntry.SelectedContractor := sContractor;
    frmLeadsDataEntry.iContractorID := iContractorID;
    frmLeadsDataEntry.sContractor := sContractor;
    frmLeadsDataEntry.ProductLine := 'AccountManager';
    frmLeadsDataEntry.AsBusiness := 'Contractor';
    frmLeadsDataEntry.ShowModal;
  finally
    FreeAndNil(frmLeadsDataEntry);
    qryContractors.Close;
    qryContractors.Open;

    TcxGridDBTableView(grdContractors.ActiveView).DataController.DataSet.BookMark := FBookMark;

    if tvContractors.DataController.Search.Locate(tvContractorsID.Index, IntToStr(iContractorID)) then
    begin
      if not(tvContractors.Controller.FocusedRow.IsData) then
      begin
        tvContractors.Controller.FocusedRow.Expand(false);
        tvContractors.Controller.GoToNext(False);
      end;
    end
    else
    begin
      tvContractors.Controller.GoToNext(true);
      tvContractors.Controller.FocusedRow.Expand(false);
    end;
    tvContractors.Controller.MakeFocusedRecordVisible;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmBusinessSearch.tvContractorsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvContractorsLinkToPermit then AAllow := True;
end;

procedure TfrmBusinessSearch.tvContractorsLinkToPermitPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID : Integer;
begin
  if tvContractors.Controller.SelectedRecordCount < 1 then exit;
  iRecordID:= tvContractors.Controller.SelectedRecords[0].RecordIndex;
  FContractorID := StrTointDef(VarToStr(tvContractors.DataController.GetValue(iRecordID, tvContractorsID.Index)),0);
  Close;
end;

procedure TfrmBusinessSearch.TypeFilter;
var
  I: integer;
begin
  tvContractors.DataController.Filter.BeginUpdate;
  try
    tvContractors.DataController.Filter.Root.Clear;
    AItemList := tvContractors.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvContractorsBusinessType, foEqual, cbBusinessType.Text, cbBusinessType.Text);
  finally
    tvContractors.DataController.Filter.Active := True;
    tvContractors.DataController.Filter.EndUpdate;
  end;
end;

end.

