unit ufrmOptionsProgramRules;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, Vcl.StdCtrls, cxButtons,
  Vcl.ExtCtrls;

type
  TfrmOptionsProgramRules = class(TForm)
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
  private
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmOptionsProgramRules: TfrmOptionsProgramRules;

implementation

{$R *.dfm}

uses ufrmStructuralOptionsAffected, ufrmOptionsGroups;

procedure TfrmOptionsProgramRules.cxButton1Click(Sender: TObject);
//var
//  frmStructuralOptionsAffected: TfrmStructuralOptionsAffected;
begin
  inherited;
  if frmStructuralOptionsAffected = nil then
    frmStructuralOptionsAffected := TfrmStructuralOptionsAffected.Create(Self);
  try
    frmStructuralOptionsAffected.ProjectID := FProjectID;
    frmStructuralOptionsAffected.Show;
  finally
//    frmStructuralOptionsAffected.Release;
  end;
end;

procedure TfrmOptionsProgramRules.cxButton2Click(Sender: TObject);
var
  frmOptionsGroups: TfrmOptionsGroups;
begin
  frmOptionsGroups := TfrmOptionsGroups.Create(Self);
  try
    frmOptionsGroups.ProjectID := FProjectID;
    frmOptionsGroups.ShowModal;
  finally
    frmOptionsGroups.Release;
  end;
end;


end.
