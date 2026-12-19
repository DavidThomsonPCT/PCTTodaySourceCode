unit udmSUID;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, System.ImageList, Vcl.ImgList,
  Vcl.Controls, cxImageList, cxGraphics, cxStyles, cxClasses, Data.DB,
  FireDAC.Comp.Client;

type
  TdmSUID = class(TDataModule)
    congasBinder: TFDConnection;
    cxStyleRepository1: TcxStyleRepository;
    styBold: TcxStyle;
    styEven: TcxStyle;
    cxImageList1: TcxImageList;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmSUID: TdmSUID;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
