unit uNewOrUpdate;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TfrmNewOrUpdate = class(TForm)
    btnImportNew: TButton;
    frmNewOrUpdate: TButton;
    btnCustom: TButton;
    procedure btnImportNewClick(Sender: TObject);
    procedure frmNewOrUpdateClick(Sender: TObject);
    procedure btnCustomClick(Sender: TObject);
  private
    sUpdateMode: string;
    procedure OpenForm(const aNewOrUpdate: String);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmNewOrUpdate: TfrmNewOrUpdate;

implementation

{$R *.dfm}

uses ufrmProductionJobsDataEntry;

procedure TfrmNewOrUpdate.btnCustomClick(Sender: TObject);
begin
  sUpdateMode := 'Custom';
  OpenForm(sUpdateMode);
end;

procedure TfrmNewOrUpdate.btnImportNewClick(Sender: TObject);
begin
  sUpdateMode := 'Insert';
  OpenForm(sUpdateMode);
end;

procedure TfrmNewOrUpdate.frmNewOrUpdateClick(Sender: TObject);
begin
  sUpdateMode := 'Update';
  OpenForm(sUpdateMode);
end;

procedure TfrmNewOrUpdate.OpenForm(const aNewOrUpdate: String);

begin
  frmProductionJobsDataEntry.UpdateMode := sUpdateMode;
  frmProductionJobsDataEntry.ShowModal;
//  Close;
end;

end.
