unit ufrmPhoneTablet;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes,
  System.DateUtils, cxCalendar, dxUIAClasses, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid;

type
  TfrmPhoneTablet = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datPhoneTablet: TFDQuery;
    dsPhoneTablet: TDataSource;
    Label11: TLabel;
    edtStatus: TcxDBLookupComboBox;
    edtType: TcxDBLookupComboBox;
    edtMake: TcxDBTextEdit;
    edtModel: TcxDBTextEdit;
    edtPhoneNumber: TcxDBTextEdit;
    edtSerialNumber: TcxDBTextEdit;
    edtIMEI: TcxDBTextEdit;
    edtICCID: TcxDBTextEdit;
    edtLocation: TcxDBLookupComboBox;
    edtLocationOther: TcxDBTextEdit;
    edtNotes: TcxDBMemo;
    datEmployeeAssets: TFDQuery;
    dsEmployeeAssets: TDataSource;
    GroupBox1: TGroupBox;
    Label7: TLabel;
    btnAssetID: TButton;
    edtAssetID: TcxDBTextEdit;
    edtAssetUser: TcxDBLookupComboBox;
    btnClearUserAsset: TButton;
    Label12: TLabel;
    Label13: TLabel;
    edtReceivedDate: TcxDBDateEdit;
    Label14: TLabel;
    edtAge: TcxTextEdit;
    btnWarranty: TButton;
    edtMACAddress: TcxDBTextEdit;
    Label15: TLabel;
    edtOS: TcxDBTextEdit;
    qryAssetHistory: TFDQuery;
    dsAssetHistory: TDataSource;
    grdAssets: TcxGrid;
    tvAssets: TcxGridDBTableView;
    tvAssetsEmployeeID: TcxGridDBColumn;
    tvAssetsAssetID: TcxGridDBColumn;
    tvAssetsEmployeeFullName: TcxGridDBColumn;
    tvAssetsAssignedDate: TcxGridDBColumn;
    tvAssetsAssignedBy: TcxGridDBColumn;
    lvAssets: TcxGridLevel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPhoneTabletAfterOpen(DataSet: TDataSet);
    procedure datPhoneTabletNewRecord(DataSet: TDataSet);
    procedure btnAssetIDClick(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure btnClearUserAssetClick(Sender: TObject);
    procedure datEmployeeAssetsAfterOpen(DataSet: TDataSet);
    procedure datEmployeeAssetsNewRecord(DataSet: TDataSet);
    procedure datEmployeeAssetsBeforePost(DataSet: TDataSet);
    procedure btnWarrantyClick(Sender: TObject);
    procedure ValidateMacAddress(const aMacAddress: String);
    procedure edtMACAddressExit(Sender: TObject);
    procedure edtMACAddressKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvAssetsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FID: integer;
    FUserID: string;
    procedure OpenLookups;
    procedure GetAge(const aThen: TDateTime);
    procedure GetAssetHistory(const aAssetID: integer);
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmPhoneTablet: TfrmPhoneTablet;

implementation

{$R *.dfm}

uses udmAssets, ufrmWarranty;

{ TfrmPhoneTablet }

procedure TfrmPhoneTablet.acCancelExecute(Sender: TObject);
begin
  datEmployeeAssets.Cancel;
  datPhoneTablet.Cancel;
end;

procedure TfrmPhoneTablet.acNewExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datPhoneTablet.State in [dsEdit, dsInsert] then datPhoneTablet.Post;
  datPhoneTablet.Insert;
  edtMake.SetFocus;
end;

procedure TfrmPhoneTablet.acSaveExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datPhoneTablet.State in [dsEdit, dsInsert] then datPhoneTablet.Post;
  GetAssetHistory(datEmployeeAssets.FieldByName('AssetID').AsInteger);
end;

procedure TfrmPhoneTablet.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
   acSave.Enabled :=
    datPhoneTablet.Active and (datPhoneTablet.State in [dsEdit, dsInsert]) or
    (datEmployeeAssets.Active and (datEmployeeAssets.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPhoneTablet.btnAssetIDClick(Sender: TObject);
begin
  if not(datPhoneTablet.State in [dsEdit, dsinsert]) then datPhoneTablet.Edit;
  datPhoneTablet.FieldByName('AssetID').AsInteger := dmAssets.GetAssetID(edtType.Text);
  GetAssetHistory(datPhoneTablet.FieldByName('AssetID').AsInteger);
end;

procedure TfrmPhoneTablet.btnClearUserAssetClick(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  begin
    datEmployeeAssets.Delete;
  end;
end;

procedure TfrmPhoneTablet.btnWarrantyClick(Sender: TObject);
var
  frmWarranty: TfrmWarranty;
begin
  frmWarranty := TfrmWarranty.Create(Self);
  try
    frmWarranty.AssetID := datPhoneTablet.FieldByName('AssetID').AsInteger;
    frmWarranty.ShowModal;
  finally
    frmWarranty.Release
  end;
end;

procedure TfrmPhoneTablet.datPhoneTabletAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('AssetID').IsNull) then
  begin
    datEmployeeAssets.Close;
    datEmployeeAssets.ParamByName('AssetID').AsInteger := DataSet.FieldByName('AssetID').AsInteger;
    datEmployeeAssets.Open();
  end;

  GetAssetHistory(DataSet.FieldByName('AssetID').AsInteger);

  btnAssetID.Enabled := DataSet.FieldByName('AssetID').IsNull;
  edtAssetUser.Enabled := not(DataSet.FieldByName('AssetID').IsNull);
  GetAssetHistory(DataSet.FieldByName('AssetID').AsInteger);

  if not(DataSet.FieldByName('ReceivedDate').IsNull) then
    GetAge(DataSet.FieldByName('ReceivedDate').AsDateTime);
end;

procedure TfrmPhoneTablet.datPhoneTabletNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('StatusID').AsInteger := 3;
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmPhoneTablet.datEmployeeAssetsAfterOpen(DataSet: TDataSet);
begin
  btnClearUserAsset.Enabled := DataSet.RecordCount = 1;
end;

procedure TfrmPhoneTablet.datEmployeeAssetsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

procedure TfrmPhoneTablet.datEmployeeAssetsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := datPhoneTablet.FieldByName('AssetID').AsInteger;
  DataSet.FieldByName('AssignedBy').AsString := FUserID;
end;

procedure TfrmPhoneTablet.edtMACAddressExit(Sender: TObject);
begin
  if (Length(edtMACAddress.Text) > 0) then
  begin
    ValidateMacAddress(edtMACAddress.Text);
  end;
end;

procedure TfrmPhoneTablet.edtMACAddressKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtMACAddress.Text) > 0) then
  begin
    ValidateMacAddress(edtMACAddress.Text);
  end;
end;

procedure TfrmPhoneTablet.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datPhoneTablet.State in [dsEdit, dsInsert]) or
      (datEmployeeAssets.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datPhoneTablet.State in [dsEdit, dsInsert] then datPhoneTablet.Post;
      if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
    end
    else
    begin
      datPhoneTablet.Cancel;
      datEmployeeAssets.Post;
    end;
  end;
end;

procedure TfrmPhoneTablet.FormShow(Sender: TObject);
begin
  OpenLookups;
  datPhoneTablet.Close;
  datPhoneTablet.ParamByName('ID').AsInteger := FID;
  datPhoneTablet.Open();
end;

procedure TfrmPhoneTablet.GetAge(const aThen: TDateTime);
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

procedure TfrmPhoneTablet.GetAssetHistory(const aAssetID: integer);
begin
  qryAssetHistory.Close;
  qryAssetHistory.ParamByName('AssetID').AsInteger := aAssetID;
  qryAssetHistory.Open();
end;

procedure TfrmPhoneTablet.OpenLookups;
begin
  dmAssets.qryStatus.Close;
  dmAssets.qryStatus.Open();

  dmAssets.qryLocations.Close;
  dmAssets.qryLocations.Open();

  dmAssets.qryPhoneTabletTypes.Close;
  dmAssets.qryPhoneTabletTypes.Open();

  dmAssets.qryEmployees.Close;
  dmAssets.qryEmployees.Open();
end;

procedure TfrmPhoneTablet.tvAssetsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPhoneTablet.ValidateMacAddress(const aMacAddress: String);
begin
  if not(dmAssets.ValidateMacAddress(aMacAddress)) then
  begin
    MessageDlg('MAC Address must be format;'+#13+#10+'00-00-00-00-00-00 or 00:00:00:00:00:00', mtInformation, [mbOK], 0);
    edtMACAddress.SetFocus;
  end;
end;

end.
