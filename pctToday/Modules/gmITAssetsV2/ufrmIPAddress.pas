unit ufrmIPAddress;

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
  cxCheckBox;

type
  TfrmIPAddress = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    cxImageList: TcxImageList;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datIPAddressList: TFDQuery;
    dsIPAddressList: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label17: TLabel;
    edtDescriptionID: TcxDBLookupComboBox;
    edtIPStart: TcxDBTextEdit;
    edtIPEnd: TcxDBTextEdit;
    edtIPOld: TcxDBTextEdit;
    edtServiceCode: TcxDBTextEdit;
    edtDNS: TcxDBTextEdit;
    edtServiceTag: TcxDBTextEdit;
    edtSYSTEM: TcxDBTextEdit;
    edtSwitch: TcxDBCurrencyEdit;
    edtPort: TcxDBCurrencyEdit;
    edtPatch: TcxDBTextEdit;
    edtMIB: TcxDBTextEdit;
    edtPCTNSVer: TcxDBTextEdit;
    gbPrint: TGroupBox;
    Label18: TLabel;
    Label19: TLabel;
    edtPRNSRV1: TcxDBTextEdit;
    edtPRNSRV2: TcxDBTextEdit;
    gbAPC: TGroupBox;
    Label15: TLabel;
    Label16: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Bevel1: TBevel;
    edtAPC: TcxDBTextEdit;
    edtAPCTime1: TcxDBCurrencyEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    edtAPCList2: TcxDBTextEdit;
    edtAPCTime2: TcxDBCurrencyEdit;
    cxDBCheckBox2: TcxDBCheckBox;
    edtNotes: TcxDBMemo;
    qryDupIP: TFDQuery;
    qryDupMAC: TFDQuery;
    qryIPListInfo: TFDQuery;
    dsIPListInfo: TDataSource;
    pnlDupIP: TJvCaptionPanel;
    Label22: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label23: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label24: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label25: TLabel;
    Label26: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    pmCheckStartIP: TPopupMenu;
    Bevel2: TBevel;
    pmCheckEndIP: TPopupMenu;
    CheckIPAddress1: TMenuItem;
    CheckIPAddress2: TMenuItem;
    edtUserName: TcxDBTextEdit;
    Label27: TLabel;
    acDelete: TAction;
    delIPList: TFDCommand;
    edtMACAddress: TcxDBTextEdit;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pnlDupIPButtonClick(Sender: TObject; Button: TJvCapBtnStyle);
    procedure CheckIPAddress1Click(Sender: TObject);
    procedure CheckIPAddress2Click(Sender: TObject);
    procedure acDeleteExecute(Sender: TObject);
  private
    { Private declarations }
    FID: integer;
    procedure SetID(const Value: integer);
    procedure OpenLookups;
    procedure GetIPList(const aID: integer);
    function DupIPAddress(const aID : integer; const aIPAddress: String): boolean;
    function DupMACAddress(const aID : integer; const aMACAddress: String): boolean;
    function RemoveSpecialChars(const str: string): string;
    function FormatMACAddress(const aMACAddress: String): string;
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmIPAddress: TfrmIPAddress;

implementation

{$R *.dfm}

uses udmAssets;

procedure TfrmIPAddress.acCancelExecute(Sender: TObject);
begin
  datIPAddressList.Cancel;
  if FID <> 0 then
    GetIPList(FID)
  else
    Close;
end;

procedure TfrmIPAddress.acDeleteExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to Delete this?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    delIPList.ParamByName('ID').AsInteger := FID;
    delIPList.Execute();
    Close;
  end;
end;

procedure TfrmIPAddress.acNewExecute(Sender: TObject);
begin
  if datIPAddressList.State in [dsEdit, dsInsert] then datIPAddressList.Post;
  datIPAddressList.Insert;
  edtDescriptionID.SetFocus;
end;

procedure TfrmIPAddress.acSaveExecute(Sender: TObject);
begin
  if datIPAddressList.State in [dsEdit, dsInsert] then datIPAddressList.Post;
end;

procedure TfrmIPAddress.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datIPAddressList.Active and (datIPAddressList.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
  acDelete.Enabled := not(acSave.Enabled);
end;

procedure TfrmIPAddress.CheckIPAddress1Click(Sender: TObject);
begin
  qryIPListInfo.Close;
  qryIPListInfo.ParamByName('IPAddress').AsString := edtIPStart.Text;
  qryIPListInfo.Open();
  if qryIPListInfo.RecordCount = 0 then
  begin
    MessageDlg('IP Address is not in use.', mtInformation, [mbOK], 0);
    qryIPListInfo.Close;
  end
  else
  begin
    pnlDupIP.Visible := True;
  end;
end;

procedure TfrmIPAddress.CheckIPAddress2Click(Sender: TObject);
begin
  qryIPListInfo.Close;
  qryIPListInfo.ParamByName('IPAddress').AsString := edtIPEnd.Text;
  qryIPListInfo.Open();
  if qryIPListInfo.RecordCount = 0 then
  begin
    MessageDlg('IP Address is not in use.', mtInformation, [mbOK], 0);
    qryIPListInfo.Close;
  end
  else
  begin
    pnlDupIP.Visible := True;
  end;
end;

function TfrmIPAddress.DupIPAddress(const aID: integer;
  const aIPAddress: String): boolean;
begin
  qryDupIP.Close;
  qryDupIP.ParamByName('ID').AsInteger := aID;
  qryDupIP.ParamByName('IPAddress').AsString := aIPAddress;
  qryDupIP.Open();
  Result := qryDupIP.FieldByName('IPAddressFound').AsInteger = 1;
  qryDupIP.Close;
end;

function TfrmIPAddress.DupMACAddress(const aID: integer;
  const aMACAddress: String): boolean;
begin
  qryDupMAC.Close;
  qryDupMAC.ParamByName('ID').AsInteger := aID;
  qryDupMAC.ParamByName('MACAddress').AsString := aMACAddress;
  qryDupMAC.Open();
  Result := qryDupMAC.FieldByName('MACAddressFound').AsInteger = 1;
  qryDupMAC.Close;
end;

function TfrmIPAddress.FormatMACAddress(const aMACAddress: String): string;
begin
  Result := Copy(aMACAddress,1,2)+'-';
  Result := Result+Copy(aMACAddress,3,2)+'-';
  Result := Result+Copy(aMACAddress,5,2)+'-';
  Result := Result+Copy(aMACAddress,7,2)+'-';
  Result := Result+Copy(aMACAddress,9,2)+'-';
  Result := Result+Copy(aMACAddress,11,2);
end;

procedure TfrmIPAddress.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datIPAddressList.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datIPAddressList.State in [dsEdit, dsInsert] then datIPAddressList.Post;
    end
    else
    begin
      datIPAddressList.Cancel;
    end;
  end;
end;

procedure TfrmIPAddress.FormShow(Sender: TObject);
begin
  OpenLookups;
  GetIPList(FID);
end;

procedure TfrmIPAddress.GetIPList(const aID: integer);
begin
  datIPAddressList.Close;
  datIPAddressList.ParamByName('ID').AsInteger := aID;
  datIPAddressList.Open();

  if datIPAddressList.RecordCount = 0 then datIPAddressList.Insert;
  edtDescriptionID.SetFocus;
end;

procedure TfrmIPAddress.OpenLookups;
begin
  dmAssets.qryIPDescription.Close;
  dmAssets.qryIPDescription.Open();
end;

procedure TfrmIPAddress.pnlDupIPButtonClick(Sender: TObject;
  Button: TJvCapBtnStyle);
begin
  if Button = capClose then
  begin
    pnlDupIP.Visible := False;
    qryIPListInfo.Close;
  end;
end;

function TfrmIPAddress.RemoveSpecialChars(const str: string): string;
const
  InvalidChars : set of char =
    [' ',',','.','/','!','@','#','$','%','^','&','*','''','"',';','-','_','(',')',':','|','[',']'];
var
  i, Count: Integer;
begin
  SetLength(Result, Length(str));
  Count := 0;
  for i := 1 to Length(str) do
    if not (str[i] in InvalidChars) then
    begin
      inc(Count);
      Result[Count] := str[i];
    end;
  SetLength(Result, Count);
end;

procedure TfrmIPAddress.SetID(const Value: integer);
begin
  FID := Value;
end;

end.
