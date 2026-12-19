unit ufrmSearchAccounting;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxSkinsCore, cxTextEdit, cxControls, cxContainer, cxEdit, cxLabel,
  StdCtrls, Buttons, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  System.UITypes;

type
  TfrmSearchAccounting = class(TForm)
    lblText: TcxLabel;
    edSearchValue: TcxTextEdit;
    btnCancel: TBitBtn;
    btnSearch: TBitBtn;
    procedure btnSearchClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    FSearchValue: string;
    { Private declarations }
  public
    { Public declarations }
    property SearchValue: string read FSearchValue write FSearchValue;
  end;

var
  frmSearchAccounting: TfrmSearchAccounting;

implementation


{$R *.dfm}

procedure TfrmSearchAccounting.btnCancelClick(Sender: TObject);
begin
  SearchValue := '';
  Close;
end;

procedure TfrmSearchAccounting.btnSearchClick(Sender: TObject);
begin
  if edSearchValue.Text = '' then
  begin
    MessageDlg('Please enter a Job # to Find.', mtError, [mbOK], 0);
    edSearchValue.SetFocus;
  end
  else begin
    SearchValue := edSearchValue.Text;
    Close;
  end;
end;

end.
