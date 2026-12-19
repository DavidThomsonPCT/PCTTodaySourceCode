unit udmDocViewer;

interface

uses
  SysUtils, Classes, DB, ADODB;

type
  TdmDocViewer = class(TDataModule)
    dbDocView: TADOConnection;
    dsPictures: TDataSource;
    qryPictures: TADOQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDocViewer: TdmDocViewer;

implementation

{$R *.dfm}

end.
