unit ufrmTLShowroomLocations;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, dxUIAClasses;

type
  TfrmTLShowroomLocations = class(TForm)
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    pnlLocation: TJvCaptionPanel;
    grdLocations: TcxGrid;
    tvLocations: TcxGridDBTableView;
    tvLocationsID: TcxGridDBColumn;
    tvLocationsRoom: TcxGridDBColumn;
    tvLocationsWall: TcxGridDBColumn;
    tvLocationsSection: TcxGridDBColumn;
    tvLocationsDesignation: TcxGridDBColumn;
    tvLocationsSlot: TcxGridDBColumn;
    lvLocations: TcxGridLevel;
    procedure FormShow(Sender: TObject);
  private
    FProductID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProductID: integer read FProductID write FProductID;
  end;

var
  frmTLShowroomLocations: TfrmTLShowroomLocations;

implementation

{$R *.dfm}

uses udmTLProducts;

procedure TfrmTLShowroomLocations.FormShow(Sender: TObject);
begin
  qryLocations.Close;
  qryLocations.ParamByName('ProductID').AsInteger := FProductID;
  qryLocations.Open();
end;

end.
