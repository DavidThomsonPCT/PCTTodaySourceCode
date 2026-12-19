unit ufrmMemo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, cxTextEdit, cxMemo,
  Vcl.ExtCtrls, JvExControls, JvEditorCommon, JvEditor, JvHLEditor,
  SynEditHighlighter, SynEditCodeFolding, SynHighlighterPas, SynEdit;

type
  TfrmMemo = class(TForm)
    Panel2: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    seCode: TSynEdit;
    SynPasSyn1: TSynPasSyn;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    FLines: TStrings;
    procedure SetLines(const Value: TStrings);
    { Private declarations }
  public
    { Public declarations }
    property Lines: TStrings read FLines write SetLines;

  end;

var
  frmMemo: TfrmMemo;

implementation

{$R *.dfm}

{ TfrmMemo }

procedure TfrmMemo.btnOKClick(Sender: TObject);
begin
  FLines := seCode.Lines;
end;

procedure TfrmMemo.FormShow(Sender: TObject);
begin
  seCode.Lines.Clear;
  seCode.Lines := FLines;
end;

procedure TfrmMemo.SetLines(const Value: TStrings);
begin
  FLines := Value;
end;

end.
