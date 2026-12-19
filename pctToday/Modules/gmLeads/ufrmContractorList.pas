unit ufrmContractorList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, Data.Win.ADODB, Vcl.StdCtrls, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.ExtCtrls, cxCurrencyEdit, cxTextEdit;

type
  TfrmContractorList = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    edtSearch: TEdit;
    qryList: TADODataSet;
    dsList: TDataSource;
    grdList: TcxGrid;
    tvList: TcxGridDBTableView;
    tvListID: TcxGridDBColumn;
    tvListName: TcxGridDBColumn;
    tvListStreet_Number: TcxGridDBColumn;
    tvListStreet_Name: TcxGridDBColumn;
    tvListCity: TcxGridDBColumn;
    tvListState: TcxGridDBColumn;
    tvListZip: TcxGridDBColumn;
    tvListPhone: TcxGridDBColumn;
    tvListLicenseNumber: TcxGridDBColumn;
    tvListAcctStatus: TcxGridDBColumn;
    tvListOwner: TcxGridDBColumn;
    tvListSales_Person: TcxGridDBColumn;
    tvListAccountManagerID: TcxGridDBColumn;
    lvList: TcxGridLevel;
    procedure tvListEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvListCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure edtSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvListDblClick(Sender: TObject);
  private
    { Private declarations }
    FContractorID: integer;
    procedure SetContractorID(const Value: integer);
    procedure GetList(const aSearch: String);
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
  end;

var
  frmContractorList: TfrmContractorList;

implementation

{$R *.dfm}

uses udmLeads;

procedure TfrmContractorList.edtSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    GetList(edtSearch.Text);
  end;

end;

procedure TfrmContractorList.GetList(const aSearch: String);
begin
  qryList.Close;
  qryList.Parameters.ParamByName('Search').Value := aSearch;
  qryList.Open;
end;

procedure TfrmContractorList.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmContractorList.tvListCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractorList.tvListDblClick(Sender: TObject);
var
  iRecordID : integer;
begin
  iRecordID := tvList.Controller.SelectedRecords[0].RecordIndex;
  FContractorID := StrToIntDef(VarToStr(tvList.DataController.GetValue(iRecordID, tvListID.Index)),0);
  Close;
end;

procedure TfrmContractorList.tvListEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
