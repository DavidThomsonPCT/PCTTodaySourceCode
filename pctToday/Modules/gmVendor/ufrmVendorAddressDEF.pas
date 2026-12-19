unit ufrmVendorAddressDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  Data.DB, Data.Win.ADODB, System.Actions, Vcl.ActnList, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxHyperLinkEdit, cxTextEdit,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, dxUIAClasses, System.StrUtils;

type
  TfrmVendorAddressDEF = class(TForm)
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datAddress: TADODataSet;
    dsAddress: TDataSource;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlVendorAddress: TJvCaptionPanel;
    Label2: TLabel;
    edtStreetNumber: TcxDBTextEdit;
    Label3: TLabel;
    edtStreetName: TcxDBTextEdit;
    Label4: TLabel;
    edtSuitePOBox: TcxDBTextEdit;
    Label5: TLabel;
    Label6: TLabel;
    edtState: TcxDBTextEdit;
    Label7: TLabel;
    edtZip: TcxDBTextEdit;
    Label8: TLabel;
    edtWebSite: TcxDBHyperLinkEdit;
    Label10: TLabel;
    edtMainPhone: TcxDBTextEdit;
    Label15: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    Label16: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    ToolButton2: TToolButton;
    edtLocationName: TcxDBTextEdit;
    Label1: TLabel;
    cbCity: TcxDBLookupComboBox;
    edtCity: TcxDBTextEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datAddressNewRecord(DataSet: TDataSet);
    procedure edtStateExit(Sender: TObject);
    procedure datAddressAfterOpen(DataSet: TDataSet);
  private
    FVendorID: integer;
    FUserID: string;
    FAddressID: integer;
    { Private declarations }
  public
    { Public declarations }
    property AddressID: integer read FAddressID write FAddressID;
    property VendorID: integer read FVendorID write FVendorID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmVendorAddressDEF: TfrmVendorAddressDEF;

implementation

{$R *.dfm}

uses udmVendor;

procedure TfrmVendorAddressDEF.acCancelExecute(Sender: TObject);
begin
  datAddress.Cancel;
end;

procedure TfrmVendorAddressDEF.acNewExecute(Sender: TObject);
begin
  if datAddress.State in [dsEdit, dsInsert] then datAddress.Post;
  edtLocationName.SetFocus;
end;

procedure TfrmVendorAddressDEF.acSaveExecute(Sender: TObject);
begin
  if datAddress.State in [dsEdit, dsInsert] then datAddress.Post;
end;

procedure TfrmVendorAddressDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datAddress.Active and (datAddress.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmVendorAddressDEF.datAddressAfterOpen(DataSet: TDataSet);
begin
  cbCity.Visible  := ContainsText(DataSet.FieldByName('City').AsString,'CA');
  cbCity.Enabled  := ContainsText(DataSet.FieldByName('City').AsString,'CA');
  edtCity.Visible := not(ContainsText(DataSet.FieldByName('City').AsString,'CA'));
  edtCity.Enabled := not(ContainsText(DataSet.FieldByName('City').AsString,'CA'));
end;

procedure TfrmVendorAddressDEF.datAddressNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('VendorID').AsInteger := FVendorID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmVendorAddressDEF.edtStateExit(Sender: TObject);
begin
  cbCity.Visible := ContainsText(edtState.Text,'CA');
  cbCity.Enabled := ContainsText(edtState.Text,'CA');
  edtCity.Visible := not(ContainsText(edtState.Text,'CA'));
  edtCity.Enabled := not(ContainsText(edtState.Text,'CA'));
end;

procedure TfrmVendorAddressDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datAddress.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datAddress.Post
    else
      datAddress.Cancel;
  end;
end;

procedure TfrmVendorAddressDEF.FormShow(Sender: TObject);
begin
  qryCities.Close;
  qryCities.Open;

  datAddress.Close;
  datAddress.Parameters.ParamByName('ID').Value := FAddressID;
  datAddress.Open;
end;

end.
