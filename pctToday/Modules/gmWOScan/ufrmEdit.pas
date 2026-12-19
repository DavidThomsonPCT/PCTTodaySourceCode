unit ufrmEdit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxCurrencyEdit, cxTextEdit, dxUIAClasses, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel;

type
  TfrmEdit = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label4: TLabel;
    edtBarCode: TcxTextEdit;
    Label5: TLabel;
    edtWONum: TcxTextEdit;
    Label6: TLabel;
    edtWOItemQty: TcxTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    lblMFGComplete: TLabel;
    Label8: TLabel;
    edtMfgNotes: TcxTextEdit;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    JvCaptionPanel3: TJvCaptionPanel;
    Label1: TLabel;
    edtLocationCode: TcxTextEdit;
    lblMessage: TLabel;
    lbCompletedQty: TLabel;
    edtCompletedQty: TcxCurrencyEdit;
    lbShippedQty: TLabel;
    edtShippedQty: TcxCurrencyEdit;
    btnClear: TButton;
    btnCancel: TButton;
    btnOK: TButton;
    Label2: TLabel;
    edtComments: TcxTextEdit;
    edtMFGDate: TcxTextEdit;
    Label3: TLabel;
    edtQADate: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edtCompletedQtyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCompletedQtyExit(Sender: TObject);
    procedure edtLocationCodeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtShippedQtyExit(Sender: TObject);
    procedure edtShippedQtyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnClearClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    FLocationCode: String;
    FWOQty: Integer;
    FFromCompleted: boolean;
    FShippedQty: Integer;
    FCompletedQty: Integer;
    FComments: String;
    FBarCode: integer;
    FWONum: integer;
    FMfgDate: String;
    FMfgNotes: String;
    FQADate: String;
    procedure SetLocationCode(const Value: String);
    procedure SetWOQty(const Value: Integer);
    procedure SetFromCompleted(const Value: boolean);
    procedure SetCompletedQty(const Value: Integer);
    procedure SetShippedQty(const Value: Integer);
    procedure SetComments(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property FromCompleted: boolean read FFromCompleted write SetFromCompleted;
    property LocationCode: String read FLocationCode write SetLocationCode;
    property CompletedQty: Integer read FCompletedQty write SetCompletedQty;
    property ShippedQty: Integer read FShippedQty write SetShippedQty;
    property WOQty: Integer read FWOQty write SetWOQty;
    property Comments: String read FComments write SetComments;
    property BarCode: integer read FBarCode write FBarCode;
    property WONum: integer read FWONum write FWONum;
    property MfgDate: String read FMfgDate write FMfgDate;
    property MfgNotes: String read FMfgNotes write FMfgNotes;
    property QADate: String read FQADate write FQADate;
  end;

var
  frmEdit: TfrmEdit;

implementation

{$R *.dfm}

{ TfrmEdit }

procedure TfrmEdit.btnCancelClick(Sender: TObject);
begin
  FLocationCode := '';
  FCompletedQty := 0;
  FShippedQty := 0;
  FComments := '';
  FMfgNotes := '';
  ModalResult := mrCancel;
end;

procedure TfrmEdit.btnClearClick(Sender: TObject);
begin
  edtLocationCode.Clear;
  edtCompletedQty.Value := 0;
  edtShippedQty.Value := 0;
  edtComments.Clear;
end;

procedure TfrmEdit.btnOKClick(Sender: TObject);
begin
  FLocationCode := edtLocationCode.Text;
  FCompletedQty := Round(edtCompletedQty.Value);
  FShippedQty := Round(edtShippedQty.Value);
  FComments := edtComments.Text;
  FMfgNotes := edtMfgNotes.Text;

  if edtCompletedQty.Value > FWOQty then
  begin
    lblMessage.Caption := 'More Scanned than Ordered';
    FCompletedQty := Round(edtCompletedQty.Value);
    edtCompletedQty.SetFocus;
  end;
  if edtShippedQty.Value > FWOQty then
  begin
    lblMessage.Caption := 'More Scanned than Ordered';
    FShippedQty := Round(edtShippedQty.Value);
//    edtShippedQty.SetFocus;
  end;
  ModalResult := mrOK;
end;

procedure TfrmEdit.Button1Click(Sender: TObject);
begin
  edtMfgNotes.Clear;
end;

procedure TfrmEdit.edtCompletedQtyExit(Sender: TObject);
begin
  if edtCompletedQty.Value > FWOQty then
  begin
    lblMessage.Caption := 'More Scanned than Ordered';
    edtCompletedQty.SetFocus;
  end;
end;

procedure TfrmEdit.edtCompletedQtyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if edtCompletedQty.Value > FWOQty then
    begin
      lblMessage.Caption := 'More Scanned than Ordered';
      FCompletedQty := Round(edtCompletedQty.Value);
    end
    else
    begin
      FCompletedQty := Round(edtCompletedQty.Value);
      FLocationCode := edtLocationCode.Text;
      FComments := edtComments.Text;
      ModalResult := mrOK;
    end;
  end;
end;

procedure TfrmEdit.edtLocationCodeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then edtCompletedQty.SetFocus;
end;

procedure TfrmEdit.edtShippedQtyExit(Sender: TObject);
begin
  if edtShippedQty.Value > FWOQty then
  begin
    lblMessage.Caption := 'More Scanned than Ordered';
    edtShippedQty.SetFocus;
  end
end;

procedure TfrmEdit.edtShippedQtyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if edtShippedQty.Value > FWOQty then
    begin
      lblMessage.Caption := 'More Scanned than Ordered';
    end
    else
    begin
      FShippedQty := Round(edtShippedQty.Value);
      ModalResult := mrOK;
    end;
  end;
end;

procedure TfrmEdit.FormShow(Sender: TObject);
begin
  lblMessage.Caption := '';
  edtCompletedQty.Value := FCompletedQty;
  edtShippedQty.Value := FShippedQty;
  edtLocationCode.Text := FLocationCode;
  edtComments.Text := FComments;
  edtBarCode.Text := IntToStr(FBarCode);
  edtWONum.Text := IntToStr(FWONum);
  edtWOItemQty.Text := IntToStr(FWOQty);
  edtMfgDate.Text := FMfgDate;
  edtMfgNotes.Text := FMfgNotes;
  edtQADate.Text := FQADate;

  if FFromCompleted then
  begin
    edtShippedQty.Visible := False;
    lbShippedQty.Visible := False;
    edtLocationCode.SetFocus;
  end
  else
  begin
    edtShippedQty.Visible := True;
    lbShippedQty.Visible := True;
    edtLocationCode.Enabled := True;
    edtLocationCode.SetFocus;
  end;
end;

procedure TfrmEdit.SetComments(const Value: String);
begin
  FComments := Value;
end;

procedure TfrmEdit.SetCompletedQty(const Value: Integer);
begin
  FCompletedQty := Value;
end;

procedure TfrmEdit.SetFromCompleted(const Value: boolean);
begin
  FFromCompleted := Value;
end;

procedure TfrmEdit.SetLocationCode(const Value: String);
begin
  FLocationCode := Value;
end;

procedure TfrmEdit.SetShippedQty(const Value: Integer);
begin
  FShippedQty := Value;
end;

procedure TfrmEdit.SetWOQty(const Value: Integer);
begin
  FWOQty := Value;
end;

end.
