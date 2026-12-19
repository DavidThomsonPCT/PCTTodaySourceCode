unit ufrmLostJobs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  ExtCtrls, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxMemo, cxCalendar, cxCurrencyEdit,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, Data.Win.ADODB, cxContainer, cxDBEdit,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, dxUIAClasses;

type
  TfrmLostJobs = class(TForm)
    qryLostJobs: TADODataSet;
    dsLostJobs: TDataSource;
    pnlCompetitorInfo: TJvCaptionPanel;
    Label1: TLabel;
    edtCompanyName: TcxDBTextEdit;
    qryCompetitor: TADODataSet;
    dsCompetitor: TDataSource;
    pnlLostJobs: TJvCaptionPanel;
    grdLostJobs: TcxGrid;
    tvLostJobs: TcxGridDBTableView;
    tvLostJobsCompetitorID: TcxGridDBColumn;
    tvLostJobsJobID: TcxGridDBColumn;
    tvLostJobsJobNum: TcxGridDBColumn;
    tvLostJobsPart: TcxGridDBColumn;
    tvLostJobsContractorID: TcxGridDBColumn;
    tvLostJobsContractor: TcxGridDBColumn;
    tvLostJobsJob_Name: TcxGridDBColumn;
    tvLostJobsJob_Location: TcxGridDBColumn;
    tvLostJobsSales_Initial: TcxGridDBColumn;
    tvLostJobsBidType: TcxGridDBColumn;
    tvLostJobsBidDate: TcxGridDBColumn;
    tvLostJobsBidAmount: TcxGridDBColumn;
    tvLostJobsLFbid: TcxGridDBColumn;
    tvLostJobsBidPerLF: TcxGridDBColumn;
    tvLostJobsLostBidDate: TcxGridDBColumn;
    tvLostJobsLostBidReason: TcxGridDBColumn;
    tvLostJobsLostBidDetail: TcxGridDBColumn;
    tvLostJobsLostComments: TcxGridDBColumn;
    lvLostJobs: TcxGridLevel;
    tvLostJobsProductLine: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvLostJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLostJobsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvLostJobsDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvLostJobsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FCompetitorID: integer;
    FProductLine: String;
    procedure SetCompetitorID(const Value: integer);
    procedure SetProductLine(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    sContractorName: String;
    property CompetitorID: integer read FCompetitorID write SetCompetitorID;
    property ProductLine: String read FProductLine write SetProductLine;
  end;

var
  frmLostJobs: TfrmLostJobs;

implementation

uses udmCompetitors, uGridOperations;

{$R *.dfm}

procedure TfrmLostJobs.FormShow(Sender: TObject);
var
  DateBeginning, DateEnding: TDateTime;
begin
  DateEnding := Date;
  DateBeginning := IncMonth(DateEnding, -36);

  if Length(FProductLine) > 0 then
  begin
  tvLostJobs.DataController.Filter.BeginUpdate;
    try
      tvLostJobs.DataController.Filter.Root.Clear;
      tvLostJobs.DataController.Filter.Root.AddItem(tvLostJobsLostBidDate, foGreaterEqual ,DateBeginning, DateToStr(DateBeginning));
      tvLostJobs.DataController.Filter.Root.AddItem(tvLostJobsLostBidDate, foLessEqual, DateEnding,DateToStr(DateEnding));
      tvLostJobs.DataController.Filter.Root.AddItem(tvLostJobsProductLine, foEqual, FProductLine, QuotedStr(FProductLine));
    finally
      tvLostJobs.DataController.Filter.Active := True;
      tvLostJobs.DataController.Filter.EndUpdate;
    end;

    if (ContainsText(FProductLine, 'Design Service')) then pnlLostJobs.CaptionColor := dmCompetitors.styDesignService.Color;
    if (ContainsText(FProductLine, 'Cabinet')) then pnlLostJobs.CaptionColor := dmCompetitors.styCabinets.Color;
    if (ContainsText(FProductLine, 'Solid Surface')) then pnlLostJobs.CaptionColor := dmCompetitors.stySolidSurface.Color;
    if (ContainsText(FProductLine, 'Flooring')) then pnlLostJobs.CaptionColor := dmCompetitors.styTile.Color;
    if (ContainsText(FProductLine, 'Appliance')) then pnlLostJobs.CaptionColor := dmCompetitors.styAppliances.Color;
    if (ContainsText(FProductLine, 'Window Covering')) then pnlLostJobs.CaptionColor := dmCompetitors.styWindow.Color;
  end
  else
    begin
    tvLostJobs.DataController.Filter.BeginUpdate;
    try
      tvLostJobs.DataController.Filter.Root.Clear;
      tvLostJobs.DataController.Filter.Root.AddItem(tvLostJobsLostBidDate, foGreaterEqual ,DateBeginning, DateToStr(DateBeginning));
      tvLostJobs.DataController.Filter.Root.AddItem(tvLostJobsLostBidDate, foLessEqual, DateEnding,DateToStr(DateEnding));
    finally
      tvLostJobs.DataController.Filter.Active := True;
      tvLostJobs.DataController.Filter.EndUpdate;
    end;
  end;

  SaveGridToRegistry(tvLostJobs);

  qryCompetitor.Close;
  qryCompetitor.Parameters.ParamByName('CompetitorID').Value := FCompetitorID;
  qryCompetitor.Open;

  Caption := 'Lost Jobs to ' + qryCompetitor.FieldByName('CompanyName').AsString;

  qryLostJobs.Close;
  qryLostJobs.Parameters.ParamByName('CompetitorID').Value := FCompetitorID;
  qryLostJobs.Open;
end;

procedure TfrmLostJobs.tvLostJobsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLostJobs.tvLostJobsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    colBidAmount, colBidLF, colBidPerLF: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvLostJobs.GridView = tvLostJobs then
    begin
      colBidAmount    := tvLostJobsbidamount;
      colBidLF        := tvLostJobsLFbid;
      colBidPerLF     := tvLostJobsBidPerLF;
    end;

    ASummary := lvLostJobs.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidLF)];
    if ((V1 > 0) AND (V2 > 0)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvLostJobs.GridView = tvLostJobs then
        Result := tvLostJobs.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colBidAmount, colBidLF, colBidPerLF: TcxGridColumn;
    begin
    // year to date view
      if lvLostJobs.GridView = tvLostJobs then
      begin
        colBidAmount    := tvLostJobsbidamount;
        colBidLF        := tvLostJobsLFbid;
        colBidPerLF     := tvLostJobsBidPerLF;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidLF)];
      AResult := 0;
      if ((V1 > 0) AND (V2 > 0)) then
      begin
        if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidPerLF)] := AResult;
      end;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmLostJobs.tvLostJobsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmLostJobs.tvLostJobsProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := (ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := dmCompetitors.styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := dmCompetitors.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := dmCompetitors.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := dmCompetitors.styTile;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := dmCompetitors.styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := dmCompetitors.styWindow;
end;

procedure TfrmLostJobs.SetCompetitorID(const Value: integer);
begin
  FCompetitorID := Value;
end;

procedure TfrmLostJobs.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

end.
