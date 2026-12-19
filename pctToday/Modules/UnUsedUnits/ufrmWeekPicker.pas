unit ufrmWeekPicker;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, cxGraphics, Menus, cxLookAndFeelPainters, StdCtrls,
  cxButtons, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxControls, cxContainer,
  cxEdit, cxLabel, ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  JvMenus, JvComponentBase, JvSystemPopup, ComCtrls, JvExControls, JvGradient,
  cxLookAndFeels;

type
  TfrmWeekPicker = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    lblWeekNumber: TcxLabel;
    cbWeekNumber: TcxComboBox;
    lblYear: TcxLabel;
    cbYear: TcxComboBox;
    btnCancel: TcxButton;
    btnOK: TcxButton;
    procedure btnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbYearClick(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWeekPicker: TfrmWeekPicker;

implementation
uses DateUtils, udmActiveSales, ufrmActiveSales;
{$R *.dfm}

procedure TfrmWeekPicker.btnCancelClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmWeekPicker.btnOKClick(Sender: TObject);
begin
  inherited;

  frmActiveSales := TfrmActiveSales.Create(Self);
  with frmActiveSales do begin
    iWeekNumber:= StrToInt(cbWeekNumber.Text);
    iYear:= StrToInt(cbYear.Text);
    ShowModal;
  end;
  Close;
end;

procedure TfrmWeekPicker.cbYearClick(Sender: TObject);
var
  i: Integer;
  sWeekNumber: String;
  sTempYear: String; //debug
begin
  inherited;
  sWeekNumber:= cbWeekNumber.Text;
  sTempYear:= IntToStr(YearOf(Now));
  if cbYear.Text = IntToStr(YearOf(Now)) then begin
    with cbWeekNumber.Properties.Items do begin
      Clear;
      for I := 0 to WeekOfTheYear(Now) - 1 do    // Iterate
      begin
        Add(IntToStr(i+1));
      end;    // for
    if IndexOf(sWeekNumber) >= 0 then
      cbWeekNumber.Text:= sWeekNumber
    else
      cbWeekNumber.Clear;
    end;    // with
  end else begin
    with cbWeekNumber.Properties.Items do begin
      Clear;
      for I := 0 to WeeksInAYear(StrToInt(cbYear.Text)) - 1 do    // Iterate
      begin
        Add(IntToStr(i+1));
      end;    // for
    if IndexOf(sWeekNumber) >= 0 then
      cbWeekNumber.Text:= sWeekNumber
    else
      cbWeekNumber.Clear;
    end;    // with
  end;
end;


procedure TfrmWeekPicker.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FormRev := '1.0a';
  inherited;
    
  with cbWeekNumber.Properties.Items do begin
    Clear;
    for I := 0 to WeekOfTheYear(Now) - 1 do    // Iterate
    begin
      Add(IntToStr(i+1));
    end;    // for
  end;    // with
  with cbYear.Properties.Items do begin
    Clear;
    for I := 1998 to YearOf(Now) do    // Iterate
    begin
      Add(IntToStr(I));
    end;    // for
  end;    // with
  cbWeekNumber.Text:= IntToStr(WeekOfTheYear(Now));
  cbYear.Text:= IntToStr(YearOf(Now));
end;

end.
