unit ufrmVerifyForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, StdCtrls,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxControls, cxContainer,
  cxEdit, cxTextEdit, ToolWin, DBCtrls, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters;

type
  TfrmVerifyForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    edVerifiedBy: TcxDBTextEdit;
    cbVerifiedDate: TcxDBDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure cbVerifiedDatePropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sContactID : String;
  end;

var
  frmVerifyForm: TfrmVerifyForm;

implementation
uses udmContactMgr, uGasbinder;

{$R *.dfm}

procedure TfrmVerifyForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.0';
  inherited;

end;

procedure TfrmVerifyForm.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  if cbVerifiedDate.Text <> '' then cbVerifiedDate.Enabled := False else cbVerifiedDate.Enabled := True;



  with dmContactMgr.qryVerifyForm do begin
    Close;
    sql.Clear;                                                          
    sql.add('SELECT * ');
    sql.add('FROM ContactsView WHERE ID = ''' + sContactID + '''' );
    Open;
  end;
end;

procedure TfrmVerifyForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmContactMgr.qryVerifyForm.Cancel;
end;

procedure TfrmVerifyForm.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmContactMgr.qryVerifyForm do begin
    Post;
  end;

  if cbVerifiedDate.Text <> '' then cbVerifiedDate.Enabled := False;
  

end;

procedure TfrmVerifyForm.cbVerifiedDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  edVerifiedBy.Text := gasBinder.UserID;
end;

end.
