unit ufrmNewMeetingorTour;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxGroupBox, cxCheckGroup;

type
  TfrmNewMeetingorTour = class(TForm)
    pnlMessage: TPanel;
    pnlButtons: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    GroupBox1: TGroupBox;
    rbMeeting: TRadioButton;
    rbTour: TRadioButton;
    rbWalkIn: TRadioButton;
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure rbMeetingClick(Sender: TObject);
    procedure rbTourClick(Sender: TObject);
    procedure rbWalkInClick(Sender: TObject);
  private
    FMeeting: boolean;
    FTour: boolean;
    FWalkIn: boolean;
    { Private declarations }
  public
    { Public declarations }
    property Meeting: boolean read FMeeting write FMeeting;
    property Tour: boolean read FTour write FTour;
    property WalkIn: boolean read FWalkIn write FWalkIn;
  end;

var
  frmNewMeetingorTour: TfrmNewMeetingorTour;

implementation

{$R *.dfm}

{ TfrmNewMeetingorTour }

procedure TfrmNewMeetingorTour.btnCancelClick(Sender: TObject);
begin
  FMeeting := False;
  FTour := False;
  FWalkIn := False;
  Close;
end;

procedure TfrmNewMeetingorTour.btnOKClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmNewMeetingorTour.rbMeetingClick(Sender: TObject);
begin
  FMeeting := rbMeeting.Checked;
end;

procedure TfrmNewMeetingorTour.rbTourClick(Sender: TObject);
begin
  FTour := rbTour.Checked;
end;

procedure TfrmNewMeetingorTour.rbWalkInClick(Sender: TObject);
begin
  FWalkIn := rbWalkIn.Checked;
end;

end.
