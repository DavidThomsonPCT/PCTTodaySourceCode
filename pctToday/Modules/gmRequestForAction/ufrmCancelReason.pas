unit ufrmCancelReason;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxTextEdit, cxMemo, JvExExtCtrls, JvExtComponent, JvCaptionPanel;

type
  TfrmCancelReason = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    mCancelReason: TcxMemo;
    pnlOKCancel: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure mCancelReasonPropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FCancelReason: String;
    { Private declarations }
  public
    { Public declarations }
    property CancelReason: String read FCancelReason write FCancelReason;
  end;

var
  frmCancelReason: TfrmCancelReason;

implementation

{$R *.dfm}

procedure TfrmCancelReason.btnCancelClick(Sender: TObject);
begin
  FCancelReason := '';
end;

procedure TfrmCancelReason.btnOKClick(Sender: TObject);
begin
  FCancelReason := mCancelReason.Lines.Text;
end;

procedure TfrmCancelReason.FormShow(Sender: TObject);
begin
  mCancelReason.Lines.Text := FCancelReason;
end;

procedure TfrmCancelReason.mCancelReasonPropertiesChange(Sender: TObject);
begin
  btnOK.Enabled := Length(mCancelReason.Lines.Text) > 0;
end;

end.
