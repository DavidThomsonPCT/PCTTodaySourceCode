unit udmApplianceFollowUpReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmApplianceFollowUpReport = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsApplianceFollowUp: TDataSource;
    qryApplianceFollowUp: TADOQuery;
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
  dmApplianceFollowUpReport: TdmApplianceFollowUpReport;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ugasBinder;

end.
