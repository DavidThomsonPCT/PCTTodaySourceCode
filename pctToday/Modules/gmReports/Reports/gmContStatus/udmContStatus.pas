unit udmContStatus;

interface

uses
  SysUtils, Classes, DB, ImgList, Controls, ADODB, cxStyles, System.ImageList;

type
  TdmContStatus = class(TDataModule)
    dsReport: TDataSource;
    imgLstButtonGlyphs: TImageList;
    dbMPCS: TADOConnection;
    qryReport: TADOQuery;
    ADOCommand1: TADOCommand;
    dbGasBinder: TADOConnection;
    dsSearchGB: TDataSource;
    qrySearchGB: TADOQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmContStatus: TdmContStatus;

implementation
uses  uGasBinder;

{$R *.dfm}

end.
