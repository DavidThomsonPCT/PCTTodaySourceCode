unit ufrmPullUp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit, cxTextEdit, cxCalendar;

type
  TfrmPullUp = class(TForm)
    tvPullUp: TcxGridDBTableView;
    lvPullUp: TcxGridLevel;
    grdPullUp: TcxGrid;
    qryPullUp: TADODataSet;
    dsPullUp: TDataSource;
    tvPullUpID: TcxGridDBColumn;
    tvPullUpJobNum: TcxGridDBColumn;
    tvPullUpPart: TcxGridDBColumn;
    tvPullUpContractor: TcxGridDBColumn;
    tvPullUpJob_Name: TcxGridDBColumn;
    tvPullUpMfg_Start: TcxGridDBColumn;
    tvPullUppd_DaysStartCommit: TcxGridDBColumn;
    tvPullUpSite_Ready_Date: TcxGridDBColumn;
    tvPullUpDaysBetween_CommitSite: TcxGridDBColumn;
    tvPullUpCommittedDeliveryDateWeek: TcxGridDBColumn;
    tvPullUpCommitted_Delivery_Date: TcxGridDBColumn;
    tvPullUpMfg_7_DaysOut: TcxGridDBColumn;
    tvPullUpCommitted_Delivery_Qualifier: TcxGridDBColumn;
    tvPullUpPreSched_Notes: TcxGridDBColumn;
    tvPullUpReschedule_FSA: TcxGridDBColumn;
    tvPullUpReschedule_LF: TcxGridDBColumn;
    tvPullUpConfirmed_FSA: TcxGridDBColumn;
    tvPullUpConfirmed_LF: TcxGridDBColumn;
    tvPullUpFinalized_Sales_Amount: TcxGridDBColumn;
    tvPullUpLF_Size_Final: TcxGridDBColumn;
    tvPullUpEarliestDelvDate: TcxGridDBColumn;
    tvPullUpEarlyAvailDayCount: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    tvPullUpSalesInitial: TcxGridDBColumn;
    styYellow: TcxStyle;
    procedure tvPullUpMfg_7_DaysOutStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPullUpEarlyAvailDayCountStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPullUp: TfrmPullUp;

implementation

{$R *.dfm}

uses udmDeliveryForecast;

procedure TfrmPullUp.FormShow(Sender: TObject);
begin
  qryPullUp.Close;
  qryPullUp.Open;
end;

procedure TfrmPullUp.tvPullUpEarlyAvailDayCountStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  scellValue: String;
  iCellValue: integer;
begin
  inherited;
  scellValue := VarToStr(ARecord.Values[Aitem.Index]);
  iCellValue := StrToINtDef(sCellValue, 0);
  if iCellValue > 0 then aStyle := styYellow;
end;

procedure TfrmPullUp.tvPullUpMfg_7_DaysOutStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  EarlyColumn: TcxCustomGridTableItem;
  scellValue: String;
  iCellValue: integer;
begin
  EarlyColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('EarlyAvailDayCount');

  scellValue := VarToStr(ARecord.Values[EarlyColumn.Index]);
  iCellValue := StrToINtDef(sCellValue, 0);
  if iCellValue > 0 then aStyle := styYellow;
end;

end.
