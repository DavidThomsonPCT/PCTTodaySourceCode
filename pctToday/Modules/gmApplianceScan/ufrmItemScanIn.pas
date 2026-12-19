unit ufrmItemScanIn;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit,
  cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxTextEdit, Vcl.StdCtrls;

type
  TfrmItemScanIn = class(TForm)
    JvCaptionPanel2: TJvCaptionPanel;
    qryItem: TFDQuery;
    dsItem: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    edtBrand: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    edtModelNumber: TcxDBTextEdit;
    Label5: TLabel;
    edtPartDescription: TcxDBTextEdit;
    Label6: TLabel;
    edtJobNumPart: TcxDBTextEdit;
    Label9: TLabel;
    Label12: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    edtID: TcxDBCurrencyEdit;
    edtPONum: TcxDBCurrencyEdit;
    pnlOKCancel: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    updScanIn: TFDCommand;
    edtLocation: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtLocationKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnOKClick(Sender: TObject);
  private
    FID: integer;
    { Private declarations }
    procedure UpdateScanIn;
  public
    { Public declarations }
    property ID: integer read FID write FID;
  end;

var
  frmItemScanIn: TfrmItemScanIn;

implementation

{$R *.dfm}

uses udmApplianceScan;

procedure TfrmItemScanIn.btnOKClick(Sender: TObject);
begin
  UpdateScanIn;
end;

procedure TfrmItemScanIn.edtLocationKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then btnOK.Click;
end;

procedure TfrmItemScanIn.FormShow(Sender: TObject);
begin
  qryItem.Close;
  qryItem.ParamByName('ID').AsInteger := FID;
  qryItem.Open();
end;

procedure TfrmItemScanIn.UpdateScanIn;
begin
  updScanIn.ParamByName('ID').AsInteger := FID;
  updScanIn.ParamByName('UserID').AsString := GetEnvironmentVariable('UserName');
  updScanIn.ParamByName('Location').AsString := edtLocation.Text;
  updScanIn.Execute();
  Close;
end;

end.
