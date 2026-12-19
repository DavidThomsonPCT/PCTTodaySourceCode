unit ufrmPrinter;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, cxCurrencyEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxCalendar, dxUIAClasses;

type
  TfrmPrinter = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label9: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datPrinter: TFDQuery;
    dsPrinter: TDataSource;
    edtStatus: TcxDBLookupComboBox;
    Label4: TLabel;
    edtMake: TcxDBTextEdit;
    edtModel: TcxDBTextEdit;
    edtSerialNumber: TcxDBTextEdit;
    edtInterface: TcxDBTextEdit;
    edtLocation: TcxDBLookupComboBox;
    edtLocationOther: TcxDBTextEdit;
    edtNotes: TcxDBMemo;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    btnAssetID: TButton;
    edtAssetID: TcxDBTextEdit;
    edtAssetUser: TcxDBLookupComboBox;
    btnClearUserAsset: TButton;
    datEmployeeAssets: TFDQuery;
    dsEmployeeAssets: TDataSource;
    Label6: TLabel;
    edtMACAddress: TcxDBTextEdit;
    Label7: TLabel;
    edtServiceTag: TcxDBTextEdit;
    Label17: TLabel;
    edtIPAddress: TcxDBTextEdit;
    Label11: TLabel;
    edtSwitchNumber: TcxDBCurrencyEdit;
    Label18: TLabel;
    edtSwitchPort: TcxDBCurrencyEdit;
    pnkInk: TJvCaptionPanel;
    datInk: TFDQuery;
    dsInk: TDataSource;
    tvInk: TcxGridDBTableView;
    lvInk: TcxGridLevel;
    grdInk: TcxGrid;
    tvInkID: TcxGridDBColumn;
    tvInkPrinterID: TcxGridDBColumn;
    tvInkDescription: TcxGridDBColumn;
    tvInkReceivedDate: TcxGridDBColumn;
    tvInkStorage: TcxGridDBColumn;
    tvInkUsedDate: TcxGridDBColumn;
    tvInkLoggedBy: TcxGridDBColumn;
    tvInkLoggedDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAssetIDClick(Sender: TObject);
    procedure datPrinterNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datPrinterAfterOpen(DataSet: TDataSet);
    procedure btnClearUserAssetClick(Sender: TObject);
    procedure datEmployeeAssetsAfterOpen(DataSet: TDataSet);
    procedure datEmployeeAssetsNewRecord(DataSet: TDataSet);
    procedure datEmployeeAssetsBeforePost(DataSet: TDataSet);
    procedure edtMACAddressExit(Sender: TObject);
    procedure edtMACAddressKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure datInkNewRecord(DataSet: TDataSet);
  private
    FID: integer;
    FUserID: String;
    procedure SetID(const Value: integer);
    { Private declarations }
    procedure OpenLookups;
    procedure ValidateMacAddress(const aMacAddress: String);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmPrinter: TfrmPrinter;

implementation

{$R *.dfm}

uses udmAssets;

{ TfrmPrinter }

procedure TfrmPrinter.acCancelExecute(Sender: TObject);
begin
  datEmployeeAssets.Cancel;
  datPrinter.Cancel;
  datInk.Cancel;
end;

procedure TfrmPrinter.acNewExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datPrinter.State in [dsEdit, dsInsert] then datPrinter.Post;
  if datInk.State in [dsEdit, dsInsert] then datInk.Post;
  datPrinter.Insert;
  edtMake.SetFocus;
end;

procedure TfrmPrinter.acSaveExecute(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  if datPrinter.State in [dsEdit, dsInsert] then datPrinter.Post;
  if datInk.State in [dsEdit, dsInsert] then datInk.Post;
end;

procedure TfrmPrinter.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
   acSave.Enabled :=
    datPrinter.Active and (datPrinter.State in [dsEdit, dsInsert]) or
    (datEmployeeAssets.Active and (datEmployeeAssets.State in [dsEdit, dsInsert])) or
     (datInk.Active and (datInk.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPrinter.btnAssetIDClick(Sender: TObject);
begin
  if not(datPrinter.State in [dsEdit, dsinsert]) then datPrinter.Edit;
  datPrinter.FieldByName('AssetID').AsInteger := dmAssets.GetAssetID('Printer');
end;

procedure TfrmPrinter.btnClearUserAssetClick(Sender: TObject);
begin
  if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
  begin
    datEmployeeAssets.Delete;
  end;
end;

procedure TfrmPrinter.datInkNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('PrinterID').AsInteger := datPrinter.FieldByName('ID').AsInteger;
end;

procedure TfrmPrinter.datPrinterAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('AssetID').IsNull) then
  begin
    datEmployeeAssets.Close;
    datEmployeeAssets.ParamByName('AssetID').AsInteger := DataSet.FieldByName('AssetID').AsInteger;
    datEmployeeAssets.Open();
  end;
  btnAssetID.Enabled := DataSet.FieldByName('AssetID').IsNull;
  edtAssetUser.Enabled := not(DataSet.FieldByName('AssetID').IsNull);

  if (DataSet.FieldByName('ID').IsNull) or (DataSet.FieldByName('ID').AsInteger = 0) then
  begin
    datInk.Close;
  end
  else
  begin
    datInk.Close;
    datInk.ParamByName('PrinterID').AsInteger := DataSet.FieldByName('ID').AsInteger;
    datInk.Open();
  end
end;

procedure TfrmPrinter.datPrinterNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('StatusID').AsInteger := 3;
  DataSet.FieldByName('CreatedBy').AsString := GetEnvironmentVariable('UserName');
  DataSet.FieldByName('CreatedDate').AsDateTime := Now;
end;

procedure TfrmPrinter.datEmployeeAssetsAfterOpen(DataSet: TDataSet);
begin
  btnClearUserAsset.Enabled := DataSet.RecordCount = 1;
end;

procedure TfrmPrinter.datEmployeeAssetsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

procedure TfrmPrinter.datEmployeeAssetsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AssetID').AsInteger := datPrinter.FieldByName('AssetID').AsInteger;
end;

procedure TfrmPrinter.edtMACAddressExit(Sender: TObject);
begin
  if (Length(edtMACAddress.Text) > 0) then
  begin
    ValidateMacAddress(edtMACAddress.Text);
  end;
end;

procedure TfrmPrinter.edtMACAddressKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtMACAddress.Text) > 0) then
  begin
    ValidateMacAddress(edtMACAddress.Text);
  end;
end;

procedure TfrmPrinter.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datPrinter.State in [dsEdit, dsInsert]) or
      (datEmployeeAssets.State in [dsEdit, dsInsert]) or
       (datInk.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datPrinter.State in [dsEdit, dsInsert] then datPrinter.Post;
      if datEmployeeAssets.State in [dsEdit, dsInsert] then datEmployeeAssets.Post;
      if datInk.State in [dsEdit, dsInsert] then datInk.Post;
    end
    else
    begin
      datPrinter.Cancel;
      datEmployeeAssets.Cancel;
      datInk.Cancel;
    end;
  end;
end;

procedure TfrmPrinter.FormShow(Sender: TObject);
begin
  OpenLookups;
  datPrinter.Close;
  datPrinter.ParamByName('ID').AsInteger := FID;
  datPrinter.Open();
end;

procedure TfrmPrinter.OpenLookups;
begin
  dmAssets.qryStatus.Close;
  dmAssets.qryStatus.Open();

  dmAssets.qryLocations.Close;
  dmAssets.qryLocations.Open();

  dmAssets.qryEmployees.Close;
  dmAssets.qryEmployees.Open();
end;

procedure TfrmPrinter.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmPrinter.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmPrinter.ValidateMacAddress(const aMacAddress: String);
begin
  if not(dmAssets.ValidateMacAddress(aMacAddress)) then
  begin
    MessageDlg('MAC Address must be format;'+#13+#10+'00-00-00-00-00-00 or 00:00:00:00:00:00', mtInformation, [mbOK], 0);
    edtMACAddress.SetFocus;
  end;
end;

end.
