unit ufrmCheckResult;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, cxCalendar, DateUtils, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxCurrencyEdit,
  Vcl.AppEvnts;

type
  TfrmCheckResult = class(TPCTSecureForm)
    cxGrid: TcxGrid;
    gvCheckResults: TcxGridDBTableView;
    gvCheckResultsJobNum: TcxGridDBColumn;
    gvCheckResultsPart: TcxGridDBColumn;
    gvCheckResultsCurrentPercent: TcxGridDBColumn;
    gvCheckResultsTotalAddedPercent: TcxGridDBColumn;
    gvCheckResultsctjobid: TcxGridDBColumn;
    Level1: TcxGridLevel;
    gvCheckResultsPercentDate: TcxGridDBColumn;
    gvCheckResultsShipped: TcxGridDBColumn;
    gvCheckResultsSales_Class: TcxGridDBColumn;
    gvCheckResultsContractor: TcxGridDBColumn;
    gvCheckResultsJob_Name: TcxGridDBColumn;
    gvCheckResultsJob_Location: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvCheckResultsCurrentPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvCheckResultsShippedGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvCheckResultsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCheckResult: TfrmCheckResult;

implementation
uses udmWIP, ufrmWIP;

{$R *.dfm}

procedure TfrmCheckResult.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmCheckResult.FormShow(Sender: TObject);
begin
  inherited;
  with dmWIP.qryCheckResults do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Check_Sum_WIP ');
    sql.Add('WHERE WIPPercent <> ROUND(AddedWIP,2) ');
    Open;
  end;
end;

procedure TfrmCheckResult.gvCheckResultsCurrentPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) OR (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmCheckResult.gvCheckResultsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCheckResult.gvCheckResultsShippedGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  DateVal: TDateTime;
  sDate: String;
begin
  inherited;
  if Pos(':',AText) > 0 then
  begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText <> '' then
  begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then
    begin
      sDate[1] := #0;
      sDate[2] := #0;
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;

end.
