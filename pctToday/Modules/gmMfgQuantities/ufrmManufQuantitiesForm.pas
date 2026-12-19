unit ufrmManufQuantitiesForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxDBLookupComboBox,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxCurrencyEdit,
  cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxTextEdit,
  cxContainer, cxLabel, StdCtrls, ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, JvExControls, JvGradient, cxMemo, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmManufQuantitiesForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblFinalLF: TLabel;
    Label1: TLabel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edFinalizedDate: TcxDBDateEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edFinalizedLF: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edMfgStartDate: TcxDBDateEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    gvJobQuantities: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    ToolButton2: TToolButton;
    gvJobQuantitiesManuf_Finish_ID: TcxGridDBColumn;
    gvJobQuantitiesJobID: TcxGridDBColumn;
    gvJobQuantitiesManuf_Part: TcxGridDBColumn;
    gvJobQuantitiesWood_Type: TcxGridDBColumn;
    gvJobQuantitiesFinish_Type: TcxGridDBColumn;
    gvJobQuantitiesFinish_Color: TcxGridDBColumn;
    gvJobQuantitiesCustom_LF: TcxGridDBColumn;
    gvJobQuantitiesProduction_LF: TcxGridDBColumn;
    gvJobQuantitiesTotal_LF: TcxGridDBColumn;
    gvJobQuantitiesRaisedPanels: TcxGridDBColumn;
    gvJobQuantitiesSheetCount: TcxGridDBColumn;
    gvJobQuantitiesPullOutShelves: TcxGridDBColumn;
    gvJobQuantitiesDrawerBoxes: TcxGridDBColumn;
    gvJobQuantitiesFaceFrames: TcxGridDBColumn;
    gvJobQuantitiesBeadedOpenings: TcxGridDBColumn;
    gvJobQuantitiesFluting: TcxGridDBColumn;
    gvJobQuantitiesQuarterPanels: TcxGridDBColumn;
    gvJobQuantitiesShakerPanel: TcxGridDBColumn;
    gvJobQuantitiesAppliedPanels: TcxGridDBColumn;
    gvJobQuantitiesCorbels: TcxGridDBColumn;
    gvJobQuantitiesDoors: TcxGridDBColumn;
    gvJobQuantitiesDrawerFaces: TcxGridDBColumn;
    gvJobQuantitiesShelves: TcxGridDBColumn;
    gvJobQuantitiesTotalCustomHrs: TcxGridDBColumn;
    gvJobQuantitiesDadoDrawerBoxes: TcxGridDBColumn;
    gvJobQuantitiesDovetailDrawers: TcxGridDBColumn;
    gvJobQuantitiesNonDovetailDrawers: TcxGridDBColumn;
    gvJobQuantitiesDoorAndDrawerFaces: TcxGridDBColumn;
    gvJobQuantitiesDoorAndShelves: TcxGridDBColumn;
    JvCaptionPanel3: TJvCaptionPanel;
    gvGroupQuantities: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    JvCaptionPanel4: TJvCaptionPanel;
    cxLabel4: TcxLabel;
    edTotalLF: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edNonDovetail: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edAppliedPanels: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edDDP: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edDoorShelves: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edFinishTotalHrs: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edSHTotalHrs: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    edCustomTotalHrs: TcxDBTextEdit;
    gvGroupQuantitiesJobID: TcxGridDBColumn;
    gvGroupQuantitiesTotalQty: TcxGridDBColumn;
    gvGroupQuantitiesGroup_Comments: TcxGridDBColumn;
    gvGroupQuantitiesTaskGroup: TcxGridDBColumn;
    gvGroupQuantitiesTaskType: TcxGridDBColumn;
    gvGroupQuantitiesMfgPart: TcxGridDBColumn;
    gvJobQuantitiesNum_of_Cabs: TcxGridDBColumn;
    gvJobQuantitiesMoldings: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure gvJobQuantitiesWood_TypePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvJobQuantitiesFinish_TypePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    function VarNullToZero(varValue: Variant):String;
    procedure UpdateJobSummary;
    procedure gvJobQuantitiesDataControllerDataChanged(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure gvJobQuantitiesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure PostMfgDeptTask;
    procedure MfgPartLookup;
    procedure gvGroupQuantitiesTaskGroupPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure MfgSpecialHardwarePost;
    procedure MfgCustomItemsPost;
    procedure gvJobQuantitiesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvGroupQuantitiesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvJobQuantitiesEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvGroupQuantitiesEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvJobQuantitiesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvGroupQuantitiesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvJobQuantitiesCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvGroupQuantitiesCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
  private
    { Private declarations }
    sFinishingType, sWood : string;
    bDataLoading : Boolean;
  public
    { Public declarations }
    sJobID : string;
  end;

var
  frmManufQuantitiesForm: TfrmManufQuantitiesForm;

implementation
uses udmManufQuantities;

{$R *.dfm}

procedure TfrmManufQuantitiesForm.btnPostClick(Sender: TObject);
var sTaskID, sTaskTotalQty, sJobQtyName, sSql, sManufPartID, sGroupQtyType, sTaskQtyType, sManufPart : string;
    I, iRecordID : integer;
    cManufPart : Char;
begin
   inherited;
 //Don't allow post without filling in all fields
   if dmManufQuantities.qryManufFinishQuantities.State in [dsInsert] then begin
      for I := 4 to gvJobQuantities.ColumnCount - 1 do begin
        if (gvJobQuantities.DataController.GetValue(-1, I) = NULL) and (gvJobQuantities.Columns[I].Visible = True) then begin
          messagedlg('All Job quantity fields are required.', mtError, [mbOK], 0);
          Toolbar1.SetFocus;
          exit;
        end;
      end;
    end;

   ToolBar1.SetFocus;
   if dmManufQuantities.qryManufFinishQuantities.State in [dsInsert] then begin
   //Search for last Manuf part used
     with dmManufQuantities.qrySearch do begin
       Close;
       Sql.Clear;
       Sql.Add('SELECT Manuf_Part FROM Manuf_Finish_Quantities WHERE JobID = '''+sJobID+''' ORDER BY Manuf_Part ');
       Open;
       Last;
       sManufPart := VarToStr(FieldValues['Manuf_Part']);
//       sManufPart := 'C';
     end;
   //first post finish job quantities
     with dmManufQuantities.qryManufFinishQuantities do begin
       Edit;
   //If no parts currently exist, use A
       if sManufPart = '' then cManufPart := 'A' else begin
   //else convert the current one from string to char
         cManufPart := PChar(sManufPart)[0];
   //And find it's 'successor'      
         cManufPart := Succ(cManufPart);
       end;
       FieldValues['Manuf_Part'] := cManufPart;
       FieldValues['JobID'] := sJobID;
       Post;
     end;
   end
   else begin
     with dmManufQuantities.qryManufFinishQuantities do begin
       Edit;
//       FieldValues['JobID'] := sJobID;
       Post;
     end;
   end;

   with gvJobQuantities do begin
     DataController.GoToFirst;
  //Run through each of the Finish Quantity rows
     for I := 0 to DataController.RowCount - 1 do begin
   //Find Record Index of selected record
       iRecordID := gvJobQuantities.Controller.SelectedRecords[0].RecordIndex;
   //Find the ManufPartID of the selected record
       sManufPartID := gvJobQuantities.DataController.GetValue(iRecordID, gvJobQuantitiesManuf_Finish_ID.Index);

//Select existing task records for that finish record
       with dmManufQuantities.qryManufTaskQuantities do begin
         Close;
         Sql.Clear;
         Sql.Add('SELECT Manuf_Task_Quantities.*, Job_Quantity FROM Manuf_Task_Quantities LEFT OUTER JOIN ');
         Sql.Add('Manuf_Reference_Labor ON Manuf_Task_Quantities.Task_ID = Manuf_Reference_Labor.LaborID WHERE Manuf_Finish_ID = '''+sManufPartID+''' AND Job_Quantity IS NOT NULL ');
         Open;

 //if any records exist then edit, otherwise skip to insert
         if RecordCount > 0 then begin
           First;
 //loop through all existing task records
           while not Eof do begin
             sTaskID := FieldByName('Task_ID').AsString;
             sJobQtyName := FieldByName('Job_Quantity').AsString; //get the job quantity field name that will be used
     //Select the jobqty field which will post to task quantities
             with dmManufQuantities.qrySearch do begin
               Close;
               Sql.Clear;
               Sql.Add('SELECT '+sJobQtyName+' AS TaskQty FROM Manuf_Finish_Quantities WHERE Manuf_Finish_ID LIKE '''+sManufPartID+''' ');
               Open;
               sTaskTotalQty := VarNullToString(FieldValues['TaskQty']);
             end;

//Update task record with new total qty
             sSql := ' UPDATE Manuf_Task_Quantities SET TotalQty = '''+sTaskTotalQty+''' WHERE Manuf_Finish_ID = '''+sManufPartID+''' AND Task_ID = '''+sTaskID+''' ';
             dmManufQuantities.ADOCommand1.CommandText := sSql;
             dmManufQuantities.ADOCommand1.Execute;

             Next;
           end;
         end;
       end;

 //************ Post Manuf_Task_Quantities INSERT RECORDS (THIS IS FUCKING MAGIC) **********************************************************

//Pull list of tasks (task_IDs) in Manuf_Reference_Labor that do not already exist (each will become it's own record)
       with dmManufQuantities.qrySearch do begin
         Close;
         Sql.Clear;
         Sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Job_Quantity IS NOT NULL AND LaborID NOT IN( ');
         Sql.Add('SELECT Task_ID FROM Manuf_Task_Quantities WHERE Manuf_Finish_ID = '''+sManufPartID+''') ');
         Open;
         First;
         if RecordCount > 0 then begin
   //cycle through the list of task types (from Manuf_Reference_Labor)
           while not Eof do begin
             sTaskID := FieldByName('LaborID').AsString;
             sJobQtyName := FieldByName('Job_Quantity').AsString;

        //Use TaskID to select the Manuf_Job_Quantity that corresponds to the task being posted
             with dmManufQuantities.qryManufJobQuantities do begin
               Close;
               Sql.Clear;
               Sql.Add('SELECT '+sJobQtyName+' AS TaskQty FROM Manuf_Finish_Quantities WHERE Manuf_Finish_ID LIKE '''+sManufPartID+''' ');
               Open;
               sTaskTotalQty := FieldValues['TaskQty'];
             end;
      //do not post if totalqty = 0
             if (sTaskTotalQty <> '0') and (sTaskTotalQty <> '') then begin

       //Post new record with JobID, Task_ID, TotalQty, CompletedQty
               with dmManufQuantities.ADOCommand1 do begin
                 try
                   dmManufQuantities.adocommand1.CommandText:=('INSERT INTO Manuf_Task_Quantities (Manuf_Finish_ID,JobID,Task_ID,TotalQty,CompletedQty) ' +
                   'VALUES('''+sManufPartID+''','''+sJobID+''','''+sTaskID+''','''+sTaskTotalQty+''',0)');
                   Execute;
                 except
                  Cancel;
                 end;
               end;
             end;
             Next;
           end;
         end;
       end;
       DataController.GoToNext;
     end;
   end;
{****************** Group Quantities Post **************************************************************************************************}
  if dmManufQuantities.qryManufGroupQuantities.State in [dsInsert] then begin
  //Post inserted record
   with dmManufQuantities.qryManufGroupQuantities do begin
     FieldValues['JobID'] := sJobID;
     Post;
   end;
  end
  else begin
 //Repost the rest of the records 
    with gvGroupQuantities do begin
      DataController.GotoFirst;
  //Run through each of the Special Hardware rows
      for I := 0 to DataController.RowCount - 1 do begin
   //Find Record Index of selected record
        iRecordID := gvGroupQuantities.Controller.SelectedRecords[0].RecordIndex;
   //Find the task_type of the selected record
        sTaskID := gvGroupQuantities.DataController.GetValue(iRecordID, gvGroupQuantitiesTaskGroup.Index);
        sTaskQtyType := gvGroupQuantities.DataController.GetValue(iRecordID, gvGroupQuantitiesTaskType.Index);

   //Search for existing Manuf_Group_Qty (if it doesn't exist it will create)
        with dmManufQuantities.qryGroupQtyPost do begin
          Close;
          Sql.Clear;
          Sql.Add('SELECT * FROM Manuf_Group_Quantities WHERE Manuf_Finish_ID = '''+sManufPartID+''' ');
          Sql.Add('AND Task_ID = '''+sTaskID+''' ');
          Open;
          Edit;
          FieldValues['Manuf_Finish_ID'] := sManufPartID;
          FieldValues['Task_ID'] := sTaskID;
          FieldValues['JobID'] := sJobID;
          FieldValues['TotalQty'] := gvGroupQuantities.DataController.GetValue(iRecordID, gvGroupQuantitiesTotalQty.Index);
          FieldValues['Group_Comments'] := gvGroupQuantities.DataController.GetValue(iRecordID, gvGroupQuantitiesGroup_Comments.Index);
          Post;
        end;
    //Go to next Group Quantity record
        DataController.GotoNext
      end;
    end;
  end;
  PostMfgDeptTask;
  MfgSpecialHardwarePost;
  MfgCustomItemsPost;
  MfgPartLookup;
end;

procedure TfrmManufQuantitiesForm.FormCreate(Sender: TObject);
begin
  FormRev := '0.0h';
  inherited;
  bDataLoading := True;
end;

procedure TfrmManufQuantitiesForm.FormShow(Sender: TObject);
begin
  inherited;

    //Get Job Information
    with dmManufQuantities.qryJobInfo do begin
      Close;
      sql.Clear;
      sql.Add('SELECT JobNum, Part, Contractor, Job_Name, Job_Location, Finalized_Sales, Finalized_Sales_Amount, ');
      sql.Add('LF_Size_Final, Mfg_Start FROM PCJobData WHERE ID LIKE '''+sJobID+''' ');
      Open;
    end;

    //Get Finish Quantity records
    with dmManufQuantities.qryManufFinishQuantities do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Manuf_Finish_Quantities WHERE JobID LIKE '''+sJobID+''' ');
      Open;
    end;
    //Get Group Quantity records
    with dmManufQuantities.qryManufGroupQuantities do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Manuf_Group_Quantities WHERE JobID LIKE '''+sJobID+''' ');
      Open;
    end;
    dmManufQuantities.qryWoodLookup.Open;
    dmManufQuantities.qryFinishTypeLookup.Open;
    dmManufQuantities.qryFinishColorLookup.Open;
    dmManufQuantities.qryTaskGroupLookup.Open;
    dmManufQuantities.qryTaskTypeLookup.Open;
  //Populate Mfg Part dropdown for group quantities
    MfgPartLookup;

    bDataLoading := False;
end;


procedure TfrmManufQuantitiesForm.gvGroupQuantitiesCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmManufQuantitiesForm.gvGroupQuantitiesColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmManufQuantitiesForm.gvGroupQuantitiesEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmManufQuantitiesForm.gvGroupQuantitiesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvGroupQuantities.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmManufQuantitiesForm.gvGroupQuantitiesTaskGroupPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  with dmManufQuantities.qryTaskTypeLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Task_Type, LaborID FROM Manuf_Reference_Labor WHERE Task_Group LIKE '''+DisplayValue+''' ');
    Open;
  end;
end;

procedure TfrmManufQuantitiesForm.gvJobQuantitiesCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmManufQuantitiesForm.gvJobQuantitiesColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmManufQuantitiesForm.gvJobQuantitiesDataControllerDataChanged(
  Sender: TObject);
begin
  inherited;
  UpdateJobSummary;
end;

procedure TfrmManufQuantitiesForm.gvJobQuantitiesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
  if AItem = gvJobQuantitiesManuf_Part then AAllow := False;

end;

procedure TfrmManufQuantitiesForm.gvJobQuantitiesEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmManufQuantitiesForm.gvJobQuantitiesFinish_TypePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sFinishingType := DisplayValue;
  with dmManufQuantities.qryFinishColorLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT (Finish_Color) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Finish_Type = ''' + sFinishingType + ''' AND Wood_Type = '''+sWood+''' ');
    Open;
  end;
end;


procedure TfrmManufQuantitiesForm.gvJobQuantitiesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvJobQuantities.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmManufQuantitiesForm.gvJobQuantitiesWood_TypePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
   sWood := DisplayValue;
  with dmManufQuantities.qryFinishTypeLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Finish_Type) FROM Manuf_Reference_FinishTypes ');
    Sql.Add('WHERE Wood_Type = ''' + sWood + ''' ');
    Open;
  end;
end;

function TfrmManufQuantitiesForm.VarNullToZero(varValue: Variant):String;
begin
  if (VarIsNull(varValue)) or (varValue = '') then
    Result := '0'
  else
    Result := varValue;
end;

procedure TfrmManufQuantitiesForm.UpdateJobSummary;
var sCustomLF, sProductionLF, sQuarterPanels, sRaisedPanels, sTotalDrawerBoxes, sDovetail, sDoors, sDrawers, sPullouts, sShelves : string;
begin
  inherited;
  if (dmManufQuantities.qryManufFinishQuantities.State in [dsInactive]) or (dmManufQuantities.qryManufFinishQuantities.State in [dsInsert]) then exit;
  //Get footer summary text values
  sCustomLF    := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[0]);
  sProductionLF  := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[1]);

  //Set Total LF to calculated value
  edTotalLF.Text := FloatToStr(StrToFloat(sCustomLF) + StrToFloat(sProductionLF));

   //Get footer summary text values
  sQuarterPanels    := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[8]);
  sRaisedPanels  := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[2]);

  //Set Applied Panels to calculated value
  edAppliedPanels.Text := FloatToStr(StrToFloat(sQuarterPanels) + StrToFloat(sRaisedPanels));

  //Get footer summary text values
  sTotalDrawerBoxes    := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[4]);
  sDovetail  := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[16]);

  //Set Non Dovetail to calculated value
  edNonDovetail.Text := FloatToStr(StrToFloat(sTotalDrawerBoxes) - StrToFloat(sDovetail));

  //Get footer summary text values
  sDoors    := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[11]);
  sDrawers  := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[12]);
  sPullouts := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[13]);

  //Set DDP to calculated value
  edDDP.Text := FloatToStr(StrToFloat(sDoors) + StrToFloat(sDrawers) + StrToFloat(sPullouts));

  //Get footer summary text values
  sDoors    := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[11]);
  sShelves  := VarNullToZero(gvJobQuantities.DataController.Summary.FooterSummaryTexts[14]);

  //Set DDP to calculated value
  edDoorShelves.Text := FloatToStr(StrToFloat(sDoors) + StrToFloat(sShelves));
end;

function TfrmManufQuantitiesForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmManufQuantitiesForm.PostMfgDeptTask;
var sTotalJobLF, sFaceFrames, sBeadedOpenings, sRaisedPanels, sShakerPanels, sFluting, sCorbels, sPulloutShelves, sSheetCount, sNonDovetailDrawers,
    sDadoDrawerBoxes, sShelves, sCustomJobLF, sProductionJobLF, sAppliedPanels, sDDP, sDrawerBoxes, sNumCabs : string;
begin
  inherited;
  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Manuf_Finish_Quantities_SUM WHERE JobID = '''+sJobID+''' ');
    Open;
    sTotalJobLF    := FieldValues['Total_LF'];
    sProductionJobLF := FieldValues['Production_LF'];
    sCustomJobLF   := FieldValues['Custom_LF'];
    sFaceFrames    := FieldValues['FaceFrames'];
    sBeadedOpenings := FieldValues['BeadedOpenings'];
    sRaisedPanels  := FieldValues['RaisedPanels'];
    sShakerPanels  := FieldValues['ShakerPanel'];
    sFluting       := FieldValues['Fluting'];
    sCorbels       := FieldValues['Corbels'];
    sPulloutShelves := FieldValues['PullOutShelves'];
    sSheetCount    := FieldValues['SheetCount'];
    sNonDovetailDrawers := FieldValues['NonDovetailDrawers'];
    sDadoDrawerBoxes := FieldValues['DadoDrawerBoxes'];
    sShelves       := FieldValues['Shelves'];
    sAppliedPanels := FieldValues['AppliedPanels'];
    sDDP           := FieldValues['DoorAndDrawerFaces'];
    sDrawerBoxes   := FieldValues['DrawerBoxes'];
    sNumCabs       := VarNullToString(FieldValues['Num_of_Cabs']);
  end;
  with dmManufQuantities.qryMfgDeptTasksPost do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM MfgDeptTasks WHERE JobID = '''+sJobID+''' ');
    Open;
    Edit;
    FieldValues['JobID']   := sJobID;

    FieldValues['FF_Cutting_TotalQty']    := sTotalJobLF;
    FieldValues['FF_Kitting_TotalQty']    := sTotalJobLF;
    FieldValues['Mil_NailStretchToes_TotalQty'] := sTotalJobLF;
    FieldValues['Nail_Stacking_TotalQty'] := sTotalJobLF;
    FieldValues['Nail_Sanding_TotalQty']  := sTotalJobLF;
    FieldValues['Final_FinalInspection_TotalQty'] := sTotalJobLF;

    FieldValues['Nail_PanelEnds_TotalQty'] := sAppliedPanels;
    FieldValues['CDR_CutGluePanels_TotalQty'] := sAppliedPanels;
    FieldValues['CDR_AssembleDetailPanels_TotalQty'] := sAppliedPanels;

    FieldValues['CDR_DoorReceive_TotalQty'] := sDDP;
    FieldValues['CDR_DoorBoring_TotalQty'] := sDDP;
    FieldValues['CDR_DoorSanding_TotalQty'] := sDDP;

    FieldValues['FF_ShapeSandRaisedPanels_TotalQty'] := sRaisedPanels;
    FieldValues['FF_CutGlueRaisedPanels_TotalQty'] := sRaisedPanels;

    FieldValues['Final_DrawerFaceSlide_TotalQty'] := sDrawerBoxes;
    FieldValues['Final_DrawerInstall_TotalQty'] := sDrawerBoxes;

    FieldValues['Nail_CustomNail_TotalQty'] := sCustomJobLF;

    FieldValues['Nail_ProductNail_TotalQty'] := sProductionJobLF;

    FieldValues['Mil_SheetGoods_TotalQty'] := sSheetCount;

    FieldValues['FF_PulloutShelves_TotalQty'] := sPulloutShelves;

    FieldValues['Mil_DrawerDado_TotalQty'] := sDadoDrawerBoxes;

    FieldValues['Final_DrawerBox_TotalQty'] := sNonDovetailDrawers;

    FieldValues['FF_Assembly_TotalQty'] := sFaceFrames;

    FieldValues['FF_BeadedOpenings_TotalQty'] := sBeadedOpenings;

    FieldValues['FF_Flutes_TotalQty'] := sFluting;

    FieldValues['FF_ShakerPanels_TotalQty'] := sShakerPanels;

    FieldValues['FF_Corbels_TotalQty'] := sCorbels;

    FieldValues['Mil_EdgeBand_TotalQty'] := sShelves;

    FieldValues['Num_of_Cabs']   := sNumCabs;

    Post;
  end;

end;

procedure TfrmManufQuantitiesForm.MfgPartLookup;
begin
  inherited;
  with dmManufQuantities.qryMfgPartLookup do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Manuf_Finish_ID, JobID, Manuf_Part FROM Manuf_Finish_Quantities ');
    Sql.Add('WHERE JobID = '''+sJobID+''' ');
    Open;
  end;
end;

procedure TfrmManufQuantitiesForm.MfgSpecialHardwarePost;
var sTaskType, sTotalQty, sComments : string;
begin
  inherited;

  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Manuf_Group_Quantities INNER JOIN Manuf_Reference_Labor on Task_ID = LaborID WHERE JobID = '''+sJobID+''' AND Task_Group LIKE ''Special Hardware'' ');
    Open;
    First;
    if RecordCount > 0 then

    while not Eof do begin
      sTaskType := VarNullToString(FieldValues['Task_Type']);
      sTotalQty := VarNullToString(FieldValues['TotalQty']);
      sComments := VarNullToString(FieldValues['Group_Comments']);
      with dmManufQuantities.qryMfgGroupQuantitiesPost do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM Mfg_SpecialHardware_Quantities WHERE SH_Type = '''+sTaskType+''' ');
        Open;
        Edit;
        FieldValues['JobID'] := sJobID;
        FieldValues['SH_Type'] := sTaskType;
        FieldValues['TotalQty'] := sTotalQty;
        FieldValues['Comments'] := sComments;
        Post;
      end;
      Next;
    end;
  end;
end;

procedure TfrmManufQuantitiesForm.MfgCustomItemsPost;
var sTaskType, sTotalQty, sCompletedQty, sComments : string;
begin
  inherited;

  with dmManufQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Manuf_Group_Quantities INNER JOIN Manuf_Reference_Labor on Task_ID = LaborID WHERE JobID = '''+sJobID+''' AND Task_Group LIKE ''Custom Items'' ');
    Open;
    First;
    if RecordCount > 0 then
    
    while not Eof do begin
      sTaskType := VarNullToString(FieldValues['Task_Type']);
      sTotalQty := VarNullToString(FieldValues['TotalQty']);
//      sCompletedQty := VarNullToString(FieldValues['CompletedQty']);
//      if sCompletedQty = '' then sCompletedQty := '0';
      sComments := VarNullToString(FieldValues['Group_Comments']);
      with dmManufQuantities.qryMfgGroupQuantitiesPost do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM Mfg_Custom_Quantities WHERE CustomItem = '''+sTaskType+''' ');
        Open;
        Edit;
        FieldValues['JobID'] := sJobID;
        FieldValues['CustomItem'] := sTaskType;
        FieldValues['TotalQty'] := sTotalQty;
//        FieldValues['CompletedQty'] := sCompletedQty;
        FieldValues['Comments'] := sComments;
        Post;
      end;
      Next;
    end;
  end;
end;

end.
