unit ufrmMTODateRange;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons,
  cxLabel, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, DateUtils, cxGraphics, cxLookAndFeels,
  Vcl.ComCtrls, dxCore, cxDateUtils, System.UITypes, dxUIAClasses;

type
  TfrmMTODateRange = class(TForm)
    edStartDate: TcxDateEdit;
    edEndDate: TcxDateEdit;
    lblFrom: TcxLabel;
    lblEndDate: TcxLabel;
    btnOK: TcxButton;
    btnCancel: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    dtStartDate, dtEndDate: TDateTime;
  end;

var
  frmMTODateRange: TfrmMTODateRange;

implementation

{$R *.dfm}

procedure TfrmMTODateRange.btnOKClick(Sender: TObject);
begin
  if edStartDate.Text = '' then begin
    MessageDlg('Please enter a starting date.', mtError, [mbOK],0);
    exit;
  end;

  if edEndDate.Text = '' then begin
    MessageDlg('Please enter an ending date.', mtError, [mbOK],0);
    exit;
  end;

  if edStartDate.Date >= edEndDate.Date then begin
    MessageDlg('The start date must be before the ending date.', mtError, [mbOK],0);
    exit;
  end;

  btnOK.SetFocus; //make sure the date posts in whatever box has focus - in case user hit enter
  dtStartDate := StrToDateTime(edStartDate.Text); //edStartDate.Date;
  dtEndDate   := StrToDateTime(edEndDate.Text);   //edEndDate.Date;
  ModalResult:= mrOK;
end;

procedure TfrmMTODateRange.FormShow(Sender: TObject);
begin
  edStartDate.Date:= StartOfTheYear(Now);
  edEndDate.Date:= EndOfTheYear(now);
end;

end.
