unit ufrmPermitsDateRange;
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxButtons, cxLabel, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, dxSkinsCore,
  Menus, cxLookAndFeelPainters, cxGraphics, cxLookAndFeels, Vcl.ComCtrls,
  dxCore, cxDateUtils, System.UItypes;

type
  TfrmPermitsDateRange = class(TForm)
    edStartDate: TcxDateEdit;
    lblFrom: TcxLabel;
    lblEndDate: TcxLabel;
    edEndDate: TcxDateEdit;
    btnOK: TcxButton;
    btnCancel: TcxButton;
    procedure btnOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FStartDate: TDateTime;
    FEndDate: TDateTime;
    procedure SetStartDate(const Value: TDateTime);
    procedure SetEndDate(const Value: TDateTime);
    { Private declarations }
  public
    { Public declarations }
    property StartDate: TDateTime read FStartDate write SetStartDate;
    property EndDate: TDateTime read FEndDate write SetEndDate;
  end;

var
  frmPermitsDateRange: TfrmPermitsDateRange;

implementation

uses
  DateUtils;

{$R *.dfm}

procedure TfrmPermitsDateRange.btnOKClick(Sender: TObject);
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
  FStartDate := StrToDateTime(edStartDate.Text); //edStartDate.Date;
  FEndDate   := StrToDateTime(edEndDate.Text);   //edEndDate.Date;
  ModalResult:= mrOK;
end;

procedure TfrmPermitsDateRange.FormShow(Sender: TObject);
begin
  edStartDate.Date:= FStartDate;
  edEndDate.Date:= FEndDate;
end;

procedure TfrmPermitsDateRange.SetEndDate(const Value: TDateTime);
begin
  FEndDate := Value;
end;

procedure TfrmPermitsDateRange.SetStartDate(const Value: TDateTime);
begin
  FStartDate := Value;
end;

end.

