unit ufrmPrintCustomerCopy;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, frxClass, frCoreClasses, frxDBSet,
  Data.DB, dxmdaset, Data.Win.ADODB, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPrintCustomerCopy = class(TForm)
    frxMeetingCopy: TfrxReport;
    frxDBJobInfo: TfrxDBDataset;
    Panel1: TPanel;
    qryJobInfo: TFDQuery;
    frxDBOptions: TfrxDBDataset;
    qryOptions: TFDQuery;
    dsOptions: TDataSource;
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    FVersionID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property VersionID: integer read FVersionID write FVersionID;
  end;

var
  frmPrintCustomerCopy: TfrmPrintCustomerCopy;

implementation

{$R *.dfm}

uses udmOptionsSelector;

procedure TfrmPrintCustomerCopy.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open;

  qryOptions.Close;
  qryOptions.ParamByName('JobID').Asinteger := FJobID;
  qryOptions.ParamByName('VersionID').AsInteger := FVersionID;
  qryOptions.Open();

  if frxMeetingCopy.PrepareReport then frxMeetingCopy.ShowPreparedReport;

  qryOptions.Close;

  PostMessage(Handle, WM_CLOSE, 0, 0);
end;

end.
