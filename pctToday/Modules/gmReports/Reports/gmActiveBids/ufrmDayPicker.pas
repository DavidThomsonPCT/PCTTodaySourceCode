unit ufrmDayPicker;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, Menus, cxLookAndFeelPainters, StdCtrls,
  cxButtons, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxControls, cxContainer,
  cxEdit, cxLabel, ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  JvMenus, JvComponentBase, JvSystemPopup, ComCtrls, JvExControls, JvGradient,
  cxCalendar, cxLookAndFeels, dxCore, cxDateUtils, Vcl.AppEvnts;

type
  TfrmDayPicker = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    lblWeekNumber: TcxLabel;
    btnOK: TcxButton;
    edDate: TcxDateEdit;
    procedure btnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbYearClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    dtDate: TDateTime;
  end;

var
  frmDayPicker: TfrmDayPicker;

implementation
uses DateUtils, udmActiveBids, ufrmActiveBids;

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
  dtDate := StrToDateTime(edDate.Text); //edStartDate.Date;
  ModalResult:= mrOK;

  //
//  frmActiveBids := TfrmActiveBids.Create(Self);
//  with frmActiveBids do begin
//    iWeekNumber:= StrToInt(cbWeekNumber.Text);
//    iYear:= StrToInt(cbYear.Text);
//    ShowModal;
//  end;
//  Close;
end;

procedure TfrmDayPicker.cbYearClick(Sender: TObject);
var
  i: Integer;
  sWeekNumber: String;
  sTempYear: String; //debug
begin
//  inherited;
//  sWeekNumber:= cbWeekNumber.Text;
//  sTempYear:= IntToStr(YearOf(Now));
//  if cbYear.Text = IntToStr(YearOf(Now)) then begin
//    with cbWeekNumber.Properties.Items do begin
//      Clear;
//      for I := 0 to WeekOfTheYear(Now) - 1 do    // Iterate
//      begin
//        Add(IntToStr(i+1));
//      end;    // for
//    if IndexOf(sWeekNumber) >= 0 then
//      cbWeekNumber.Text:= sWeekNumber
//    else
//      cbWeekNumber.Clear;
//    end;    // with
//  end else begin
//    with cbWeekNumber.Properties.Items do begin
//      Clear;
//      for I := 0 to WeeksInAYear(StrToInt(cbYear.Text)) - 1 do    // Iterate
//      begin
//        Add(IntToStr(i+1));
//      end;    // for
//    if IndexOf(sWeekNumber) >= 0 then
//      cbWeekNumber.Text:= sWeekNumber
//    else
//      cbWeekNumber.Clear;
//    end;    // with
//  end;
end;


procedure TfrmDayPicker.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FormRev := '1.0a';
  inherited;
//    
//  with cbWeekNumber.Properties.Items do begin
//    Clear;
//    for I := 0 to WeekOfTheYear(Now) - 1 do    // Iterate
//    begin
//      Add(IntToStr(i+1));
//    end;    // for
//  end;    // with
//  with cbYear.Properties.Items do begin
//    Clear;
//    for I := 1998 to YearOf(Now) do    // Iterate
//    begin
//      Add(IntToStr(I));
//    end;    // for
//  end;    // with
//  cbWeekNumber.Text:= IntToStr(WeekOfTheYear(Now));
//  cbYear.Text:= IntToStr(YearOf(Now));
end;

end.

