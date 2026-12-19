unit ufrmSelectionsForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxLabel, cxCurrencyEdit,
  StdCtrls, cxControls, cxContainer, cxEdit, cxTextEdit, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxMemo, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCheckBox, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmSelectionsForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel2: TJvCaptionPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    edWoodFinish: TcxDBCurrencyEdit;
    edDoors: TcxDBCurrencyEdit;
    edKnobs: TcxDBCurrencyEdit;
    edOptFeatures: TcxDBCurrencyEdit;
    edOptCabs: TcxDBCurrencyEdit;
    edBuiltInCabs: TcxDBCurrencyEdit;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edOwner: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edRelease: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    memOptFeatures: TcxDBMemo;
    memOptCabs: TcxDBMemo;
    memBuiltinCabs: TcxDBMemo;
    gvJobs: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvJobsID: TcxGridDBColumn;
    gvJobsJobNum: TcxGridDBColumn;
    gvJobsPart: TcxGridDBColumn;
    gvJobsFinalized_Sales: TcxGridDBColumn;
    gvJobsFinalized_Sales_Amount: TcxGridDBColumn;
    gvJobsSales_Amount: TcxGridDBColumn;
    Label21: TLabel;
    edBase: TcxDBCurrencyEdit;
    memSelComments: TcxDBMemo;
    Label2: TLabel;
    Label4: TLabel;
    Label1: TLabel;
    edFinalizedSalesDate: TcxDBDateEdit;
    edGrandTotal: TcxCurrencyEdit;
    edTotalFinalized: TcxCurrencyEdit;
    edTotalUpgrades: TcxCurrencyEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    cxLabel4: TcxLabel;
    edLotNum: TcxDBTextEdit;
    edPlan: TcxDBTextEdit;
    cbWoodType: TcxDBComboBox;
    cbFinishType: TcxDBComboBox;
    cbDoorStyle: TcxDBComboBox;
    cbKnobs: TcxDBComboBox;
    Label8: TLabel;
    cxLabel7: TcxLabel;
    cbPCTPM: TcxDBComboBox;
    gvJobsFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    gvJobsTotalCost: TcxGridDBColumn;
    gvJobsCabinetCost: TcxGridDBColumn;
    gvJobsComputerCost: TcxGridDBColumn;
    gvJobsJobMargin: TcxGridDBColumn;
    gvJobsFactor: TcxGridDBColumn;
    cbRequired: TcxDBCheckBox;
    Label9: TLabel;
    edTotalJobMarkup: TcxCurrencyEdit;
    Label10: TLabel;
    edTotalCabMarkup: TcxCurrencyEdit;
    Label3: TLabel;
    edTotalCabCost: TcxCurrencyEdit;
    Label11: TLabel;
    edTotalCompCost: TcxCurrencyEdit;
    Label22: TLabel;
    edTotalTotalCost: TcxCurrencyEdit;
    Label23: TLabel;
    edKitchUpg: TcxDBCurrencyEdit;
    Label24: TLabel;
    edConsUpg: TcxDBCurrencyEdit;
    memConsUpg: TcxDBMemo;
    memKitchUpg: TcxDBMemo;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edCabinetSelectionsPropertiesEditValueChanged(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edCabinetSelectionsPropertiesCloseUp(Sender: TObject);
    procedure Calculate;
    procedure edWoodFinishPropertiesEditValueChanged(Sender: TObject);
    procedure cbWoodTypeEnter(Sender: TObject);
    procedure cbWoodTypePropertiesCloseUp(Sender: TObject);
    procedure cbFinishTypeEnter(Sender: TObject);
    procedure cbFinishTypePropertiesCloseUp(Sender: TObject);
    procedure cbDoorStyleEnter(Sender: TObject);
    procedure cbDoorStylePropertiesCloseUp(Sender: TObject);
    procedure cbKnobsEnter(Sender: TObject);
    procedure cbKnobsPropertiesCloseUp(Sender: TObject);
    procedure cbPCTPMEnter(Sender: TObject);
    procedure gvJobsDataControllerSummaryAfterSummary(ASender: TcxDataSummary);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    vTotalFinalized, vTotalJobMarkup, vTotalCabMarkup, vTotalTotalCost, vTotalCabCost, vTotalCompCost : Variant; sJobID, sJobNum, sSelections : String;
  end;

var
  frmSelectionsForm: TfrmSelectionsForm;

implementation
uses ufrmProdSchedule, udmProdSchedule, uGasBinder;

{$R *.dfm}

procedure TfrmSelectionsForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmProdSchedule.qrySelectionsForm.Cancel;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmSelectionsForm.btnPostClick(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmProdSchedule.qrySelectionsForm do begin
    Edit;
//    FieldValues['pd_GrandTotal']    := edGrandTotal.Value;
//    FieldValues['pd_TotalFinalized']:= edTotalFinalized.Value;
//    FieldValues['pd_TotalJobMarkup']:= edTotalJobMarkup.Value;
//    FieldValues['pd_TotalCabMarkup']:= edTotalCabMarkup.Value;
    Post;
  end;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmSelectionsForm.edCabinetSelectionsPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
//  if ((cbRequired.Checked = True) AND (sSelections = 'false')) then begin
//    edLoggedInBy.Text   := gasBinder.UserID;
//    edLoggedInDate.Text := DateToStr(Now);
//  end;
end;

procedure TfrmSelectionsForm.edCabinetSelectionsPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSelectionsForm.edWoodFinishPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  Calculate;
end;

procedure TfrmSelectionsForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if btnPost.Enabled then begin
     if MessageDlg('You have new data that has not been posted to the database.'
                 + #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
       btnPost.Click
     else
       btnCancel.Click;
  end;
end;

procedure TfrmSelectionsForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.2a';
  inherited;

end;


procedure TfrmSelectionsForm.Calculate;
begin
    edTotalUpgrades.Value := edWoodFinish.Value + edDoors.Value + edKnobs.Value + edOptFeatures.Value +
                             edOptCabs.Value + edBuiltinCabs.Value + edKitchUpg.Value + edConsUpg.Value;

    edGrandTotal.Value := edTotalUpgrades.Value + edBase.Value;                             
end;

procedure TfrmSelectionsForm.cbDoorStyleEnter(Sender: TObject);
begin
  inherited;
    with dmProdSchedule.qrySearch do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT(pd_Doors_Notes) FROM Prod_Schedule_View ORDER BY pd_Doors_Notes ');
      Open;
        while not Eof do begin
          cbDoorStyle.Properties.Items.Add(FieldByName('pd_Doors_Notes').AsString);
          Next;
         end;
      end;
end;

procedure TfrmSelectionsForm.cbDoorStylePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cbKnobs.SetFocus;
end;

procedure TfrmSelectionsForm.cbFinishTypeEnter(Sender: TObject);
begin
  inherited;
    with dmProdSchedule.qrySearch do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT(pd_Finish_Notes) FROM Prod_Schedule_View ORDER BY pd_Finish_Notes ');
      Open;
        while not Eof do begin
          cbFinishType.Properties.Items.Add(FieldByName('pd_Finish_Notes').AsString);
          Next;
         end;
      end;
      
end;

procedure TfrmSelectionsForm.cbFinishTypePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cbDoorStyle.SetFocus;
end;

procedure TfrmSelectionsForm.cbKnobsEnter(Sender: TObject);
begin
  inherited;
    with dmProdSchedule.qrySearch do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT(pd_Knobs_Notes) FROM Prod_Schedule_View ORDER BY pd_Knobs_Notes ');
      Open;
        while not Eof do begin
          cbKnobs.Properties.Items.Add(FieldByName('pd_Knobs_Notes').AsString);
          Next;
         end;
      end;
end;

procedure TfrmSelectionsForm.cbKnobsPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  memOptFeatures.SetFocus;
end;

procedure TfrmSelectionsForm.cbPCTPMEnter(Sender: TObject);
begin
  inherited;

    cbPCTPM.Properties.Items.Clear;
    with dmProdSchedule.qrySearchGB do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT FirstName FROM Users WHERE ProductionPM = 1 ORDER BY FirstName ');
      Open;
        while not Eof do begin
          cbPCTPM.Properties.Items.Add(FieldByName('FirstName').AsString);
          Next;
         end;
      end;
end;

procedure TfrmSelectionsForm.cbWoodTypeEnter(Sender: TObject);
begin
  inherited;
    with dmProdSchedule.qrySearch do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT(pd_WoodFinish_Notes) FROM Prod_Schedule_View ORDER BY pd_WoodFinish_Notes ');
      Open;
        while not Eof do begin
          cbWoodType.Properties.Items.Add(FieldByName('pd_WoodFinish_Notes').AsString);
          Next;
         end;
      end;
end;

procedure TfrmSelectionsForm.cbWoodTypePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  cbFinishType.SetFocus;
  Calculate;
end;

procedure TfrmSelectionsForm.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmProdSchedule.qrySelectionsForm do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Prod_Schedule_View WHERE ID = '''+sJobID+''' ');
    Open;
  end;

  with dmProdSchedule.qryCalc do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Prod_Schedule_View WHERE ID = '''+sJobID+''' ');
    Open;
  end;

  with dmProdSchedule.qryJobs do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM DataEntryView WHERE JobNum = '''+sJobNum+''' ORDER By Finalized_Sales');
    Open;
  end;

  edTotalFinalized.Value := vTotalFinalized;
  edTotalJobMarkup.Value := vTotalJobMarkup;
  edTotalCabMarkup.Value := vTotalCabMarkup;
  edTotalTotalCost.Value := vTotalTotalCost;
  edTotalCabCost.Value   := vTotalCabCost;
  edTotalCompCost.Value  := vTotalCompCost;
  //POST TO MAIN JOB TABLE
  with dmProdSchedule.qrySelectionsForm do begin
    Edit;
    FieldValues['pd_GrandTotal']    := edGrandTotal.Value;
    if edTotalJobMarkup.Text <> '0.00' then FieldValues['pd_TotalJobMarkup']:= edTotalJobMarkup.Value;
    if edTotalCabMarkup.Text <> '0.00' then FieldValues['pd_TotalCabMarkup']:= edTotalCabMarkup.Value;
    FieldValues['pd_TotalTotalCost']:= edTotalTotalCost.Value;
    FieldValues['pd_TotalCabCost']  := edTotalCabCost.Value;
    FieldValues['pd_TotalCompCost'] := edTotalCompCost.Value;
    Post;
  end;

  if cbRequired.Checked = True then sSelections := 'true' else sSelections := 'false';

  Calculate;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmSelectionsForm.gvJobsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
var colFinalized, colJobMarkup, colCabMarkup, colTotalCost, colCompCost, colCabCost : TcxGridColumn;
  procedure CalcFooterSummary;
  var V1, V2, V3, V4, V5, V6, V7, V8, V9, AResult, BResult, CResult, DResult: Variant;
    ColCabCost, ColCompCost, ColFactor, ColFinalized, ColFinalized2, ColTotalCost, ColJobMargin, ColTimeOnJob, ColAmountPerTime, ColFinalDesTime,
    ColTrueJobMargin: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin



    //RELATED JOBS
    if cxGrid1Level1.GridView = gvJobs then begin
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
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');

    //Job Markup
    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then begin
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
      ColCabCost, ColCompCost, ColFactor, ColFinalized, ColFinalized2, ColTotalCost, ColJobMargin, ColTimeOnJob, ColAmountPerTime, ColFinalDesTime, ColTrueJobMargin: TcxGridColumn;
    begin

      //RELATED JOBS
      if cxGrid1Level1.GridView = frmSelectionsForm.gvJobs then begin
        ColCabCost  := frmSelectionsForm.gvJobsCabinetCost;
        ColCompCost := frmSelectionsForm.gvJobsComputerCost;
        ColFactor   := frmSelectionsForm.gvJobsFactor;

        ColFinalized  := frmSelectionsForm.gvJobsFinalized_Sales_Amount_Gross;
        ColTotalCost  := frmSelectionsForm.gvJobsTotalCost;
        ColJobMargin  := frmSelectionsForm.gvJobsJobMargin;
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

    colFinalized:= gvJobsFinalized_Sales_Amount;
    colJobMarkup:= gvJobsJobMargin;
    colCabMarkup:= gvJobsFactor;
    colTotalCost:= gvJobsTotalCost;
    colCompCost := gvJobsComputerCost;
    colCabCost  := gvJobsCabinetCost;

    ASender     := cxGrid1Level1.GridView.DataController.Summary;

    vTotalFinalized := ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalized)];
    vTotalJobMarkup := ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colJobMarkup)];
    vTotalCabMarkup := ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colCabMarkup)];
    vTotalTotalCost := ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colTotalCost)];
    vTotalCabCost   := ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colCabCost)];
    vTotalCompCost  := ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colCompCost)];
end;

end.
