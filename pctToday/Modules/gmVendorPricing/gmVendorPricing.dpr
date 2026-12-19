program gmVendorPricing;

uses
  Vcl.Forms,
  ufrmVendorPricing in 'ufrmVendorPricing.pas' {frmVendorPricing};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmVendorPricing, frmVendorPricing);
  Application.Run;
end.
