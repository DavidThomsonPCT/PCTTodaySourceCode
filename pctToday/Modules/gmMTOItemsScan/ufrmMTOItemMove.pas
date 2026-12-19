unit ufrmMTOItemMove;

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
  TfrmMTOItemMove = class(TForm)
    qryItemInfo: TFDQuery;
    dsItemInfo: TDataSource;
    pnlItemMove: TJvCaptionPanel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label37: TLabel;
    edtFromLocationCode: TcxDBTextEdit;
    edtMoveQty: TcxCurrencyEdit;
    edtLocationTo: TcxTextEdit;
    qryLocationExists: TFDQuery;
    cmdMoveItem: TFDCommand;
    edtMoveComment: TcxTextEdit;
    pnltemInfo: TJvCaptionPanel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    edtPartNum: TcxDBTextEdit;
    edtQty: TcxDBTextEdit;
    edtUOM: TcxDBTextEdit;
    edtManuf: TcxDBTextEdit;
    edtWONum: TcxDBTextEdit;
    edtRoomCabNo: TcxDBTextEdit;
    edtQuantityReceiced: TcxDBTextEdit;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    edtPartDescription: TcxDBTextEdit;
    edtMTOID: TcxDBTextEdit;
    Label2: TLabel;
    edtItemLocationCode: TcxDBTextEdit;
    edtLocationQty: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtLocationToKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtMoveQtyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtMoveCommentsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FItemID, FMaxQty: integer;
    FLocationCode: string;
    FUserID: string;
    procedure ShowItemInfo(const aItemID: integer);
    function LocationExists(const aLocationCode: String): boolean;
    procedure MoveItem;
    { Private declarations }
  public
    { Public declarations }
    property ItemID: integer read FItemID write FItemID;
    property LocationCode: string read FLocationCode write FLocationCode;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmMTOItemMove: TfrmMTOItemMove;

implementation

{$R *.dfm}

uses udmMTOItemScan;

procedure TfrmMTOItemMove.edtLocationToKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    Close;
  end
  else
  {$endregion}
  begin
    if (Key = VK_RETURN) or (key = VK_TAB) then
    begin
      {$region 'Invalid Location'}
      if (dmMTOItemScan.IsNumeric(edtLocationTo.Text)) or (Length(edtLocationTo.Text) = 0) then
      begin
        PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
        MessageDlg('Location not valid.', mtError, [mbOK], 0);
        exit;
      end
      else
      if edtFromLocationCode.Text = edtLocationTo.Text then
      begin
        PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
        MessageDlg('Cannot move to Same Location.', mtError, [mbOK], 0);
        exit;
      end
      else
      if not(LocationExists(edtLocationTo.Text)) then
      begin
        PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
        if (MessageDlg('Location does not exist.'+#13+#10+'Continue?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
        begin
          edtMoveQty.SetFocus;
        end;
      end;
      {$endregion}
      begin
        edtMoveQty.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmMTOItemMove.edtMoveCommentsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    edtLocationTo.SetFocus;
  end;
  {$endregion}

  if (Key = VK_RETURN) then
  begin
    if (Round(edtMoveQty.Value) = 0) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Please enter a Qty.', mtError, [mbOK], 0);
      edtMoveQty.SetFocus;
    end
    else
    begin
      MoveItem;
      Close;
    end;
  end;
end;

procedure TfrmMTOItemMove.edtMoveQtyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {$region 'Cancel'}
  if KEY = VK_ESCAPE then
  begin
    edtLocationTo.SetFocus;
    exit;
  end;
  {$endregion}

  {$region 'Enter Qty'}
  if (Key = VK_RETURN) or (Key = VK_TAB) then
  begin
    if (Round(edtMoveQty.Value) = 0) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Please enter a Qty.', mtError, [mbOK], 0);
      edtMoveQty.SetFocus;
    end
    else
    if (Round(edtMoveQty.Value) > FMaxQty) then
    begin
      PlaySound('C:\Windows\Media\Windows Critical Stop.wav', 0, SND_ASYNC);
      MessageDlg('Cannot move more than is in Location.', mtError, [mbOK], 0);
      edtMoveQty.SetFocus;
    end
    else
    begin
      MoveItem;
      Close;
    end;
  end;
  {$endregion}
end;

procedure TfrmMTOItemMove.FormShow(Sender: TObject);
begin
  ShowItemInfo(FItemID);
  pnlItemMove.Caption := 'Move Item # '+IntToStr(FItemID)+' to Location';
end;

function TfrmMTOItemMove.LocationExists(const aLocationCode: String): boolean;
begin
  Result := False;
  qryLocationExists.Close;
  qryLocationExists.ParamByName('LocationCode').AsString := aLocationCode;
  qryLocationExists.Open();
  if qryLocationExists.RecordCount = 1 then
    Result := qryLocationExists.FieldByName('LocationExists').AsInteger = 1;
  qryLocationExists.Close;
end;

procedure TfrmMTOItemMove.MoveItem;
begin
  cmdMoveItem.ParamByName('LocationFrom').AsString := FLocationCode;
  cmdMoveItem.ParamByName('LocationTo').AsString := edtLocationTo.Text;
  cmdMoveItem.ParamByName('ItemID').AsInteger := FItemID;
  cmdMoveItem.ParamByName('Qty').AsInteger := Round(edtMoveQty.Value);
  cmdMoveItem.ParamByName('UserID').AsString := FUserID;
  cmdMoveItem.ParamByName('Comments').AsString := edtMoveComment.Text;
  cmdMoveItem.Execute();
end;

procedure TfrmMTOItemMove.ShowItemInfo(const aItemID: integer);
begin
  qryItemInfo.Close;
  qryItemInfo.ParamByName('Barcode').AsInteger := aItemID;
  qryItemInfo.Open();
  pnltemInfo.Caption := 'Item Info - Job# '+qryItemInfo.FieldByName('JobNumPart').AsString;
  FMaxQty := qryItemInfo.FieldByName('LocationQty').AsInteger;
end;

end.
