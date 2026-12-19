unit ufrmLicense;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, cxCalendar,
  System.DateUtils, cxCurrencyEdit, cxHyperLinkEdit, Vcl.ComCtrls,
  Winapi.ShlObj, cxShellCommon, cxListView, cxShellListView, dxCore, cxDateUtils,
  dxUIAClasses;

type
  TfrmLicense = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label9: TLabel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datLicense: TFDQuery;
    dsLicense: TDataSource;
    edtProductKey: TcxDBTextEdit;
    edtNotes: TcxDBMemo;
    edtStatus: TcxDBLookupComboBox;
    datEmployeeAssets: TFDQuery;
    dsEmployeeAssets: TDataSource;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    btnAssetID: TButton;
    edtAssetID: TcxDBTextEdit;
    edtAssetUser: TcxDBLookupComboBox;
    btnClearUserAsset: TButton;
    Label5: TLabel;
    edtPurchaseDate: TcxDBDateEdit;
    Label6: TLabel;
    edtAge: TcxTextEdit;
    Label7: TLabel;
    Label11: TLabel;
    edtPurchasePrice: TcxDBCurrencyEdit;
    edtPurchaseBy: TcxDBLookupComboBox;
    qryCompany: TFDQuery;
    dsCompany: TDataSource;
    qryProduct: TFDQuery;
    dsProduct: TDataSource;
    edtCompany: TcxDBLookupComboBox;
    edtProduct: TcxDBLookupComboBox;
    Label8: TLabel;
    edtPurchaseTerm: TcxDBCurrencyEdit;
    edtWebSite: TcxDBHyperLinkEdit;
    Label10: TLabel;
    qryLicenseDocsPath: TFDQuery;
    pnlLicenseDocs: TJvCaptionPanel;
    btnLicenseDocs: TButton;
    Label12: TLabel;
    cxShellListView1: TcxShellListView;
    pnlDummyListView: TPanel;
    edtRenewal: TcxDateEdit;
    Label13: TLabel;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datLicenseNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAssetIDClick(Sender: TObject);
    procedure datLicenseAfterOpen(DataSet: TDataSet);
    procedure btnClearUserAssetClick(Sender: TObject);
    procedure datEmployeeAssetsAfterOpen(DataSet: TDataSet);
    procedure datEmployeeAssetsNewRecord(DataSet: TDataSet);
    procedure datEmployeeAssetsBeforePost(DataSet: TDataSet);
    procedure btnLicenseDocsClick(Sender: TObject);
  private
    { Private declarations }
    FID: integer;
    LicenseDocsPath : String;
    procedure SetID(const Value: integer);
    procedure OpenLookups;
    procedure GetAge(const aThen: TDateTime);
    function GetLicenseDocsPath(): String;
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmLicense: TfrmLicense;

implementation

{$R *.dfm}

uses udmAssets;

procedure TfrmLicense.acCancelExecute(Sender: TObject);
begin
  datLicense.Cancel;
  datEmployeeAssets.Cancel;
end;

procedure TfrmLicense.acNewExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datLicense.State in [dsEdit, dsInsert] then datLicense.Post;
  datLicense.Insert;
  edtCompany.SetFocus;
end;

procedure TfrmLicense.acSaveExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datLicense.State in [dsEdit, dsInsert] then datLicense.Post;
end;

procedure TfrmLicense.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datLicense.Active and (datLicense.State in [dsEdit, dsInsert]) or
    (datEmployeeAssets.Active and (datEmployeeAssets.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmLicense.btnAssetIDClick(Sender: TObject);
begin
  if not(datLicense.State in [dsEdit, dsinsert]) then datLicense.Edit;
  datLicense.FieldByName('AssetID').AsInteger := dmAssets.GetAssetID('Software');
end;

procedure TfrmLicense.btnClearUserAssetClick(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  begin
    datEmployeeAssets.Delete;
  end;
end;

procedure TfrmLicense.btnLicenseDocsClick(Sender: TObject);
var
  LicensePath: String;
begin
  LicensePath := LicenseDocsPath + '\'+IntToStr(datLicense.FieldByName('AssetID').AsInteger);
  if not(DirectoryExists(LicensePath)) then
  begin
    ForceDirectories(LicensePath);
    cxShellListView1.Visible := True;
    cxShellListView1.Enabled := True;
    pnlDummyListView.Visible := False;
    cxShellListView1.Root.BrowseFolder := bfCustomPath;
    cxShellListView1.Root.CustomPath := LicensePath;
    cxShellListView1.InnerListView.Column[0].Width := 250;
    cxShellListView1.InnerListView.Column[1].Width := 70;
    cxShellListView1.InnerListView.Column[2].Width := 200;
    cxShellListView1.InnerListView.Column[3].Width := 135;
  end;
end;

procedure TfrmLicense.datLicenseAfterOpen(DataSet: TDataSet);
var
  LicensePath: String;
begin
  LicensePath := LicenseDocsPath + '\'+IntToStr(DataSet.FieldByName('AssetID').AsInteger);
  if DirectoryExists(LicensePath) then
  begin
    cxShellListView1.Visible := True;
    cxShellListView1.Enabled := True;
    pnlDummyListView.Visible := False;
    cxShellListView1.Root.BrowseFolder := bfCustomPath;
    cxShellListView1.Root.CustomPath := LicensePath;
    cxShellListView1.InnerListView.Column[0].Width := 250;
    cxShellListView1.InnerListView.Column[1].Width := 70;
    cxShellListView1.InnerListView.Column[2].Width := 200;
    cxShellListView1.InnerListView.Column[3].Width := 135;
    btnLicenseDocs.Enabled := False;
  end
  else
  begin
    cxShellListView1.Enabled := False;
    btnLicenseDocs.Enabled := True;
  end;

  if not(DataSet.FieldByName('AssetID').IsNull) then
  begin
    datEmployeeAssets.Close;
    datEmployeeAssets.ParamByName('AssetID').AsInteger := DataSet.FieldByName('AssetID').AsInteger;
    datEmployeeAssets.Open();
  end;

  btnAssetID.Enabled := DataSet.FieldByName('AssetID').IsNull;
  edtAssetUser.Enabled := not(DataSet.FieldByName('AssetID').IsNull);

  if not(DataSet.FieldByName('PurchaseDate').IsNull) then
    GetAge(DataSet.FieldByName('PurchaseDate').AsDateTime);

  if not(DataSet.FieldByName('PurchaseDate').IsNull) and not(DataSet.FieldByName('PurchaseTerm').IsNull) then
  begin
    edtRenewal.Date :=
      IncMonth(DataSet.FieldByName('PurchaseDate').AsDateTime,DataSet.FieldByName('PurchaseTerm').AsInteger);
  end;
end;

procedure TfrmLicense.datLicenseNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LicenseStatusID').AsInteger := 1;
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmLicense.datEmployeeAssetsAfterOpen(DataSet: TDataSet);
begin
  btnClearUserAsset.Enabled := DataSet.RecordCount = 1;
end;

procedure TfrmLicense.datEmployeeAssetsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

procedure TfrmLicense.datEmployeeAssetsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := datLicense.FieldByName('AssetID').AsInteger;
end;

procedure TfrmLicense.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datLicense.State in [dsEdit, dsInsert]) or
      (datEmployeeAssets.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datLicense.State in [dsEdit, dsInsert] then datLicense.Post;
      if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
    end
    else
    begin
      datLicense.Cancel;
      datEmployeeAssets.Post;
    end;
  end;
end;

procedure TfrmLicense.FormShow(Sender: TObject);
begin
  OpenLookups;

  LicenseDocsPath := GetLicenseDocsPath();

  datLicense.Close;
  datLicense.ParamByName('ID').AsInteger := FID;
  datLicense.Open();
end;

procedure TfrmLicense.GetAge(const aThen: TDateTime);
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

function TfrmLicense.GetLicenseDocsPath: String;
begin
  Result := '';
  qryLicenseDocsPath.Close;
  qryLicenseDocsPath.Open();
  if qryLicenseDocsPath.RecordCount = 1 then
    Result := qryLicenseDocsPath.FieldByName('Value').AsString;
  qryLicenseDocsPath.Close;
end;

procedure TfrmLicense.OpenLookups;
begin
  dmAssets.qryLicenseStatus.Close;
  dmAssets.qryLicenseStatus.Open();

  dmAssets.qryEmployees.Close;
  dmAssets.qryEmployees.Open();

  dmAssets.qryActiveUsers.Close;
  dmAssets.qryActiveUsers.Open();

  qryCompany.Close;
  qryCompany.Open();

  qryProduct.Close;
  qryProduct.Open();
end;

procedure TfrmLicense.SetID(const Value: integer);
begin
  FID := Value;
end;

end.
