unit ufrmCustomAppsDataEntryForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxGraphics,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxMemo, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxDBEdit, cxMaskEdit, cxCurrencyEdit,
  cxContainer, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxCalc, ADODB, cxHyperLinkEdit, cxCheckBox, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, PCTPrint, dxPSCore, dxPSContainerLnk,
  cxRadioGroup, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, System.UITypes, System.StrUtils, dxUIAClasses;

type
  TfrmCustomAppsDataEntryForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblPlannedInstall: TLabel;
    lblBidLF: TLabel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblFinalLF: TLabel;
    lblJobnum: TcxLabel;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edFinalizedDate: TcxDBDateEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edFinalizedLF: TcxDBTextEdit;
    pnlRequestInfo: TJvCaptionPanel;
    pnlDetails: TJvCaptionPanel;
    pnlPricing: TJvCaptionPanel;
    pnlStatus: TJvCaptionPanel;
    pnlRequest: TJvCaptionPanel;
    lblTask: TLabel;
    cbMainCategory: TcxDBLookupComboBox;
    Label1: TLabel;
    cbSubCategory: TcxDBLookupComboBox;
    lblRequestComments: TLabel;
    memComments: TcxDBMemo;
    lblLoggedInDate: TLabel;
    edLoggedInDate: TcxDBDateEdit;
    lblLoggedInBy: TLabel;
    edLoggedInBy: TcxDBTextEdit;
    gbCustomApp: TGroupBox;
    lblCACabinetConstruction: TLabel;
    lblCAMaterial: TLabel;
    lblCAFinish: TLabel;
    lblCAInstall: TLabel;
    cbCAYes: TcxDBCheckBox;
    cbCANo: TcxDBCheckBox;
    edCACabinetConstruction: TcxDBTextEdit;
    edCAMaterial: TcxDBTextEdit;
    edCAFinish: TcxDBTextEdit;
    gbAppliancePanel: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    edAPCabinetConstruction: TcxDBTextEdit;
    edAPMaterial: TcxDBTextEdit;
    edAPFinish: TcxDBTextEdit;
    cbAPYes: TcxDBCheckBox;
    cbAPNo: TcxDBCheckBox;
    edAPApplianceType: TcxDBTextEdit;
    edAPDoorDrawer: TcxDBTextEdit;
    lblPrice: TLabel;
    lblPriceNotes: TLabel;
    edPrice: TcxDBTextEdit;
    memPriceNotes: TcxDBMemo;
    lblDescription: TLabel;
    memDescription: TcxDBMemo;
    Label6: TLabel;
    edPricedDate: TcxDBDateEdit;
    Label5: TLabel;
    edPricedBy: TcxDBTextEdit;
    lblStatusDate: TLabel;
    edStatusDate: TcxDBDateEdit;
    lblStatusReason: TLabel;
    cbStatusReason: TcxDBLookupComboBox;
    lblStatusBy: TLabel;
    edStatusBy: TcxDBTextEdit;
    edPlannedInstall: TcxDBDateEdit;
    edPlannedDelivery: TcxDBDateEdit;
    edMfgStart: TcxDBDateEdit;
    lblMfgStart: TLabel;
    edMfgComplete: TcxDBDateEdit;
    lblMfgComplete: TLabel;
    edDaysInMfg: TcxDBTextEdit;
    lblDaysInMfg: TLabel;
    edShipped: TcxDBDateEdit;
    lblShipped: TLabel;
    lblInstalled: TLabel;
    edInstalled: TcxDBDateEdit;
    lblStage4Complete: TLabel;
    edStage4Complete: TcxDBDateEdit;
    edStage4CompleteBy: TcxDBTextEdit;
    lblStage4CompleteBy: TLabel;
    edStage3CompleteBy: TcxDBTextEdit;
    lblStage3CompleteBy: TLabel;
    edStage3Complete: TcxDBDateEdit;
    lblStage3Complete: TLabel;
    edStage2CompleteBy: TcxDBTextEdit;
    lblStage2CompleteBy: TLabel;
    edStage2Complete: TcxDBDateEdit;
    lblStage2Complete: TLabel;
    edStage1CompleteBy: TcxDBTextEdit;
    lblStage1CompleteBy: TLabel;
    edStage1Complete: TcxDBDateEdit;
    lblStage1Complete: TLabel;
    lblStage5Complete: TLabel;
    edStage5Complete: TcxDBDateEdit;
    lblStage5CompleteBy: TLabel;
    edStage5CompleteBy: TcxDBTextEdit;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    ToolButton2: TToolButton;
    edJobNum: TcxDBTextEdit;
    cbPart: TcxComboBox;
    btnAdminMode: TToolButton;
    btnPrint: TToolButton;
    edRoomName: TcxDBTextEdit;
    Label20: TLabel;
    edRoomNum: TcxDBTextEdit;
    Label21: TLabel;
    Label22: TLabel;
    edAPApplianceMfg: TcxDBTextEdit;
    Label23: TLabel;
    Label24: TLabel;
    edAPApplianceModel: TcxDBTextEdit;
    Label27: TLabel;
    Label36: TLabel;
    gbFinish: TGroupBox;
    Label25: TLabel;
    Label26: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label37: TLabel;
    cbMaterial: TcxDBLookupComboBox;
    cbDoorStyle: TcxDBLookupComboBox;
    edQuantity: TcxDBTextEdit;
    edApproxLF: TcxDBTextEdit;
    cbAccented: TcxDBCheckBox;
    cbFull: TcxDBCheckBox;
    cbWormHole: TcxDBCheckBox;
    cbGouge: TcxDBCheckBox;
    cbDent: TcxDBCheckBox;
    cbRub: TcxDBCheckBox;
    cbGlazeColor: TcxDBTextEdit;
    cbMainCat: TcxDBComboBox;
    cbSubCat: TcxDBComboBox;
    cbSupplier: TcxDBLookupComboBox;
    cbFinishColorCode: TcxDBComboBox;
    edEdgeBanding: TcxDBTextEdit;
    Label38: TLabel;
    cbConstruction: TcxDBLookupComboBox;
    Label39: TLabel;
    Label40: TLabel;
    edCustomColor: TcxDBTextEdit;
    cbRequestSampleDoor: TcxDBCheckBox;
    gbHardware: TGroupBox;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    edType: TcxDBTextEdit;
    edModel: TcxDBTextEdit;
    edManufacturer: TcxDBTextEdit;
    gbConstruction: TGroupBox;
    cbDetailedPricing: TcxDBCheckBox;
    gbDoors: TGroupBox;
    Label11: TLabel;
    Label13: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    edOutsideEdge: TcxDBTextEdit;
    edInsideEdge: TcxDBTextEdit;
    edMoldingDetail: TcxDBTextEdit;
    edPanelDetail: TcxDBTextEdit;
    edDrawerDescription: TcxDBTextEdit;
    cbMoldingYes: TcxRadioButton;
    cbMoldingNo: TcxRadioButton;
    cbRequestSampleDoor2: TcxDBCheckBox;
    cbResubmit: TcxDBCheckBox;
    cbAllowance: TcxDBCheckBox;
    gvCustomAppHours: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvCustomAppHoursCAID: TcxGridDBColumn;
    gvCustomAppHoursEst_Bid_Hours: TcxGridDBColumn;
    gvCustomAppHoursEst_Final_Hours: TcxGridDBColumn;
    gvCustomAppHoursEst_Eng_Hours: TcxGridDBColumn;
    gvCustomAppHoursEst_Shop_Hours: TcxGridDBColumn;
    Label41: TLabel;
    cbSort: TcxDBComboBox;
    Label42: TLabel;
    edPendingInfo: TcxDBDateEdit;
    edReceivedDate: TcxDBDateEdit;
    Label43: TLabel;
    edReturnedToSales: TcxDBDateEdit;
    lblReturnedToSales: TLabel;
    edReceivedFromSales: TcxDBDateEdit;
    lblReceivedFromSales: TLabel;
    memReturnedReason: TcxDBMemo;
    lblReturnedReason: TLabel;
    edRevNum: TcxDBTextEdit;
    Label44: TLabel;
    btnCAChangelog: TToolButton;
    cbMfgSpec: TcxDBCheckBox;
    cbCustomFit: TcxDBCheckBox;
    spSendSQLEmail: TADOStoredProc;
    pnlToolBar: TPanel;
    btnReAssign: TButton;
    qryAllowReassign: TADODataSet;
    procedure btnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbMainCategoryPropertiesEditValueChanged(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure LoadJobInfo;
    procedure edJobnum2Exit(Sender: TObject);
    procedure cbPartExit(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbMainCategoryKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartEnter(Sender: TObject);
    procedure btnAdminModeClick(Sender: TObject);
    procedure cbSubCategoryEnter(Sender: TObject);
    procedure edPricedDatePropertiesEditValueChanged(Sender: TObject);
    procedure cbMainCategoryPropertiesCloseUp(Sender: TObject);
    procedure cbSubCategoryPropertiesEditValueChanged(Sender: TObject);
//    procedure btnPrintClick(Sender: TObject);
    procedure edStatusDatePropertiesEditValueChanged(Sender: TObject);
    procedure cbStatusReasonPropertiesEditValueChanged(Sender: TObject);
//    procedure btnUploadDocumentsClick(Sender: TObject);
    procedure hlSupportingDocsEditing(Sender: TObject; var CanEdit: Boolean);
    procedure edStage1CompletePropertiesEditValueChanged(Sender: TObject);
    procedure edStage2CompletePropertiesEditValueChanged(Sender: TObject);
    procedure cbPartPropertiesEditValueChanged(Sender: TObject);
    procedure cbPartKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnPrintClick(Sender: TObject);
    procedure cbMoldingYesClick(Sender: TObject);
    procedure cbMoldingNoClick(Sender: TObject);
    procedure cbMainCatPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure cbSubCatPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edQuantityPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure cbSubCatEditing(Sender: TObject; var CanEdit: Boolean);
    procedure cbFinishColorCodeEditing(Sender: TObject;
      var CanEdit: Boolean);
    procedure cbMaterialPropertiesEditValueChanged(Sender: TObject);
    procedure cbConstructionExit(Sender: TObject);
    procedure cbSubCatExit(Sender: TObject);
    procedure FinishEmailStaff;
    procedure DoorEmailStaff;
    procedure EmailSales;
    procedure ShowGroupBoxes;
    procedure cbMainCategoryExit(Sender: TObject);
    procedure edReturnedToSalesPropertiesEditValueChanged(Sender: TObject);
    procedure btnCAChangelogClick(Sender: TObject);
    procedure btnReAssignClick(Sender: TObject);
  private
    { Private declarations }
    FLoadingData : Boolean;
    procedure SendSQLEmail(lstRecipients, slBody, slAttachments: TStringList;
      sSubject: String);
  public
    { Public declarations }
    sJobNum, sPart, sCAID, sAction, sContractor, sSalesRep, sJobName, sJobLocation, sMainCat, sSubCat, sCaller, sMainCategory  : String;
    spcJobID, sJobNo, sBidDate, sBidAmount, sBidLF, sSalesDate, sSalesAmount, sSalesLF, sFinalizedDate, sFinalizedAmount, sFinalLF : String;
    sCutDate, sInstall, sDelivery, sJobID, sAllowCA : String;
    iRecordID : Integer;
  end;

var
  frmCustomAppsDataEntryForm: TfrmCustomAppsDataEntryForm;

implementation

uses
  udmCustomAppsForm, ufrmCustomAppsChangelog, uGasBinder,pctUserClass,
  ufrmSearchResultsForm, uVersioning, ufrmReAssignCustomApp, ufrmShowEmailInfo,
  udmGASBinder;

{$R *.dfm}

procedure TfrmCustomAppsDataEntryForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.4p';
  inherited;
  FLoadingData := True;
end;

procedure TfrmCustomAppsDataEntryForm.FormShow(Sender: TObject);
var
  sMainCategory : string;
begin
  inherited;

  qryAllowReassign.Close;
  qryAllowReassign.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
  qryAllowReassign.Open;
  if (qryAllowReassign.RecordCount = 1) and (qryAllowReassign.FieldByName('AllowReassignCustomApps').AsBoolean) then
    btnReAssign.Enabled := True
  else
    btnReAssign.Enabled := False;
  qryAllowReassign.Close;

  //position main groups
  gbAppliancePanel.Top := 93;
  gbAppliancePanel.Left := 7;
  gbCustomApp.Top := 93;
  gbCustomApp.Left := 7;
  gbFinish.Top := 93;
  gbFinish.Left := 7;
  //position sub groups
  gbConstruction.Top := 222;
  gbConstruction.Left := 9;
  gbHardware.Top := 207;
  gbHardware.Left := 9;
  gbDoors.Top := 204;
  gbDoors.Left := 9;
  //hide all panels first
  gbAppliancePanel.Visible  := False;
  gbCustomApp.Visible       := False;
  gbFinish.Visible          := False;
  gbConstruction.Visible    := False;
  gbDoors.Visible           := False;
  gbHardware.Visible        := False;


    //ADMIN... Allow edit Custom Apps
  with dmCustomAppsForm.qryAllowCA do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllowCA    := VarNullToString(FieldValues['AllowEditCA']);
  end;

  // insert new record
  if self.sAction = 'INSERT' then
  begin
    with dmCustomAppsForm.qryJobInfo do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM DataEntryView WHERE ctJobID = ''' + spcJobID + '''' );
      Open;
      cbPart.Text := FieldValues['Part'];
      sJobID      := FieldValues['ctJobID']
    end;

    with dmCustomAppsForm.qryCustomApp do
    begin
      Close;
      sql.Clear;
      sql.add
          ('SELECT    * '+
          ' ,CASE WHEN CASubCat = ''Cabinet Box''           THEN ''X'' ELSE '''' END AS CabinetBox '+
          ' ,CASE WHEN CASubCat = ''Drawer''                THEN ''X'' ELSE '''' END AS Drawer '+
          ' ,CASE WHEN CASubCat = ''Hood''                  THEN ''X'' ELSE '''' END AS Hood '+
          ' ,CASE WHEN CASubCat = ''Panel End''             THEN ''X'' ELSE '''' END AS PanelEnd '+
          ' ,CASE WHEN CASubCat = ''Other - See Comments''  THEN ''X'' ELSE '''' END AS Other '+
          ' ,CASE WHEN CASubCat = ''Type''                  THEN ''X'' ELSE '''' END AS Type '+
          ' FROM CustomApps '+
          ' WHERE CAID = 0 ');
      Open;
    end;

    with dmCustomAppsForm.qryPartLookup do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT DISTINCT(Part) FROM DataEntryView ');
      Sql.Add('WHERE Jobnum = ''' + edJobnum.Text + ''' ');
      Open;
    end;

    with dmCustomAppsForm.qryDoors do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM CustomApp_Doors WHERE CAID = 0 ');
      Open;
    end;

    with dmCustomAppsForm.qryHardware do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM CustomApp_Hardware WHERE CAID = 0 ');
      Open;
    end;
    cbPart.Enabled            := True;
    edStage1Complete.Enabled  := True;
    edJobNum.Enabled          := False;
    cbMainCategory.Enabled    := True;
    cbSubCategory.Enabled     := True;
    memComments.Enabled       := True;
    cbMainCategory.SetFocus;
    //edit pricing information
    if (gasBinder.UserID = 'DonA') or
        (gasBinder.UserID = 'DaveS') or
         (gasBinder.UserID = 'AMcNeil') or
          (gasBinder.UserID = 'Wade') or
           (pctUser.SecLvl = 111) then
    begin
      edPrice.Enabled := True;
      memPriceNotes.Enabled := True;
      memDescription.Enabled := True;
      edPricedDate.Enabled := True;
      edPendingInfo.Enabled := True;
    end
    else
    begin
      edPrice.Enabled := False;
      memPriceNotes.Enabled := False;
      memDescription.Enabled := False;
      edPricedDate.Enabled := False;
      edPendingInfo.Enabled := False;
    end;
  end;

  //EDIT MODE
  if self.sAction = 'EDIT' then
  begin
    with dmCustomAppsForm.qryJobInfo do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM DataEntryView WHERE ctJobID = ''' + spcJobID + '''' );
      Open;
      cbPart.Text := VarNullToString(FieldValues['Part']);
    end;

    with dmCustomAppsForm.qryCustomApp do
    begin
      Close;
      sql.Clear;
      sql.Add
        ('SELECT    * '+
        ' ,CASE WHEN CASubCat = ''Cabinet Box''           THEN ''X'' ELSE '''' END AS CabinetBox '+
        ' ,CASE WHEN CASubCat = ''Drawer''                THEN ''X'' ELSE '''' END AS Drawer '+
        ' ,CASE WHEN CASubCat = ''Hood''                  THEN ''X'' ELSE '''' END AS Hood '+
        ' ,CASE WHEN CASubCat = ''Panel End''             THEN ''X'' ELSE '''' END AS PanelEnd '+
        ' ,CASE WHEN CASubCat = ''Other - See Comments''  THEN ''X'' ELSE '''' END AS Other '+
        ' ,CASE WHEN CASubCat = ''Type''                  THEN ''X'' ELSE '''' END AS Type '+
        ' FROM CustomAppsView '+
        ' WHERE CAID = '+sCAID);
      Open;
      sMainCategory := VarNullToString(FieldValues['CAMainCat']);
    end;

    with dmCustomAppsForm.qryDoors do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM CustomApp_Doors WHERE CAID = ''' + sCAID + '''' );
      Open;

      if (FieldValues['AppliedMolding'] = 'False') then
      begin
       (cbMoldingNo.Checked := True);
       (cbMoldingYes.Checked := False);
      end;

      if (FieldValues['AppliedMolding'] = 'True') then
      begin
       (cbMoldingYes.Checked := True);
       (cbMoldingNo.Checked := False);
      end;
    end;
    ShowGroupBoxes;
  end;

  //WHAT CLOSE REASONS ARE AVAILABLE AND EDIT/VIEW PRICING FIELDS
  if (gasBinder.UserID = 'DonA') or
      (gasBinder.UserID = 'DaveS') or
       (gasBinder.UserID = 'AMcNeil') or
        (gasBinder.UserID = 'Wade') or
         (pctUser.SecLvl = 111) then
  begin
    with dmCustomAppsForm.qryStatusReason do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM CustomAppsReasons ');
      sql.add('ORDER BY Reason ');
      Open;
    end;
    edStage1Complete.Enabled  := True;
    edPrice.Enabled           := True;
    memPriceNotes.Enabled     := True;
    memDescription.Enabled    := True;
    edPricedDate.Enabled      := True;
    btnAdminMode.Visible      := True;
  end
  else
  begin
    with dmCustomAppsForm.qryStatusReason do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM CustomAppsReasons WHERE Reason NOT LIKE ''Finalized'' ');
      sql.add('ORDER BY Reason ');
      Open;
    end;
    edStage1Complete.Enabled   := False;
    edPrice.Enabled := False;
    memPriceNotes.Enabled := False;
    memDescription.Enabled := False;
    edPricedDate.Enabled := False;
    btnAdminMode.Visible := False;
  end; //if

  //POPULATE COMBO BOXES
  with dmCustomAppsForm.qryHardware do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM CustomApp_Hardware WHERE CAID = ''' + sCAID + '''' );
    Open;
  end;

  with dmCustomAppsForm.qryMainCat do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM CustomAppsMainCat WHERE MainCatName not like ''Finish'' ');
    sql.add('ORDER BY MainCatName ');
    Open;
  end;

  with dmCustomAppsForm.qrySubCat do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM CustomAppsSubCat ');
    sql.add('ORDER BY SubCatName ');
    Open;
  end;

  with dmCustomAppsForm.qryFinish do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM CustomApp_Finish WHERE CAID = ''' + sCAID + '''' );
    Open;
  end;

  with dmCustomAppsForm do
  begin
    qryMaterialLookup.Open;
    qryDoorStyleLookup.Open;
    qryConstruction.Open;
    qrySupplier.Open;
  end;

  //WHAT STATUS FIELDS ARE AVAILABLE TO EDIT
  if edStatusDate.Text <> '' then edStatusDate.Enabled := False else edStatusDate.Enabled := True;
  if cbStatusReason.Text <> '' then cbStatusReason.Enabled := False else cbStatusReason.Enabled := True;
  if edPendingInfo.Text <> '' then edPendingInfo.Enabled := False else edPendingInfo.Enabled := True;
  if edPricedDate.Text <> '' then edPricedDate.Enabled := False;
  if edStage1Complete.Text <> '' then edStage1Complete.Enabled   := False;
  if edStage2Complete.Text <> '' then edStage2Complete.Enabled   := False;

  if (edReturnedToSales.Text <> '') and (edReceivedFromSales.Text = '') then
  begin
     edStage2Complete.Enabled := False
  end
  else edStage2Complete.Enabled := True;

  //Lock down fields if Stage 1 is complete
  if (edStage1Complete.text <> '') then
  begin
    Caption :=  'READ ONLY - Custom Applications Data Entry Form for CAID #' + sCAID + '';
    pnlRequest.Enabled := False;
  end
  else
  begin
    Caption :=  'Custom Applications Data Entry Form for CAID #' + sCAID + '';
    pnlRequest.Enabled := True;
  end;

  if (gasBinder.UserID = 'DonA') or
      (gasBinder.UserID = 'DaveS') or
       (gasBinder.UserID = 'AMcNeil') or
        (gasBinder.UserID = 'Wade') or
         (pctUser.SecLvl = 111) then
  begin
    Caption :=  'Custom Applications Data Entry Form for CAID #' + sCAID + '';
    pnlRequest.Enabled := True;
  end;

  //DEFAULT SETTINGS FOR INSERT OR EDIT
  edJobNum.enabled            := False;
  edLoggedInBy.Enabled        := False;
  edLoggedInDate.Enabled      := False;
  btnPost.Enabled             := False;
  btnCancel.Enabled           := False;
  ToolBar1.SetFocus;
  FLoadingData := False;
end;

procedure TfrmCustomAppsDataEntryForm.SendSQLEmail(lstRecipients, slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients.Text;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmCustomAppsDataEntryForm.ShowGroupBoxes;
begin
  if sMainCategory = 'Hardware' then
  begin
    gbCustomApp.Visible := True;
    gbHardware.Visible  := True;
    gbAppliancePanel.Visible  := False;
    gbFinish.Visible          := False;
    gbConstruction.Visible    := False;
    gbDoors.Visible           := False;
  end
  else
  if sMainCategory = 'Construction' then
  begin
    gbCustomApp.Visible     := True;
    gbConstruction.Visible  := True;
    gbAppliancePanel.Visible  := False;
    gbFinish.Visible          := False;
    gbDoors.Visible           := False;
    gbHardware.Visible        := False;
  end
  else
  if sMainCategory = 'Decorative' then
  begin
    gbCustomApp.Visible     := True;
    gbHardware.Visible      := True;
    gbAppliancePanel.Visible  := False;
    gbFinish.Visible          := False;
    gbConstruction.Visible    := False;
    gbDoors.Visible           := False;
  end
  else
  if sMainCategory = 'Appliance Panel' then
  begin
    gbAppliancePanel.Visible  := True;
    gbCustomApp.Visible       := False;
    gbFinish.Visible          := False;
    gbConstruction.Visible    := False;
    gbDoors.Visible           := False;
    gbHardware.Visible        := False;
  end
  else
  if sMainCategory = 'Door' then
  begin
    gbCustomApp.Visible   := True;
    gbDoors.Visible       := True;
    gbAppliancePanel.Visible  := False;
    gbFinish.Visible          := False;
    gbConstruction.Visible    := False;
    gbHardware.Visible        := False;
  end
  else
  if sMainCategory = 'Finish' then
  begin
    gbFinish.Visible     := True;
    gbAppliancePanel.Visible  := False;
    gbCustomApp.Visible       := False;
    gbConstruction.Visible    := False;
    gbDoors.Visible           := False;
    gbHardware.Visible        := False;
  end
  else
  begin
    gbCustomApp.Visible := True;
    gbAppliancePanel.Visible  := False;
    gbFinish.Visible          := False;
    gbConstruction.Visible    := False;
    gbDoors.Visible           := False;
    gbHardware.Visible        := False;
  end;
end;

procedure TfrmCustomAppsDataEntryForm.hlSupportingDocsEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmCustomAppsDataEntryForm.btnAdminModeClick(Sender: TObject);
var
  sUnlock : Boolean;
begin
  inherited;

  sUnlock := btnAdminMode.Down;

  edPricedDate.Enabled      := sUnlock;
  edStatusDate.Enabled      := sUnlock;
  cbStatusReason.Enabled    := sUnlock;
  memDescription.Enabled    := sUnlock;
  edPrice.Enabled           := sUnlock;
  memPriceNotes.Enabled     := sUnlock;
  memComments.Enabled       := sUnlock;
  cbMainCategory.Enabled    := sUnlock;
  cbSubCategory.Enabled     := sUnlock;
  edAPApplianceType.Enabled := sUnlock;
  edAPApplianceMfg.Enabled  := sUnlock;
  edAPApplianceModel.Enabled:= sUnlock;
  edAPCabinetConstruction.Enabled := sUnlock;
  edAPDoorDrawer.Enabled    := sUnlock;
  edAPMaterial.Enabled      := sUnlock;
  edAPFinish.Enabled        := sUnlock;
  cbMfgSpec.Enabled         := sUnlock;
  cbCustomFit.Enabled       := sUnlock;
  cbAPYes.Enabled           := sUnlock;
  cbAPNo.Enabled            := sUnlock;
  edCACabinetConstruction.Enabled := sUnlock;
  edCAFinish.Enabled        := sUnlock;
  edCAMaterial.Enabled      := sUnlock;
  cbCAYes.Enabled           := sUnlock;
  cbCANo.Enabled            := sUnlock;
  edStage1Complete.Enabled  := sUnlock;
  edStage2Complete.Enabled  := sUnlock;

  edType.Enabled            := sUnlock;
  edManufacturer.Enabled    := sUnlock;
  edModel.Enabled           := sUnlock;
  edOutsideEdge.Enabled     := sUnlock;
  edInsideEdge.Enabled      := sUnlock;
  edPanelDetail.Enabled     := sUnlock;
  edDrawerDescription.Enabled := sUnlock;
  edMoldingDetail.Enabled   := sUnlock;
  cbResubmit.Enabled        := sUnlock;
  cbAllowance.Enabled       := sUnlock;
  cbDetailedPricing.Enabled := sUnlock;
  edRoomName.Enabled        := sUnlock;
  edRoomNum.Enabled         := sUnlock;
end;

procedure TfrmCustomAppsDataEntryForm.btnCAChangelogClick(Sender: TObject);
begin
  inherited;
  try
    if frmCustomAppsChangelog = nil then
      Application.CreateForm(TfrmCustomAppsChangelog, frmCustomAppsChangelog);

    with frmCustomAppsChangelog do
    begin
      frmCustomAppsChangelog.sCAID   := self.sCAID;
      frmCustomAppsChangelog.ShowModal;
    end;
  finally
    dmCustomAppsForm.qryCustomApp.Refresh;
    FreeAndNil(frmCustomAppsChangelog);
  end;
end;

procedure TfrmCustomAppsDataEntryForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmCustomAppsForm.qryCustomApp.Cancel;
  dmCustomAppsForm.qryMainCat.Cancel;
  dmCustomAppsForm.qrySubCat.Cancel;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  Toolbar1.SetFocus;
end;

procedure TfrmCustomAppsDataEntryForm.btnPostClick(Sender: TObject);
var
  sSql1, sSql2, sSql3, sSql4, sSql5, sSql6, sSql7 : String;
begin
  inherited;
  Toolbar1.SetFocus;

  if ((edFinalizedDate.Text <> '') AND (sAction = 'INSERT') AND (sAllowCA <> 'True')) then
  begin
    MessageDlg('Please choose a job that is not finalized.', mtWarning, [mbOK], 0);
    cbPart.SetFocus;
    dmCustomAppsForm.qryCustomApp.Close;
    exit;
  end;

  //CHECK FOR REQUIRED FIELDS BEFORE POSTING APPLIANCE PANEL REQUESTS
  if cbMainCategory.Text = 'Appliance Panel' then
  begin
    if ((edAPApplianceType.Text = '') or
         (edAPApplianceMfg.Text = '') or
          (edAPApplianceModel.Text = '') or
           ((cbMfgSpec.checked = False) and (cbCustomFit.Checked = False))) then
    begin
      messagedlg('Please complete all Appliance Panel fields.', mtError, [mbOK], 0);
      Toolbar1.SetFocus;
      abort;
    end;
  end;

  if cbMainCategory.Text = 'Finish' then
  begin
    if (cbMaterial.Text = '') or
        (cbDoorStyle.Text = '') or
         (cbMainCat.Text = '') or
          (cbSubCat.Text = '') or
           (cbFinishColorCode.Text = '') or
            (cbConstruction.Text = '') or
             (edApproxLF.Text = '') or
              (edQuantity.Text = '') then
    begin
      Messagedlg('Please complete all Finish fields.', mtError, [mbOK], 0);
      abort;
    end;

    if cbRequestSampleDoor.Checked = True then
    begin
      //post to Custom Apps
      sSql1 :=
        ' INSERT into CustomApps '+
        '  (JobNum, '+
        '   Part, '+
        '   CAMAinCat, '+
        '   Description, '+
        '   Price, '+
        '   PricedDate, '+
        '   PricedBy, '+
        '   LoggedInBy, '+
        '   LoggedInDate, '+
        '   pcJobID) ';
      sSql1 := sSql1 +
        ' VALUES ('''+
          edJobNum.Text+''', '''+
          cbPart.Text+
          ''', ''Finish'', ''Door Sample'',''150'', '''+
          DateToStr(Now)+
          ''', ''SYSTEM'', '''+
          gasBinder.UserID+''', '''+
          DateToStr(Now)+''','''+
          sJobID+''') ';
      dmCustomAppsForm.ADOCommand1.CommandText := sSql1;
      dmCustomAppsForm.ADOCommand1.Execute;

      //Find New CAID
      with dmCustomAppsForm.qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT TOP(1) CAID FROM CustomApps ORDER BY CAID DESC');
        Open;
        sCAID := FieldValues['CAID'];
      end;

      //post to CustomApps_Finish
      sSql1 :=
        ' INSERT into CustomApp_Finish '+
        '  (CAID, '+
        '  Material, '+
        '  DoorStyle, '+
        '  Quantity, '+
        '  MainCat, '+
        '  SubCat, '+
        '  Finish_Color, '+
        '  SampleDoor_Comments, '+
        '  Construction) ';
      sSql1 := sSql1 +
        ' VALUES ('''+
          sCAID+''', '''+
          cbMaterial.Text+''', '''+
          cbDoorStyle.Text+''','''+
          edQuantity.Text+
          ''',''Door Sample'', '''+
          cbSubCat.Text+''', ';
      sSql1 := sSql1 + ''''+cbFinishColorCode.Text+''', '''+memComments.Text+''', '''+cbConstruction.Text+''') ';
      dmCustomAppsForm.ADOCommand1.CommandText := sSql1;
      dmCustomAppsForm.ADOCommand1.Execute;

      FinishEmailStaff;
    end;
  end;

  if cbMainCategory.Text = 'Door' then
  begin
    //post to Custom Apps
    sSql1 :=
      ' INSERT into CustomApps '+
      '  (JobNum, '+
      '  Part, '+
      '  CAMAinCat, '+
      '  Description, '+
      '  Price, '+
      '  PricedDate, '+
      '  PricedBy, '+
      '  LoggedInBy, '+
      '  LoggedInDate, '+
      '  pcJobID) ';
    sSql1 := sSql1 +
      ' VALUES ('''+
        edJobNum.Text+''', '''+
        cbPart.Text+
        ''', ''Finish'', ''Door Sample'',''150'', '''+
        DateToStr(Now)+
        ''', ''SYSTEM'', '''+
        gasBinder.UserID+''', '''+
        DateToStr(Now)+''','''+
        sJobID+''') ';
    dmCustomAppsForm.ADOCommand1.CommandText := sSql1;
    dmCustomAppsForm.ADOCommand1.Execute;

    if cbRequestSampleDoor2.Checked = True then
    begin
      //Find New CAID
      with dmCustomAppsForm.qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT TOP(1) CAID FROM CustomApps ORDER BY CAID DESC');
        Open;
        sCAID := FieldValues['CAID'];
      end;

      //post to CustomApps_Finish
      sSql1 :=
        ' INSERT into CustomApp_Finish '+
        '  (CAID, '+
        '  Material, '+
        '  DoorStyle, '+
        '  Quantity, '+
        '  MainCat, '+
        '  SubCat, '+
        '  Finish_Color, '+
        '  Construction) ';
      sSql1 := sSql1 +
        ' VALUES ('''+
          sCAID+''', '''+
          edCAMaterial.Text+
          ''', ''Custom'',''3'',''Door Sample'', ''Custom'',  ';
      sSql1 := sSql1 + ''''+edCAFinish.Text+''', '''+edCACabinetConstruction.Text+''') ';
      dmCustomAppsForm.ADOCommand1.CommandText := sSql1;
      dmCustomAppsForm.ADOCommand1.Execute;

      DoorEmailStaff;
    end;
  end;

  if self.sAction = 'INSERT' then
  with dmCustomAppsForm.qryCustomApp do
  begin
    Edit;
    FieldValues['pcJobID']              := sJobID;
    FieldValues['JobNum']               := edJobNum.Text;
    FieldValues['Part']                 := cbPart.Text;
    FieldValues['Stage']                := '1 - Customer Request';
    FieldValues['LoggedInBy']           := gasBinder.UserID;
    FieldValues['LoggedInDate']         := Now;
    Toolbar1.SetFocus;
    Post;
    sCAID := dmCustomAppsForm.qryCustomApp.FieldValues['CAID'];
    Caption :=  'Custom Applications Data Entry Form for CAID #' + sCAID + '';
    MessageDlg('Your Custom Application Request is # '''+ sCAID + '''.' +#13+#10
                + 'Please print your request form and submit to Engineering for processing.',
                mtInformation, [mbOK],0);
  end;

  if dmCustomAppsForm.qryDoors.State in [dsInsert, dsEdit] then
  begin
    with dmCustomAppsForm.qryDoors do
    begin
      FieldValues['CAID'] := sCAID;
      if cbMoldingYes.Checked = True then FieldValues['AppliedMolding'] := 'True';
      if cbMoldingNo.Checked = True then FieldValues['AppliedMolding']  := 'False';

      if (cbMoldingYes.Checked = True) and (edMoldingDetail.Text = '') then
      begin
        MessageDlg('You must enter a molding detail.', mtError, [mbOK], 0);
        cbMainCategory.SetFocus;
        Abort;
      end;

    Post;
    end;
  end;

  if dmCustomAppsForm.qryHardware.State in [dsInsert, dsEdit] then
  begin
    with dmCustomAppsForm.qryHardware do
    begin
      FieldValues['CAID'] := sCAID;
      Post;
    end;
  end;

  if dmCustomAppsForm.qryFinish.State in [dsInsert, dsEdit] then
  begin
    with dmCustomAppsForm.qryFinish do
    begin
      FieldValues['CAID'] := sCAID;
      Post;
    end;
  end;

  //post custom application data
  if self.sAction = 'EDIT' then
  begin
    with dmCustomAppsForm.qryCustomApp do
    begin
      Edit;
      Post;
    end;

    if dmCustomAppsForm.qryDoors.State in [dsInsert, dsEdit] then
    begin
      with dmCustomAppsForm.qryDoors do
      begin
        FieldValues['CAID'] := sCAID;
        if cbMoldingYes.Checked = True then FieldValues['AppliedMolding'] := 'True';
        if cbMoldingNo.Checked = True then FieldValues['AppliedMolding']  := 'False';
        Post;
      end;
    end;

    if dmCustomAppsForm.qryHardware.State in [dsInsert, dsEdit] then
    begin
      with dmCustomAppsForm.qryHardware do
      begin
        FieldValues['CAID'] := sCAID;
        Post;
      end;
    end;

    if dmCustomAppsForm.qryFinish.State in [dsInsert, dsEdit] then
    begin
      with dmCustomAppsForm.qryFinish do
      begin
        FieldValues['CAID'] := sCAID;
        Post;
      end;
    end;

    //run update queries to determine stages
    sSql1 := ' UPDATE CustomAppsView SET Stage = ''1 - Customer Request'' WHERE (Stage1Complete IS NULL) AND (Stage2Complete IS NULL) AND';
    sSql1 := sSql1 + ' (Stage3Complete IS NULL) AND (Stage4Complete IS NULL) AND (Stage5Complete IS NULL) ';
    dmCustomAppsForm.ADOCommand1.CommandText := sSql1;
    dmCustomAppsForm.ADOCommand1.Execute;

    sSql2 := ' UPDATE CustomAppsView SET Stage = ''2 - Processing'' WHERE (Stage1Complete IS NOT NULL) AND (Stage2Complete IS NULL) AND ';
    sSql2 := sSql2 + '(Stage3Complete IS NULL) AND (Stage4Complete IS NULL) AND (Stage5Complete IS NULL) ';
    dmCustomAppsForm.ADOCommand1.CommandText := sSql2;
    dmCustomAppsForm.ADOCommand1.Execute;

    sSql7 := ' UPDATE CustomAppsView SET Stage = ''2 - Pending Sales'' WHERE (ReturnedToSales IS NOT NULL) AND (ReceivedFromSales IS NULL)  ';
    dmCustomAppsForm.ADOCommand1.CommandText := sSql7;
    dmCustomAppsForm.ADOCommand1.Execute;

    sSql3 := ' UPDATE CustomAppsView SET Stage = ''3 - Manufacturing'' WHERE (Stage2Complete IS NOT NULL) AND (Stage3Complete IS NULL) AND ';
    sSql3 := sSql3 + '(Stage4Complete IS NULL) AND (Stage5Complete IS NULL) ';
    dmCustomAppsForm.ADOCommand1.CommandText := sSql3;
    dmCustomAppsForm.ADOCommand1.Execute;

    sSql4 := ' UPDATE CustomAppsView SET Stage3Complete = Mfg_Complete, Stage = ''4 - Delivery & Install''WHERE (Mfg_Complete IS NOT NULL) AND ';
    sSql4 := sSql4 + ' (Stage4Complete IS NULL) AND (Stage5Complete IS NULL) ';
    dmCustomAppsForm.ADOCommand1.CommandText := sSql4;
    dmCustomAppsForm.ADOCommand1.Execute;

    sSql5 := ' UPDATE CustomAppsView SET Stage4Complete = Shipped, Stage = ''5 - Final Documentation'' WHERE (Shipped IS NOT NULL) AND (Stage5Complete IS NULL) ';
    dmCustomAppsForm.ADOCommand1.CommandText := sSql5;
    dmCustomAppsForm.ADOCommand1.Execute;

    sSql6 := ' UPDATE CustomAppsView SET Stage = ''6 - Closed Out'' WHERE (StatusReason = ''Closed'') OR (StatusReason = ''Cancelled Request'') OR (StatusReason = ''Did Not Finalize With Job'') ';
    sSql6 := sSql6 + ' OR (StatusReason = ''Did Not Sell With Job'') OR (StatusReason = ''Job Never Went Through'') ';
    dmCustomAppsForm.ADOCommand1.CommandText := sSql6;
    dmCustomAppsForm.ADOCommand1.Execute;
  end;

  if (edReturnedToSales.Text <> '') AND (edReceivedFromSales.Text = '') then
  begin
    edStage2Complete.Enabled := False;
    EmailSales;
  end;

  btnPost.Enabled     := False;
  btnCancel.Enabled   := False;
  self.sAction        := 'EDIT';
end;

procedure TfrmCustomAppsDataEntryForm.btnPrintClick(Sender: TObject);
begin
  inherited;
  ToolBar1.SetFocus;

  if btnPost.Enabled then
  begin
     if MessageDlg('You have new data that has not been posted to the database.'
                 + #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
       btnPost.Click
  end;

  if dmCustomAppsForm = nil then dmCustomAppsForm:= TdmCustomAppsForm.Create(Application);

  //Samples Requested?
  if ((cbRequestSampleDoor2.Checked = True) or (cbRequestSampleDoor.Checked = True)) then
  begin
    if cbMainCategory.DataBinding.Field.Value = 'Door' then
    begin
      if dmCustomAppsForm.frxCustomDoor.PrepareReport then dmCustomAppsForm.frxCustomDoor.ShowPreparedReport;
      if dmCustomAppsForm.frxFinishDoorRequest.PrepareReport then dmCustomAppsForm.frxFinishDoorRequest.Print;
    end
    else
    if cbMainCategory.DataBinding.Field.Value = 'Finish' then
    begin
      if dmCustomAppsForm.frxFinish.PrepareReport then dmCustomAppsForm.frxFinish.ShowPreparedReport;
      if dmCustomAppsForm.frxFinishDoorRequest.PrepareReport then dmCustomAppsForm.frxFinishDoorRequest.Print;
    end;
  end
  else
  begin //checkboxes for sample doors are not checked
    if cbMainCategory.DataBinding.Field.Value = 'Appliance Panel' then
    begin
      if dmCustomAppsForm.frxAppliancePanelRequest.PrepareReport then dmCustomAppsForm.frxAppliancePanelRequest.ShowPreparedReport;
    end
    else
    if cbMainCategory.DataBinding.Field.Value = 'Material' then
    begin
      if dmCustomAppsForm.frxMaterial.PrepareReport then dmCustomAppsForm.frxMaterial.ShowPreparedReport;
    end
    else
    if (cbMainCategory.DataBinding.Field.Value = 'Hardware') or (cbMainCategory.DataBinding.Field.Value = 'Decorative') then
    begin
      if dmCustomAppsForm.frxHardwareandDecorative.PrepareReport then dmCustomAppsForm.frxHardwareandDecorative.ShowPreparedReport;
    end
    else
    if cbMainCategory.DataBinding.Field.Value = 'Door' then
    begin
      if dmCustomAppsForm.frxCustomDoor.PrepareReport then dmCustomAppsForm.frxCustomDoor.ShowPreparedReport;

    end
    else
    if cbMainCategory.DataBinding.Field.Value = 'Finish' then
    begin
      if dmCustomAppsForm.frxFinish.PrepareReport then dmCustomAppsForm.frxFinish.ShowPreparedReport;
    end
    else
    if cbMainCategory.DataBinding.Field.Value = 'Construction' then
    begin
      if dmCustomAppsForm.frxConstruction.PrepareReport then dmCustomAppsForm.frxConstruction.ShowPreparedReport;
    end
    else
      if dmCustomAppsForm.frxCustomAppRequest.PrepareReport then dmCustomAppsForm.frxCustomAppRequest.ShowPreparedReport;
  end;
end;

procedure TfrmCustomAppsDataEntryForm.btnReAssignClick(Sender: TObject);
var
  frmReAssignCustomApp: TfrmReAssignCustomApp;
begin
  inherited;
  frmReAssignCustomApp := TfrmReAssignCustomApp.Create(Self);
  try
    frmReAssignCustomApp.JobID := StrToIntDef(spcJobID,0);
    frmReAssignCustomApp.CAID := dmCustomAppsForm.qryCustomApp.FieldByName('CAID').AsInteger;
    frmReAssignCustomApp.JobNum := StrToIntDef(edJobNum.Text,0);
    frmReAssignCustomApp.ShowModal;
  finally
    spcJobID := IntToStr(frmReAssignCustomApp.JobID);
    frmReAssignCustomApp.Release;
    FormShow(Self);
  end;
end;

procedure TfrmCustomAppsDataEntryForm.cbConstructionExit(Sender: TObject);
begin
  inherited;
  if cbConstruction.Text <> 'Frameless' then edEdgeBanding.Enabled := False else edEdgeBanding.Enabled := True;
end;

procedure TfrmCustomAppsDataEntryForm.cbFinishColorCodeEditing(
  Sender: TObject; var CanEdit: Boolean);
begin
  inherited;
  if cbSubCat.Text = '' then CanEdit := False else CanEdit := True;
end;

procedure TfrmCustomAppsDataEntryForm.cbMainCategoryExit(Sender: TObject);
begin
  inherited;
  sMainCategory := cbMainCategory.Text;
  ShowGroupBoxes;
end;

procedure TfrmCustomAppsDataEntryForm.cbMainCategoryKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmCustomAppsDataEntryForm.cbMainCategoryPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  cbSubCategory.SetFocus;
end;

procedure TfrmCustomAppsDataEntryForm.cbMainCategoryPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  cbSubCategory.ClearSelection;
end;

procedure TfrmCustomAppsDataEntryForm.cbMainCatPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  sMainCategory := DisplayValue;
  if DisplayValue = 'Paint' then
  begin
    cbSubCat.Properties.Items.Clear;
    cbSubCat.Properties.Items.Add('Standard');
    cbSubCat.Properties.Items.Add('Custom');
    cbSubCat.Properties.Items.Add('Fan Deck');
  end;

  if DisplayValue = 'Stain' then
  begin
    cbSubCat.Properties.Items.Clear;
    cbSubCat.Properties.Items.Add('Standard');
    cbSubCat.Properties.Items.Add('Custom');
  end;
end;

procedure TfrmCustomAppsDataEntryForm.cbMaterialPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmCustomAppsDataEntryForm.cbMoldingNoClick(Sender: TObject);
begin
  inherited;
  if cbMoldingNo.Checked = True then edMoldingDetail.Enabled := False;
end;

procedure TfrmCustomAppsDataEntryForm.cbMoldingYesClick(Sender: TObject);
begin
  inherited;
  if cbMoldingYes.Checked = True then edMoldingDetail.Enabled := True;
end;

procedure TfrmCustomAppsDataEntryForm.edJobnum2Exit(Sender: TObject);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmCustomAppsDataEntryForm.edPricedDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if FLoadingData = True then Exit;

  if edPricedBy.Text = '' then edPricedBy.Text := gasBinder.UserID;
  Toolbar1.SetFocus;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  if edPricedDate.Text = '' then edPricedBy.Text := '';
end;

procedure TfrmCustomAppsDataEntryForm.edQuantityPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  if (cbSubCat.Text = 'Custom') or (cbSubCat.Text = 'Fan Deck') then
  begin
    if DisplayValue < '3' then
    begin
      DisplayValue := '';
      messagedlg('The minimum quantity for this sub category is 3.', mtError, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCustomAppsDataEntryForm.edReturnedToSalesPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmCustomAppsDataEntryForm.edStage1CompletePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if FLoadingData = True then Exit;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
  edStage1CompleteBy.Text := gasBinder.UserID;
  if edStage1Complete.Text = '' then edStage1CompleteBy.Text := '';
end;

procedure TfrmCustomAppsDataEntryForm.edStage2CompletePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if FLoadingData = True then Exit;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
  if edStage2CompleteBy.Text = '' then edStage2CompleteBy.Text := gasBinder.UserID;
  if edStage2Complete.Text = '' then edStage2CompleteBy.Text := '';
end;

procedure TfrmCustomAppsDataEntryForm.edStatusDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if FLoadingData = True then Exit;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmCustomAppsDataEntryForm.cbPartEnter(Sender: TObject);
begin
  inherited;
  if edJobNum.Text = '' then exit;

  //Lookup and populate Part drop down.
  with cbPart do
  begin
    Properties.Items.Clear;
    Clear;
  end;    // with

  // get all jobs w/this part.
  with dmCustomAppsForm.qryPartLookup do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT Part FROM PCJobData WHERE Finalized_Sales IS NULL AND JobNum = ''' + edJobNum.Text +
            ''' AND Part <> '''' AND Part IS NOT NULL ORDER BY Part');
    Open;
    First;
    while not Eof do
    begin
      cbPart.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
  end;
end;

procedure TfrmCustomAppsDataEntryForm.cbPartExit(Sender: TObject);
begin
  inherited;
  LoadJobInfo;
  cbMainCategory.Enabled        := True;
  cbSubCategory.Enabled         := True;
  memComments.Enabled           := True;
  cbMainCategory.SetFocus;
end;




procedure TfrmCustomAppsDataEntryForm.cbPartKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then cbPartExit(Self);
end;

procedure TfrmCustomAppsDataEntryForm.cbPartPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if FLoadingData = True then Exit;
      with dmCustomAppsForm.qryJobInfo do begin
        Close;
        sql.Clear;
        sql.add('SELECT * ');
        sql.add('FROM DataEntryView WHERE Jobnum = ''' + edJobNum.Text + ''' AND Part = ''' + cbPart.Text + '''' );
        Open;
      end;
end;

procedure TfrmCustomAppsDataEntryForm.cbStatusReasonPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if FLoadingData = True then Exit;
  if edStatusBy.Text = '' then edStatusBy.Text :=  gasBinder.UserID;
  if cbStatusReason.Text = '' then edStatusBy.Text := '';
  
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

end;

procedure TfrmCustomAppsDataEntryForm.cbSubCatEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  if cbMainCat.Text = '' then CanEdit := False else CanEdit := True;
end;

procedure TfrmCustomAppsDataEntryForm.cbSubCategoryEnter(Sender: TObject);
var sMainCatName : String;
begin
  inherited;

  sMainCatName := cbMainCategory.Text;

  // if main category is not defined, notify user and abort
  if cbMainCategory.Text = '' then begin
    MessageDlg('You must select a Main Category before'+#13+#10+
               '      defining the lead category.', mtError, [mbOK], 0);
    cbMainCategory.SetFocus;
    Abort;
  end
  // otherwise, populate sub-category dropdown list
  else begin
    // clear out existing values
    cbSubCategory.Properties.Items.Clear;
    with dmCustomAppsForm.qrySubCat do begin
      sql.Clear;
      sql.Add('Select * from CustomAppsSubCat where MainCatName = ''' + sMainCatName + ''' ORDER BY SubCatName' );
      Open;
    end;
  end;
end;

procedure TfrmCustomAppsDataEntryForm.cbSubCategoryPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if FLoadingData = True then Exit;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmCustomAppsDataEntryForm.cbSubCatExit(Sender: TObject);
begin
  inherited;
  if cbSubCat.Text <> 'Fan Deck' then cbSupplier.Enabled := False else cbSupplier.Enabled := True;
end;

procedure TfrmCustomAppsDataEntryForm.cbSubCatPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  if DisplayValue = 'Standard' then begin
    cbFinishColorCode.Properties.Items.Clear;
    with dmCustomAppsForm.qryFinishColor do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT Terminology as Finishes FROM OptionsPricing WHERE Type LIKE ''Finish'' AND Category LIKE '''+sMainCategory+'%'' ' );
      Open;
      First;
      while not eof do begin
        cbFinishColorCode.Properties.Items.Add(FieldByName('Finishes').AsString);
        Next;
      end;
    end;
    cbFinishColorCode.Properties.DropDownListStyle := lsFixedList;
  end
  else begin
    cbFinishColorCode.Properties.Items.Clear;
    cbFinishColorCode.Properties.DropDownListStyle := lsEditList;
  end;
end;

procedure TfrmCustomAppsDataEntryForm.FormClose(Sender: TObject;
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

// load Job info
procedure TfrmCustomAppsDataEntryForm.LoadJobInfo;
var sSQL : string;
begin

  //validate jobnumber
  if edJobNum.Text = '' then exit;

  with dmCustomAppsForm.qrySearch do begin
    Close;
    Sql.clear;
    sSQL := 'SELECT * ';
    sSQL := sSQL +  'from DataEntryView where jobnum =''' + edJobNum.Text + '''' ;
    if cbPart.Text <> '' then
      sSQL := sSQL +  ' AND part = ''' + cbPart.Text +'''';
    sql.Add(sSQL);
    Open;


    if RecordCount > 0 then
    begin
      sJobID            := FieldValues['ctjobid'];
      sJobnum           := edJobNum.Text;
      sPart             := cbPart.Text;
      sContractor       := VarNullToString(FieldValues['Contractor']);
      sSalesRep         := VarNullToString(FieldValues['Sales_Initial']);
      sJobName          := VarNullToString(FieldValues['job_name']);
      sJobLocation      := VarNullToString(FieldValues['job_location']);
  //    sCutDate          := VarNullToString(FieldValues['Cut_Job']);
      sInstall          := VarNullToString(FieldValues['Planned_Install_Date']);
      sDelivery         := VarNullToString(FieldValues['Planned_Shipped_Date']);
      sFinalizedDate    := VarNullToString(FieldValues['finalized_sales']);
      sFinalizedAmount  := VarNullToString(FieldValues['finalized_sales_amount']);
      sFinalLF          := VarNullToString(FieldValues['lf_size_final']);
      Close;
    end
    else
    begin
      MessageDlg('Please pick a the job is not finalized.', mtWarning, [mbOK], 0);
      cbPart.Clear;
      cbPart.SetFocus;
    end;
  end;

  edJobnum.Text       := sJobnum;
  cbPart.Text         := sPart;
  edContractor.Text   := sContractor;
  edSalesRep.Text     := sSalesRep;
  edJobName.Text      := sJobName;
  edJobLocation.Text  := sJobLocation;
//  edCutDate.Text      := sCutDate;
  edPlannedInstall.Text := sInstall;
  edPlannedDelivery.Text := sDelivery;
  edFinalizedDate.Text    := sFinalizedDate;
  edFinalizedAmount.Text  := sFinalizedAmount;
  edFinalizedLF.Text      := sFinalLF;
end;

function TfrmCustomAppsDataEntryForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmCustomAppsDataEntryForm.FinishEmailStaff;
var
  slRecipients, slBody, slAttachments:TStringList;
  sSubject : String;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin

  Screen.Cursor := crSQLWait;

  slRecipients  := TSTringList.Create;
  slBody        := TSTringList.Create;
  slAttachments := nil;
  sSubject      := 'New Door Sample Request'  ;

  // Find email address of Sales Team
  with dmCustomAppsForm.qryGBSearch do begin
    sql.Clear;
    sql.Add('Select * from Users where ((UserInitials = '''+gasBinder.UserID+''') OR (NotifyNewDoorSample = 1 )) ');
    Open;
      while not EOF do begin
//      if RecordCount > 0 then begin
      slRecipients.Add(dmCustomAppsForm.qryGBSearch.FieldByName('email').AsString);
      Next;
      end;
  end;

  // body
  with slBody do begin
    Add('Door Sample Request Information:'+'<br>');
    Add('<br>');
    Add('              Qty: ' + edQuantity.Text+'<br>');
    Add('       Door Style: ' + cbDoorStyle.Text+'<br>');
    Add('         Material: ' + cbMaterial.Text+'<br>');
    Add('     Finish Color: ' + cbFinishColorCode.Text+'<br>');
    Add('<br>');
    Add('   Requested Date: ' + DateToStr(Now)+'<br>');
    Add('     Requested By: ' + gasBinder.UserID+'<br>');
    Add('       Request ID: ' + sCAID+'<br>');
    Add('<br>');
    Add('************************************************************** '+'<br>');
    Add('<br>');
    Add('Sales Support staff has been notified of your new Door Sample and will be processing it shortly. '+'<br>');
    Add('<br>');
    Add('==========================================================================================================');
  end;  // with Body

  //attachments  NONE

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email

  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    SendSQLEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
  end
  else
  begin
    frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
    try
      frmShowEmailInfo.Recipients := slRecipients.Text;
      frmShowEmailInfo.Subject := sSubject;
      frmShowEmailInfo.Body := slBody;
      frmShowEmailInfo.Attachments := slAttachments;
      frmShowEmailInfo.ShowModal;
    finally
      frmShowEmailInfo.Release;
    end;
  end;

  screen.cursor := crArrow;

  FreeAndNil(slRecipients);
  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;


procedure TfrmCustomAppsDataEntryForm.DoorEmailStaff;
var
  slRecipients, slBody, slAttachments: TStringList;
  sSubject : String;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin

  Screen.Cursor := crSQLWait;

  slRecipients  := TSTringList.Create;
  slBody        := TSTringList.Create;
  slAttachments := nil;
  sSubject      := 'New Door Sample Request'  ;

  // Find email address of Sales Team
  with dmCustomAppsForm.qryGBSearch do begin
    sql.Clear;
    sql.Add('Select * from Users where ((UserInitials = '''+edSalesRep.Text+''') OR (NotifyNewDoorSample = 1 )) ');
    Open;
      while not EOF do begin
//      if RecordCount > 0 then begin
      slRecipients.Add(dmCustomAppsForm.qryGBSearch.FieldByName('email').AsString);
      Next;
      end;
  end;

  // body
  with slBody do begin
    Add('<br>');
    Add('Door Sample Request Information:'+'<br>');
    Add('<br>');
    Add('              Qty: ' + '3'+'<br>');
    Add('       Door Style: ' + 'Custom'+'<br>');
    Add('         Material: ' + edCAMaterial.Text+'<br>');
    Add('     Finish Color: ' + edCAFinish.Text+'<br>');
    Add('<br>');
    Add('   Requested Date: ' + DateToStr(Now)+'<br>');
    Add('     Requested By: ' + gasBinder.UserID+'<br>');
    Add('       Request ID: ' + sCAID+'<br>');
    Add('<br>');
    Add('************************************************************** '+'<br>');
    Add('<br>');
    Add('Sales Support staff has been notified of your new Door Sample and will be processing it shortly. '+'<br>');
    Add('<br>');
    Add('==========================================================================================================');
  end;  // with Body

  //attachments  NONE

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    SendSQLEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
  end
  else
  begin
    frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
    try
      frmShowEmailInfo.Recipients := slRecipients.Text;
      frmShowEmailInfo.Subject := sSubject;
      frmShowEmailInfo.Body := slBody;
      frmShowEmailInfo.Attachments := slAttachments;
      frmShowEmailInfo.ShowModal;
    finally
      frmShowEmailInfo.Release;
    end;
  end;

  screen.cursor := crArrow;

  FreeAndNil(slRecipients);
  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmCustomAppsDataEntryForm.EmailSales;
var
  slRecipients, slBody, slAttachments:TStringList;
  sSubject : String;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin
  Screen.Cursor := crSQLWait;

  slRecipients  := TSTringList.Create;
  slBody        := TSTringList.Create;
  slAttachments := nil;
  sSubject      := 'Requesting further information for CAID #'''+sCAID+''' ' ;

  // Find email address of Sales Team
  with dmCustomAppsForm.qryGBSearch do begin
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE (UserInitials = '''+edSalesRep.Text+''' ) ');             //    '''+edSalesRep.Text+'''
    Open;
      while not EOF do
      begin
        slRecipients.Add(dmCustomAppsForm.qryGBSearch.FieldByName('Email').AsString+';');
        Next;
      end;
  end;

  // Body
  with slBody do begin
    Add('Custom application '''+sCAID+''' is being returned for more information: '+'<br>');
    Add('<br>');
    Add(' '''+memReturnedReason.Text+''' '+'<br>');
    Add('<br>');
    Add('Please provide the required information and resubmit to the custom application department. '+'<br>');
    Add('<br>');
    Add('Thank you!');
  end;

  // Attachments NONE

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject); // send email
  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    SendSQLEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
  end
  else
  begin
    frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
    try
      frmShowEmailInfo.Recipients := slRecipients.Text;
      frmShowEmailInfo.Subject := sSubject;
      frmShowEmailInfo.Body := slBody;
      frmShowEmailInfo.Attachments := slAttachments;
      frmShowEmailInfo.ShowModal;
    finally
      frmShowEmailInfo.Release;
    end;
  end;

  Screen.Cursor := crArrow;

  FreeAndNil(slRecipients);
  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

end.
