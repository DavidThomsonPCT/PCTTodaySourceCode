unit ufrmWorkorderScorecardForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ufrmMaintDEF, dxSkinsCore, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxDBLookupComboBox,
  cxDropDownEdit, cxCalendar, cxMemo, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxDBEdit, cxLabel, cxContainer, cxMaskEdit,
  StdCtrls, ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Menus,
  JvMenus, JvComponentBase, JvSystemPopup, ComCtrls, ToolWin, JvExControls,
  JvGradient, uHandleQuotes, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPSContainerLnk, PCTPageSetup, PCTPrintPreview, PCTPrint,
  dxSkinscxPCPainter, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, cxCurrencyEdit, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmWorkorderScorecardForm = class(TPCTSecureForm1)
    pnlInstall: TJvCaptionPanel;
    lblLoggedInBy: TLabel;
    lblLoggedInDate: TLabel;
    edWoCompleted: TcxDBDateEdit;
    lblNumMissing: TcxLabel;
    edMfgMissingItems: TcxDBTextEdit;
    lblMissingDescription: TcxLabel;
    memMfgMissingComments: TcxDBMemo;
    edLoggedInByWO: TcxDBTextEdit;
    edLoggedInDateWO: TcxDBDateEdit;
    edDelCommit: TcxDBDateEdit;
    lblReasonForMissing: TcxLabel;
    memMfgMissingReasons: TcxDBMemo;
    edwoEngineered: TcxDBDateEdit;
    edwoManufactured: TcxDBDateEdit;
    edWOFinished: TcxDBDateEdit;
    edWoReceivedMFG: TcxDBDateEdit;
    lblReceived: TcxLabel;
    lblEngineered: TcxLabel;
    lblManufactured: TcxLabel;
    lblFinished: TcxLabel;
    lblComDelivery: TcxLabel;
    lblCompleted: TcxLabel;
    lblComInstall: TcxLabel;
    edInstCommit: TcxDBDateEdit;
    lblDelivered: TcxLabel;
    edWODelivered: TcxDBDateEdit;
    lblInstalled: TcxLabel;
    edWoInstalled: TcxDBDateEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    grdParts: TcxGrid;
    tvParts: TcxGridDBTableView;
    tvPartsID: TcxGridDBColumn;
    tvPartswonum: TcxGridDBColumn;
    tvPartsQuantity: TcxGridDBColumn;
    tvPartsCategory: TcxGridDBColumn;
    tvPartsParts: TcxGridDBColumn;
    tvPartsInstructions: TcxGridDBColumn;
    tvPartsWood_Type: TcxGridDBColumn;
    tvPartsFinish_Type: TcxGridDBColumn;
    tvPartsFinish_Color: TcxGridDBColumn;
    tvPartsType: TcxGridDBColumn;
    tvPartsCommitDate: TcxGridDBColumn;
    tvPartsMfgNotes: TcxGridDBColumn;
    tvPartsFinishNotes: TcxGridDBColumn;
    tvPartsMfgDate: TcxGridDBColumn;
    tvPartsFinishDate: TcxGridDBColumn;
    tvPartsQADate: TcxGridDBColumn;
    tvPartsLoggedInBy: TcxGridDBColumn;
    tvPartsLoggedInDate: TcxGridDBColumn;
    lvParts: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    edTargetShop: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    lblWO: TcxLabel;
    cxLabel2: TcxLabel;
    edCommittedDelivery: TcxDBDateEdit;
    cxLabel17: TcxLabel;
    memComments: TcxDBMemo;
    cxLabel3: TcxLabel;
    cbType: TcxDBComboBox;
    edCSComplete: TcxDBComboBox;
    lblPerComplete: TcxLabel;
    cxLabel4: TcxLabel;
    cbDepartment: TcxDBComboBox;
    cxLabel5: TcxLabel;
    cbProcess: TcxDBComboBox;
    tvPartsCompletedDate: TcxGridDBColumn;
    tvPartsCompletedQty: TcxGridDBColumn;
    tvPartsLocationCode: TcxGridDBColumn;
    tvPartsPartsComment: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure edWoReceivedMFGPropertiesEditValueChanged(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edWoCompletedPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edCSCompletePropertiesCloseUp(Sender: TObject);
    procedure edTargetShopPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvPartsKeyPress(Sender: TObject; var Key: Char);
    procedure tvPartsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvPartsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvPartsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvPartsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sWoNum, sJobID, sJobNum, sPart, sType : String;
  end;

var
  frmWorkorderScorecardForm: TfrmWorkorderScorecardForm;

implementation

uses udmMfgQuantities, uGasBinder;

{$R *.dfm}

procedure TfrmWorkorderScorecardForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmMfgQuantities.qryInstallSC.Cancel;
  dmMfgQuantities.qryWoSc.Cancel;
  dmMfgQuantities.qryPartsEdit2.Cancel;
end;

procedure TfrmWorkorderScorecardForm.btnPostClick(Sender: TObject);
var
  lstParts : TStringList; sQty, sParts, sParts2, sPartsList, sSQL : String;
  i : Integer;
begin
  inherited;
  Toolbar1.SetFocus;

  with dmMfgQuantities.qryInstallSC do
  begin
    Edit;
    Post;
  end;

  with dmMfgQuantities.qryWoSc do
  begin
    Edit;
    Post;
  end;

  //PARTS GRID - INSERT
  with dmMfgQuantities.qryPartsEdit2 do
  begin
  if (State = dsInsert) then
    begin
      with dmMfgQuantities.qryPartsEdit2 do
      begin
        Edit;
        FieldValues['wonum']  := sWoNum;
        FieldValues['JobID']  := sJobID;
        FieldValues['JobNum'] := sJobNum;
        FieldValues['Part']   := VarNullToString(sPart);
        FieldValues['Type']   := 'Shop';
        FieldValues['LoggedInBy'] := gasBinder.UserID;
        FieldValues['LoggedInDate'] := DateTimeToStr(Now);
        Post;
      end;
    end;
  end;
  //PARTS GRID - EDIT
  with dmMfgQuantities.qryPartsEdit2 do
  begin
    if (State = dsEdit) then
    begin
      with dmMfgQuantities.qryPartsEdit2 do
      begin
        Edit;
        FieldValues['wonum']  := sWoNum;
        FieldValues['JobID']  := sJobID;
        FieldValues['JobNum'] := sJobNum;
        FieldValues['Part']   := VarNullToString(sPart);
        FieldValues['Type']   := 'Shop';
        Post;
      end;
    end;
  end;

  //Concantonate Quantity & Parts into Description field
  lstParts := TStringList.Create; //create Parts List
  //SEARCH FOR PARTS FOR WONUM
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM workorder_instructions WHERE wonum = '''+sWoNum+''' ');
    Open;
    First;
    while not dmMfgQuantities.qrySearch.Eof do
    begin
      sQty := VarNullToString(dmMfgQuantities.qrySearch.FieldValues['Quantity']);
      sParts2 := VarNullToString(dmMfgQuantities.qrySearch.FieldValues['Parts']);
      sParts := sParts2;
      lstParts.Add(sParts);
      Next;
    end;
    //combine results from search into String List
    sPartsList := '';
    if lstParts.Count <> 0 then
    begin
      for i := 0 to lstParts.Count - 1 do
      begin
       if i = 0 then
         sPartsList := lstParts[i]
         else
         sPartsList := sPartsList + ', ' + lstParts[i];
      end;
      //UPDATE WORKORDERs Missing Items and Missing Description
      sSql := 'UPDATE Workorders SET Missing_Comments = '''+HandleQuotes(sPartsList)+''', Missing_Items = '''+IntToStr(lstParts.Count)+''' WHERE ID = '''+sWoNum+''' ';
      dmMfgQuantities.ADOCommand1.CommandText := sSql;
      dmMfgQuantities.ADOCommand1.Execute;
    end; //if lstParts.Count....
    FreeAndNil(lstParts);
  end;
  dmMfgQuantities.qryWoSc.Close;
  dmMfgQuantities.qryWoSc.Open;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmWorkorderScorecardForm.edCSCompletePropertiesCloseUp(
  Sender: TObject);
begin
  inherited;

  if edCSComplete.Text = 'No' then
  begin
    cbDepartment.Enabled := True;
    cbProcess.Enabled    := True;
  end;

  btnPost.Enabled    := True;
  btnCancel.Enabled  := True;
end;

procedure TfrmWorkorderScorecardForm.edTargetShopPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
  var sSql : String;
begin
  inherited;
  if ((sType = 'Shop') AND (edDelCommit.Text <> '') AND (edInstCommit.Text <> ''))  then begin
    if (StrToDate(edTargetShop.Text) < StrToDate(edCommittedDelivery.Text)) then begin
      edDelCommit.Clear;
      edInstCommit.Clear;
      sSql := 'UPDATE Workorders SET WO_Commit_Delivery = NULL, WO_Commit_Install = NULL WHERE ID = '''+sWonum+''' ';
      dmMfgQuantities.ADOCommand1.CommandText := sSql;
      dmMfgQuantities.ADOCommand1.Execute;
    end;
    with dmMfgQuantities.qryWoSc do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM WORKORDERS ');
      Sql.Add('WHERE ID = '''+sWoNum+''' ');
      Open;
    end;
  end;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmWorkorderScorecardForm.edWoCompletedPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
  var sSql : string;
begin
  inherited;

  if edWoCompleted.Text <> '' then begin
    if (StrToDate(edCommittedDelivery.Text) > StrToDate(edTargetShop.Text)) then begin
        edWODelivered.Text  := '1/1/1900';
        edWoInstalled.Text  := '1/1/1900';
        sSql := 'UPDATE Workorders SET Shipped = ''1/1/1900'' WHERE ID = '''+sWonum+''' ';
        dmMfgQuantities.ADOCommand1.CommandText := sSql;
        dmMfgQuantities.ADOCommand1.Execute;
    end;
  end;
  if edWoCompleted.Text = '' then begin
    edWODelivered.Clear;
    edWoInstalled.Clear;
    sSql := 'UPDATE Workorders SET Shipped = NULL WHERE ID = '''+sWonum+''' ';
    dmMfgQuantities.ADOCommand1.CommandText := sSql;
    dmMfgQuantities.ADOCommand1.Execute;
  end;

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;

end;

procedure TfrmWorkorderScorecardForm.edWoReceivedMFGPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmWorkorderScorecardForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.0o';
  inherited;
end;

procedure TfrmWorkorderScorecardForm.FormShow(Sender: TObject);
var
  sSql, sJobNum, sPart, sJobNumFull, sType : String;
begin
  inherited;
  Toolbar1.SetFocus;
  cbType.Enabled := True;
  edTargetShop.Enabled := True;


  //JOB INFO
  with dmMfgQuantities.qryInstallSC do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + ''' ');
    Open;
    sJobNum := FieldByName('JobNum').AsString;
    sPart := FieldByName('Part').AsString;
    if sPart <> ''  then
      sJobNumFull := sJobNum +'-'+sPart
    else
      sJobNumFull := sJobNum;
  end;

  with dmMfgQuantities.qryWoSc do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM WORKORDERS ');
    Sql.Add('WHERE ID = '''+sWoNum+''' ');
    Open;
    sType := FieldByName('Type').AsString;
  end;

  with dmMfgQuantities.qryPartsEdit2 do
  begin
    Close;
    Sql.Clear;
    Sql.Add(
      'SELECT '+
      '   WI.* '+
      '  ,WC.CompletedBy, WC.CompletedDate, WC.CompletedQty '+
      '  ,WS.ShippedBy, WS.ShippedDate, WS.ShippedQty '+
      '  ,WC.LocationCode '+
      '  ,SC.WOScannedComment '+
      'FROM workorder_instructions WI '+
      '  LEFT OUTER JOIN Workorder_Completed WC ON WC.WOID = WI.ID '+
      '  LEFT OUTER JOIN Workorder_Ship WS ON WS.WOID = WI.ID '+
      '  LEFT OUTER JOIN Workorder_Scanned_Comment SC ON SC.WOID = WI.ID '+
      'WHERE wonum = '''+sWoNum+''' ');

//    Sql.Add('SELECT * ');
//    Sql.Add('FROM workorder_instructions ');
//    Sql.Add('WHERE wonum = '''+sWoNum+''' ');
    Open;
  end;

  //open combo box datasets
  with dmMfgQuantities.qryWoodSearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Wood) ');
    Sql.Add('FROM Mfg_Finishing_QuantitiesView ');
    Sql.Add('WHERE JobNum = '''+sJobNum+''' ');
    Open;
  end;
  with dmMfgQuantities.qryFinishTypeSearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT FinishType ');
    Sql.Add('FROM Parts_Finish ');
    Open;
  end;
  with dmMfgQuantities.qryFinishColorSearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Finish_Color) ');
    Sql.Add('FROM Mfg_Finishing_QuantitiesView ');
    Sql.Add('WHERE JobNum = '''+sJobNum+''' ');
    Open;
  end;
  with dmMfgQuantities.qryCategory do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Part ');
    Sql.Add('FROM Parts_Category ');
    Open;
  end;

  lblWO.Caption := 'WO# '+ sWoNum;

  if edLoggedInDateWO.Text = '' then edLoggedInDateWO.Text  := gasBinder.UserID;
  if edLoggedInByWO.Text = '' then edLoggedInByWO.Text      := DateTimeToStr(Now);

  if ((sType = 'Shop') AND (edDelCommit.Text <> '') AND (edInstCommit.Text <> ''))  then begin
    if (StrToDate(edTargetShop.Text) < StrToDate(edCommittedDelivery.Text)) then begin
      edDelCommit.Clear;
      edInstCommit.Clear;
      sSql := 'UPDATE Workorders SET WO_Commit_Delivery = NULL, WO_Commit_Install = NULL WHERE ID = '''+sWonum+''' ';
      dmMfgQuantities.ADOCommand1.CommandText := sSql;
      dmMfgQuantities.ADOCommand1.Execute;
    end;
    with dmMfgQuantities.qryWoSc do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM WORKORDERS ');
      Sql.Add('WHERE ID = '''+sWoNum+''' ');
      Open;
    end;
  end;
  dxComponentPrinter1Link1.ReportTitle.Text := 'WO #'+sWoNum+' for Job# '+sJobNumFull+' '+sType;

end;

procedure TfrmWorkorderScorecardForm.tvPartsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
    (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmWorkorderScorecardForm.tvPartsCellClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (edwoEngineered.Text = '') then begin
    tvParts.OptionsData.Deleting := True;
  end
  else begin
    tvParts.OptionsData.Deleting := False;
  end;
end;

procedure TfrmWorkorderScorecardForm.tvPartsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmWorkorderScorecardForm.tvPartsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmWorkorderScorecardForm.tvPartsKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;

//  if (edwoEngineered.Text = '') then begin
//    tvParts.OptionsData.Deleting := True;
//  end
//  else begin
//    tvParts.OptionsData.Deleting := False;
//  end;

end;

function TfrmWorkorderScorecardForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
