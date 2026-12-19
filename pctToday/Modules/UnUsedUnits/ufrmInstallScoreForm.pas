unit ufrmInstallScoreForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, cxGraphics,
  cxMemo, cxDBEdit, cxDropDownEdit, cxLabel, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxCalendar, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxLookAndFeelPainters, cxGroupBox, cxCheckGroup,
  cxDBCheckGroup, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  DB, cxDBData, cxDBLookupComboBox, cxCheckBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, uHandleQuotes, dxSkinscxPCPainter;

type
  TfrmInstallScoreForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    Label25: TLabel;
    Label27: TLabel;
    edClosedByMfg: TcxDBDateEdit;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edMfgComplete: TcxDBComboBox;
    cxLabel5: TcxLabel;
    edMfgMissingItems: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    memMfgMissingComments: TcxDBMemo;
    edLoggedInByMfg: TcxDBTextEdit;
    edLoggedInDateMfg: TcxDBDateEdit;
    cxLabel10: TcxLabel;
    edMfgCommit: TcxDBDateEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    edClosedByDel: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edDelComplete: TcxDBComboBox;
    cxLabel7: TcxLabel;
    edDelMissingItems: TcxDBTextEdit;
    memDelMissingComments: TcxDBMemo;
    edLoggedInByDel: TcxDBTextEdit;
    edLoggedInDateDel: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    edDelCommit: TcxDBDateEdit;
    JvCaptionPanel3: TJvCaptionPanel;
    Label3: TLabel;
    Label4: TLabel;
    edClosedByInst: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    edInstComplete: TcxDBComboBox;
    cxLabel13: TcxLabel;
    edInstMissingItems: TcxDBTextEdit;
    memInstMissingComments: TcxDBMemo;
    edLoggedInByInst: TcxDBTextEdit;
    edLoggedInDateInst: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    edInstCommit: TcxDBDateEdit;
    pnlJobInfo: TJvCaptionPanel;
    Label5: TLabel;
    edContractor: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    lblLFSizeFinal: TcxLabel;
    edLFSizeFinal: TcxDBTextEdit;
    edCommittedInstall: TcxDBDateEdit;
    JvCaptionPanel4: TJvCaptionPanel;
    Label6: TLabel;
    Label7: TLabel;
    edClosedByCS: TcxDBDateEdit;
    cxLabel16: TcxLabel;
    cxLabel17: TcxLabel;
    edCScomplete: TcxDBComboBox;
    cxLabel18: TcxLabel;
    edCSMissingItems: TcxDBTextEdit;
    memCSMissingComments: TcxDBMemo;
    edLoggedInByCS: TcxDBTextEdit;
    edLoggedInDateCS: TcxDBDateEdit;
    cxLabel20: TcxLabel;
    edCScommit: TcxDBDateEdit;
    btnClearNotes: TToolButton;
    ToolButton4: TToolButton;
    memMfgMissingReasons: TcxDBMemo;
    cxLabel21: TcxLabel;
    memDelMissingReasons: TcxDBMemo;
    cxLabel22: TcxLabel;
    memInstMissingReasons: TcxDBMemo;
    cxLabel23: TcxLabel;
    memCSMissingReasons: TcxDBMemo;
    cxLabel24: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel14: TcxLabel;
    cxLabel19: TcxLabel;
    cbPunchMainDept: TcxDBComboBox;
    cxLabel25: TcxLabel;
    pnlPartsInfo: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvPartsInfo: TcxGridDBTableView;
    gvPartsInfoID: TcxGridDBColumn;
    gvPartsInfoJobID: TcxGridDBColumn;
    gvPartsInfoJobNum: TcxGridDBColumn;
    gvPartsInfoPart: TcxGridDBColumn;
    gvPartsInfoQuantity: TcxGridDBColumn;
    gvPartsInfoCategory: TcxGridDBColumn;
    gvPartsInfoParts: TcxGridDBColumn;
    gvPartsInfoInstructions: TcxGridDBColumn;
    gvPartsInfoWood_Type: TcxGridDBColumn;
    gvPartsInfoFinish_Type: TcxGridDBColumn;
    gvPartsInfoFinish_Color: TcxGridDBColumn;
    gvPartsInfoDeliveryCheck: TcxGridDBColumn;
    gvPartsInfoType: TcxGridDBColumn;
    gvPartsInfoMfgNotes: TcxGridDBColumn;
    gvPartsInfoFinishNotes: TcxGridDBColumn;
    gvPartsInfoMfgDate: TcxGridDBColumn;
    gvPartsInfoFinishDate: TcxGridDBColumn;
    gvPartsInfoMfgPLCom: TcxGridDBColumn;
    gvPartsInfoDelPLCom: TcxGridDBColumn;
    gvPartsInfoInstallPLCom: TcxGridDBColumn;
    gvPartsInfoLoggedInBy: TcxGridDBColumn;
    gvPartsInfoLoggedInDate: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    gvPartsInfoInstallCheck: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure edMfgCompletePropertiesCloseUp(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edDelCompletePropertiesCloseUp(Sender: TObject);
    procedure edInstCompletePropertiesCloseUp(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edCScompletePropertiesCloseUp(Sender: TObject);
    procedure edClosedByCSPropertiesEditValueChanged(Sender: TObject);
    procedure btnClearNotesClick(Sender: TObject);
    procedure gvPartsInfoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvPartsInfoCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvPartsInfoColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvPartsInfoEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvPartsInfoEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sWoNum, sJobNum, sPart : String;
  end;

var
  frmInstallScoreForm: TfrmInstallScoreForm;

implementation
uses ufrmInstallSchedule, uGasBinder;

{$R *.dfm}

procedure TfrmInstallScoreForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  frmInstallSchedule.qryInstall.Cancel;
  frmInstallSchedule.qryCS.Cancel;
  frmInstallSchedule.qryPartsList.Cancel;
end;

procedure TfrmInstallScoreForm.btnClearNotesClick(Sender: TObject);
var sSQL : String;
begin
  inherited;

  if ((frmInstallSchedule.cxTabControl1.TabIndex = 4) or (frmInstallSchedule.cxTabControl1.TabIndex = 5)) then btnClearNotes.Enabled := True else btnClearNotes.Enabled := False;

  if frmInstallSchedule.cxTabControl1.TabIndex = 4 then begin
   sSQL := 'UPDATE PCJobData SET Punch_Del_MissingItems = NULL, Punch_Del_MissingComments = NULL, Punch_Del_MissingReasons = NULL WHERE ID = '''+sJobID+''' ';
   frmInstallSchedule.ADOCommand1.CommandText := sSQL;
   frmInstallSchedule.ADOCommand1.Execute;
 end;
 if frmInstallSchedule.cxTabControl1.TabIndex = 5 then begin
   sSQL := 'UPDATE PCJobData SET Punch_Inst_MissingItems = NULL, Punch_Inst_MissingComments = NULL, Punch_Inst_MissingReasons = NULL WHERE ID = '''+sJobID+''' ';
   frmInstallSchedule.ADOCommand1.CommandText := sSQL;
   frmInstallSchedule.ADOCommand1.Execute;
 end;

end;

procedure TfrmInstallScoreForm.btnPostClick(Sender: TObject);
var sQty, sQty2, sParts, sParts2, sParts3, sParts4, sPartsList, sPartsList2, sMfgPunchList, sDelPunchList, sInstPunchList : string;
    lstParts, SecParts : TStringList;
    I, sRecID : Integer;
begin
  inherited;
  Toolbar1.SetFocus;
  with frmInstallSchedule.qryInstall do begin
    Edit;
    Post;
  end;
  if sWoNum <> '' then begin
    with frmInstallSchedule.qryCS do begin
      Edit;
      Post;
      end;
  end;

  if edClosedByInst.Text <> '' then begin
    frmInstallSchedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET InstallScorecardDate = '''+edClosedByInst.Text+''' WHERE ID = '''+sJobID+''' ';
    frmInstallSchedule.ADOCommand1.Execute;
  end;

  //UPDATE Punch List Mfg 100% Complete FIELD IF YES/NO
  if edMfgComplete.Text = 'Yes' then begin
    frmInstallSChedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET Punch_Mfg_Percent = 1 WHERE ID = '''+sJobID+''' ';
    frmInstallSChedule.ADOCommand1.Execute;
    end;
  if edMfgComplete.Text = 'No' then begin
    frmInstallSChedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET Punch_Mfg_Percent = 0 WHERE ID = '''+sJobID+''' ';
    frmInstallSChedule.ADOCommand1.Execute;
    end;

  //UPDATE Punch List Install 100% Complete FIELD IF YES/NO
  if edInstComplete.Text = 'Yes' then begin
    frmInstallSChedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET Punch_Inst_Percent = 1 WHERE ID = '''+sJobID+''' ';
    frmInstallSChedule.ADOCommand1.Execute;
    end;
  if edInstComplete.Text = 'No' then begin
    frmInstallSChedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET Punch_Inst_Percent = 0 WHERE ID = '''+sJobID+''' ';
    frmInstallSChedule.ADOCommand1.Execute;
    end;

  //UPDATE Punch List Delivery 100% Complete FIELD IF YES/NO
  if edDelComplete.Text = 'Yes' then begin
    frmInstallSChedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET Punch_Del_Percent = 1 WHERE ID = '''+sJobID+''' ';
    frmInstallSChedule.ADOCommand1.Execute;
    end;
  if edDelComplete.Text = 'No' then begin
    frmInstallSChedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET Punch_Del_Percent = 0 WHERE ID = '''+sJobID+''' ';
    frmInstallSChedule.ADOCommand1.Execute;
    end;

//CUSTOMER SERVICE--------------------
  //UPDATE CS Punch List 100% Complete FIELD IF YES/NO
  if edCScomplete.Text = 'Yes' then begin
    frmInstallSChedule.ADOCommand1.CommandText := 'UPDATE Workorder SET dp_percent = 1 WHERE wonum = '''+sWoNum+''' ';
    frmInstallSChedule.ADOCommand1.Execute;
    end;
  if edCScomplete.Text = 'No' then begin
    frmInstallSChedule.ADOCommand1.CommandText := 'UPDATE Workorder SET dp_percent = 0 WHERE wonum = '''+sWoNum+''' ';
    frmInstallSChedule.ADOCommand1.Execute;
    end;

  //UPDATE BIN#
  if edClosedByCS.Text <> '' then begin
    frmInstallSchedule.ADOCommand1.CommandText := 'UPDATE Workorder SET woBinNum = ''200'' WHERE wonum = '''+sWoNum+''' ';
    frmInstallSchedule.ADOCommand1.Execute;
  end;

  with frmInstallSchedule.qryPartsList do begin
    Edit;
    Post;
  end;


   //Concantonate Quantity & Parts into Description field (As long as there is no 'Delivered' check in the checkbox)
   lstParts := TStringList.Create; //create Parts List
     //SEARCH FOR PARTS FOR WONUM
     with frmInstallSchedule.qrySearch3 do begin
       Close;
       Sql.Clear;
       Sql.Add('SELECT * ');
       Sql.Add('FROM workorder_instructions ');
       Sql.Add('WHERE ((JobNum = '''+sJobNum+''') AND (Part = '''+sPart+''')) AND (Parts is not null) AND (wonum IS NULL) AND (DeliveryCheck <> ''True'') AND (Type = ''Delivery'') OR ');
       Sql.Add('((JobNum = '''+sJobNum+''') AND (Part = '''+sPart+''')) AND (Parts is not null) AND (wonum IS NULL) AND (DeliveryCheck = ''False'') AND (Type = ''Delivery'') OR ');
       Sql.Add('((JobNum = '''+sJobNum+''') AND (Part = '''+sPart+''')) AND (Parts is not null) AND (wonum IS NULL) AND (DeliveryCheck IS NULL) AND (Type = ''Delivery'') ');
       Open;
       //sDelCh  := VarNullToString(FieldValues['DeliveryCheck']);
       First;
       while not frmInstallSchedule.qrySearch3.Eof do begin
         sQty := VarNullToString(frmInstallSchedule.qrySearch3.FieldValues['Quantity']);
         sParts2 := VarNullToString(frmInstallSchedule.qrySearch3.FieldValues['Parts']);
         sParts  := '('+sQty+')' + ' ' + sParts2;
         lstParts.Add(sParts);
         Next;
       end;
     //combine results from search into String List
     sPartsList := '';
     if lstParts.Count <> 0 then begin
       for i := 0 to lstParts.Count - 1 do begin
         if i = 0 then
           sPartsList := lstParts[i]
           else
           sPartsList := sPartsList + ', ' + lstParts[i];
         end;
       //UPDATE WORKORDER.description
       frmInstallSchedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET CabPL_Missing_Comments = '''+HandleQuotes(sPartsList)+''' WHERE JobNum = '''+sJobNum+''' AND Part LIKE '''+sPart+''' ';
       frmInstallSchedule.ADOCommand1.Execute;
       end; //if lstParts.Count....
     if lstParts.Count = 0 then begin
       //UPDATE PCJobData Missing Comments to remove the all Punchlist items.
       frmInstallSchedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET CabPL_Missing_Comments = NULL WHERE JobNum = '''+sJobNum+''' AND Part LIKE '''+sPart+''' ';
       frmInstallSchedule.ADOCommand1.Execute;
     end;
       FreeAndNil(lstParts);
     end;

    if edDelComplete.Text = 'Yes' then begin
      frmInstallSchedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET CabPL_Missing_Comments = NULL, Punch_Del_MissingItems = NULL  WHERE JobNum = '''+sJobNum+''' AND Part LIKE '''+sPart+''' ';
      frmInstallSchedule.ADOCommand1.Execute;
    end;     


   // Concatonate to create 2nd Parts List
   SecParts := TStringList.Create;
     //SEARCH FOR PARTS FOR WONUM
     with frmInstallSchedule.qrySearch4 do begin
       Close;
       Sql.Clear;
       Sql.Add('SELECT * ');
       Sql.Add('FROM workorder_instructions ');
       Sql.Add('WHERE ((JobNum = '''+sJobNum+''') AND (Part = '''+sPart+''')) AND (Parts IS NOT NULL) AND (wonum IS NULL) AND (InstallCheck <> ''True'') OR ');
       Sql.Add('((JobNum = '''+sJobNum+''') AND (Part = '''+sPart+''')) AND (Parts IS NOT NULL) AND (wonum IS NULL) AND (InstallCheck = ''False'') OR ');
       Sql.Add('((JobNum = '''+sJobNum+''') AND (Part = '''+sPart+''')) AND (Parts IS NOT NULL) AND (wonum IS NULL) AND (InstallCheck IS NULL) ');
       Open;
       First;
       while not frmInstallSchedule.qrySearch4.Eof do begin
        sQty2   := VarNullToString(frmInstallSchedule.qrySearch4.FieldValues['Quantity']);
        sParts4 := VarNullToString(frmInstallSchedule.qrySearch4.FieldValues['Parts']);
        sParts3 := '('+sQty2+')' + ' ' + sParts4;
        SecParts.Add(sParts3);
        Next;
       end;
     //Combine results from search into stringlist
     sPartsList2 := '';
     if SecParts.Count <> 0 then begin
       for i := 0 to SecParts.Count - 1 do begin
         if i = 0 then
         sPartsList2 := SecParts[i]
         else
         sPartsList2 := sPartsList2 + ', ' + SecParts[i];
       end;
       //UPDATE WORKORDER.description
       frmInstallSchedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET CabMfg_Missing_Comments = '''+HandleQuotes(sPartsList2)+''' WHERE JobNum = '''+sJobNum+''' AND Part LIKE '''+sPart+''' ';
       frmInstallSchedule.ADOCommand1.Execute;
       end;
     if SecParts.Count = 0 then begin
       //UPDATE PCJOBDATA MISSING COMMENTS TO REMOVE THE PUNCHLIST ITEMS.
       frmInstallSchedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET CabMfg_Missing_Comments = NULL WHERE JobNum = '''+sJobNum+''' AND Part LIKE '''+sPart+''' ';
       frmInstallSchedule.ADOCommand1.Execute;
     end;
       FreeAndNil(SecParts);
     end;

     if edInstComplete.Text = 'Yes' then begin
       frmInstallSchedule.ADOCommand1.CommandText := 'UPDATE PCJobData SET CabMfg_Missing_Comments = NULL, Punch_Inst_MissingItems = NULL WHERE JobNum = '''+sJobNum+''' AND Part LIKE '''+sPart+''' ';
       frmInstallSchedule.ADOCommand1.Execute;
     end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  self.Close;
end;

procedure TfrmInstallScoreForm.edClosedByCSPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallScoreForm.edCScompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if edCSComplete.Text = 'No' then begin
    edCSMissingItems.Enabled     := True;
    memCSMissingComments.Enabled := True;
    memCSMissingReasons.Enabled  := True;
  end;
  if edCSComplete.Text = 'Yes' then begin
    edClosedByCS.Enabled         := True;
    Toolbar1.SetFocus;
  end;
  if edLoggedInDateCS.Text = '' then edLoggedInDateCS.Text  := DateTimeToStr(Now);
  if edLoggedInByCS.Text = '' then edLoggedInByCS.Text      := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallScoreForm.edDelCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if edDelComplete.Text = 'No' then begin
    edDelMissingItems.Enabled     := True;
    memDelMissingComments.Enabled := True;
    memDelMissingReasons.Enabled  := True;
  end;
  if edDelComplete.Text = 'Yes' then begin
    edClosedByDel.Enabled         := True;
    Toolbar1.SetFocus;
  end;
  if edLoggedInDateDel.Text = '' then edLoggedInDateDel.Text  := DateTimeToStr(Now);
  if edLoggedInByDel.Text = '' then edLoggedInByDel.Text      := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallScoreForm.edInstCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if edInstComplete.Text = 'No' then begin
    edInstMissingItems.Enabled     := True;
    memInstMissingComments.Enabled := True;
    memInstMissingReasons.Enabled  := True;
    cbPunchMainDept.Enabled        := True;
  end;
  if edInstComplete.Text = 'Yes' then begin
    edClosedByInst.Enabled         := True;
    Toolbar1.SetFocus;
  end;
  if edLoggedInDateInst.Text = '' then edLoggedInDateInst.Text  := DateTimeToStr(Now);
  if edLoggedInByInst.Text = '' then edLoggedInByInst.Text      := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallScoreForm.edMfgCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if edMfgComplete.Text = 'No' then begin
    edMfgMissingItems.Enabled     := True;
    memMfgMissingComments.Enabled := True;
    memMfgMissingReasons.Enabled  := True;
  end;
  if edMfgComplete.Text = 'Yes' then begin
    edClosedByMfg.Enabled         := True;
    Toolbar1.SetFocus;
  end;
  if edLoggedInDateMfg.Text = '' then edLoggedInDateMfg.Text  := DateTimeToStr(Now);
  if edLoggedInByMfg.Text = '' then edLoggedInByMfg.Text      := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallScoreForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.1m';
  inherited;

end;

procedure TfrmInstallScoreForm.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  JvCaptionPanel4.Visible  := False;

  with frmInstallSchedule.qryInstall do begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM PCJobData WHERE ID = ''' + sJobID + '''');
    Open;
  end;

  // Parts Information
  with frmInstallSchedule.qryPartsList do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM workorder_instructions ');
    Sql.Add('WHERE JobID = '''+sJobID+''' ');
    Sql.Add('ORDER BY LoggedInDate ');
    Open;
  end;

  with frmInstallSchedule.qryCS do begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM PunchList_WO_View WHERE wonum = ''' + sWoNum + '''');
    Open;
  end;

 if frmInstallSchedule.cxTabControl1.TabIndex = 3 then begin
   edDelComplete.Enabled := False;
   edInstComplete.Enabled := False;
   edClosedByMfg.Enabled := True;
   end;

 if frmInstallSchedule.cxTabControl1.TabIndex = 4 then begin
   edMfgComplete.Enabled := False;
   edInstComplete.Enabled := False;
   edCScomplete.Enabled := False;
   edClosedByDel.Enabled := True;
   end;

 if frmInstallSchedule.cxTabControl1.TabIndex = 5 then begin
   edMfgComplete.Enabled := False;
   edDelComplete.Enabled := False;
   edCScomplete.Enabled := False;
   edClosedByInst.Enabled := True;
   end;

 if sWoNum = '' then edCScomplete.Enabled := False;
 if sWoNum <> '' then begin
  edMfgComplete.Enabled := False;
  edClosedByMfg.Enabled := False;
  edClosedByCS.Enabled := True;
 end;

 //NOT SCORED YET - DISABLE CLOSED DATE
 if (edMfgComplete.Text = '')   then edClosedByMfg.Enabled := False;
 if (edDelComplete.Text = '')  then edClosedByDel.Enabled := False;
 if (edInstComplete.Text = '') then edClosedByInst.Enabled := False;
 if (edCScomplete.Text = '')   then edClosedByCS.Enabled := False;

end;

procedure TfrmInstallScoreForm.gvPartsInfoCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
    (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmInstallScoreForm.gvPartsInfoColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmInstallScoreForm.gvPartsInfoEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;

  if (AItem = gvPartsInfoDeliveryCheck) OR (AItem = gvPartsInfoInstallCheck) then AAllow := True else AAllow := False;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmInstallScoreForm.gvPartsInfoEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_Down) or (key = VK_Up) then
    Abort;
end;

procedure TfrmInstallScoreForm.gvPartsInfoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvPartsInfo.Controller.FocusedRowIndex = -1 then
    if (key = VK_Down) OR (key = VK_UP) then
      Abort;
end;

function TfrmInstallScoreForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
