unit ufrmDateRangeDlg;
// NOT gasBinder enabled !
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxButtons, cxLabel, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, dxSkinsCore,
  Menus, cxLookAndFeelPainters, cxGraphics, cxLookAndFeels, Vcl.ComCtrls,
  dxCore, cxDateUtils, System.UItypes, dxUIAClasses;

type
  TfrmDateRangeDlg = class(TForm)
    edStartDate: TcxDateEdit;
    lblFrom: TcxLabel;
    lblEndDate: TcxLabel;
    edEndDate: TcxDateEdit;
    btnOK: TcxButton;
    btnCancel: TcxButton;
    procedure btnOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FEndDate: TDateTime;
    FStartDate: TDateTime;
    { Private declarations }
  public
    { Public declarations }
    property StartDate: TDateTime read FStartDate write FStartDate;
    property EndDate: TDateTime read FEndDate write FEndDate;

  end;

var
  frmDateRangeDlg: TfrmDateRangeDlg;

implementation

uses
  DateUtils;

{$R *.dfm}

procedure TfrmDateRangeDlg.btnOKClick(Sender: TObject);
begin
  if edStartDate.Text = '' then
  begin
    MessageDlg('Please enter a starting date.', mtError, [mbOK],0);
    exit;
  end;

  if edEndDate.Text = '' then
  begin
    MessageDlg('Please enter an ending date.', mtError, [mbOK],0);
    exit;
  end;

  if edStartDate.Date > edEndDate.Date then
  begin
    MessageDlg('The start date must be before the ending date.', mtError, [mbOK],0);
    exit;
  end;

  btnOK.SetFocus; //make sure the date posts in whatever box has focus - in case user hit enter
  FStartDate := StrToDateTime(edStartDate.Text); //edStartDate.Date;
  FEndDate   := StrToDateTime(edEndDate.Text);   //edEndDate.Date;
  ModalResult:= mrOK;
end;

procedure TfrmDateRangeDlg.FormShow(Sender: TObject);
begin
  edStartDate.Date:= StartDate;
  edEndDate.Date:= EndDate;
end;

end.


