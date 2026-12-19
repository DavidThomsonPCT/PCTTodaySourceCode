unit udmBidFollowUpReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmBidFollowUpReport = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsBidFollowUp: TDataSource;
    qryBidFollowUp: TADOQuery;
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
  dmBidFollowUpReport: TdmBidFollowUpReport;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ugasBinder;

end.
