unit ufrmRichEdit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, cxTextEdit, cxMemo,
  Vcl.ExtCtrls, cxRichEdit, cxDBRichEdit, dxUIAClasses;

type
  TfrmRichEdit = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    Panel3: TPanel;
    cxRichEdit1: TcxRichEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    FReturnStream: TMemoryStream;
    { Private declarations }
  public
    { Public declarations }
    constructor Create(const aMemoryStream: TMemoryStream; aTitle: String); overload;
    property ReturnStream: TMemoryStream read FReturnStream write FReturnStream;
  end;

var
  frmRichEdit: TfrmRichEdit;

implementation

{$R *.dfm}

{ TfrmMemo }

constructor TfrmRichEdit.Create(const aMemoryStream: TMemoryStream;
  aTitle: String);
begin
  inherited Create(Application);

  FReturnStream := TMemoryStream.Create;

  aMemoryStream.Position := 0;
  cxRichEdit1.Lines.LoadFromStream(aMemoryStream);
  aMemoryStream.Position := 0;
  Self.Caption := aTitle;
end;

procedure TfrmRichEdit.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FReturnStream.Position := 0;
  cxRichEdit1.Lines.SaveToStream(FReturnStream);
  FReturnStream.Position := 0;
end;

procedure TfrmRichEdit.FormDestroy(Sender: TObject);
begin
  FReturnStream.Free;
end;

end.
