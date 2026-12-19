unit udmLeadsContactsChangeLog;

interface

uses
  SysUtils, Classes, DB, ImgList, Controls, ADODB, cxStyles, System.ImageList;

type
  TdmLeadsContactsChangeLog = class(TDataModule)
    dsReport: TDataSource;
    imgLstButtonGlyphs: TImageList;
    dbMPCS: TADOConnection;
    qryReport: TADOQuery;
    ADOCommand1: TADOCommand;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmLeadsContactsChangeLog: TdmLeadsContactsChangeLog;

implementation

{$R *.dfm}

end.
