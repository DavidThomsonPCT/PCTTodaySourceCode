unit ufrmSearchTable;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxSkinsCore, cxTextEdit, cxControls,
  cxContainer, cxEdit, cxLabel, StdCtrls, Buttons, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters;

type
  TfrmSearchTable = class(TForm)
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
  frmSearchTable: TfrmSearchTable;

implementation
uses udmErrors;
{$R *.dfm}

procedure TfrmSearchTable.btnCancelClick(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;
  vSearchValue := 'CANCEL';
  Screen.Cursor := crArrow;
  Close;
end;

procedure TfrmSearchTable.btnSearchClick(Sender: TObject);
begin
  if edSearchValue.Text = '' then begin
    MessageBox(0, 'A value to search for is required.', 'Entry Required', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_TASKMODAL);
    edSearchValue.SetFocus;
    edSearchValue.SetFocus;
  end
  else begin
    vSearchValue := edSearchValue.Text;
    Close;
  end;
end;

procedure TfrmSearchTable.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  Resize := False;
end;

procedure TfrmSearchTable.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  dmErrors.vSearchValue := Self.vSearchValue;
  Action := caHide;
end;

end.
