unit udmWindowFollowUpReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmWindowFollowUpReport = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsWindowFollowUp: TDataSource;
    qryWindowFollowUp: TADOQuery;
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
  dmWindowFollowUpReport: TdmWindowFollowUpReport;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ugasBinder;

end.
