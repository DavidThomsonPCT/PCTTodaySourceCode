unit ufrmJobNumPart;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel, cxTextEdit,
  udmMixedConstruction, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.Menus, cxDBLabel,
  Vcl.StdCtrls, cxButtons, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  ufrmMixedConstruction;

type
  TfrmJobNumPart = class(TForm)
    edtJobNum: TcxTextEdit;
    cxLabel1: TcxLabel;
    edtPart: TcxTextEdit;
    cxLabel2: TcxLabel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    btnOK: TcxButton;
    cxLabel3: TcxLabel;
    cxDBLabel1: TcxDBLabel;
    procedure edtJobNumExit(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    function GetJobinfo(const aJobNum, aPart: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmJobNumPart: TfrmJobNumPart;

implementation

{$R *.dfm}

procedure TfrmJobNumPart.btnOKClick(Sender: TObject);
var
  frmMixedConstruction: TfrmMixedConstruction;
begin
  frmMixedConstruction := TfrmMixedConstruction.Create(Self);
  try
    frmMixedConstruction.JobID := qryJobInfo.FieldByName('ID').AsInteger;
    frmMixedConstruction.UserID := 'TestUser';
    frmMixedConstruction.ShowModal;
  finally
    frmMixedConstruction.Release;
    edtJobNum.Clear;
    edtPart.Clear;
    btnOK.Enabled := False;
    qryJobInfo.Close;
  end;
end;

procedure TfrmJobNumPart.edtJobNumExit(Sender: TObject);
begin
  btnOK.Enabled := GetJobInfo(edtJobNum.Text, EdtPart.Text);
end;

function TfrmJobNumPart.GetJobinfo(const aJobNum, aPart: String): boolean;
begin
  Result := False;
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobNum').AsString := aJobNum;
  qryJobInfo.ParamByName('Part').AsString := aPart;
  qryJobInfo.Open();
  Result := qryJobInfo.RecordCount = 1;
end;

end.
