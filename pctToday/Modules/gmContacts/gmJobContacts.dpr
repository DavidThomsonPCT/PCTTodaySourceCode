program gmJobContacts;

uses
  Vcl.Forms,
  ufrmContacts in 'ufrmContacts.pas' {frmContacts},
  udmJobContacts in 'udmJobContacts.pas' {dmJobContacts: TDataModule},
  ufrmJobContactList in 'ufrmJobContactList.pas' {frmJobContactList},
  ufrmContactCRUD in 'ufrmContactCRUD.pas' {frmContactCRUD};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmJobContacts, dmJobContacts);
  Application.CreateForm(TfrmContacts, frmContacts);
  Application.CreateForm(TfrmJobContactList, frmJobContactList);
  Application.CreateForm(TfrmContactCRUD, frmContactCRUD);
  Application.Run;
end.
