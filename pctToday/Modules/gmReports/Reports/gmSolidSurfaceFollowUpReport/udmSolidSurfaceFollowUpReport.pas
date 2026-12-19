unit udmSolidSurfaceFollowUpReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmSolidSurfaceFollowUpReport = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsSolidSurfaceFollowUp: TDataSource;
    qrySolidSurfaceFollowUp: TADOQuery;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    qryLookup: TADOQuery;
    dsLookup: TDataSource;
  private
    { Private declarations }
    AppLog: TLogFile;
  public
    { Public declarations }
end;

var
  dmSolidSurfaceFollowUpReport: TdmSolidSurfaceFollowUpReport;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ugasBinder;

end.
