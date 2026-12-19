unit ufrmDailyWorkLoad_FaceFrame;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTPrintPreview, PCTPrint,
  ToolWin, StdCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, cxControls, cxContainer, cxEdit, cxTextEdit;

type
  TfrmDailyWorkLoadFaceFrame = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    Label1: TLabel;
    Label2: TLabel;
    lblDate: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edStaffing: TcxTextEdit;
    edShiftTime: TcxTextEdit;
    edSupervisor: TcxTextEdit;
    edSupervisorTime: TcxTextEdit;
    edMeetings: TcxTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sStaffing, sSupervisor, sSupervisorTime, sMeetings, sToday, sHours : String;
  end;

var
  frmDailyWorkLoadFaceFrame: TfrmDailyWorkLoadFaceFrame;

implementation
uses ufrmMfgQuantities, udmMfgQuantities;

{$R *.dfm}

procedure TfrmDailyWorkLoadFaceFrame.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmDailyWorkLoadFaceFrame.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  //LOAD DATE AND SHIFT TIME
  lblDate.Caption   := sToday;
  edShiftTime.Text  := sHours;

  //LOAD DEPARTMENT DEFAULTS
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM MfgDailyWorkLoad WHERE Department = ''Face Frame'' ');
    Open;
    sStaffing := FieldValues['Staffing'];
    sSupervisor := FieldValues['Supervisor'];
    sSupervisorTime := FieldValues['SupervisorTime'];
    sMeetings := FieldValues['Meetings'];
  end;
    edStaffing.Text       := sStaffing;
    edSupervisor.Text     := sSupervisor;
    edSupervisorTime.Text := sSupervisorTime;
    edMeetings.Text       := sMeetings;
end;

end.
