unit ufrmJobCosting;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, dxSkinsCore, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, StdCtrls, cxCurrencyEdit, DB, cxMaskEdit, cxLabel,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxDBData, cxCalendar, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmJobCosting = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    JvCaptionPanel2: TJvCaptionPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    edCabinetsCost: TcxDBCurrencyEdit;
    edOptionsCost: TcxDBCurrencyEdit;
    edFinishCost: TcxDBCurrencyEdit;
    edDeliveryCost: TcxDBCurrencyEdit;
    edInstallCost: TcxDBCurrencyEdit;
    edTouchupCost: TcxDBCurrencyEdit;
    edTotalCost: TcxDBCurrencyEdit;
    edGrossProfit: TcxDBCurrencyEdit;
    btnCalculate2: TButton;
    lblAdjustedLF: TcxLabel;
    lblCabinetCost: TcxLabel;
    lblComputerCost: TcxLabel;
    lblGrossProfit: TcxLabel;
    lblGrossProfitPerLF: TcxLabel;
    lblFactor: TcxLabel;
    edAdjustedLF: TcxDBMaskEdit;
    edCabinetCost: TcxDBCurrencyEdit;
    edComputerCost: TcxDBCurrencyEdit;
    btnCalculate1: TButton;
    edMarginGrossProfit: TcxDBCurrencyEdit;
    edGrossProfitPerLF: TcxDBCurrencyEdit;
    edJobMargin: TcxDBMaskEdit;
    edSalesMargin: TcxDBMaskEdit;
    edFinalizedAmount: TcxCurrencyEdit;
    Label11: TLabel;
    edReferralCost: TcxDBCurrencyEdit;
    GroupBox1: TGroupBox;
    cxGrid1: TcxGrid;
    gvJobs: TcxGridDBTableView;
    gvJobsID: TcxGridDBColumn;
    gvJobsJobNum: TcxGridDBColumn;
    gvJobsPart: TcxGridDBColumn;
    gvJobsSales_Amount: TcxGridDBColumn;
    gvJobsFinalized_Sales: TcxGridDBColumn;
    gvJobsFinalized_Sales_Amount: TcxGridDBColumn;
    gvJobsFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    gvJobsTotalCost: TcxGridDBColumn;
    gvJobsCabinetCost: TcxGridDBColumn;
    gvJobsComputerCost: TcxGridDBColumn;
    gvJobsJobMargin: TcxGridDBColumn;
    gvJobsFactor: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Label20: TLabel;
    edTotalFinalized: TcxCurrencyEdit;
    Label12: TLabel;
    edTotalJobMarkup: TcxCurrencyEdit;
    Label13: TLabel;
    edTotalCabMarkup: TcxCurrencyEdit;
    procedure CalculateCost;
    procedure CalculateMargin;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edCabinetsCostExit(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edCabinetsCostPropertiesEditValueChanged(Sender: TObject);
    procedure btnCalculate1Click(Sender: TObject);
    procedure edAdjustedLFKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvJobsDataControllerSummaryAfterSummary(ASender: TcxDataSummary);
  private
    { Private declarations }
  public
    { Public declarations }
    sCostJobID, sCostID, sAction, sJobNum : String;
    vTotalFinalized, vTotalCabMarkup, vTotalJobMarkup : Variant;
  end;

var
  frmJobCosting: TfrmJobCosting;

implementation
uses ufrmJobDataEntry, udmJobDataEntry, uGasBinder ;

{$R *.dfm}

procedure TfrmJobCosting.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmJobDataEntry.qryJobCosting.Cancel;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmJobCosting.btnPostClick(Sender: TObject);
var
  sSql, sGrossFinalized, sGrossLF : String;
begin
  inherited;
  Toolbar1.SetFocus;

  sGrossFinalized := edFinalizedAmount.Text;
  sGrossLF        := edAdjustedLF.Text;

  with dmJobDataEntry.qryJobCosting do
  begin
    if sAction = 'INSERT' then
    begin
      FieldValues['GrossFinalizedAmount'] := sGrossFinalized;
      FieldValues['ExternalID'] := sCostJobID;
      FieldValues['CostingBy']  := gasBinder.UserID;
      FieldValues['CostingDate']:= Now;
      Post;
    end
    else
    if sAction = 'EDIT' then
    begin
      Edit;
      FieldValues['GrossFinalizedAmount'] := sGrossFinalized;
      FieldValues['CostingBy']  := gasBinder.UserID;
      FieldValues['CostingDate']:= Now;
      Post;
    end;
  end;

  if edFinalizedAmount.Value <> 0 then
  begin
    //double post Gross Finalized Amount to PCJobData
    sSql :=
      'UPDATE PCJobData '+
      ' SET Finalized_Sales_Amount_Gross = '''+FloatToStr(edFinalizedAmount.Value)+
        ''', LF_Size_Final_Gross = '''+sGrossLF+
        ''' WHERE ID = '''+sCostJobID+''' ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  //POST TO MAIN JOB TABLE
  sSql := 'UPDATE PCJobData SET pd_TotalFinalized = '''+vTotalFinalized+''', pd_TotalJobMarkup = '''+vTotalJobMarkup+''', ';
  sSql := sSql + 'pd_TotalCabMarkup = '''+vTotalCabMarkup+''' WHERE JobNum = '''+sJobNum+''' ';
  dmJobDataEntry.ADOCommand1.CommandText := sSql;
  dmJobDataEntry.ADOCommand1.Execute;

  dmJobDataEntry.qryJobs.Close;
  dmJobDataEntry.qryJobs.Open;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmJobCosting.btnCalculate1Click(Sender: TObject);
begin
  inherited;
  CalculateMargin;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobCosting.CalculateCost;
begin
  inherited;

  edTotalCost.Value :=
    edCabinetsCost.Value +
     edOptionsCost.Value +
      edFinishCost.Value +
       edDeliveryCost.Value +
        edInstallCost.Value +
         edTouchupCost.Value +
          edReferralCost.Value;

  if edTotalCost.Value = 0 then
  begin
    edGrossProfit.Value := 0;
    edJobMargin.Text    := '';
  end
  else
  begin
    edGrossProfit.Value := edFinalizedAmount.Value - edTotalCost.Value;
    edJobMargin.Text := FloatToStr((Round((edFinalizedAmount.Value / edTotalCost.Value) * 100))/100);
  end;
end;

procedure TfrmJobCosting.CalculateMargin;
begin
  inherited;

  edMarginGrossProfit.Value := (edCabinetCost.Value - edComputerCost.Value);

  if edAdjustedLF.EditingValue = 0 then
    edGrossProfitPerLF.Value := 0
  else
    edGrossProfitPerLF.Value := (edMarginGrossProfit.Value / edAdjustedLF.EditingValue * 100)/100;

  if edComputerCost.Value = 0 then
    edSalesMargin.Text := ''
  else
    edSalesMargin.Text := FloatToStr((Round((edCabinetCost.Value / edComputerCost.Value) * 100))/100);
end;


procedure TfrmJobCosting.edAdjustedLFKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmJobCosting.edCabinetsCostExit(Sender: TObject);
begin
  inherited;
  CalculateCost;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobCosting.edCabinetsCostPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobCosting.FormCreate(Sender: TObject);
begin
  FormRev := '1.2f';
  inherited;
end;

procedure TfrmJobCosting.FormShow(Sender: TObject);
var
  sGrossFinalized : String;
begin
  inherited;
  Toolbar1.SetFocus;

  with dmJobDataEntry.qryJobCosting do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT *');
    sql.add('FROM JobCosting WHERE ExternalID = ''' + sCostJobID + '''');
    Open;
    sGrossFinalized := VarToStr(FieldValues['GrossFinalizedAmount']);
  end;

  if sGrossFinalized = '' then
    edFinalizedAmount.Value := frmJobDataEntry.edFinalizedAmount.Value
  else
    edFinalizedAmount.Value := StrToFloat(sGrossFinalized);

  with dmJobDataEntry.qryJobs do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM DataEntryView WHERE JobNum = '''+sJobNum+''' ORDER By Finalized_Sales');
    Open;
  end;

  edTotalFinalized.Value := vTotalFinalized;
  edTotalJobMarkup.Value := vTotalJobMarkup;
  edTotalCabMarkup.Value := vTotalCabMarkup;

end;

procedure TfrmJobCosting.gvJobsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
var
  colFinalized, colJobMarkup, colCabMarkup : TcxGridColumn;

  procedure CalcFooterSummary;
  var
    V1, V2, V3, V4, V5, V6, V7, V8, V9, AResult, BResult, CResult, DResult: Variant;
    ColCabCost, ColCompCost, ColFactor, ColFinalized, ColFinalized2, ColTotalCost, ColJobMargin, ColTimeOnJob, ColAmountPerTime, ColFinalDesTime,
    ColTrueJobMargin: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    //RELATED JOBS
    if cxGrid1Level1.GridView = gvJobs then
    begin
      ColCabCost  := gvJobsCabinetCost;
      ColCompCost := gvJobsComputerCost;
      ColFactor   := gvJobsFactor;

      ColFinalized  := gvJobsFinalized_Sales_Amount_Gross;
      ColTotalCost  := gvJobsTotalCost;
      ColJobMargin  := gvJobsJobMargin;
    end;

    ASummary := cxGrid1Level1.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalCost)];

    //Cabinet Markup
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');

    //Job Markup
    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then
    begin
      BResult := 0;
      if (V4 > 0) then
        BResult :=   Round((V3 / V4) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat(BResult);
    end

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if cxGrid1Level1.GridView = gvJobs then
        Result := gvJobs.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, V5, V6, AResult, BResult, CResult, DResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor, ColFinalized, ColFinalized2,
      ColTotalCost, ColJobMargin, ColTimeOnJob, ColAmountPerTime, ColFinalDesTime, ColTrueJobMargin: TcxGridColumn;
    begin

      //RELATED JOBS
      if cxGrid1Level1.GridView = gvJobs then
      begin
        ColCabCost  := gvJobsCabinetCost;
        ColCompCost := gvJobsComputerCost;
        ColFactor   := gvJobsFactor;

        ColFinalized  := gvJobsFinalized_Sales_Amount_Gross;
        ColTotalCost  := gvJobsTotalCost;
        ColJobMargin  := gvJobsJobMargin;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;

      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;

      //Job Markup
      V3 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColFinalized)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColTotalCost)];
      BResult := 0;

      if (V4 > 0) then
        BResult := (Round((V3 / V4) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColJobMargin)] := BResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then Exit;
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

  colFinalized:= gvJobsFinalized_Sales_Amount;
  colJobMarkup:= gvJobsJobMargin;
  colCabMarkup:= gvJobsFactor;

  ASender     := cxGrid1Level1.GridView.DataController.Summary;

  vTotalFinalized := VarToStr(ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalized)]);
  vTotalJobMarkup := VarToStr(ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colJobMarkup)]);
  vTotalCabMarkup := VarToStr(ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colCabMarkup)]);
end;

end.
