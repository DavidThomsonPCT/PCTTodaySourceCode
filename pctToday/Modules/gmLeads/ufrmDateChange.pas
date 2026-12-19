unit ufrmDateChange;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxDBEdit, StdCtrls, ToolWin, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters;

type
  TfrmDateChange = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Label1: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID : String;
  end;

var
  frmDateChange: TfrmDateChange;

implementation
uses udmLeads, ufrmLeads;

{$R *.dfm}

procedure TfrmDateChange.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmLeads.qryDateChange.Cancel;
end;

procedure TfrmDateChange.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmLeads.qryDateChange do begin
    Post;
  end;
  self.Close;
end;

procedure TfrmDateChange.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmDateChange.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmLeads.qryDateChange do begin
    Close;
    sql.Clear;
    sql.Add(' SELECT * from PCJOBDATA where ID = '''+sJobID+''' ');
    Open;
  end;
end;

end.
