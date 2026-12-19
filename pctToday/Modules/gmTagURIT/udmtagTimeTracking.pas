unit udmtagTimeTracking;

interface

uses
  System.SysUtils, System.Classes, cxStyles, cxClasses, System.ImageList,
  Vcl.ImgList, Vcl.Controls, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait,
  FireDAC.Comp.Client;

type
  TdmtagTimeTracking = class(TDataModule)
    ButtonImageList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    styBold: TcxStyle;
    conITAssetsV2: TFDConnection;
    styChanged: TcxStyle;
    styGreen: TcxStyle;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmtagTimeTracking: TdmtagTimeTracking;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.


