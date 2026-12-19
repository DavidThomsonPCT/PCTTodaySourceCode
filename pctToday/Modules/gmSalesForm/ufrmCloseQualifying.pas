unit ufrmCloseQualifying;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, cxGraphics, dxSkinsCore, cxMemo, cxDBEdit,
  cxDropDownEdit, cxCalendar, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, StdCtrls, cxLookAndFeels, cxLookAndFeelPainters;

type
  TfrmCloseQualifying = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlSalesEng: TJvCaptionPanel;
    lblCloseReason: TLabel;
    cbQualifyingCloseReason: TcxDBComboBox;
    lblCloseDate: TLabel;
    edQualifyingCloseDate: TcxDBDateEdit;
    lblCloseComments: TLabel;
    memQualifyingCloseComments: TcxDBMemo;
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure cbQualifyingCloseReasonPropertiesEditValueChanged(
      Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCloseQualifying: TfrmCloseQualifying;

implementation
uses udmSalesDEF, ufrmSalesDEF;

{$R *.dfm}

procedure TfrmCloseQualifying.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmSalesDEF.qryGrid.Cancel;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmCloseQualifying.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.Setfocus;
  with dmSalesDEF.qryGrid do begin
    Post;
  end;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmCloseQualifying.cbQualifyingCloseReasonPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
  edQualifyingCloseDate.Text := DateTimeToStr(Now);
end;

procedure TfrmCloseQualifying.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmCloseQualifying.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  edQualifyingCloseDate.Enabled := False;
  if cbQualifyingCloseReason.Text = '' then cbQualifyingCloseReason.Enabled := True else cbQualifyingCloseReason.Enabled := False;
  if memQualifyingCloseComments.Text = '' then memQualifyingCloseComments.Enabled := True else memQualifyingCloseComments.Enabled := False;
end;

end.
