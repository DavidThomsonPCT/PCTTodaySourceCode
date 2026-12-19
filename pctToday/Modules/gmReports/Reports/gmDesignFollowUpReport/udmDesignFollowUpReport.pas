unit udmDesignFollowUpReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmDesignFollowUpReport = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsDesignFollowUp: TDataSource;
    qryDesignFollowUp: TADOQuery;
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
  dmDesignFollowUpReport: TdmDesignFollowUpReport;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ugasBinder;

end.
