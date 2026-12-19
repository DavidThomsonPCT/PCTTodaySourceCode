unit ufrmNewOptionPricingItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Data.DB, Data.Win.ADODB, Vcl.StdCtrls;

type
  TfrmNewOptionPricingItem = class(TForm)
    Label1: TLabel;
    btnCreate: TButton;
    Label2: TLabel;
    qryTypes: TADODataSet;
    dsTypes: TDataSource;
    cbTypes: TcxLookupComboBox;
    edtTerminology: TcxTextEdit;
    procedure btnCreateClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FItemType: string;
    FTerminology: string;
    { Private declarations }
  public
    { Public declarations }
    property ItemType: string read FItemType write FItemType;
    property Terminology: string read FTerminology write FTerminology;
  end;

var
  frmNewOptionPricingItem: TfrmNewOptionPricingItem;

implementation

{$R *.dfm}

uses udmOptionsPricing;

procedure TfrmNewOptionPricingItem.btnCreateClick(Sender: TObject);
begin
  FItemType := cbTypes.Text;
  FTerminology := edtTerminology.Text;
end;

procedure TfrmNewOptionPricingItem.FormShow(Sender: TObject);
begin
  FItemType := '';
  FTerminology := '';

  qryTypes.Close;
  qryTypes.Open;
end;

end.
