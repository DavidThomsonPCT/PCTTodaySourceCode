unit ufrmSelectDoorStyle;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxDBEdit, cxLabel, Vcl.Menus, Vcl.StdCtrls, cxButtons,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Grids, Vcl.DBGrids;

type
  TfrmSelectDoorStyle = class(TForm)
    cxLabel1: TcxLabel;
    qryStyles: TFDQuery;
    dsStyles: TDataSource;
    btnOK: TcxButton;
    cbOPID: TcxLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure cbOPIDPropertiesChange(Sender: TObject);
  private
    FOPID: integer;
    { Private declarations }
  public
    { Public declarations }
    property OPID: integer read FOPID write FOPID;
  end;

var
  frmSelectDoorStyle: TfrmSelectDoorStyle;

implementation

{$R *.dfm}

uses udmSampleDoors;

procedure TfrmSelectDoorStyle.cbOPIDPropertiesChange(Sender: TObject);
begin
 FOPID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmSelectDoorStyle.FormShow(Sender: TObject);
begin
  qryStyles.Close;
  qryStyles.Open();
end;

end.
