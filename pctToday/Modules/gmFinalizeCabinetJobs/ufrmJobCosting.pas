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
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList;

type
  TfrmJobCosting = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    lblAdjustedLF: TcxLabel;
    lblCabinetCost: TcxLabel;
    lblComputerCost: TcxLabel;
    lblGrossProfit: TcxLabel;
    lblGrossProfitPerLF: TcxLabel;
    lblFactor: TcxLabel;
    edtAdjustedLF: TcxDBMaskEdit;
    edtCabinetCost: TcxDBCurrencyEdit;
    edtComputerCost: TcxDBCurrencyEdit;
    btnCalculate1: TButton;
    edtMarginGrossProfit: TcxDBCurrencyEdit;
    edtGrossProfitPerLF: TcxDBCurrencyEdit;
    edtSalesMargin: TcxDBMaskEdit;
    GroupBox1: TGroupBox;
    grdCost: TcxGrid;
    tvCost: TcxGridDBTableView;
    tvCostID: TcxGridDBColumn;
    tvCostJobNum: TcxGridDBColumn;
    tvCostPart: TcxGridDBColumn;
    tvCostSales_Amount: TcxGridDBColumn;
    tvCostFinalized_Sales: TcxGridDBColumn;
    tvCostFinalized_Sales_Amount: TcxGridDBColumn;
    tvCostFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    tvCostTotalCost: TcxGridDBColumn;
    tvCostCabinetCost: TcxGridDBColumn;
    tvCostComputerCost: TcxGridDBColumn;
    tvCostJobMargin: TcxGridDBColumn;
    tvCostFactor: TcxGridDBColumn;
    lvCost: TcxGridLevel;
    Label20: TLabel;
    edtTotalFinalized: TcxCurrencyEdit;
    Label12: TLabel;
    edtTotalJobMarkup: TcxCurrencyEdit;
    Label13: TLabel;
    edtTotalCabMarkup: TcxCurrencyEdit;
    datCosting: TFDQuery;
    dsCosting: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryJobCost: TFDQuery;
    dsJobCost: TDataSource;
    updJobByID: TFDCommand;
    updJobByJobNum: TFDCommand;
    Label6: TLabel;
    edtCabinetsCost: TcxDBCurrencyEdit;
    Label1: TLabel;
    edtOptionsCost: TcxDBCurrencyEdit;
    Label5: TLabel;
    edtFinishCost: TcxDBCurrencyEdit;
    Label4: TLabel;
    edtDeliveryCost: TcxDBCurrencyEdit;
    Label2: TLabel;
    edtInstallCost: TcxDBCurrencyEdit;
    Label3: TLabel;
    edtTouchupCost: TcxDBCurrencyEdit;
    Label11: TLabel;
    edtReferralCost: TcxDBCurrencyEdit;
    btnCalculate2: TButton;
    Label7: TLabel;
    edtTotalCost: TcxDBCurrencyEdit;
    Label8: TLabel;
    edtFinalizedAmount: TcxCurrencyEdit;
    Label9: TLabel;
    edtGrossProfit: TcxDBCurrencyEdit;
    Label10: TLabel;
    edtJobMargin: TcxDBMaskEdit;
    edtMaterialCost: TcxDBCurrencyEdit;
    edtMfgLaborCost: TcxDBCurrencyEdit;
    edtOSLaborCost: TcxDBCurrencyEdit;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCalculate1Click(Sender: TObject);
    procedure edtAdjustedLFKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure datCostingNewRecord(DataSet: TDataSet);
    procedure datCostingBeforePost(DataSet: TDataSet);
    procedure tvCostDataControllerSummaryAfterSummary(ASender: TcxDataSummary);
    procedure btnCalculate2Click(Sender: TObject);
  private
    vTotalFinalized, vTotalCabMarkup, vTotalJobMarkup : Variant;
    FUserID: String;
    FJobID: integer;
    FJobNum: integer;
    FAddOnPart: string;
    procedure CalculateCost;
    procedure CalculateMargin;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property JobNum: integer read FJobNum write FJobNum;
    property AddOnPart: string read FAddOnPart write FAddOnPart;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmJobCosting: TfrmJobCosting;

implementation

uses udmFinalizeCabinetJobs;

{$R *.dfm}

procedure TfrmJobCosting.acCancelExecute(Sender: TObject);
begin
  inherited;
  datCosting.Cancel;
end;

procedure TfrmJobCosting.acSaveExecute(Sender: TObject);
var
  sGrossFinalized : String;
begin
  inherited;
  Toolbar1.SetFocus;

  if datCosting.State in [dsEdit,dsInsert] then datCosting.Post;

  if edtFinalizedAmount.Value <> 0 then
  begin
    updJobByID.ParamByName('JobID').AsInteger := FJobID;
    updJobByID.ParamByName('FinalizedAmount').AsFloat := edtFinalizedAmount.Value;
    updJobByID.ParamByName('GrossLF').AsFloat := StrToFloatDef(edtAdjustedLF.Text,0);
    updJobByID.Execute();
  end;

  updJobByJobNum.ParamByName('JobID').AsInteger := FJobID;
  updJobByJobNum.ParamByName('TotalFinalized').AsFloat := StrToFloatDEF(VarToStr(vTotalFinalized),0);
  updJobByJobNum.ParamByName('TotalJobMarkup').AsFloat := StrToFloatDEF(VarToStr(vTotalJobMarkup),0);
  updJobByJobNum.ParamByName('TotalCabMarkup').AsFloat := StrToFloatDEF(VarToStr(vTotalCabMarkup),0);

  datCosting.Close;
  datCosting.ParamByName('JobID').AsInteger := FJobID;
  datCosting.Open();

  qryJobCost.Close;
  qryJobCost.ParamByName('JobNum').AsInteger := FJobNum;
  qryJobCost.ParamByName('AddOnPart').AsString := FAddOnPart;
  qryJobCost.Open();

  sGrossFinalized := VarToStr(datCosting.FieldValues['GrossFinalizedAmount']);

  if sGrossFinalized = '' then
    edtFinalizedAmount.Value := qryJobCost.FieldByName('Finalized_Sales_Amount').AsCurrency
  else
    edtFinalizedAmount.Value := StrToFloat(sGrossFinalized);

  edtTotalFinalized.Value := StrToFloatDEF(VarToStr(vTotalFinalized),0);
  edtTotalJobMarkup.Value := StrToFloatDEF(VarToStr(vTotalJobMarkup),0);
  edtTotalCabMarkup.Value := StrToFloatDEF(VarToStr(vTotalCabMarkup),0);
end;

procedure TfrmJobCosting.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datCosting.Active and (datCosting.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobCosting.btnCalculate1Click(Sender: TObject);
begin
  inherited;
  CalculateMargin;
  acsave.Execute;
end;

procedure TfrmJobCosting.btnCalculate2Click(Sender: TObject);
begin
  CalculateCost;
end;

procedure TfrmJobCosting.CalculateCost;
begin
  inherited;

  edtTotalCost.Value :=
    edtCabinetsCost.Value + edtOptionsCost.Value + edtFinishCost.Value +
      edtDeliveryCost.Value + edtInstallCost.Value + edtTouchupCost.Value +
        edtReferralCost.Value;

  if edtTotalCost.Value = 0 then
  begin
    edtGrossProfit.Value := 0;
    edtJobMargin.Text    := '';
  end
  else
  begin
    edtGrossProfit.Value := edtFinalizedAmount.Value - edtTotalCost.Value;
    edtJobMargin.Text := FloatToStr((Round((edtFinalizedAmount.Value / edtTotalCost.Value) * 100))/100);
  end;
end;

procedure TfrmJobCosting.CalculateMargin;
begin
  inherited;
  edtCabinetsCost.Value := edtComputerCost.Value;

  edtMarginGrossProfit.Value := (edtCabinetCost.Value - edtComputerCost.Value);

  if edtAdjustedLF.EditingValue = 0 then
    edtGrossProfitPerLF.Value := 0
  else
    edtGrossProfitPerLF.Value := (edtMarginGrossProfit.Value / edtAdjustedLF.EditingValue * 100)/100;

  if edtComputerCost.Value = 0 then
    edtSalesMargin.Text := ''
  else
    edtSalesMargin.Text := FloatToStr((Round((edtCabinetCost.Value / edtComputerCost.Value) * 100))/100);
end;

procedure TfrmJobCosting.datCostingBeforePost(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('CostingBy').AsString := FUserID;
  DataSet.FieldByName('CostingDate').AsDateTime := Now;
  DataSet.FieldByName('GrossFinalizedAmount').AsFloat := edtFinalizedAmount.Value;
end;

procedure TfrmJobCosting.datCostingNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('ExternalID').AsInteger := FJobID;
  DataSet.FieldByName('CostingBy').AsString := FUserID;
  DataSet.FieldByName('CostingDate').AsDateTime := Now;
  DataSet.FieldByName('GrossFinalizedAmount').AsFloat := edtFinalizedAmount.Value;
end;

procedure TfrmJobCosting.edtAdjustedLFKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmJobCosting.FormShow(Sender: TObject);
var
  sGrossFinalized : String;
begin
  inherited;
  Toolbar1.SetFocus;

  datCosting.Close;
  datCosting.ParamByName('JobID').AsInteger := FJobID;
  datCosting.Open();

  qryJobCost.Close;
  qryJobCost.ParamByName('JobNum').AsInteger := FJobNum;
  qryJobCost.ParamByName('AddOnPart').AsString := FAddOnPart;
  qryJobCost.Open();

  sGrossFinalized := VarToStr(datCosting.FieldValues['GrossFinalizedAmount']);

  if sGrossFinalized = '' then
    edtFinalizedAmount.Value := qryJobCost.FieldByName('Finalized_Sales_Amount').AsCurrency
  else
    edtFinalizedAmount.Value := StrToFloat(sGrossFinalized);

  edtTotalFinalized.Value := StrToFloatDEF(VarToStr(vTotalFinalized),0);
  edtTotalJobMarkup.Value := StrToFloatDEF(VarToStr(vTotalJobMarkup),0);
  edtTotalCabMarkup.Value := StrToFloatDEF(VarToStr(vTotalCabMarkup),0);
end;

procedure TfrmJobCosting.tvCostDataControllerSummaryAfterSummary(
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
    if lvCost.GridView = tvCost then
    begin
      ColCabCost  := tvCostCabinetCost;
      ColCompCost := tvCostComputerCost;
      ColFactor   := tvCostFactor;

      ColFinalized  := tvCostFinalized_Sales_Amount_Gross;
      ColTotalCost  := tvCostTotalCost;
      ColJobMargin  := tvCostJobMargin;
    end;

    ASummary := lvCost.GridView.DataController.Summary;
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
      if lvCost.GridView = tvCost then
        Result := tvCost.DataController.Groups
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
      if lvCost.GridView = tvCost then
      begin
        ColCabCost  := tvCostCabinetCost;
        ColCompCost := tvCostComputerCost;
        ColFactor   := tvCostFactor;

        ColFinalized  := tvCostFinalized_Sales_Amount_Gross;
        ColTotalCost  := tvCostTotalCost;
        ColJobMargin  := tvCostJobMargin;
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

  colFinalized:= tvCostFinalized_Sales_Amount;
  colJobMarkup:= tvCostJobMargin;
  colCabMarkup:= tvCostFactor;

  ASender     := lvCost.GridView.DataController.Summary;

  vTotalFinalized := VarToStr(ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalized)]);
  vTotalJobMarkup := VarToStr(ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colJobMarkup)]);
  vTotalCabMarkup := VarToStr(ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colCabMarkup)]);
end;

end.
