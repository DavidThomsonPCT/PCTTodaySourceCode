program ProTableImport;

uses
  Vcl.Forms,
  ufrmDashboard in 'ufrmDashboard.pas' {frmDashboard},
  udmMain in 'udmMain.pas' {dmMain: TDataModule},
  ufrmDoors in 'ufrmDoors.pas' {frmDoors},
  ufrmDrawers in 'ufrmDrawers.pas' {frmDrawers},
  ufrmEtiger in 'ufrmEtiger.pas' {frmEtiger},
  ufrmSheetGoods in 'ufrmSheetGoods.pas' {frmSheetGoods};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmMain, dmMain);
  Application.CreateForm(TfrmDashboard, frmDashboard);
  Application.Run;
end.
