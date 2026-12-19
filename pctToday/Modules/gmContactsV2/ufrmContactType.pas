unit ufrmContactType;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxCheckBox, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCustomListBox,
  cxCheckListBox, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.StdCtrls,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxLabel, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmContactType = class(TForm)
    pnlButtons: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    pnlContactType: TJvCaptionPanel;
    qryTypes: TFDQuery;
    cbTypes: TcxComboBox;
    cxLabel1: TcxLabel;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    FContactType: String;
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ContactType: String read FContactType write FContactType;
  end;

var
  frmContactType: TfrmContactType;

implementation

{$R *.dfm}

uses udmContacts;

procedure TfrmContactType.btnCancelClick(Sender: TObject);
begin
  FContactType := '';
end;

procedure TfrmContactType.btnOKClick(Sender: TObject);
begin
  FContactType := cbTypes.Text;
end;

procedure TfrmContactType.FormShow(Sender: TObject);
begin
  cbTypes.Clear;
  qryTypes.Close;
  qryTypes.ParamByName('JobID').AsInteger := FJobID;
  qryTypes.Open();
  while not qryTypes.eof do
  begin
    cbTypes.Properties.Items.Append(qryTypes.FieldByName('ContactType').AsString);
    qryTypes.Next;
  end;
  qryTypes.Close;
end;

end.
