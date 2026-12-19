unit ufrmCustomFinishesDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore,  cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxDBEdit, StdCtrls, DBCtrls, JvDBCheckBox, JvExStdCtrls, JvRadioButton,
  cxContainer, cxTextEdit, ComCtrls, ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, JvExControls, JvGradient, cxHyperLinkEdit, cxLabel,
  cxMemo, cxCheckBox, ADODB, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLookAndFeelPainters, cxGroupBox, cxRadioGroup,
  ActnList, cxLookAndFeels, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  frxClass, frxDBSet, frxExportBaseDialog, frxExportPDF, dxScrollbarAnnotations,
  System.UITypes, System.StrUtils, dxUIAClasses, frCoreClasses;

type
  TfrmCustomFinishesDEF = class(TForm)
    ToolBar1: TToolBar;
    JvCaptionPanel1: TJvCaptionPanel;
    ToolButton1: TToolButton;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    gbDistressing: TGroupBox;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel3: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    edJobNum: TcxDBTextEdit;
    lblCustExpected: TLabel;
    edCustExpected: TcxDBDateEdit;
    edJobName: TcxDBTextEdit;
    lblJobName: TcxLabel;
    lblRoleBuyer: TLabel;
    lblRoleContractor: TLabel;
    lblRoleOwner: TLabel;
    lblCell: TLabel;
    Label10: TLabel;
    lblRoleDesigner: TLabel;
    cxGrid1: TcxGrid;
    gvBuyer: TcxGridDBTableView;
    gvBuyerID: TcxGridDBColumn;
    gvBuyerFirst_Name: TcxGridDBColumn;
    gvBuyerLast_Name: TcxGridDBColumn;
    gvBuyerPhone: TcxGridDBColumn;
    gvBuyerEmail: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Label11: TLabel;
    lblEmail: TLabel;
    dsDoorStyle: TDataSource;
    qryDoorStyle: TADOQuery;
    qryCCDEF: TADOQuery;
    dsCCDEF: TDataSource;
    gbGlazingType: TDBRadioGroup;
    cbPart: TcxDBComboBox;
    cbSalesInitial: TcxDBComboBox;
    qryPCJobData: TADOQuery;
    dsPCJobData: TDataSource;
    rgApprovalContact: TcxDBRadioGroup;
    gvBuyerStreetNum: TcxGridDBColumn;
    gvBuyerStreetName: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    gvOwner: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGrid3: TcxGrid;
    gvDesigner: TcxGridDBTableView;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxGrid5: TcxGrid;
    gvContractor: TcxGridDBTableView;
    cxGridDBColumn22: TcxGridDBColumn;
    cxGridDBColumn23: TcxGridDBColumn;
    cxGridDBColumn24: TcxGridDBColumn;
    cxGridDBColumn25: TcxGridDBColumn;
    cxGridDBColumn26: TcxGridDBColumn;
    cxGridDBColumn27: TcxGridDBColumn;
    cxGridDBColumn28: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    qryCCApproval: TADOQuery;
    dsCCApproval: TDataSource;
    dsWoodType: TDataSource;
    qryWoodType: TADOQuery;
    cbDistressingWH: TcxDBCheckBox;
    cbDistressingGouge: TcxDBCheckBox;
    cbDistressingDent: TcxDBCheckBox;
    cbDistressingRub: TcxDBCheckBox;
    edJobLocation: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    cbDistressingKO: TcxDBCheckBox;
    cbDistressingCracks: TcxDBCheckBox;
    cbDistressingHoned: TcxDBCheckBox;
    gbGlazingColor: TDBRadioGroup;
    dbSubmittedDate: TcxDBDateEdit;
    Label8: TLabel;
    edSubmittedBy: TcxDBTextEdit;
    Label9: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    dsCustomColor: TDataSource;
    qryCustomColor: TADOQuery;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    edApproxLead: TcxTextEdit;
    btnImages: TToolButton;
    cbDistressingWB: TcxDBCheckBox;
    btnPrint: TToolButton;
    ToolButton3: TToolButton;
    frxPDFExport1: TfrxPDFExport;
    cbFinishPriceGroup: TcxDBComboBox;
    spSendSQLEmail: TADOStoredProc;
    dsCutType: TDataSource;
    qryCutType: TADOQuery;
    qryPreDevDoors: TADODataSet;
    dsPreDevDoors: TDataSource;
    Label2: TLabel;
    cbFinishType: TcxDBComboBox;
    Label1: TLabel;
    lcWoodTypeNew: TcxDBLookupComboBox;
    Label21: TLabel;
    edtCustomMaterialName: TcxDBTextEdit;
    Label14: TLabel;
    memColorDescription: TcxDBMemo;
    Label16: TLabel;
    cbSheen: TcxDBComboBox;
    Label24: TLabel;
    lcCutTypeID: TcxDBLookupComboBox;
    Label15: TLabel;
    cbSampleType: TcxDBComboBox;
    Label4: TLabel;
    edConstructionStyle: TcxDBComboBox;
    Label17: TLabel;
    cbSampleDescription: TcxDBComboBox;
    Label18: TLabel;
    rgDoorSample: TDBRadioGroup;
    Label20: TLabel;
    edRoomNames: TcxDBTextEdit;
    Label19: TLabel;
    edRoomNums: TcxDBTextEdit;
    Label3: TLabel;
    lcDoorStyle: TcxDBLookupComboBox;
    lblFinishCategory: TLabel;
    cbFinishCategory: TcxDBComboBox;
    lblSelectCCNum: TLabel;
    lcPCTCustomColor: TcxLookupComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure LoadData;
    procedure cbFinishTypePropertiesEditValueChanged(Sender: TObject);
    procedure cbSampleTypePropertiesEditValueChanged(Sender: TObject);
    procedure lcPCTCustomColorPropertiesEditValueChanged(Sender: TObject);
    procedure LockFinish;
    procedure UnLockFinish;
    procedure UpdateFinishPricing;
    procedure gbGlazingTypeChange(Sender: TObject);
    procedure cbDistressingWHPropertiesEditValueChanged(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnImagesClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure cbFinishCategoryPropertiesEditValueChanged(Sender: TObject);
    procedure SendEmail;
    procedure SendSQLEmail(sRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    procedure qryCCDEFBeforePost(DataSet: TDataSet);
    procedure lcWoodTypeNewPropertiesChange(Sender: TObject);
    procedure cbFinishTypePropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sCCID, sCAID : String;
    sJobNumFull, sColorDescription, sFinishType, sSheen, sWoodType, sDoorStyle : string;
  end;

var
  frmCustomFinishesDEF: TfrmCustomFinishesDEF;

implementation

{$R *.dfm}

uses
	udmCustomFinishes, ugasbinder, ufrmCustomFinishesImages, udmGasBinder, ufrmShowEmailInfo;

procedure TfrmCustomFinishesDEF.FormCreate(Sender: TObject);
begin
//  FormRev := '0.0r';
  //inherited;

end;

 procedure TfrmCustomFinishesDEF.FormShow(Sender: TObject);
begin
  //inherited;
  LoadData;

end;

procedure TfrmCustomFinishesDEF.gbGlazingTypeChange(Sender: TObject);
begin
  //inherited;
  UpdateFinishPricing;
end;

procedure TfrmCustomFinishesDEF.lcPCTCustomColorPropertiesEditValueChanged(
  Sender: TObject);
begin
  //inherited;
  //load info from custom color # choice
  with qryCCDEF do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM CC_Main ');
      Sql.Add('WHERE CC_Main.PCT_CC_Num = '''+lcPCTCustomColor.Text+''' ' );
      Open;
  end;

  qryPreDevDoors.Close;
  qryPreDevDoors.Parameters.ParamByName('Color').Value := StrToIntDef(lcPCTCustomColor.Text,0);
  qryPreDevDoors.Open;

  if not(qryCCApproval.State in [dsInsert,dsEdit]) then qryCCApproval.Edit;
  qryCCApproval.FieldByName('DoorStyle').AsString := qryPreDevDoors.FieldByName('Terminology').AsString;

end;

procedure TfrmCustomFinishesDEF.lcWoodTypeNewPropertiesChange(Sender: TObject);
begin
  edtCustomMaterialName.Enabled := lcWoodTypeNew.Text = 'Custom';
  qryCutType.Close;
  qryCutType.Parameters.ParamByName('WoodType').Value := lcWoodTypeNew.Text;
  qryCutType.Open;
end;

procedure TfrmCustomFinishesDEF.LoadData;
begin
   //load job info on show
  with qryPCJobData do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT ID, Jobnum, Part, Sales_Initial, Contractor, Job_Name, Job_Location,   ');
    Sql.Add('Planned_Shipped_Date, Planned_Install_Date, ContractorID, Approved_Sales, ' );
    Sql.Add('Role_Buyer, Role_Owner, Role_Contractor, Role_Designer, customer_expected_delivery ');
    Sql.Add('FROM PCJobData WHERE ID = '+sJobID+' ');
    Open;
    sJobNumFull := FieldByName('JobNum').AsString;
    if FieldByName('Part').AsString <> '' then sJobNumFull := sJobNumFull+'-'+FieldByName('Part').AsString;
  end;

  //always load new record for approval
  with qryCCApproval do
  begin
    Close;
    Open;
    Insert;
  end;

  qryDoorStyle.Close;
  qryDoorStyle.Open;

  qryWoodType.Close;
  qryWoodType.Open;

  qryCutType.Close;
  qryCutType.Open;

  dmCustomFinishes.qryContractor.Close;
  dmCustomFinishes.qryContractor.Parameters.ParamByName('sContractor').Value := StrTointDef(qryPCJobData.FieldByName('Role_Contractor').AsString,0);
  dmCustomFinishes.qryContractor.Open;

  dmCustomFinishes.qryBuyer.Close;
  dmCustomFinishes.qryBuyer.Parameters.ParamByName('sBuyer').Value := StrTointDef(qryPCJobData.FieldByName('Role_Buyer').AsString,0);
  dmCustomFinishes.qryBuyer.Open;

  dmCustomFinishes.qryOwner.Close;
  dmCustomFinishes.qryOwner.Parameters.ParamByName('sOwner').Value := StrTointDef(qryPCJobData.FieldByName('Role_Owner').AsString,0);
  dmCustomFinishes.qryOwner.Open;

  dmCustomFinishes.qryDesigner.Close;
  dmCustomFinishes.qryDesigner.Parameters.ParamByName('sDesigner').Value := StrTointDef(qryPCJobData.FieldByName('Role_Designer').AsString,0);
  dmCustomFinishes.qryDesigner.Open;
end;

procedure TfrmCustomFinishesDEF.acCancelExecute(Sender: TObject);
var
  ExitOnCancel: boolean;
begin
  //inherited;
  ExitOnCancel := qryCCApproval.State = dsInsert;

  qryCCDEF.Cancel;
  qryCCDEF.Close;
  qryCCApproval.Cancel;
  qryCCApproval.Close;
  qryCCApproval.Open;
  qryCCApproval.Insert;
  edApproxLead.Text := '';

  if ExitOnCancel then Close;
end;

procedure TfrmCustomFinishesDEF.acSaveExecute(Sender: TObject);
var
  CMD : TADOCommand;
begin
  edSubmittedBy.Text := gasbinder.userID;
  dbSubmittedDate.Text := DateToStr(Now);

  if qryCCDEF.State in [dsInsert, dsEdit] then qryCCDEF.Post;

  sCCID := qryCCDEF.FieldValues['CC_ID'];

//  if qryCCDEF.FieldByName('CutTypeID').IsNull then
//  begin
//    MessageDlg('Please Enter a Cut Type.', mtError, [mbOK], 0);
//    Exit;
//  end;

  if rgDoorSample.ItemIndex = 0 then //post door sample custom app
  begin
    CMD := TADOCommand.Create(nil);
    with CMD do
    begin
      CMD.Connection := dmCustomFinishes.dbMPCS;
      CommandText :=
      ' DECLARE @CAID INT INSERT into CustomApps (JobNum, Part, CAMAinCat, Description, Price, PricedDate, PricedBy, LoggedInBy, LoggedInDate, pcJobID) '
      + ' VALUES ('''+edJobNum.Text+''', '''+cbPart.Text+''', ''Finish'', ''Door Sample'','''', '''+DateToStr(Now)+''', ''SYSTEM'', '''+gasbinder.userID+''', '''+DateToStr(Now)+''','''+sJobID+''') '
      + '; SELECT @CAID = @@Identity SET :CAID = @CAID ';
      Parameters.Clear();
      with Parameters.AddParameter do
      begin
        Name := '@CAID';
        DataType := ftInteger;
        Direction := pdOutput;
     end;
    end;
    CMD.Execute();
    sCAID:= CMD.Parameters.ParamByName('@CAID').Value;
  end;

  if qryCCApproval.State in [dsInsert, dsEdit] then
  begin
  qryCCApproval.FieldValues['JobID'] := sJobID;
  qryCCApproval.FieldValues['CC_ID'] := sCCID;
  if sCAID <> '' then qryCCApproval.FieldValues['DoorSample_CAID'] := sCAID;
  qryCCApproval.Post;
  sCAID := qryCCApproval.FieldByName('CA_ID').AsString;
  end;

  if cbSampleType.Text = 'New Finish' then
  begin

  end;

  SendEmail;
  MessageDlg('Please print and submit Custom Finish Form to Operations.', mtWarning, [mbOK], 0);
  JvCaptionPanel2.Enabled := False;
  JvCaptionPanel3.Enabled := False;
  JvCaptionPanel1.Enabled := False;
  acSave.Enabled := False;
  acCancel.Enabled := False;
  btnImages.Enabled := False;
end;

procedure TfrmCustomFinishesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  //inherited;
  if (qryCCApproval.Active)  then
  begin
    if cbSampleType.Text = 'Predeveloped Color' then
    begin
      if (cbSampleType.Text <> '') and {(memSampleDescription.Text <> '') and} (edConstructionStyle.Text <> '') and (lcDoorStyle.Text <> '')  then
        begin
          acSave.Enabled := (qryCCApproval.State in [dsEdit, dsInsert]) or (qryCCDEF.Active and (qryCCDEF.State in [dsEdit, dsInsert]));
          acCancel.Enabled := acSave.Enabled;
        end
        else
        begin
          acSave.Enabled := False;
          acCancel.Enabled := False;
        end;
    end
    else
    begin
      if (cbSampleType.Text <> '') and {(memSampleDescription.Text <> '') and} (edConstructionStyle.Text <> '') and (lcDoorStyle.Text <> '') and
         (cbFinishType.Text <> '') and (lcWoodTypeNew.Text <> '') and (memColorDescription.Text <> '') and (cbSheen.Text <> '') then
        begin
          acSave.Enabled := (qryCCApproval.State in [dsEdit, dsInsert]) or (qryCCDEF.Active and (qryCCDEF.State in [dsEdit, dsInsert]));
          acCancel.Enabled := acSave.Enabled;
        end
        else
        begin
          acSave.Enabled := False;
          acCancel.Enabled := False;
        end;
    end;
  end;
  btnPrint.Enabled := not (qryCCApproval.State in [dsEdit, dsInsert]); //print button only enabled after record posted/not in edit mode
  btnImages.Enabled := not (qryCCApproval.State in [dsEdit, dsInsert]);
end;

procedure TfrmCustomFinishesDEF.btnImagesClick(Sender: TObject);
var
  frmCustomFinishesImages: TfrmCustomFinishesImages;
begin
  try
    frmCustomFinishesImages := TfrmCustomFinishesImages.Create(Self);
    frmCustomFinishesImages.CAID := StrToInt(sCAID);
    frmCustomFinishesImages.UserID := gasBinder.UserID;
    frmCustomFinishesImages.ShowModal;
  finally
    frmCustomFinishesImages.Release;
  end;
end;

procedure TfrmCustomFinishesDEF.btnPrintClick(Sender: TObject);
begin
  with dmCustomFinishes.qrycustomfinishes do
  begin
    Close;
    Parameters.ParambyName('CAID').Value := sCAID;
    Parameters.ParambyName('CCID').Value := sCCID;
    Parameters.ParambyName('JobID').Value := sJobID;
    Open;
  end;

  if rgDoorSample.ItemIndex = 0 then
  begin
    dmCustomFinishes.frxCustomFinishDoorReq.Variables['UserID'] := QuotedStr(gasbinder.userid);
    dmCustomFinishes.frxCustomFinishDoorReq.Variables['SampleJobNum'] := '0';
    if dmCustomFinishes.frxCustomFinishDoorReq.PrepareReport then
      dmCustomFinishes.frxCustomFinishDoorReq.ShowPreparedReport
  end
  else
    if dmCustomFinishes.frxCustomFinishes.PrepareReport then dmCustomFinishes.frxCustomFinishes.ShowPreparedReport
end;

procedure TfrmCustomFinishesDEF.cbDistressingWHPropertiesEditValueChanged(
  Sender: TObject);
begin
  //inherited;
  UpdateFinishPricing;
end;

procedure TfrmCustomFinishesDEF.cbFinishCategoryPropertiesEditValueChanged(
  Sender: TObject);
begin
   if cbFinishCategory.Text = 'Fan Deck' then cbSampleDescription.ItemIndex := 0;
   if cbFinishCategory.Text = 'Custom Paint/Stain' then cbSampleDescription.ItemIndex := 1;
   if (cbSampleType.Text = 'New Finish') and (cbFinishCategory.Text <> 'Fan Deck') then rgDoorSample.ItemIndex := 0;
   if (cbSampleType.Text = 'New Finish') and (cbFinishCategory.Text = 'Fan Deck') then rgDoorSample.ItemIndex := 1;
end;

procedure TfrmCustomFinishesDEF.cbFinishTypePropertiesChange(Sender: TObject);
begin
  gbGlazingType.Visible := not(cbFinishType.Text = 'Custom Material');
  gbGlazingColor.Visible := not(cbFinishType.Text = 'Custom Material');
  gbDistressing.Visible := not(cbFinishType.Text = 'Custom Material');
  if (qryCCApproval.Active) and (cbFinishType.Text = 'Custom Material') then
  begin
    if not(qryCCApproval.State in [dsEdit, dsinsert]) then qryCCApproval.Edit;
    qryCCApproval.FieldByName('DoorStyle').AsString := 'Sample Board';
  end;
end;

procedure TfrmCustomFinishesDEF.cbFinishTypePropertiesEditValueChanged(Sender: TObject);
begin
  //inherited;
  UpdateFinishPricing;
end;

procedure TfrmCustomFinishesDEF.cbSampleTypePropertiesEditValueChanged(
  Sender: TObject);
begin
  //inherited;
  if cbSampleType.Text = 'Predeveloped Color' then
    begin
      lcPCTCustomColor.Visible := True;
      lblSelectCCNum.Visible := True;
      cbFinishCategory.Text := '';
      cbFinishCategory.Visible := False;
      lblFinishCategory.Visible := False;
      rgDoorSample.ItemIndex := -1;
      lcDoorStyle.Enabled := False;
      lcDoorStyle.Properties.ListSource := dsPreDevDoors;

      qryCustomColor.Close;
      qryCustomColor.Open;  //allow Custom Color # to be selected
      qryCCDEF.Close; //reset dataset if insert selected prior
      LockFinish; //lock down finish fields to prevent editing
    end
    else
    begin
      lcPCTCustomColor.EditValue := NULL;  //deselect current custom color #
      lcPCTCustomColor.Visible := False;
      lblSelectCCNum.Visible := False;
      cbFinishCategory.Visible := True;
      lblFinishCategory.Visible := True;
      lcDoorStyle.Enabled := True;
      lcDoorStyle.Properties.ListSource := dsDoorStyle;

      qryCustomColor.Close;
      UnLockFinish; //unlock finishing fields to allow insert
      with qryCCDEF do //create new custom finish record if not predeveloped
        begin
        Close;
        Open;
        Insert;
        end;
    end;
    UpdateFinishPricing;
end;

procedure TfrmCustomFinishesDEF.LockFinish;
begin
  //inherited;
  cbFinishType.Enabled := False;
  lcWoodTypeNew.Enabled := False;
  memColorDescription.Enabled := False;

  cbFinishType.Style.Color := clWindow;
  lcWoodTypeNew.Style.Color := clWindow;
  memColorDescription.Style.Color := clWindow;

  cbSheen.Enabled := False;
  cbSheen.Style.Color := clWindow;

  gbGlazingType.Enabled := False;
  gbGlazingColor.Enabled := False;

  cbDistressingWH.Enabled := False;
  cbDistressingDent.Enabled := False;
  cbDistressingGouge.Enabled := False;
  cbDistressingRub.Enabled := False;

  cbDistressingKO.Enabled := False;
  cbDistressingCracks.Enabled := False;
  cbDistressingHoned.Enabled := False;
  cbDistressingWB.Enabled := False;

  lblSelectCCNum.Visible := True;
  lcPCTCustomColor.Visible := True;

end;

procedure TfrmCustomFinishesDEF.qryCCDEFBeforePost(DataSet: TDataSet);
begin
//  if DataSet.FieldByName('CutTypeID').IsNull then
//  begin
//    MessageDlg('Please Enter a Cut Type.', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmCustomFinishesDEF.UnLockFinish;
begin
  //inherited;
  cbFinishType.Enabled := True;
  cbFinishType.Style.Color := $00CACAFF;
  lcWoodTypeNew.Enabled := True;
  lcWoodTypeNew.Style.Color := $00CACAFF;
  memColorDescription.Enabled := True;
  memColorDescription.Style.Color := $00CACAFF;

  cbSheen.Enabled := True;
  cbSheen.Style.Color := $00CACAFF;

  gbGlazingType.Enabled := True;
  gbGlazingColor.Enabled := True;

  cbDistressingWH.Enabled := True;
  cbDistressingDent.Enabled := True;
  cbDistressingGouge.Enabled := True;
  cbDistressingRub.Enabled := True;

  cbDistressingKO.Enabled := True;
  cbDistressingCracks.Enabled := True;
  cbDistressingHoned.Enabled := True;
  cbDistressingWB.Enabled := True;

  lblSelectCCNum.Visible := False;
  lcPCTCustomColor.Visible := False;

end;

procedure TfrmCustomFinishesDEF.UpdateFinishPricing;
begin
  //inherited;
  edApproxLead.Text := '';

//  if (cbFinishType.text = 'Paint') and (cbSampleType.text = 'New Finish') then cbFinishPriceGroup.Text := 'Custom Paint';
//  if (cbFinishType.text = 'Paint') and (cbSampleType.text = 'New Finish') then cbFinishPriceGroup.Text := 'Match Paint';
//  if (cbFinishType.text = 'Paint') and (cbSampleType.text = 'Predeveloped Color') then cbFinishPriceGroup.Text := 'Special Order Paint';
//
//  if (cbFinishType.text = 'Stain') and (cbSampleType.text <> 'Predeveloped Color') then cbFinishPriceGroup.Text := 'Custom Stain';
//  if (cbFinishType.text = 'Stain') and (cbSampleType.text = 'Predeveloped Color') then cbFinishPriceGroup.Text := 'Special Order Stain';

//  if (gbGlazingType.Value <> '') and ((gbGlazingType.Value <> 'None') or (cbDistressingWH.Checked = True) or (cbDistressingDent.Checked = True) or (cbDistressingGouge.Checked = True) or
//  (cbDistressingRub.Checked = True) or (cbDistressingKO.Checked = True) or (cbDistressingCracks.Checked = True) or (cbDistressingHoned.Checked = True))  then cbFinishPriceGroup.Text := 'Custom Glaze/Distressing';
//
//  if (cbFinishPriceGroup.Text = 'Special Order Paint') or (cbFinishPriceGroup.Text = 'Special Order Stain') or (cbSampleType.text = 'Predeveloped Color') then edApproxLead.Text := 'One Week'
//  else if cbFinishPriceGroup.Text <> '' then  edApproxLead.Text := 'Three Weeks';

end;

procedure TfrmCustomFinishesDEF.SendEmail;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject: string;
begin

  sRecipients := '';
  slBody := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject := 'New Custom Finish for Job #' +sJobNumFull;

    with dmgasBinder.qrySearch do
    begin
      Sql.Clear;
      Sql.Add('SELECT * ');
      Sql.Add('FROM Users ');
      Sql.Add('WHERE NotifyNewFinish = 1 ');
      Open;
      while not EOF do
      begin
        sRecipients := sRecipients + dmgasBinder.qrySearch.FieldByName('email').AsString+';';
        Next;
      end;
    end;

    with dmCustomFinishes.qrySearch do
    begin
      Sql.Clear;
      Sql.Add('SELECT FinishType ');
      Sql.Add('FROM CC_Finishes_Job_View ');
      Sql.Add('WHERE CA_ID = '+sCAID+' ');
      Open;
      sFinishType := FieldByName('FinishType').AsString;
    end;


  // BODY
  with slBody do
  begin
    Add('<br>');
    Add(' A New Custom Finish Request for Job #'+sJobNumFull+' has been Submitted. <br>');
    Add('<br>');
    Add('=============================================================================<br>');
    Add('<br>');
    Add(' Request Type: '+cbSampleType.Text) ;
    Add('<br>');
    if lcPCTCustomColor.Text <> '' then
    begin
      Add(' Custom Color: #'+lcPCTCustomColor.Text+'<br>') ;
    end;
    Add('<br>');
    Add(' Color Description: '+memColorDescription.Text) ;
    Add('<br>');
    Add(' Finish Type: '+sFinishType) ;
    Add('<br>');
    Add(' Sheen: '+cbSheen.Text) ;
    Add('<br>');
    Add(' Wood Type: '+lcWoodTypeNew.Text) ;
    Add('<br>');
    Add(' Door Style: '+lcDoorStyle.Text+'<br>');
    Add('<br>');
    Add(' Job Name: '+edJobName.Text) ;
    Add('<br>');
    Add(' Sales Initial: '+cbSalesInitial.Text) ;
    Add('<br>');
    Add(' Submitted By: '+GasBinder.UserID+'<br>') ;
    Add('<br>');
    Add('=============================================================================<br>');
  end; //with body

  //attachments  NONE

  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);
  end
  else
  begin
    frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
    try
      frmShowEmailInfo.Recipients := sRecipients;
      frmShowEmailInfo.Subject := sSubject;
      frmShowEmailInfo.Body := slBody;
      frmShowEmailInfo.Attachments := slAttachments;
      frmShowEmailInfo.ShowModal;
    finally
      frmShowEmailInfo.Release;
    end;
  end;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmCustomFinishesDEF.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

end.
