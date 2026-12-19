unit udmVendorSpendingReport;

interface

uses
  SysUtils, Classes, DB, ADODB, ImgList, Controls, uAppLog, Forms, Windows,
  cxStyles, cxClasses, System.ImageList;

type
  TdmVendorSpendingReport = class(TDataModule)
    dbMPCS: TADOConnection;
    imgList: TImageList;
    dsVendorSpending: TDataSource;
    qryVendorSpending: TADOQuery;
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
  dmVendorSpendingReport: TdmVendorSpendingReport;

implementation

{$R *.dfm}

uses
  udmGASBinder, StrUtils, ugasBinder;

end.
