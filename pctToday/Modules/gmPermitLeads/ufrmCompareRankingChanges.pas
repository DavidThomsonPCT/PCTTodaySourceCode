unit ufrmCompareRankingChanges;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, cxCurrencyEdit, cxTextEdit, Vcl.ComCtrls, Vcl.ToolWin,
  cxGridExportLink, Vcl.StdCtrls;

type
  TfrmCompareRankingChanges = class(TForm)
    pnlToolBar: TPanel;
    tvCompare: TcxGridDBTableView;
    lvCompare: TcxGridLevel;
    grdCompare: TcxGrid;
    qryCompare: TADODataSet;
    dsCompare: TDataSource;
    tvCompareRank: TcxGridDBColumn;
    tvCompareNewRemodel: TcxGridDBColumn;
    tvCompareLowValue: TcxGridDBColumn;
    tvCompareHighValue: TcxGridDBColumn;
    tvComparePermitsCount: TcxGridDBColumn;
    tvCompareNewLowValue: TcxGridDBColumn;
    tvCompareNewHighValue: TcxGridDBColumn;
    tvCompareNewPermitsCount: TcxGridDBColumn;
    tvCompareDifference: TcxGridDBColumn;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnExtractToExcel: TToolButton;
    ToolButton1: TToolButton;
    SaveDialog1: TSaveDialog;
    btnDateRange: TToolButton;
    lblDateRange: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnExtractToExcelClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
  private
    DateBeginning, DateEnding: TDateTime;
    FNewUpper1: Currency;
    FNewLower2: Currency;
    FNewLower3: Currency;
    FNewLower4: Currency;
    FNewUpper2: Currency;
    FNewUpper3: Currency;
    FRemodelLower2: Currency;
    FRemodelLower3: Currency;
    FRemodelLower4: Currency;
    FRemodelUpper2: Currency;
    FRemodelUpper3: Currency;
    FRemodelUpper1: Currency;
    procedure SetNewUpper1(const Value: Currency);
    procedure SetNewLower2(const Value: Currency);
    procedure SetNewLower3(const Value: Currency);
    procedure SetNewLower4(const Value: Currency);
    procedure SetNewUpper2(const Value: Currency);
    procedure SetNewUpper3(const Value: Currency);
    procedure SetRemodelLower2(const Value: Currency);
    procedure SetRemodelLower3(const Value: Currency);
    procedure SetRemodelLower4(const Value: Currency);
    procedure SetRemodelUpper1(const Value: Currency);
    procedure SetRemodelUpper2(const Value: Currency);
    procedure SetRemodelUpper3(const Value: Currency);
    { Private declarations }
    procedure GetData;
  public
    { Public declarations }
    property NewUpper1: Currency read FNewUpper1 write SetNewUpper1;
    property NewLower2: Currency read FNewLower2 write SetNewLower2;
    property NewUpper2: Currency read FNewUpper2 write SetNewUpper2;
    property NewLower3: Currency read FNewLower3 write SetNewLower3;
    property NewUpper3: Currency read FNewUpper3 write SetNewUpper3;
    property NewLower4: Currency read FNewLower4 write SetNewLower4;
    property RemodelUpper1: Currency read FRemodelUpper1 write SetRemodelUpper1;
    property RemodelLower2: Currency read FRemodelLower2 write SetRemodelLower2;
    property RemodelUpper2: Currency read FRemodelUpper2 write SetRemodelUpper2;
    property RemodelLower3: Currency read FRemodelLower3 write SetRemodelLower3;
    property RemodelUpper3: Currency read FRemodelUpper3 write SetRemodelUpper3;
    property RemodelLower4: Currency read FRemodelLower4 write SetRemodelLower4;
  end;

var
  frmCompareRankingChanges: TfrmCompareRankingChanges;

implementation

{$R *.dfm}

uses udmJobLeads, ufrmPermitsDateRange;

{ TfrmCompareRankingChanges }

procedure TfrmCompareRankingChanges.btnDateRangeClick(Sender: TObject);
var
  frmPermitsDateRange : TfrmPermitsDateRange;
begin
  DateEnding := Date;
  DateBeginning := DateEnding - 365;
  frmPermitsDateRange := TfrmPermitsDateRange.Create(Self);
  try
    frmPermitsDateRange.Top:= btnDateRange.Top + 20;
    frmPermitsDateRange.Left:= btnDateRange.Left + btnDateRange.Width;
    frmPermitsDateRange.StartDate := DateBeginning;
    frmPermitsDateRange.EndDate := DateEnding;

    if frmPermitsDateRange.ShowModal = mrOK then
    begin
      DateBeginning := frmPermitsDateRange.StartDate;
      DateEnding    := frmPermitsDateRange.EndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    end;
  finally
    frmPermitsDateRange.Release;
  end;
  GetData;
end;

procedure TfrmCompareRankingChanges.btnExtractToExcelClick(Sender: TObject);
begin
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdCompare, False, True, True, 'xls');
  end;
end;

procedure TfrmCompareRankingChanges.FormShow(Sender: TObject);
begin
  DateEnding := Date;
  DateBeginning := DateEnding - 365;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
  GetData;
end;

procedure TfrmCompareRankingChanges.GetData;
begin
  Screen.Cursor := crSQLWait;
  qryCompare.Close;
  qryCompare.Parameters.ParamByName('StartDate').Value := DateBeginning;
  qryCompare.Parameters.ParamByName('EndDate').Value := DateEnding;
  qryCompare.Parameters.ParamByName('NewUpper1').Value := NewUpper1;
  qryCompare.Parameters.ParamByName('NewLower2').Value := NewLower2;
  qryCompare.Parameters.ParamByName('NewUpper2').Value := NewUpper2;
  qryCompare.Parameters.ParamByName('NewLower3').Value := NewLower3;
  qryCompare.Parameters.ParamByName('NewUpper3').Value := NewUpper3;
  qryCompare.Parameters.ParamByName('NewLower4').Value := NewLower4;
  qryCompare.Parameters.ParamByName('RemodelUpper1').Value := RemodelUpper1;
  qryCompare.Parameters.ParamByName('RemodelLower2').Value := RemodelLower2;
  qryCompare.Parameters.ParamByName('RemodelUpper2').Value := RemodelUpper2;
  qryCompare.Parameters.ParamByName('RemodelLower3').Value := RemodelLower3;
  qryCompare.Parameters.ParamByName('RemodelUpper3').Value := RemodelUpper3;
  qryCompare.Parameters.ParamByName('RemodelLower4').Value := RemodelLower4;
  qryCompare.Open;
  Screen.Cursor := crDefault;
  tvCompare.DataController.Groups.FullExpand;
end;

procedure TfrmCompareRankingChanges.SetNewLower2(const Value: Currency);
begin
  FNewLower2 := Value;
end;

procedure TfrmCompareRankingChanges.SetNewLower3(const Value: Currency);
begin
  FNewLower3 := Value;
end;

procedure TfrmCompareRankingChanges.SetNewLower4(const Value: Currency);
begin
  FNewLower4 := Value;
end;

procedure TfrmCompareRankingChanges.SetNewUpper1(const Value: Currency);
begin
  FNewUpper1 := Value;
end;

procedure TfrmCompareRankingChanges.SetNewUpper2(const Value: Currency);
begin
  FNewUpper2 := Value;
end;

procedure TfrmCompareRankingChanges.SetNewUpper3(const Value: Currency);
begin
  FNewUpper3 := Value;
end;

procedure TfrmCompareRankingChanges.SetRemodelLower2(const Value: Currency);
begin
  FRemodelLower2 := Value;
end;

procedure TfrmCompareRankingChanges.SetRemodelLower3(const Value: Currency);
begin
  FRemodelLower3 := Value;
end;

procedure TfrmCompareRankingChanges.SetRemodelLower4(const Value: Currency);
begin
  FRemodelLower4 := Value;
end;

procedure TfrmCompareRankingChanges.SetRemodelUpper1(const Value: Currency);
begin
  FRemodelUpper1 := Value;
end;

procedure TfrmCompareRankingChanges.SetRemodelUpper2(const Value: Currency);
begin
  FRemodelUpper2 := Value;
end;

procedure TfrmCompareRankingChanges.SetRemodelUpper3(const Value: Currency);
begin
  FRemodelUpper3 := Value;
end;

end.
