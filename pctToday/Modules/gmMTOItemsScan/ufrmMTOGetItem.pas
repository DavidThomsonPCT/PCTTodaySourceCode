unit ufrmMTOGetItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxTextEdit, Vcl.StdCtrls, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCurrencyEdit, Winapi.MMSystem,
  System.UITypes, dxUIAClasses;

type
  TfrmMTOGetItem = class(TForm)
    qryItemInfo: TFDQuery;
    dsItemInfo: TDataSource;
    pnltemInfo: TJvCaptionPanel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label1: TLabel;
    edtPartNum: TcxDBTextEdit;
    edtQty: TcxDBTextEdit;
    edtUOM: TcxDBTextEdit;
    edtManuf: TcxDBTextEdit;
    edtWONum: TcxDBTextEdit;
    edtRoomCabNo: TcxDBTextEdit;
    edtQuantityReceiced: TcxDBTextEdit;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    edtPartDescription: TcxDBTextEdit;
    datLocation: TFDQuery;
    dsLocation: TDataSource;
    pnlLocationScan: TJvCaptionPanel;
    Label20: TLabel;
    Label21: TLabel;
    Label28: TLabel;
    edtGetQty: TcxDBCurrencyEdit;
    edtGetComments: TcxDBTextEdit;
    edtLocationCode: TcxDBTextEdit;
    cmdUpdateLocations: TFDCommand;
    Label3: TLabel;
    edtMTOID: TcxDBTextEdit;
    Label2: TLabel;
    edtItemLocationCode: TcxDBTextEdit;
    edtLocationQty: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure datLocationAfterPost(DataSet: TDataSet);
    procedure edtGetQtyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtGetCommentsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtGetQtyEnter(Sender: TObject);
  private
    FItemID, FMaxQty: integer;
    FLocationCode: string;
    FUserID: string;
    procedure ShowItemInfo(const aItemID: integer);
    procedure ShowLocationInfo(const aItemID: integer; aLocationCode: String);
    { Private declarations }
  public
    { Public declarations }
    property ItemID: integer read FItemID write FItemID;
    property LocationCode: string read FLocationCode write FLocationCode;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmMTOGetItem: TfrmMTOGetItem;

implementation

{$R *.dfm}

uses udmMTOItemScan;

procedure TfrmMTOGetItem.datLocationAfterPost(DataSet: TDataSet);
begin
  cmdUpdateLocations.ParamByName('LocationCode').AsString := DataSet.FieldByName('LocationCode').AsString;
  cmdUpdateLocations.ParamByName('ItemID').AsInteger := DataSet.FieldByName('ItemID').AsInteger;
  cmdUpdateLocations.ParamByName('Qty').AsInteger := DataSet.FieldByName('Qty').AsInteger * -1;
  cmdUpdateLocations.ParamByName('UserID').AsString := FUserID;
  cmdUpdateLocations.ParamByName('Comments').AsString := DataSet.FieldByName('Comments').AsString;
  cmdUpdateLocations.Execute();
end;

procedure TfrmMTOGetItem.edtGetCommentsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    datLocation.Cancel;
    edtLocationCode.SetFocus;
  end;
  {$endregion}

  {$region 'Enter Comment'}
  if (Key = VK_RETURN) then
  begin
    if (Round(edtGetQty.Value) = 0) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Please enter a Qty.', mtError, [mbOK], 0);
      edtGetQty.SetFocus;
    end
    else
    begin
      if datLocation.State in [dsEdit, dsInsert] then datLocation.Post;
      Close;
    end;
  end;
  {$endregion}
end;

procedure TfrmMTOGetItem.edtGetQtyEnter(Sender: TObject);
begin
  datLocation.Edit;
end;

procedure TfrmMTOGetItem.edtGetQtyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    datLocation.Cancel;
    edtLocationCode.SetFocus;
    exit;
  end;
  {$endregion}

  {$region 'Enter Qty'}
  if (Key = VK_RETURN) or (Key = VK_TAB) then
  begin
    if (Round(edtGetQty.Value) = 0) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Please enter a Qty.', mtError, [mbOK], 0);
      edtGetQty.SetFocus;
    end
    else
    if (Round(edtGetQty.Value) > FMaxQty) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Please enter a Qty greater than Received Qty', mtError, [mbOK], 0);
      edtGetQty.SetFocus;
    end
    else
    begin
      if datLocation.State in [dsEdit, dsInsert] then datLocation.Post;
      Close;
    end;
  end;
  {$endregion}
end;

procedure TfrmMTOGetItem.FormShow(Sender: TObject);
begin
  ShowItemInfo(FItemID);
  ShowLocationInfo(FItemID, FLocationCode);
end;

procedure TfrmMTOGetItem.ShowItemInfo(const aItemID: integer);
begin
  qryItemInfo.Close;
  qryItemInfo.ParamByName('Barcode').AsInteger := aItemID;
  qryItemInfo.Open();
  pnltemInfo.Caption := 'Item Info - Job# '+qryItemInfo.FieldByName('JobNumPart').AsString;
  FMaxQty := qryItemInfo.FieldByName('LocationQty').AsInteger;
end;

procedure TfrmMTOGetItem.ShowLocationInfo(const aItemID: integer;
  aLocationCode: String);
begin
  datLocation.Close;
  datLocation.ParamByName('Barcode').AsInteger := aItemID;
  datLocation.ParamByName('Locationcode').AsString := aLocationCode;
  datLocation.Open();
end;

end.
