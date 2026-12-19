unit ufrmDayPicker;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, Menus, cxLookAndFeelPainters, StdCtrls,
  cxButtons, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxControls, cxContainer,
  cxEdit, cxLabel, ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  JvMenus, JvComponentBase, JvSystemPopup, ComCtrls, JvExControls, JvGradient,
  cxCalendar, cxLookAndFeels, dxCore, cxDateUtils, System.UITypes, Vcl.AppEvnts;

type
  TfrmDayPicker = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    lblWeekNumber: TcxLabel;
    btnOK: TcxButton;
    edDate: TcxDateEdit;
    procedure btnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FStartDate: TDateTime;
    procedure SetStartDate(const Value: TDateTime);
    { Private declarations }
  public
    { Public declarations }
    property StartDate: TDateTime read FStartDate write SetStartDate;
  end;

var
  frmDayPicker: TfrmDayPicker;

implementation

uses DateUtils;

{$R *.dfm}

procedure TfrmDayPicker.btnCancelClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmDayPicker.btnOKClick(Sender: TObject);
begin
  inherited;

  if edDate.Text = '' then begin
    MessageDlg('Please enter a starting date.', mtError, [mbOK],0);
    exit;
  end;

  btnOK.SetFocus; //make sure the date posts in whatever box has focus - in case user hit enter
  FStartDate := StrToDateTime(edDate.Text); //edStartDate.Date;
  ModalResult:= mrOK;
end;

procedure TfrmDayPicker.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmDayPicker.FormShow(Sender: TObject);
begin
  inherited;
  edDate.Date := FStartDate;
end;

procedure TfrmDayPicker.SetStartDate(const Value: TDateTime);
begin
  FStartDate := Value;
end;

end.
