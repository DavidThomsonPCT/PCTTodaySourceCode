program tagTimeTracking;

uses
  Vcl.Forms,
  ufrmtagTimeTracking in 'ufrmtagTimeTracking.pas' {frmtagTimeTracking},
  udmtagTimeTracking in 'udmtagTimeTracking.pas' {dmtagTimeTracking: TDataModule},
  ufrmTimeTracker in 'ufrmTimeTracker.pas' {frmTimeTracker};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := False;
  Application.CreateForm(TdmtagTimeTracking, dmtagTimeTracking);
  Application.CreateForm(TfrmTimeTracker, frmTimeTracker);
  Application.Run;
end.
