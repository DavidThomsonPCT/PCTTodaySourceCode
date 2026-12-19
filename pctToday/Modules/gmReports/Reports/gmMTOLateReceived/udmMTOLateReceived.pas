unit udmMTOLateReceived;

interface

uses
  SysUtils, Classes, DB, ADODB, cxStyles, ImgList, Controls, cxClasses,
  System.ImageList;

type
  TdmMTOLateReceived = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    styRepository: TcxStyleRepository;
    styOddRow: TcxStyle;
    qryReport: TADOQuery;
    dsReport: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMTOLateReceived: TdmMTOLateReceived;

  LOCAL_APP_FOLDER:   ShortString;
  SHARED_APP_FOLDER:  ShortString;
  SHARED_ROOT_FOLDER: ShortString;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;

implementation

{$R *.dfm}

end.
