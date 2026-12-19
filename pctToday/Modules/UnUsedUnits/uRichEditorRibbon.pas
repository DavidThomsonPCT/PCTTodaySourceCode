unit uRichEditorRibbon;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvToolBar, StdActns, ActnList, AdvToolBarExt, AdvGlowButton, PNGImage,
  StdCtrls, ExtActns, AdvRichEditorToolBar, AdvScrollControl, AdvRichEditorBase,
  AdvRichEditor, AdvToolBarStylers, AdvOfficeHint, AdvAppStyler,
  PlatformDefaultStyleActnCtrls, ActnMan, System.Actions, ad3SpellBase,
  ad3Spell, ad4Live;

type
  TRichEditorRibbonForm = class(TAdvToolBarForm)
    AdvGlowButton1: TAdvGlowButton;
    AdvToolBarPager1: TAdvToolBarPager;
    AdvToolBarPager11: TAdvPage;
    AdvToolBarPager12: TAdvPage;
    AdvRichEditor1: TAdvRichEditor;
    AdvRichEditorClipboardRibbonToolBar1: TAdvRichEditorClipboardRibbonToolBar;
    AdvRichEditorFontRibbonToolBar1: TAdvRichEditorFontRibbonToolBar;
    AdvToolBarOfficeStyler1: TAdvToolBarOfficeStyler;
    AdvOfficeHint1: TAdvOfficeHint;
    AdvFormStyler1: TAdvFormStyler;
    AdvRichEditorParagraphRibbonToolBar1: TAdvRichEditorParagraphRibbonToolBar;
    AdvToolBar2: TAdvToolBar;
    AdvGlowButton2: TAdvGlowButton;
    AdvGlowButton3: TAdvGlowButton;
    ActionManager1: TActionManager;
    AdvRichEditorEditingRibbonToolBar1: TAdvRichEditorEditingRibbonToolBar;
    SpellChecker: TAddictSpell;
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure AdvGlowButton3Click(Sender: TObject);
    procedure AdvGlowButton2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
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
  RichEditorRibbonForm: TRichEditorRibbonForm;

implementation

{$R *.dfm}

uses
  ExtDlgs;

procedure TRichEditorRibbonForm.AdvGlowButton1Click(Sender: TObject);
var
  rb: TAdvClipboardRibbonToolBar;
begin
  rb := TAdvClipboardRibbonToolBar.Create(Self);
  rb.Parent := AdvToolBarPager11;
end;

procedure TRichEditorRibbonForm.AdvGlowButton2Click(Sender: TObject);
var
  pd: TOpenPictureDialog;
begin
  if Assigned(AdvRichEditor1) then
  begin
    pd := TOpenPictureDialog.Create(Self);
    try
      if pd.Execute then
      begin
        AdvRichEditor1.InsertImage(pd.FileName);
        AdvRichEditor1.SetFocus;
      end;
    finally
      pd.Free;
    end;
  end;
end;

procedure TRichEditorRibbonForm.AdvGlowButton3Click(Sender: TObject);
var
  url: string;
begin
  url := '';
  InputQuery('Hyperlink','URL',url);
  AdvRichEditor1.SetSelectionHyperlink(url);
end;

constructor TRichEditorRibbonForm.Create(const aMemoryStream: TMemoryStream;
  aTitle: String);
begin
  inherited Create(Application);

  FReturnStream := TMemoryStream.Create;

  aMemoryStream.Position := 0;
  AdvRichEditor1.LoadFromStream(aMemoryStream);
  AdvToolBarPager1.Caption.Caption := aTitle;
end;

procedure TRichEditorRibbonForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FReturnStream.Position := 0;
  AdvRichEditor1.SaveToStream(FReturnStream);
end;

procedure TRichEditorRibbonForm.FormDestroy(Sender: TObject);
begin
  FReturnStream.Free;
end;

procedure TRichEditorRibbonForm.FormShow(Sender: TObject);
begin
  SpellChecker.AddControl(AdvRichEditor1);
  SpellChecker.LiveSpellingEnabled := true;
end;

end.
