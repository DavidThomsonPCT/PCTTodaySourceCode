unit ufrmMfgScoreForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxGraphics,cxMemo, cxDBEdit, cxDropDownEdit, cxLabel, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxCalendar, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxCheckBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxDBLookupComboBox, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, PCTPrint, uHandleQuotes, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmMfgScoreForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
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
    btnPost: TToolButton;
    pnlCS: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    edClosedByCS: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edCSComplete: TcxDBComboBox;
    cxLabel7: TcxLabel;
    edCSMissingItems: TcxDBTextEdit;
    memCSMissingComments: TcxDBMemo;
    edLoggedInByCS: TcxDBTextEdit;
    edLoggedInDateCS: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    edCScommit: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    cxLabel8: TcxLabel;
    cxLabel21: TcxLabel;
    memCSMissingReasons: TcxDBMemo;
    cxLabel22: TcxLabel;
    edCSBin: TcxDBTextEdit;
    cxLabel29: TcxLabel;
    edEngineered: TcxDBDateEdit;
    cxLabel30: TcxLabel;
    edManufactured: TcxDBDateEdit;
    cxLabel31: TcxLabel;
    edFinished: TcxDBDateEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    grdParts: TcxGrid;
    gvParts: TcxGridDBTableView;
    gvPartsID: TcxGridDBColumn;
    gvPartsJobID: TcxGridDBColumn;
    gvPartsjobnum: TcxGridDBColumn;
    gvPartspart: TcxGridDBColumn;
    gvPartswonum: TcxGridDBColumn;
    gvPartsQuantity: TcxGridDBColumn;
    gvPartsCategory: TcxGridDBColumn;
    gvPartsParts: TcxGridDBColumn;
    gvPartsInstructions: TcxGridDBColumn;
    gvPartsWood_Type: TcxGridDBColumn;
    gvPartsFinish_Type: TcxGridDBColumn;
    gvPartsFinish_Color: TcxGridDBColumn;
    gvPartsType: TcxGridDBColumn;
    gvPartsCommitDate: TcxGridDBColumn;
    gvPartsLoggedInBy: TcxGridDBColumn;
    gvPartsLoggedInDate: TcxGridDBColumn;
    Level1: TcxGridLevel;
    memPartsComment: TcxDBMemo;
    cxLabel38: TcxLabel;
    btnGoldenKey: TToolButton;
    ToolButton4: TToolButton;
    gvPartsMfgNotes: TcxGridDBColumn;
    gvPartsFinishNotes: TcxGridDBColumn;
    gvPartsMfgDate: TcxGridDBColumn;
    gvPartsFinishDate: TcxGridDBColumn;
    gvPartsQADate: TcxGridDBColumn;
    cxLabel34: TcxLabel;
    cbDepartment: TcxDBComboBox;
    cxLabel35: TcxLabel;
    cbProcess: TcxDBComboBox;
    edWOReceived: TcxDBDateEdit;
    ToolButton3: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    gvPartsglKeyField: TcxGridDBColumn;
    cbHighlight: TcxDBCheckBox;
    edConstructionType: TcxDBTextEdit;
    Label6: TLabel;
    Label7: TLabel;
    edPunchDelComp: TcxDBDateEdit;
    Label8: TLabel;
    edPunchInstComp: TcxDBDateEdit;
    btnWoScore: TToolButton;
    stCommittedInstall: TStaticText;
    btnPrint: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edMfgCompletePropertiesCloseUp(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edClosedByCSPropertiesEditValueChanged(Sender: TObject);
    procedure edCSCompletePropertiesCloseUp(Sender: TObject);
    procedure gvPartsMfgNeededPropertiesEditValueChanged(Sender: TObject);
    procedure gvPartsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvPartsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvPartsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvPartsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvPartsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnGoldenKeyClick(Sender: TObject);
    procedure edManufacturedPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edFinishedPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edWoReceivedMFGPropertiesEditValueChanged(Sender: TObject);
    procedure edWOReceivedPropertiesEditValueChanged(Sender: TObject);
    function VarNullToString(varValue: Variant):String ;
    procedure edClosedByMfg1PropertiesEditValueChanged(Sender: TObject);
    procedure edCompletePropertiesCloseUp(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sWoNum, sType, sJobNum, sPart, sMfgTime, sFinishTime, sFormName, sAccess, sAllowSF, sGridKey : String;
    bAdmin : Boolean;
  end;

var
  frmMfgScoreForm: TfrmMfgScoreForm;

implementation
uses udmMfgQuantities, uGasBinder, ufrmMfgQuantities, ufrmWorkorderScorecardForm;

{$R *.dfm}

procedure TfrmMfgScoreForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmMfgQuantities.qryInstall.Cancel;
  dmMfgQuantities.qryDP.Cancel;
  dmMfgQuantities.qryPartsEdit.Cancel;
end;

procedure TfrmMfgScoreForm.btnGoldenKeyClick(Sender: TObject);
begin
  inherited;
  //unlock all fields
  edFinished.Enabled           := True;
  edManufactured.Enabled       := True;
  edEngineered.Enabled         := True;
  edWOReceived.Enabled         := True;
  edClosedByCS.Enabled         := True;
  cbDepartment.Enabled         := True;
  bAdmin                       := True;
end;

procedure TfrmMfgScoreForm.btnPostClick(Sender: TObject);
var sComplete, sSql1, sQty, sParts, sParts2, sPartsList, sMfgMissing, sMDate : string;
    lstParts : TStringList;
    I, sRecID : Integer;
begin
  inherited;
  Toolbar1.SetFocus;

  //check required fields
  with dmMfgQuantities.qryPartsEdit do begin
    //check for required fields
    if (State = dsInsert) or (State = dsEdit) then begin
    with gvParts.DataController do begin
      if VarToStr(GetValue(-1, gvPartsCategory.Index)) = '' then begin
        MessageDlg('Please fill in the ''Category'' field for the Part Information.', mtError, [mbOK],0);
        exit;
      end else if VarToStr(GetValue(-1, gvPartsFinish_Type.Index)) = '' then begin
        MessageDlg('Please fill in the ''Finish Type'' field for the Part Information.', mtError, [mbOK],0);
        exit;
      end;
    end;
   end;
  end;


//if sAccess = 'MainSchedule' then //begin
//
//  if ((edClosedByMfg.Text <> '') AND (edComplete.Text = '')) then begin
//    MessageDlg('Please fill in the Shipped 100% Complete field.', mtWarning, [mbOK], 0);
//    edComplete.SetFocus;
//    exit;
//  end;
//
//  if ((edComplete.Text = 'No') AND (edMissingItems.Text = '')) then begin
//    MessageDlg('Please enter the # of Missing Items and Comments.', mtWarning, [mbOK], 0);
//    edMissingItems.SetFocus;
//    exit;
//  end;
//
//  //UPDATE PERCENT FIELD IF YES/NO
//  sComplete := edComplete.Text;
//  if sComplete = 'Yes' then begin
//    sSql1 := 'UPDATE PCJobData SET Percent_Complete_Of_Job = 1 WHERE ID = '''+sJobID+''' ';
//    end else begin
//    sSql1 := 'UPDATE PCJobData SET Percent_Complete_Of_Job = 0 WHERE ID = '''+sJobID+''' ';
//    end;
//    with dmMfgQuantities.ADOCommand1 do begin
//      CommandText := sSql1;
//      Execute;
//    end;
//
//  if sComplete = 'No' then
//      with dmMfgQuantities.ADOCommand1 do begin
//      CommandText := 'UPDATE PCJobData SET Percent_Complete_Delivery = 0, Delivery_Complete = ''No'' WHERE ID = '''+sJobID+''' ';
//      Execute;
//    end;
//
//      //post Parts information
//    with dmMfgQuantities.qryPartsEdit do begin
//      if (State = dsInsert) then begin
//        dmMfgQuantities.qryPartsEdit.Edit;
//        dmMfgQuantities.qryPartsEdit.FieldValues['JobID']   := sJobID;
//        dmMfgQuantities.qryPartsEdit.FieldValues['JobNum']  := sJobNum;
//        dmMfgQuantities.qryPartsEdit.FieldValues['Part']    := sPart;
//        dmMfgQuantities.qryPartsEdit.FieldValues['mfg_commitdate'] := edPlannedInstall.Text;
//        dmMfgQuantities.qryPartsEdit.FieldValues['LoggedInDate']   := DateToStr(Now);
//        dmMfgQuantities.qryPartsEdit.FieldValues['LoggedInBy']     := gasBinder.UserID;
//        Post;
//      end;
//    end;
//
//    //post Parts information
//    with dmMfgQuantities.qryPartsEdit do begin
//      if (State = dsEdit) then begin
//        dmMfgQuantities.qryPartsEdit.Edit;
//        dmMfgQuantities.qryPartsEdit.FieldValues['JobID']  := sJobID;
//        dmMfgQuantities.qryPartsEdit.FieldValues['JobNum'] := sJobNum;
//        dmMfgQuantities.qryPartsEdit.FieldValues['Part']   := sPart;
//        sRecID  := gvParts.DataController.RecordCount;
//        sMfgMissing := IntToStr(sRecID);
//        edMfgMissing.Text := sMfgMissing;
//        Post;
//      end;
//    end;
//
//    // Count line items. Assign to # of punchlist items field
//    with dmMfgQuantities.qryPartsEdit do begin
//      if (State <> dsEdit) OR (State <> dsInsert) then begin
//        sRecID  := gvParts.DataController.RecordCount;
//        sMfgMissing := IntToStr(sRecID);
//        edMfgMissing.Text := sMfgMissing;
//      end;
//    end;
//
////  //concantonate Quantity & Parts into Description field
////   lstParts := TStringList.Create; //create Parts List
////     //SEARCH FOR PARTS FOR WONUM
////     with dmMfgQuantities.qrySearch3 do begin
////       Close;
////       Sql.Clear;
////       Sql.Add('SELECT * ');
////       Sql.Add('FROM workorder_instructions ');
////       Sql.Add('WHERE ((JobNum = '''+sJobNum+''') AND (Part = '''+sPart+''')) AND (Parts is not null) AND (wonum IS NULL) AND (MfgDate IS NULL) AND (FinishDate IS NULL) AND (QADate IS NULL) ');
////       Open;
////       First;
////       while not dmMfgQuantities.qrySearch3.Eof do begin
////         sQty := VarNullToString(dmMfgQuantities.qrySearch3.FieldValues['Quantity']);
////         sParts2 := VarNullToString(dmMfgQuantities.qrySearch3.FieldValues['Parts']);
////         sParts  := '('+sQty+')' + ' ' + sParts2;
////         lstParts.Add(sParts);
////         Next;
////       end;
////     //combine results from search into String List
////     sPartsList := '';
////     if lstParts.Count <> 0 then begin
////       for i := 0 to lstParts.Count - 1 do begin
////         if i = 0 then
////           sPartsList := lstParts[i]
////           else
////           sPartsList := sPartsList + ', ' + lstParts[i];
////         end;
////            //UPDATE WORKORDER.description
////            dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE PCJobData SET CabInstall_Missing_Comments = '''+HandleQuotes(sPartsList)+''', '+
////            'Punch_Mfg_CommitDate = '''+edCommittedInstall.Text+''' WHERE JobNum = '''+sJobNum+''' AND Part LIKE '''+sPart+''' ';
////            dmMfgQuantities.ADOCommand1.Execute;
////       end; //if lstParts.Count....
////       FreeAndNil(lstParts);
////     end;
//
//  with dmMfgQuantities.qryJobComplete do begin
//    Edit;
//    FieldValues['CabInstall_Missing_Items'] := sMfgMissing;
////    FieldValues['Punch_Mfg_CommitDate']     := edPlannedInstall.Text;
//    Post;
//  end;
//
//end;


  //INSTALL-----------------------------
  if sType = 'Punch List' then begin
//    if ((edMfgComplete.Text = 'Yes') AND (edClosedByMfg.Text = '')) then begin
//      MessageDlg('Please enter the Actual Complete Date.', mtError, [mbOK], 0);
//      exit;
//    end;
//    if ((edClosedByMfg.Text <> '') AND (edMfgComplete.Text = '')) then begin
//      MessageDlg('Please enter Yes/No for 100% Complete.', mtError, [mbOK], 0);
//      exit;
//    end;
//
//  //UPDATE MFG Punch List 100% Complete FIELD IF YES/NO
//  if edMfgComplete.Text = 'Yes' then begin
//    dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE PCJobData SET Punch_Mfg_Percent = 1 WHERE ID = '''+sJobID+''' ';
//    dmMfgQuantities.ADOCommand1.Execute;
//    end;
//  if edMfgComplete.Text = 'No' then begin
//    dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE PCJobData SET Punch_Mfg_Percent = 0 WHERE ID = '''+sJobID+''' ';
//    dmMfgQuantities.ADOCommand1.Execute;
//    end;
//
//    //post Parts information
//    with dmMfgQuantities.qryPartsEdit do begin
//      if (State = dsInsert) then begin
//        dmMfgQuantities.qryPartsEdit.Edit;
//        dmMfgQuantities.qryPartsEdit.FieldValues['JobID']  := sJobID;
//        dmMfgQuantities.qryPartsEdit.FieldValues['JobNum'] := sJobNum;
//        dmMfgQuantities.qryPartsEdit.FieldValues['Part']   := sPart;
////        dmMfgQuantities.qryPartsEdit.FieldValues['mfg_commitdate'] := edMfgCommit.Text;
//        dmMfgQuantities.qryPartsEdit.FieldValues['LoggedInDate']   := DateToStr(Now);
//        dmMfgQuantities.qryPartsEdit.FieldValues['LoggedInBy']     := gasBinder.UserID;
//        Post;
//      end;
//    end;

  //Copy Parts Comment from PCJobData to Parts Table
//    dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE Workorder_Instructions SET PartsComment = '''+cxDBMemo2.Text+''' WHERE JobID = '''+sJobID+''' ';
//    dmMfgQuantities.ADOCommand1.Execute;

    //post Parts information
    with dmMfgQuantities.qryPartsEdit do begin
      if (State = dsEdit) then begin
        dmMfgQuantities.qryPartsEdit.Edit;
        dmMfgQuantities.qryPartsEdit.FieldValues['JobID']  := sJobID;
        dmMfgQuantities.qryPartsEdit.FieldValues['JobNum'] := sJobNum;
        dmMfgQuantities.qryPartsEdit.FieldValues['Part']   := sPart;
        Post;
      end;
    end;

//    // Count line items. Assign to # of punchlist items field
//    with dmMfgQuantities.qryPartsEdit do begin
//      if (State <> dsEdit) OR (State <> dsInsert) then begin
//        sRecID  := gvParts.DataController.RecordCount;
//        sMfgMissing := IntToStr(sRecID);
//        edMfgMissing.Text := sMfgMissing;
//      end;
//    end;

//   //concantonate Quantity & Parts into Description field
//   lstParts := TStringList.Create; //create Parts List
//     //SEARCH FOR PARTS FOR WONUM
//     with dmMfgQuantities.qrySearch3 do begin
//       Close;
//       Sql.Clear;
//       Sql.Add('SELECT * ');
//       Sql.Add('FROM workorder_instructions ');
//       Sql.Add('WHERE ((JobNum = '''+sJobNum+''') AND (Part = '''+sPart+''')) AND (Parts is not null) AND (wonum IS NULL) AND (MfgDate IS NULL) AND (FinishDate IS NULL) AND (QADate IS NULL) ');
//       Open;
//       First;
//       while not dmMfgQuantities.qrySearch3.Eof do begin
//         sQty := VarNullToString(dmMfgQuantities.qrySearch3.FieldValues['Quantity']);
//         sParts2 := VarNullToString(dmMfgQuantities.qrySearch3.FieldValues['Parts']);
//         sParts  := '('+sQty+')' + ' ' + sParts2;
//         lstParts.Add(sParts);
//         Next;
//       end;
//     //combine results from search into String List
//     sPartsList := '';
//     if lstParts.Count <> 0 then begin
//       for i := 0 to lstParts.Count - 1 do begin
//         if i = 0 then
//           sPartsList := lstParts[i]
//           else
//           sPartsList := sPartsList + ', ' + lstParts[i];
//         end;
//            //UPDATE WORKORDER.description
//            dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE PCJobData SET CabInstall_Missing_Comments = '''+HandleQuotes(sPartsList)+''' WHERE JobNum = '''+sJobNum+''' AND Part LIKE '''+sPart+''' ';
//            dmMfgQuantities.ADOCommand1.Execute;
//       end; //if lstParts.Count....
//       FreeAndNil(lstParts);
//     end;

   with dmMfgQuantities.qryInstall do begin
      Edit;
//      if edWOReceivedMfg.Text <> '' then FieldValues['woReceived'] := StrToDateTime(edWOReceivedMfg.Text);
//      FieldValues['woEngineered']   := frmMfgQuantities.VarNullToString(StrToDateTime(edwoEngineered.Text));
//      FieldValues['woManufactured'] := frmMfgQuantities.VarNullToString(StrToDateTime(edwoManufactured.Text));
//      FieldValues['woFinished']     := frmMfgQuantities.VarNullToString(StrToDateTime(edwoFinished.Text));
//      FieldValues['mfg_complete']   := frmMfgQuantities.VarNullToString(StrToDateTime(edMfgComplete.Text));
//      FieldValues['CabInstall_Missing_Items'] := sMfgMissing;
      Post;
    end;

  with dmMfgQuantities.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Workorder_Instructions ');
    Sql.Add('WHERE ((JobNum = '''+sJobNum+''') AND (Part = '''+sPart+''')) AND (Category <> ''Instructions'') AND (MfgDate IS NULL)');
    Open;
    if RecordCount < 1 then begin
      with dmMfgQuantities.qrySearch4 do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * ');
        Sql.Add('FROM Workorder_Instructions ');
        Sql.Add('WHERE ((JobNum = '''+sJobNum+''') AND (Part = '''+sPart+''')) AND (Category <> ''Instructions'') AND (MfgDate IS NOT NULL) ');
        Sql.Add('ORDER BY MfgDate DESC ');
        Open;
        First;
        sMDate :=  FieldValues['MfgDate'];
      end;
      sSql1 := 'UPDATE PCJobData SET woManufactured = '''+sMDate+''' WHERE ID = '''+sJobID+''' ';
      dmMfgQuantities.ADOCommand1.CommandText := sSql1;
      dmMfgQuantities.ADOCommand1.Execute;
      end
      else begin
      Exit;
    end;
  end;

  end;

  //CUSTOMER SERVICE--------------------
  if sType <> 'Punch List' then begin

    if ((edCSComplete.Text = 'Yes') AND (edClosedByCS.Text = '')) then begin
      MessageDlg('Please enter the Actual Complete Date.', mtError, [mbOK], 0);
      exit;
    end;
    if ((edClosedByCS.Text <> '') AND (edCSComplete.Text = '')) then begin
      MessageDlg('Please enter Yes/No for 100% Complete.', mtError, [mbOK], 0);
      exit;
    end;

  with dmMfgQuantities.qryDP do begin
    Edit;
    Post;
  end;

    //post Parts information
    with dmMfgQuantities.qryPartsEdit do begin
      if (State = dsInsert) then begin
        dmMfgQuantities.qryPartsEdit.Edit;
        dmMfgQuantities.qryPartsEdit.FieldValues['wonum'] := sWoNum;
        dmMfgQuantities.qryPartsEdit.FieldValues['LoggedInDate'] := DateToStr(Now);
        dmMfgQuantities.qryPartsEdit.FieldValues['LoggedInBy'] := gasBinder.UserID;
        Post;
      end;
    end;

    //post Parts information
    with dmMfgQuantities.qryPartsEdit do begin
      if (State = dsEdit) then begin
        Edit;
        Post;
      end;
    end;

  //CUSTOMER SERVICE--------------------
  if sType <> 'Detail Package' then begin
  //UPDATE CS Punch List 100% Complete FIELD IF YES/NO
  if edCScomplete.Text = 'Yes' then begin
    dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE Workorder SET mfg_percent = 1 WHERE wonum = '''+sWoNum+''' ';
    dmMfgQuantities.ADOCommand1.Execute;
    end;
  if edCScomplete.Text = 'No' then begin
    dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE Workorder SET mfg_percent = 0 WHERE wonum = '''+sWoNum+''' ';
    dmMfgQuantities.ADOCommand1.Execute;
    end;
  //UPDATE Stage 3 Complete
  if edClosedByCS.Text <> '' then begin
    dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE Workorder SET Stage_3_Complete_DT = '''+DateToStr(Now)+''', Stage_3_CompleteBy = '''+gasBinder.UserID+''' WHERE wonum = '''+sWoNum+''' ';
    dmMfgQuantities.ADOCommand1.Execute;
  end;
   //Copy Parts Comment from PCJobData to Parts Table
    dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE Workorder_Instructions SET PartsComment = '''+memPartsComment.Text+''' WHERE wonum = '''+sWoNum+''' ';
    dmMfgQuantities.ADOCommand1.Execute;
 end;


  with dmMfgQuantities.qryInstall do begin
    Edit;
    Post;
  end;

  with dmMfgQuantities.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * ');
    SQL.Add('FROM Workorder_Instructions ');
    SQL.Add('WHERE wonum = '''+sWonum+''' AND MfgDate IS NULL AND Category <> ''Instructions'' ');
    Open;
    if RecordCount < 1 then begin
      with dmMfgQuantities.qrySearch4 do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * ');
        Sql.Add('FROM Workorder_Instructions ');
        Sql.Add('WHERE wonum = '''+sWonum+''' AND Category <> ''Instructions'' AND MfgDate IS NOT NULL ');
        Sql.Add('ORDER BY MfgDate DESC ');
        Open;
        First;
        sMDate := FieldValues['MfgDate'];
      end;
      sSql1 := 'UPDATE Workorder SET woManufactured = '''+sMDate+''' WHERE wonum = '''+sWoNum+''' ';
      dmMfgQuantities.ADOCommand1.CommandText := sSql1;
      dmMfgQuantities.ADOCommand1.Execute;
    end
    else begin
      Exit;
    end;
  end;


end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmMfgScoreForm.btnPrintClick(Sender: TObject);
begin
  inherited;
  edCommittedInstall.Visible := False;
  stCommittedInstall.Caption := edCommittedInstall.Text;
  stCommittedInstall.Visible := True;

  dxComponentPrinter1.Print(True, nil, nil);

  edCommittedInstall.Visible := True;
  stCommittedInstall.Caption := edCommittedInstall.Text;
  stCommittedInstall.Visible := False;
end;

procedure TfrmMfgScoreForm.edClosedByCSPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;


  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmMfgScoreForm.edClosedByMfg1PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmMfgScoreForm.edCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
//  if edComplete.Text = 'No' then begin
//    edMissingItems.Enabled  := True;
//    memIncomplete.Enabled   := True;
//    edMissingItems.SetFocus;
//  end;
//  if edComplete.Text = 'Yes' then begin
//    edMissingItems.Enabled  := False;
//    memIncomplete.Enabled   := False;
//    Toolbar1.SetFocus;
//  end;
//  if edLoggedInDate.Text = '' then edLoggedInDate.Text  := DateToStr(Now);
//  if edLoggedInBy.Text = '' then edLoggedInBy.Text    := gasBinder.UserID;
//  btnPost.Enabled := True;
//  btnCancel.Enabled := True;
end;

procedure TfrmMfgScoreForm.edCSCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if edCSComplete.Text = 'No' then begin
    edCSMissingItems.Enabled     := True;
    memCSMissingComments.Enabled := True;
    memCSMissingReasons.Enabled  := True;
    edCSBin.Enabled              := True;
    cbDepartment.Enabled         := True;
    cbProcess.Enabled            := True;    
  end;
  if edCSComplete.Text = 'Yes' then begin
    edClosedByCS.Enabled         := True;
    edCSBin.Enabled              := True;
    Toolbar1.SetFocus;
  end;
  if edLoggedInDateCS.Text = '' then edLoggedInDateCS.Text  := DateToStr(Now);
  if edLoggedInByCS.Text = '' then edLoggedInByCS.Text      := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmMfgScoreForm.edFinishedPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  sFinishTime := DisplayValue;
end;

procedure TfrmMfgScoreForm.edManufacturedPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  sMfgTime := DisplayValue;
end;

procedure TfrmMfgScoreForm.edMfgCompletePropertiesCloseUp(Sender: TObject);
begin
  inherited;
//  if edMfgComplete.Text = 'No' then begin
//    edMfgMissingItems.Enabled     := True;
//    memMfgMissingComments.Enabled := True;
//    memMfgMissingReasons.Enabled  := True;
//    cbInstallMissingDept.Enabled    := True;
//    cbInstallMissingProcess.Enabled := True;
//  end;
//  if edMfgComplete.Text = 'Yes' then begin
//    edClosedByMfg.Enabled         := True;
//    Toolbar1.SetFocus;
//  end;
//  if edLoggedInDateMfg.Text = '' then edLoggedInDateMfg.Text  := DateToStr(Now);
//  if edLoggedInByMfg.Text = '' then edLoggedInByMfg.Text      := gasBinder.UserID;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;


procedure TfrmMfgScoreForm.edWoReceivedMFGPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmMfgScoreForm.edWOReceivedPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  if edLoggedInDateCS.Text = '' then edLoggedInDateCS.Text  := DateToStr(Now);
  if edLoggedInByCS.Text = '' then edLoggedInByCS.Text      := gasBinder.UserID;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmMfgScoreForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.4p';
  inherited;

end;

procedure TfrmMfgScoreForm.FormShow(Sender: TObject);
var bAllow : Boolean;
begin
  inherited;
  Toolbar1.SetFocus;

  pnlCS.Visible := False;

  if sType = 'Punch List' then
  begin

    with dmMfgQuantities.qryInstall do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''');
      Open;
    end;

    with dmMfgQuantities.qryPartsEdit do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Workorder_Instructions WHERE JobID = '''+sJobID+''' AND wonum is NULL ');
      Open;
    end;

    with gvParts.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      addItem(nil,gvPartsCategory, foNotEqual, 'Instructions', 'Instructions');
      Active := True;
    end;
  end;

  if sType = 'Customer Service' then
  begin
    pnlCS.Visible := True;

    with dmMfgQuantities.qryInstall do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''');
      Open;
    end;

    with dmMfgQuantities.qryDP do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Workorder_View WHERE wonum = ''' + sWoNum + '''');
      Open;
    end;

    with dmMfgQuantities.qryPartsEdit do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Workorder_Instructions WHERE wonum = '''+sWoNum+''' ');
      Open;
      end;
  end;

  //lock down fields if not blank
  if edFinished.Text <> '' then edFinished.Enabled := False;
  if edManufactured.Text <> '' then edManufactured.Enabled := False;
  if edEngineered.Text <> '' then edEngineered.Enabled := False;
  if edWOReceived.Text <> '' then edWOReceived.Enabled := False;
  if edCSComplete.Text <> '' then edClosedByCS.Enabled := True;

  //New Golden Key Method
  with dmMfgQuantities.qryAllowScoreForm do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllowSF := VarNullToString(FieldValues['AllowScoreForm']);
    if sAllowSF = 'True' then bAllow := True;
  end;

  if bAllow then btnGoldenKey.Enabled := True else btnGoldenKey.Enabled := False;


  //open combo box datasets
  with dmMfgQuantities.qryWoodSearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Wood) ');
    Sql.Add('FROM Mfg_Finishing_QuantitiesView ');
    Sql.Add('WHERE JobNum = '''+sJobNum+''' ');
    Open;
  end;
  with dmMfgQuantities.qryFinishTypeSearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT FinishType ');
    Sql.Add('FROM Parts_Finish ');
    Open;
  end;
  with dmMfgQuantities.qryFinishColorSearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Finish_Color) ');
    Sql.Add('FROM Mfg_Finishing_QuantitiesView ');
    Sql.Add('WHERE JobNum = '''+sJobNum+''' ');
    Open;
  end;
  with dmMfgQuantities.qryCategory do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Part ');
    Sql.Add('FROM Parts_Category ');
    Open;
  end;

  bAdmin := False;

end;

procedure TfrmMfgScoreForm.gvPartsCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmMfgScoreForm.gvPartsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMfgScoreForm.gvPartsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
  if edEngineered.Text <> '' then AAllow := False;
//  if edWOEngineered.Text <> '' then AAllow := False;
  if ((AItem =  gvPartsMfgNotes) OR (AItem = gvPartsFinishNotes)) then AAllow := True;
  if ((AItem =  gvPartsMfgDate) OR (AItem = gvPartsFinishDate)  OR (AItem = gvPartsQADate) OR (AItem = gvPartsglKeyField)) then AAllow := False;
  if bAdmin then AAllow := True;

  btnPost.Enabled := True;
  btnCancel.Enabled := True;
  
end;

procedure TfrmMfgScoreForm.gvPartsEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmMfgScoreForm.gvPartsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
    if (key = VK_DOWN) or (key = VK_UP)  then
      Abort;
end;

procedure TfrmMfgScoreForm.gvPartsMfgNeededPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
end;

function TfrmMfgScoreForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
