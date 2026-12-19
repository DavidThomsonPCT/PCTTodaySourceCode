unit ufrmDISCSimpleDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmDISCSimpleDEF = class(TForm)
    datEmployees: TFDQuery;
    dsEmployees: TDataSource;
    tvSimple: TcxGridDBTableView;
    lvSimple: TcxGridLevel;
    grdSimple: TcxGrid;
    tvSimpleEmployeeID: TcxGridDBColumn;
    tvSimpleDominance: TcxGridDBColumn;
    tvSimpleInfluence: TcxGridDBColumn;
    tvSimpleSteadiness: TcxGridDBColumn;
    tvSimpleConscientious: TcxGridDBColumn;
    tvSimpleLastName: TcxGridDBColumn;
    tvSimpleFirstName: TcxGridDBColumn;
    tvSimpleFullName: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvSimpleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDISCSimpleDEF: TfrmDISCSimpleDEF;

implementation

{$R *.dfm}

uses udmSeatingChart;

procedure TfrmDISCSimpleDEF.tvSimpleEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvSimpleDominance) or
      (AItem = tvSimpleInfluence) or
       (AItem = tvSimpleSteadiness) or
        (AItem = tvSimpleConscientious) then
  begin
    AAllow := True;
  end;
end;

procedure TfrmDISCSimpleDEF.FormShow(Sender: TObject);
begin
  datEmployees.Close;
  datEmployees.Open();
end;

end.
