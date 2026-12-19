unit ufrmJobSearch;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxSkinsCore,
  cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters;

type
  TfrmJobSearch = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton2: TToolButton;
    Panel1: TPanel;
    Label1: TLabel;
    edJobID: TcxTextEdit;
    procedure btnPostClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID : String;
  end;

var
  frmJobSearch: TfrmJobSearch;

implementation
uses udmMfgQuantities, ufrmManufRef;

{$R *.dfm}

procedure TfrmJobSearch.btnPostClick(Sender: TObject);
begin
  inherited;

  screen.cursor := crSQLWait;
  sJobID := edJobID.Text ;

    try
    if frmManufRef = nil then
     Application.CreateForm(TfrmManufRef, frmManufRef);
     frmManufRef.sJobID   := self.sJobID;
     frmManufRef.ShowModal;
    finally
    FreeAndNil(frmManufRef);
    end;

    screen.cursor := crArrow;
end;

procedure TfrmJobSearch.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;

end;

end.
