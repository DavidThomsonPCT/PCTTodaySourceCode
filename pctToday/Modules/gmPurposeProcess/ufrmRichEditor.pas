{ ==============================================================================
   Maintenance:
   -----------
   05/20/15 dcf Add Spell checking...
  ==============================================================================
}
unit ufrmRichEditor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ImgList, Ribbon, RibbonLunaStyleActnCtrls, ActnList, ActnMan,
  ToolWin, ActnCtrls, ExtActns, StdActns, StdCtrls, ComCtrls, ActnMenus,
  RibbonActnMenus, ExtCtrls, ScreenTips, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMemo, cxRichEdit,
  System.Actions, System.ImageList;

type
  TfrmRichEditor = class(TForm)
    ActionManager1: TActionManager;
    Ribbon1: TRibbon;
    listStandard: TImageList;
    EditCut1: TEditCut;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    EditSelectAll1: TEditSelectAll;
    EditUndo1: TEditUndo;
    EditDelete1: TEditDelete;
    RichEditBold1: TRichEditBold;
    RichEditItalic1: TRichEditItalic;
    RichEditUnderline1: TRichEditUnderline;
    RichEditStrikeOut1: TRichEditStrikeOut;
    RichEditBullets1: TRichEditBullets;
    RichEditAlignLeft1: TRichEditAlignLeft;
    RichEditAlignRight1: TRichEditAlignRight;
    RichEditAlignCenter1: TRichEditAlignCenter;
    FileOpen1: TFileOpen;
    FileOpenWith1: TFileOpenWith;
    FileSaveAs1: TFileSaveAs;
    FilePrintSetup1: TFilePrintSetup;
    FilePageSetup1: TFilePageSetup;
    FileRun1: TFileRun;
    BrowseForFolder1: TBrowseForFolder;
    FontEdit1: TFontEdit;
    RibbonPage1: TRibbonPage;
    RibbonGroup1: TRibbonGroup;
    RibbonGroup2: TRibbonGroup;
    RibbonGroup3: TRibbonGroup;
    RibbonGroup4: TRibbonGroup;
    RibbonGroup5: TRibbonGroup;
    RibbonApplicationMenuBar1: TRibbonApplicationMenuBar;
    actMRU: TAction;
    listLarge: TImageList;
    RibbonQuickAccessToolbar1: TRibbonQuickAccessToolbar;
    ScreenTipsManager1: TScreenTipsManager;
    RibbonPage2: TRibbonPage;
    RibbonGroup7: TRibbonGroup;
    acCheckSpelling: TAction;
    acCheckAsType: TAction;
    Editor: TcxRichEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FReturnStream: TMemoryStream;
  public
    constructor Create(const aMemoryStream: TMemoryStream; aTitle: String); overload;
    property ReturnStream: TMemoryStream read FReturnStream write FReturnStream;
  end;

var
  frmRichEditor: TfrmRichEditor;

implementation

{$R *.dfm}

uses
  RibbonActnCtrls, Menus;

constructor TfrmRichEditor.Create(const aMemoryStream: TMemoryStream;
  aTitle: String);
begin
  inherited Create(Application);

  FReturnStream := TMemoryStream.Create;
  aMemoryStream.Position := 0;
  Editor.Lines.LoadFromStream(aMemoryStream);
  Ribbon1.Caption := aTitle;
end;

procedure TfrmRichEditor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  FReturnStream.Position := 0;
  Editor.Lines.SaveToStream(FReturnStream);
end;

end.
