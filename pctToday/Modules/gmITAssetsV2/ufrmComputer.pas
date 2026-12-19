unit ufrmComputer;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, Vcl.StdCtrls,
  cxTextEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  Vcl.Menus, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, System.ImageList, Vcl.ImgList, cxImageList,
  Vcl.PlatformDefaultStyleActnCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client,System.UITypes, cxCalendar,
  System.DateUtils, dxSpellCheckerCore, cxClasses, dxSpellChecker,
  System.StrUtils, dxUIAClasses, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxGridCustomView, cxGrid;

type
  TfrmComputer = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datComputer: TFDQuery;
    dsComputer: TDataSource;
    edtStatus: TcxDBLookupComboBox;
    datEmployeeAssets: TFDQuery;
    dsEmployeeAssets: TDataSource;
    gbAsset: TGroupBox;
    btnAssetID: TButton;
    edtAssetID: TcxDBTextEdit;
    Label11: TLabel;
    edtAssetEmployee: TcxDBLookupComboBox;
    btnClearUserAsset: TButton;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    edtComputerType: TcxDBLookupComboBox;
    edtServiceTag: TcxDBTextEdit;
    edtLocation: TcxDBLookupComboBox;
    edtLocationOther: TcxDBTextEdit;
    edtCPU: TcxDBTextEdit;
    edtGPU: TcxDBTextEdit;
    edtOS: TcxDBTextEdit;
    edtPhysicalDrive: TcxDBTextEdit;
    edtPhysicalMemory: TcxDBTextEdit;
    edtNotes: TcxDBMemo;
    qryServiceTagExists: TFDQuery;
    Label15: TLabel;
    edtReceivedDate: TcxDBDateEdit;
    edtAge: TcxTextEdit;
    Label16: TLabel;
    acSoftware: TAction;
    btnWarranty: TButton;
    qryHasWarranty: TFDQuery;
    qryMakes: TFDQuery;
    dsMakes: TDataSource;
    edtMakes: TcxDBLookupComboBox;
    edtModels: TcxDBLookupComboBox;
    qryHasImage: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    Images1: TMenuItem;
    btnHasImage: TButton;
    edtMACAddress: TcxDBTextEdit;
    Label17: TLabel;
    edtName: TcxDBTextEdit;
    Label18: TLabel;
    Changes1: TMenuItem;
    Label19: TLabel;
    edtDomainName: TcxDBTextEdit;
    grdAssets: TcxGrid;
    tvAssets: TcxGridDBTableView;
    tvAssetsEmployeeID: TcxGridDBColumn;
    tvAssetsAssetID: TcxGridDBColumn;
    tvAssetsEmployeeFullName: TcxGridDBColumn;
    tvAssetsAssignedDate: TcxGridDBColumn;
    lvAssets: TcxGridLevel;
    tvAssetsAssignedBy: TcxGridDBColumn;
    qryAssetHistory: TFDQuery;
    dsAssetHistory: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAssetIDClick(Sender: TObject);
    procedure datComputerNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datComputerAfterOpen(DataSet: TDataSet);
    procedure datEmployeeAssetsNewRecord(DataSet: TDataSet);
    procedure btnClearUserAssetClick(Sender: TObject);
    procedure datEmployeeAssetsAfterOpen(DataSet: TDataSet);
    procedure datEmployeeAssetsBeforePost(DataSet: TDataSet);
    procedure datComputerBeforePost(DataSet: TDataSet);
    procedure acSoftwareExecute(Sender: TObject);
    procedure btnWarrantyClick(Sender: TObject);
    procedure edtModelsPropertiesCloseUp(Sender: TObject);
    procedure btnHasImageClick(Sender: TObject);
    procedure edtMACAddressExit(Sender: TObject);
    procedure edtMACAddressKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtStatusPropertiesCloseUp(Sender: TObject);
    procedure Changes1Click(Sender: TObject);
    procedure tvAssetsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FID: integer;
    FUserID: string;
    procedure GetAge(const aThen: TDateTime);
    procedure OpenLookups;
    function ServiceTagAlreadyExists(aID: integer; aServiceTag: String): boolean;
    function HasWarranty(const aAssetID: integer): boolean;
    function Hasimage(const aModel: string): boolean;
    procedure ValidateMacAddress(const aMacAddress: String);
    procedure GetAssetHistory(const aAssetID: integer);
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmComputer: TfrmComputer;

implementation

{$R *.dfm}

uses udmAssets, ufrmSoftwareList, ufrmWarranty, ufrmComputerImage, ufrmChanges;

{ TfrmComputer }

procedure TfrmComputer.acCancelExecute(Sender: TObject);
begin
  datComputer.Cancel;
  datEmployeeAssets.Cancel;
end;

procedure TfrmComputer.acNewExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datComputer.State in [dsEdit, dsInsert] then datComputer.Post;

  datComputer.Insert;
  edtMakes.SetFocus;
end;

procedure TfrmComputer.acSaveExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datComputer.State in [dsEdit, dsInsert] then datComputer.Post;
  GetAssetHistory(datEmployeeAssets.FieldByName('AssetID').AsInteger);
end;

procedure TfrmComputer.acSoftwareExecute(Sender: TObject);
var
  frmSoftwareList: TfrmSoftwareList;
begin
  Screen.Cursor := crSQLWait;
  frmSoftwareList := TfrmSoftwareList.Create(Self);
  try
    frmSoftwareList.AssetID := datComputer.FieldByName('AssetID').AsInteger;
    frmSoftwareList.Showmodal;
  finally
    frmSoftwareList.Release;
  end;
end;

procedure TfrmComputer.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
   acSave.Enabled :=
    (datComputer.Active and (datComputer.State in [dsEdit, dsInsert])) or
    (datEmployeeAssets.Active and (datEmployeeAssets.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmComputer.btnAssetIDClick(Sender: TObject);
begin
  if not(datComputer.State in [dsEdit, dsinsert]) then datComputer.Edit;
  datComputer.FieldByName('AssetID').AsInteger := dmAssets.GetAssetID('Computer');
  GetAssetHistory(datComputer.FieldByName('AssetID').AsInteger);
end;

procedure TfrmComputer.btnClearUserAssetClick(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  begin
    datEmployeeAssets.Delete;
  end;
end;

procedure TfrmComputer.btnHasImageClick(Sender: TObject);
var
  frmComputerImage: TfrmComputerImage;
begin
  frmComputerImage := TfrmComputerImage.Create(Self);
  try
    frmComputerImage.Model := datComputer.FieldByName('Model').AsString;
    frmComputerImage.ShowModal;
  finally
    frmComputerImage.Release;
  end;
end;

procedure TfrmComputer.btnWarrantyClick(Sender: TObject);
var
  frmWarranty: TfrmWarranty;
begin
  frmWarranty := TfrmWarranty.Create(Self);
  try
    frmWarranty.AssetID := datComputer.FieldByName('AssetID').AsInteger;
    frmWarranty.ShowModal;
  finally
    frmWarranty.Release
  end;

  if HasImage(datComputer.FieldByName('Model').AsString) then
  begin
    btnHasImage.Font.Style := [fsBold];
    btnHasImage.Caption := 'Has Image';
  end
  else
  begin
    btnHasImage.Font.Style := [];
    btnHasImage.Caption := 'No Image';
  end;
end;

procedure TfrmComputer.Changes1Click(Sender: TObject);
var
  frmChanges: TfrmChanges;
begin
  frmChanges := TfrmChanges.Create(Self);
  try
    frmChanges.Tablename := 'Computers';
    frmChanges.ID := FID;
    frmChanges.ShowModal;
  finally
    frmChanges.Release;
  end;
end;

procedure TfrmComputer.datComputerAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('AssetID').IsNull) then
  begin
    datEmployeeAssets.Close;
    datEmployeeAssets.ParamByName('AssetID').AsInteger := DataSet.FieldByName('AssetID').AsInteger;
    datEmployeeAssets.Open();
  end;

  GetAssetHistory(DataSet.FieldByName('AssetID').AsInteger);

  btnAssetID.Enabled := DataSet.FieldByName('AssetID').IsNull;
  edtAssetEmployee.Enabled := not(DataSet.FieldByName('AssetID').IsNull);
  Changes1.Enabled := DataSet.RecordCount = 1;

  if HasWarranty(DataSet.FieldByName('AssetID').AsInteger) then btnWarranty.Font.Style := [fsBold];

  if HasImage(DataSet.FieldByName('Model').AsString) then
  begin
    btnHasImage.Font.Style := [fsBold];
    btnHasImage.Caption := 'Has Image';
  end
  else
  begin
    btnHasImage.Font.Style := [];
    btnHasImage.Caption := 'No Image';
  end;

  if not(DataSet.FieldByName('ReceivedDate').IsNull) then
    GetAge(DataSet.FieldByName('ReceivedDate').AsDateTime);
end;

procedure TfrmComputer.datComputerBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsEdit] then
  begin
    if ServiceTagAlreadyExists(DataSet.FieldByName('ID').Asinteger, DataSet.FieldByName('ServiceTag').AsString) then
    begin
      MessageDlg('Service Tag already exists.', mtError, [mbOK], 0);
      edtServiceTag.SetFocus;
      Abort;
    end;
  end;
end;

procedure TfrmComputer.datComputerNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('StatusID').AsInteger := 3;
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmComputer.datEmployeeAssetsAfterOpen(DataSet: TDataSet);
begin
  btnClearUserAsset.Enabled := DataSet.RecordCount = 1;
end;

procedure TfrmComputer.datEmployeeAssetsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;

  if not(dmAssets.IsActiveEmployee(DataSet.FieldByName('EmployeeID').AsInteger)) then
  begin
    MessageDlg('This is not an Active Employee.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmComputer.datEmployeeAssetsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := datComputer.FieldByName('AssetID').AsInteger;
  DataSet.FieldByName('AssignedBy').AsString := FUserID;
end;

procedure TfrmComputer.edtMACAddressExit(Sender: TObject);
begin
  if Length(edtMACAddress.Text) > 0 then
  begin
    ValidateMacAddress(edtMACAddress.Text);
  end;
end;

procedure TfrmComputer.edtMACAddressKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtMACAddress.Text) > 0) then
  begin
    ValidateMacAddress(edtMACAddress.Text);
  end;
end;

procedure TfrmComputer.edtModelsPropertiesCloseUp(Sender: TObject);
begin
  if HasImage(edtModels.Text) then
  begin
    btnHasImage.Font.Style := [fsBold];
    btnHasImage.Caption := 'Has Image';
  end
  else
  begin
    btnHasImage.Font.Style := [];
    btnHasImage.Caption := 'No Image';
  end;
end;

procedure TfrmComputer.edtStatusPropertiesCloseUp(Sender: TObject);
begin
  if ContainsText(VarToStr(edtStatus.Text),'eWaste') then
  begin
    ShowMessage('PopUp eWaste Form');
  end;
end;

procedure TfrmComputer.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datComputer.State in [dsEdit, dsInsert]) or
      (datEmployeeAssets.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datComputer.State in [dsEdit, dsInsert] then datComputer.Post;
      if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
    end
    else
    begin
      datComputer.Cancel;
      datEmployeeAssets.Cancel;
    end;
  end;
end;

procedure TfrmComputer.FormShow(Sender: TObject);
begin
  OpenLookups;

  datComputer.Close;
  datComputer.ParamByName('ID').AsInteger := FID;
  datComputer.Open();
end;

procedure TfrmComputer.GetAge(const aThen: TDateTime);
var
  iYears, iMonths, iDays: integer;
  fYears: real;
begin
  iMonths := MonthsBetween(Date,aThen);
  if iMonths > 0 then
  begin
    if iMonths > 24 then
    begin
      fYears := iMonths / 12;
      iYears := YearsBetween(Date,aThen);
      iMonths := Round((fYears - iYears) * 12);
      edtAge.Text := IntToStr(iYears) + ' yrs, '+ IntToStr(iMonths) + ' mths';
    end
    else
      edtAge.Text := IntToStr(iMonths) + ' mths';
  end
  else
  begin
    iDays := MonthsBetween(Date,aThen);
    if iDays > 0 then edtAge.Text := IntToStr(iDays) + ' dys'
  end;
end;

procedure TfrmComputer.GetAssetHistory(const aAssetID: integer);
begin
  qryAssetHistory.Close;
  qryAssetHistory.ParamByName('AssetID').AsInteger := aAssetID;
  qryAssetHistory.Open();
end;

function TfrmComputer.Hasimage(const aModel: string): boolean;
begin
  Result := False;
  qryHasImage.Close;
  qryHasImage.ParamByName('Model').AsString := aModel;
  qryHasImage.Open();
  if qryHasImage.RecordCount = 1 then
  begin
    Result := qryHasImage.FieldByName('HasImage').AsInteger > 0;
  end;
  qryHasImage.Close;
end;

function TfrmComputer.HasWarranty(const aAssetID: integer): boolean;
begin
  Result := False;
  qryHasWarranty.Close;
  qryHasWarranty.ParamByName('AssetID').AsInteger := aAssetID;
  qryHasWarranty.Open();
  if qryHasWarranty.RecordCount = 1 then
  begin
    Result := qryHasWarranty.FieldByName('HasWarranty').AsInteger > 0;
  end;
  qryHasWarranty.Close;
end;

procedure TfrmComputer.OpenLookups;
begin
  dmAssets.qryStatus.Close;
  dmAssets.qryStatus.Open();

  dmAssets.qryLocations.Close;
  dmAssets.qryLocations.Open();

  dmAssets.qryEmployees.Close;
  dmAssets.qryEmployees.Open();

  dmAssets.qryComputerType.Close;
  dmAssets.qryComputerType.Open();

  dmAssets.qryModels.Close;
  dmAssets.qryModels.Open();

  qryMakes.Close;
  qryMakes.Open();
end;

function TfrmComputer.ServiceTagAlreadyExists(aID: integer; aServiceTag: String): boolean;
begin
  Result := False;
  qryServiceTagExists.Close;
  qryServiceTagExists.ParamByName('ComputerID').AsInteger := aID;
  qryServiceTagExists.ParamByName('ServiceTag').AsString := aServiceTag;
  qryServiceTagExists.Open();
  if qryServiceTagExists.RecordCount = 1 then
  begin
    Result := qryServiceTagExists.FieldByName('ServiceTagExists').AsInteger > 0;
  end;
end;

procedure TfrmComputer.tvAssetsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmComputer.ValidateMacAddress(const aMacAddress: String);
begin
  if not(dmAssets.ValidateMacAddress(aMacAddress)) then
  begin
    MessageDlg('MAC Address must be format;'+#13+#10+'00-00-00-00-00-00 or 00:00:00:00:00:00', mtInformation, [mbOK], 0);
    edtMACAddress.SetFocus;
  end;
end;

end.
