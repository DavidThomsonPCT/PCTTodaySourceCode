unit ufrmMisMatchSUID;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData,
  cxTextEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TForm1 = class(TForm)
    qryMisMatchSUID: TFDQuery;
    dsMisMatchSUID: TDataSource;
    Panel1: TPanel;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvID: TcxGridDBColumn;
    tvCurrentAppID: TcxGridDBColumn;
    tvPreviousAppID: TcxGridDBColumn;
    tvCurrentFormID: TcxGridDBColumn;
    tvPreviousFormID: TcxGridDBColumn;
    tvComponentName: TcxGridDBColumn;
    tvUserID: TcxGridDBColumn;
    tvCurrentSUID: TcxGridDBColumn;
    tvPreviousSUID: TcxGridDBColumn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses udmSUID;

end.
