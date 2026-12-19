unit ufrmNetwork;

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
  System.DateUtils, cxCurrencyEdit, dxUIAClasses;

type
  TfrmNetwork = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datNetwork: TFDQuery;
    dsNetwork: TDataSource;
    edtStatus: TcxDBLookupComboBox;
    datEmployeeAssets: TFDQuery;
    dsEmployeeAssets: TDataSource;
    GroupBox1: TGroupBox;
    btnAssetID: TButton;
    edtAssetID: TcxDBTextEdit;
    Label11: TLabel;
    edtAssetUser: TcxDBLookupComboBox;
    btnClearUserAsset: TButton;
    Label12: TLabel;
    edtNetworkType: TcxDBLookupComboBox;
    edtMake: TcxDBTextEdit;
    edtModel: TcxDBTextEdit;
    edtServiceTag: TcxDBTextEdit;
    edtLocation: TcxDBLookupComboBox;
    edtLocationOther: TcxDBTextEdit;
    edtExpressServiceCode: TcxDBTextEdit;
    edtNotes: TcxDBMemo;
    qryServiceTagExists: TFDQuery;
    Label15: TLabel;
    edtReceivedDate: TcxDBDateEdit;
    edtAge: TcxTextEdit;
    Label16: TLabel;
    acSoftware: TAction;
    Label17: TLabel;
    edtIPAddress: TcxDBTextEdit;
    Label18: TLabel;
    edtSwitchNumber: TcxDBCurrencyEdit;
    edtSwitchPort: TcxDBCurrencyEdit;
    edtServiceDescription: TcxDBMemo;
    Label19: TLabel;
    qryHasWarranty: TFDQuery;
    btnWarranty: TButton;
    edtMACAddress: TcxDBTextEdit;
    Label6: TLabel;
    edtOS: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAssetIDClick(Sender: TObject);
    procedure datNetworkNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datNetworkAfterOpen(DataSet: TDataSet);
    procedure datEmployeeAssetsNewRecord(DataSet: TDataSet);
    procedure btnClearUserAssetClick(Sender: TObject);
    procedure datEmployeeAssetsAfterOpen(DataSet: TDataSet);
    procedure datEmployeeAssetsBeforePost(DataSet: TDataSet);
    procedure datNetworkBeforePost(DataSet: TDataSet);
    procedure acSoftwareExecute(Sender: TObject);
    procedure btnWarrantyClick(Sender: TObject);
    procedure edtMACAddressKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtMACAddressExit(Sender: TObject);
  private
    FID: integer;
    procedure SetID(const Value: integer);
    { Private declarations }
    procedure OpenLookups;
    function ServiceTagAlreadyExists(aServiceTag: String): boolean;
    procedure GetAge(const aThen: TDateTime);
    function HasWarranty(const aAssetID: integer): boolean;
    procedure ValidateMacAddress(const aMacAddress: String);
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmNetwork: TfrmNetwork;

implementation

{$R *.dfm}

uses udmAssets, ufrmSoftwareList, ufrmWarranty;

{ TfrmNetwork }

procedure TfrmNetwork.acCancelExecute(Sender: TObject);
begin
  datNetwork.Cancel;
  datEmployeeAssets.Cancel;
end;

procedure TfrmNetwork.acNewExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datNetwork.State in [dsEdit, dsInsert] then datNetwork.Post;

  datNetwork.Insert;
  edtMake.SetFocus;
end;

procedure TfrmNetwork.acSaveExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datNetwork.State in [dsEdit, dsInsert] then datNetwork.Post;
end;

procedure TfrmNetwork.acSoftwareExecute(Sender: TObject);
var
  frmSoftwareList: TfrmSoftwareList;
begin
  Screen.Cursor := crSQLWait;
  frmSoftwareList := TfrmSoftwareList.Create(Self);
  try
    frmSoftwareList.AssetID := datNetwork.FieldByName('AssetID').AsInteger;
    frmSoftwareList.Showmodal;
  finally
    frmSoftwareList.Release;
  end;
end;

procedure TfrmNetwork.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
   acSave.Enabled :=
    (datNetwork.Active and (datNetwork.State in [dsEdit, dsInsert])) or
    (datEmployeeAssets.Active and (datEmployeeAssets.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmNetwork.btnAssetIDClick(Sender: TObject);
begin
  if not(datNetwork.State in [dsEdit, dsinsert]) then datNetwork.Edit;
  datNetwork.FieldByName('AssetID').AsInteger := dmAssets.GetAssetID('Network');
end;

procedure TfrmNetwork.btnClearUserAssetClick(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  begin
    datEmployeeAssets.Delete;
  end;
end;

procedure TfrmNetwork.btnWarrantyClick(Sender: TObject);
var
  frmWarranty: TfrmWarranty;
begin
  frmWarranty := TfrmWarranty.Create(Self);
  try
    frmWarranty.AssetID := datNetwork.FieldByName('AssetID').AsInteger;
    frmWarranty.ShowModal;
  finally
    frmWarranty.Release
  end;
end;

procedure TfrmNetwork.datNetworkAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('AssetID').IsNull) then
  begin
    datEmployeeAssets.Close;
    datEmployeeAssets.ParamByName('AssetID').AsInteger := DataSet.FieldByName('AssetID').AsInteger;
    datEmployeeAssets.Open();
  end;

  btnAssetID.Enabled := DataSet.FieldByName('AssetID').IsNull;
  edtAssetUser.Enabled := not(DataSet.FieldByName('AssetID').IsNull);
  if HasWarranty(DataSet.FieldByName('AssetID').AsInteger) then btnWarranty.Font.Style := [fsBold];

  if not(DataSet.FieldByName('ReceivedDate').IsNull) then
    GetAge(DataSet.FieldByName('ReceivedDate').AsDateTime);
end;

procedure TfrmNetwork.datNetworkBeforePost(DataSet: TDataSet);
begin
  if ServiceTagAlreadyExists(DataSet.FieldByName('ServiceTag').AsString) then
  begin
    MessageDlg('Service Tag already exists.', mtError, [mbOK], 0);
    edtServiceTag.SetFocus;
    Abort;
  end;
end;

procedure TfrmNetwork.datNetworkNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('StatusID').AsInteger := 3;
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmNetwork.datEmployeeAssetsAfterOpen(DataSet: TDataSet);
begin
  btnClearUserAsset.Enabled := DataSet.RecordCount = 1;
end;

procedure TfrmNetwork.datEmployeeAssetsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

procedure TfrmNetwork.datEmployeeAssetsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := datNetwork.FieldByName('AssetID').AsInteger;
end;

procedure TfrmNetwork.edtMACAddressExit(Sender: TObject);
begin
  if (Length(edtMACAddress.Text) > 0) then
  begin
    ValidateMacAddress(edtMACAddress.Text);
  end;
end;

procedure TfrmNetwork.edtMACAddressKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtMACAddress.Text) > 0) then
  begin
    ValidateMacAddress(edtMACAddress.Text);
  end;
end;

procedure TfrmNetwork.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datNetwork.State in [dsEdit, dsInsert]) or
      (datEmployeeAssets.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datNetwork.State in [dsEdit, dsInsert] then datNetwork.Post;
      if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
    end
    else
    begin
      datNetwork.Cancel;
      datEmployeeAssets.Cancel;
    end;
  end;
end;

procedure TfrmNetwork.FormShow(Sender: TObject);
begin
  OpenLookups;
  datNetwork.Close;
  datNetwork.ParamByName('ID').AsInteger := FID;
  datNetwork.Open();
end;

procedure TfrmNetwork.GetAge(const aThen: TDateTime);
var
  dtAge: TDateTime;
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

function TfrmNetwork.HasWarranty(const aAssetID: integer): boolean;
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

procedure TfrmNetwork.OpenLookups;
begin
  dmAssets.qryStatus.Close;
  dmAssets.qryStatus.Open();

  dmAssets.qryLocations.Close;
  dmAssets.qryLocations.Open();

  dmAssets.qryEmployees.Close;
  dmAssets.qryEmployees.Open();

  dmAssets.qryNetworkType.Close;
  dmAssets.qryNetworkType.Open();
end;

function TfrmNetwork.ServiceTagAlreadyExists(aServiceTag: String): boolean;
begin
  Result := False;
  qryServiceTagExists.Close;
  qryServiceTagExists.Open();
  if qryServiceTagExists.RecordCount = 1 then
  begin
    Result := qryServiceTagExists.FieldByName('ServiceTagExists').AsInteger > 0;
  end;
end;

procedure TfrmNetwork.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmNetwork.ValidateMacAddress(const aMacAddress: String);
begin
  if not(dmAssets.ValidateMacAddress(aMacAddress)) then
  begin
    MessageDlg('MAC Address must be format;'+#13+#10+'00-00-00-00-00-00 or 00:00:00:00:00:00', mtInformation, [mbOK], 0);
    edtMACAddress.SetFocus;
  end;
end;

end.
