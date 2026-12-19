unit udmMixedConstruction;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  Data.DB, FireDAC.Comp.Client, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef,
  cxStyles, cxClasses, System.ImageList, Vcl.ImgList, Vcl.Controls, cxImageList,
  cxGraphics;

type
  TdmMixedConstruction = class(TDataModule)
    conMPCS: TFDConnection;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styBold: TcxStyle;
    cxImageList1: TcxImageList;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMixedConstruction: TdmMixedConstruction;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}


end.
