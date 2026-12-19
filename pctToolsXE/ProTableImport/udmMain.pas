unit udmMain;

interface

uses
  System.SysUtils, System.Classes, System.ImageList, Vcl.ImgList, Vcl.Controls,
  Data.DB, Data.Win.ADODB, cxStyles, cxClasses;

type
  TdmMain = class(TDataModule)
    ConnETiger: TADOConnection;
    qryJobInfo: TADOQuery;
    qryParser2: TADOQuery;
    qryParser: TADOQuery;
    cmdJobInfo: TADOCommand;
    qryExtraQry: TADOQuery;
    ConnMPCS: TADOConnection;
    tblFinishes: TADOTable;
    tblFinishesName: TWideStringField;
    tblFinishesAbbreviation: TWideStringField;
    tblMaterials: TADOTable;
    tblMaterialsName: TWideStringField;
    dsPartsList: TDataSource;
    qryPartsList: TADOQuery;
    connMDB: TADOConnection;
    imgList: TImageList;
    ADOCommand1: TADOCommand;
    qryBoxesList: TADOQuery;
    dsBoxesList: TDataSource;
    qrySearch: TADOQuery;
    ADOCommand2: TADOCommand;
    dsSheetGoods: TDataSource;
    qrySheetGoods: TADOQuery;
    qrySearchGB: TADOQuery;
    ConnGasBinder: TADOConnection;
    qryParts: TADOQuery;
    dsParts: TDataSource;
    dsBlue: TDataSource;
    qryBlue: TADOQuery;
    tblPiece: TADOTable;
    tblPiecePieceType: TWideStringField;
    tblPieceBook: TWideStringField;
    ConnDoorCSV: TADOConnection;
    qryCSVParser: TADOQuery;
    cxStyleRepository1: TcxStyleRepository;
    styHeader: TcxStyle;
    styOdd: TcxStyle;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMain: TdmMain;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
