unit ufrmSearchCustomApps;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxSkinsCore, cxTextEdit, cxControls,
  cxContainer, cxEdit, cxLabel, StdCtrls, Buttons, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters;

type
  TfrmSearchCustomApps = class(TForm)
    lblText: TcxLabel;
    edSearchValue: TcxTextEdit;
    btnCancel: TBitBtn;
    btnSearch: TBitBtn;
    procedure FormCanResize(Sender: TObject; var NewWidth, NewHeight: Integer;
      var Resize: Boolean);
    procedure btnSearchClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    vSearchValue: Variant;
  end;

var
  frmSearchCustomApps: TfrmSearchCustomApps;

implementation
uses udmCustomApps;
{$R *.dfm}

procedure TfrmSearchCustomApps.btnCancelClick(Sender: TObject);
begin
  vSearchValue := 'CANCEL';
  Close;
end;

procedure TfrmSearchCustomApps.btnSearchClick(Sender: TObject);
begin
  if (edSearchValue.Text = '') or (edSearchValue.Text = '0') then
  begin
    MessageBox(0, 'A value to search for is required.', 'Entry Required', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_TASKMODAL);
    edSearchValue.SetFocus;
  end
  else
  begin
    vSearchValue := edSearchValue.Text;
    Close;
  end;
end;

procedure TfrmSearchCustomApps.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  Resize := False;
end;

procedure TfrmSearchCustomApps.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  dmCustomApps.vSearchValue := Self.vSearchValue;
  Action := caHide;
end;

end.
