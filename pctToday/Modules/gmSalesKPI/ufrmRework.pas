unit ufrmRework;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxDBData, cxTextEdit, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  System.StrUtils;

type
  TfrmRework = class(TForm)
    qryRepMonthly: TFDQuery;
    qryRepYearly: TFDQuery;
    qryDeptMonthly: TFDQuery;
    qryDeptYearly: TFDQuery;
    JvCaptionPanel1: TJvCaptionPanel;
    tvRepMonthly: TcxGridDBTableView;
    lvRepMonthly: TcxGridLevel;
    grdRepMonthly: TcxGrid;
    dsRepMonthly: TDataSource;
    dsRepYearly: TDataSource;
    dsDeptMonthly: TDataSource;
    dsDeptYearly: TDataSource;
    tvRepMonthlySales_Initial: TcxGridDBColumn;
    tvRepMonthlyFinalizedAmount: TcxGridDBColumn;
    tvRepMonthlyReworkCost: TcxGridDBColumn;
    tvRepMonthlyGoal: TcxGridDBColumn;
    tvRepMonthlyActual: TcxGridDBColumn;
    tvRepMonthlyGoalPerc: TcxGridDBColumn;
    tvRepMonthlyTheDifference: TcxGridDBColumn;
    JvCaptionPanel2: TJvCaptionPanel;
    grdRepYearly: TcxGrid;
    tvRepYearly: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    tvRepYearlyFinalizedAmount: TcxGridDBColumn;
    tvRepYearlyReworkCost: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    tvRepYearlyActual: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    lvRepYearly: TcxGridLevel;
    JvCaptionPanel3: TJvCaptionPanel;
    grdDeptMonthly: TcxGrid;
    tvDeptMonthly: TcxGridDBTableView;
    cxGridDBColumn8: TcxGridDBColumn;
    tvDeptMonthlyFinalizedAmount: TcxGridDBColumn;
    tvDeptMonthlyReworkCost: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    tvDeptMonthlyActual: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    lvDeptMonthly: TcxGridLevel;
    JvCaptionPanel4: TJvCaptionPanel;
    grdDeptYearly: TcxGrid;
    tvDeptYearly: TcxGridDBTableView;
    cxGridDBColumn15: TcxGridDBColumn;
    tvDeptYearlyFinalizedAmount: TcxGridDBColumn;
    tvDeptYearlyReworkCost: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    tvDeptYearlyActual: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridDBColumn21: TcxGridDBColumn;
    lvDeptYearly: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure tvRepMonthlyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRepMonthlyActualStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvRepMonthlyTheDifferenceStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cxGridDBColumn7StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cxGridDBColumn5StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvRepMonthlyDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvRepYearlyDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvDeptMonthlyDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvDeptYearlyDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvDeptMonthlyActualStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FReportDate: TDateTime;
    { Private declarations }
  public
    { Public declarations }
    property ReportDate: TDateTime read FReportDate write FReportDate;
  end;

var
  frmRework: TfrmRework;

implementation

{$R *.dfm}

uses udmSalesKPI;

procedure TfrmRework.cxGridDBColumn5StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  scellValue: String;
  fcellValue: Real;
  colDiff: TcxCustomGridTableItem;
begin
  inherited;
  colDiff := (Sender as TcxGridDBTableView).GetColumnByFieldName('TheDifference');

  scellValue := VarToStr(ARecord.Values[colDiff.Index]);
  if Length(scellValue) = 0 then exit;

  fcellValue := StrToFloatDef(scellValue,0);

  if fcellValue <= 0 then
    aStyle := dmSalesKPI.styGreen
  else
    aStyle := dmSalesKPI.styRed;
end;

procedure TfrmRework.cxGridDBColumn7StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  scellValue: String;
  fcellValue: Real;
begin
  inherited;
  scellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(scellValue) = 0 then exit;

  fcellValue := StrToFloatDef(scellValue,0);

  if fcellValue <= 0 then
    aStyle := dmSalesKPI.styGreen
  else
    aStyle := dmSalesKPI.styRed;
end;

procedure TfrmRework.FormShow(Sender: TObject);
begin
  JvCaptionPanel1.Caption := StringReplace(JvCaptionPanel1.Caption,'mm/dd/yy',FormatDateTime('mm/dd/yy', FReportDate),[]);
  JvCaptionPanel1.Caption := StringReplace(JvCaptionPanel1.Caption,'<month>',FormatDateTime('mmmm', FReportDate),[]);

  JvCaptionPanel2.Caption := StringReplace(JvCaptionPanel2.Caption,'mm/dd/yy',FormatDateTime('mm/dd/yy', FReportDate),[]);
  JvCaptionPanel2.Caption := StringReplace(JvCaptionPanel2.Caption,'<month>',FormatDateTime('mmmm', FReportDate),[]);

  JvCaptionPanel3.Caption := StringReplace(JvCaptionPanel3.Caption,'mm/dd/yy',FormatDateTime('mm/dd/yy', FReportDate),[]);
  JvCaptionPanel3.Caption := StringReplace(JvCaptionPanel3.Caption,'<month>',FormatDateTime('mmmm', FReportDate),[]);

  JvCaptionPanel4.Caption := StringReplace(JvCaptionPanel4.Caption,'mm/dd/yy',FormatDateTime('mm/dd/yy', FReportDate),[]);
  JvCaptionPanel4.Caption := StringReplace(JvCaptionPanel4.Caption,'<month>',FormatDateTime('mmmm', FReportDate),[]);

  qryRepMonthly.Close;
  qryRepMonthly.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryRepMonthly.Open();

  qryRepYearly.Close;
  qryRepYearly.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryRepYearly.Open();

  qryDeptMonthly.Close;
  qryDeptMonthly.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryDeptMonthly.Open();

  qryDeptYearly.Close;
  qryDeptYearly.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryDeptYearly.Open();
end;

procedure TfrmRework.tvDeptMonthlyActualStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sActualValue, sGoalValue: String;
  fActualValue, fGoalValue: Real;
  colDiff: TcxCustomGridTableItem;
begin
  inherited;
  sActualValue := VarToStr(ARecord.Values[Aitem.Index]);
  fActualValue := StrToFloatDef(sActualValue,0);

  colDiff := (Sender as TcxGridDBTableView).GetColumnByFieldName('KPIGoals');
  sGoalValue := VarToStr(ARecord.Values[colDiff.Index]);
  fGoalValue := StrToFloatDef(sGoalValue,0);

  if fActualValue > fGoalValue then
    aStyle := dmSalesKPI.styRed
  else
    aStyle := dmSalesKPI.styGreen;
end;

procedure TfrmRework.tvDeptMonthlyDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  {$region 'CalcFooterSummary'}
  procedure CalcFooterSummary;
  var
    V1, V2, BResult: Variant;
    colReworkCost, colFinalizedAmount, colActual: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvDeptMonthly.GridView = tvDeptMonthly then
    begin
      colReworkCost := tvDeptMonthlyReworkCost;
      colFinalizedAmount := tvDeptMonthlyFinalizedAmount;
      colActual := tvDeptMonthlyActual;
    end;

    ASummary := lvDeptMonthly.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colReworkCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalizedAmount)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colActual)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colActual)] := strToFloat('0.00');
  end;
  {$endregion}

  {$region 'CalcGroupSummaries'}
  procedure CalcGroupSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvDeptMonthly.GridView = tvDeptMonthly then Result := tvDeptMonthly.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colReworkCost, colFinalizedAmount, colActual: TcxGridColumn;
    begin
      // year to date view
      if lvDeptMonthly.GridView = tvDeptMonthly then
      begin
        colReworkCost := tvDeptMonthlyReworkCost;
        colFinalizedAmount := tvDeptMonthlyFinalizedAmount;
        colActual := tvDeptMonthlyActual;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Job Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colReworkCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalizedAmount)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colActual)] := BResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then exit;

      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
    {$endregion}
begin
  CalcFooterSummary;
  CalcGroupSummaries;
end;

procedure TfrmRework.tvDeptYearlyDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  {$region 'CalcFooterSummary'}
  procedure CalcFooterSummary;
  var V1, V2, BResult: Variant;
    colReworkCost, colFinalizedAmount, colActual: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvDeptYearly.GridView = tvDeptYearly then
    begin
      colReworkCost := tvDeptYearlyReworkCost;
      colFinalizedAmount := tvDeptYearlyFinalizedAmount;
      colActual := tvDeptYearlyActual;
    end;

    ASummary := lvDeptYearly.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colReworkCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalizedAmount)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colActual)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colActual)] := strToFloat('0.00');
  end;
  {$endregion}

  {$region 'CalcGroupSummaries'}
  procedure CalcGroupSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvRepMonthly.GridView = tvRepMonthly then Result := tvRepMonthly.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colReworkCost, colFinalizedAmount, colActual: TcxGridColumn;
    begin
      // year to date view
      if lvRepMonthly.GridView = tvRepMonthly then
      begin
        colReworkCost := tvRepMonthlyReworkCost;
        colFinalizedAmount := tvRepMonthlyFinalizedAmount;
        colActual := tvRepMonthlyActual;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Job Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colReworkCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalizedAmount)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colActual)] := BResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then exit;

      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
    {$endregion}
begin
  CalcFooterSummary;
  CalcGroupSummaries;
end;

procedure TfrmRework.tvRepMonthlyActualStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  scellValue: String;
  fcellValue: Real;
  colDiff: TcxCustomGridTableItem;
begin
  inherited;
  colDiff := (Sender as TcxGridDBTableView).GetColumnByFieldName('TheDifference');

  scellValue := VarToStr(ARecord.Values[colDiff.Index]);
  if Length(scellValue) = 0 then exit;

  fcellValue := StrToFloatDef(scellValue,0);

  if fcellValue <= 0 then
    aStyle := dmSalesKPI.styGreen
  else
    aStyle := dmSalesKPI.styRed;
end;

procedure TfrmRework.tvRepMonthlyDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  {$region 'CalcFooterSummary'}
  procedure CalcFooterSummary;
  var V1, V2, BResult: Variant;
    colReworkCost, colFinalizedAmount, colActual: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvRepMonthly.GridView = tvRepMonthly then
    begin
      colReworkCost := tvRepMonthlyReworkCost;
      colFinalizedAmount := tvRepMonthlyFinalizedAmount;
      colActual := tvRepMonthlyActual;
    end;

    ASummary := lvRepMonthly.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colReworkCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalizedAmount)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colActual)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colActual)] := strToFloat('0.00');
  end;
  {$endregion}

  {$region 'CalcGroupSummaries'}
  procedure CalcGroupSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvRepMonthly.GridView = tvRepMonthly then Result := tvRepMonthly.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colReworkCost, colFinalizedAmount, colActual: TcxGridColumn;
    begin
      // year to date view
      if lvRepMonthly.GridView = tvRepMonthly then
      begin
        colReworkCost := tvRepMonthlyReworkCost;
        colFinalizedAmount := tvRepMonthlyFinalizedAmount;
        colActual := tvRepMonthlyActual;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Job Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colReworkCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalizedAmount)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colActual)] := BResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then exit;

      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
    {$endregion}
begin
  CalcFooterSummary;
  CalcGroupSummaries;
end;

procedure TfrmRework.tvRepMonthlyEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmRework.tvRepMonthlyTheDifferenceStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  scellValue: String;
  fcellValue: Real;
begin
  inherited;
  scellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(scellValue) = 0 then exit;

  fcellValue := StrToFloatDef(scellValue,0);

  if fcellValue <= 0 then
    aStyle := dmSalesKPI.styGreen
  else
    aStyle := dmSalesKPI.styRed;
end;

procedure TfrmRework.tvRepYearlyDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  {$region 'CalcFooterSummary'}
  procedure CalcFooterSummary;
  var
    V1, V2, BResult: Variant;
    colReworkCost, colFinalizedAmount, colActual: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvRepYearly.GridView = tvRepYearly then
    begin
      colReworkCost := tvRepYearlyReworkCost;
      colFinalizedAmount := tvRepYearlyFinalizedAmount;
      colActual := tvRepYearlyActual;
    end;

    ASummary := lvRepYearly.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colReworkCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalizedAmount)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colActual)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colActual)] := strToFloat('0.00');
  end;
  {$endregion}

  {$region 'CalcGroupSummaries'}
  procedure CalcGroupSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvRepYearly.GridView = tvRepYearly then Result := tvRepYearly.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colReworkCost, colFinalizedAmount, colActual: TcxGridColumn;
    begin
      // year to date view
      if lvRepYearly.GridView = tvRepYearly then
      begin
        colReworkCost := tvRepYearlyReworkCost;
        colFinalizedAmount := tvRepYearlyFinalizedAmount;
        colActual := tvRepYearlyActual;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Job Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colReworkCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalizedAmount)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colActual)] := BResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then exit;

      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
    {$endregion}
begin
  CalcFooterSummary;
  CalcGroupSummaries;
end;

end.
