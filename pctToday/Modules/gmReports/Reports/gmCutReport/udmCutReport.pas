unit udmCutReport;

interface

uses
  SysUtils, Classes, DB, ImgList, Controls, ADODB, cxStyles, System.ImageList;

type
  TdmCutReport = class(TDataModule)
    dsReport: TDataSource;
    imgLstButtonGlyphs: TImageList;
    dsJobCosting: TDataSource;
    dsJobCostingComments: TDataSource;
    dbMPCS: TADOConnection;
    qryReport: TADOQuery;
    tblJobCosting: TADOTable;
    tblJobCostingComments: TADOTable;
    qryDataEntryView: TADOQuery;
    dsQryDataEntryView: TDataSource;
    procedure tblJobCostingsqlBeforeEdit(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmCutReport: TdmCutReport;

implementation

{$R *.dfm}

procedure TdmCutReport.tblJobCostingsqlBeforeEdit(
  DataSet: TDataSet);
begin
  if DataSet.State <> dsInsert then
    Abort;    
end;

end.
