unit ufrmJobNumRequest;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxSkinsCore,
  cxGraphics, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDropDownEdit,
  cxCalendar, cxDBEdit, cxMaskEdit, cxTextEdit, cxControls, cxContainer, cxEdit,
  cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxLookAndFeelPainters, cxMemo, cxGroupBox, cxRadioGroup, cxHyperLinkEdit,
  cxCheckBox, DB, Buttons, cxCurrencyEdit, cxLookAndFeels,
  cxImageComboBox, System.UITypes, Vcl.AppEvnts, System.StrUtils,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses;

type
  TfrmJobNumRequest = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    pnlBasicJobInfo: TJvCaptionPanel;
    lblLeadType: TLabel;
    lblJobNum: TcxLabel;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    lblProjectType: TcxLabel;
    cbProjectType: TcxDBComboBox;
    edJobName: TcxDBTextEdit;
    cbPartNumber: TcxComboBox;
    edJobNum: TcxMaskEdit;
    lblStreetAddress: TcxLabel;
    lblJobLocation: TcxLabel;
    lblLead_Provider: TcxLabel;
    lblLead_Category: TcxLabel;
    lblLead_Source: TcxLabel;
    edLead_Provider: TcxDBTextEdit;
    cbJobLocation: TcxDBComboBox;
    edStreetNum: TcxDBTextEdit;
    lblSalesInitial: TcxLabel;
    lblCustomerExpectedDelivery: TcxLabel;
    edFollowUpDate: TcxDBDateEdit;
    lblFollowUpDate: TcxLabel;
    cbLeadType: TcxDBLookupComboBox;
    cbLeadCategory: TcxDBLookupComboBox;
    cbLeadSource: TcxDBComboBox;
    cxLabel4: TcxLabel;
    edStreetName: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edSuitePOBox: TcxDBTextEdit;
    edCustExpected: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    edLeadNum: TcxMaskEdit;
    edSalesInitial: TcxTextEdit;
    Label2: TLabel;
    cbState: TcxDBComboBox;
    Label3: TLabel;
    edZip: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    cbContContact: TcxDBComboBox;
    cbNoManila: TcxCheckBox;
    ToolButton3: TToolButton;
    cxLabel6: TcxLabel;
    edNumOfUnits: TcxDBTextEdit;
    cbClosetBid: TcxDBComboBox;
    lblClosetBid: TcxLabel;
    edClosetBidAmount: TcxDBCurrencyEdit;
    cxLabel8: TcxLabel;
    cbContractorLookup: TcxDBLookupComboBox;
    lcbProjectType: TcxDBLookupComboBox;
    pnlMain: TPanel;
    cbLeadSourceContractor: TcxDBLookupComboBox;
    dsContractors: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edContactFirstName2: TcxDBTextEdit;
    edContactLastName2: TcxDBTextEdit;
    memoComments2: TcxDBMemo;
    cbSalutation2: TcxDBComboBox;
    cbContactTitle2: TcxDBComboBox;
    GroupBox2: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    edContactStreet_Number2: TcxDBTextEdit;
    edContactStreet_Name2: TcxDBTextEdit;
    edContactAddress22: TcxDBTextEdit;
    cbContactState2: TcxDBComboBox;
    edContactZip2: TcxDBTextEdit;
    cxCheckBox2: TcxCheckBox;
    cxLabel7: TcxLabel;
    cbContactCity2: TcxDBComboBox;
    GroupBox3: TGroupBox;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    rgPrimaryContact2: TcxDBRadioGroup;
    edFaxPhone2: TcxDBMaskEdit;
    edOfficePhone2: TcxDBMaskEdit;
    edCellPhone2: TcxDBMaskEdit;
    edPhoneExt2: TcxDBMaskEdit;
    edHomePhone2: TcxDBMaskEdit;
    edOtherPhone2: TcxDBMaskEdit;
    cbBestContactTime2: TcxDBComboBox;
    cbOtherType2: TcxDBComboBox;
    edEmail2: TcxDBHyperLinkEdit;
    pnlContactData: TJvCaptionPanel;
    gbContactInformation: TGroupBox;
    lblContactSalutation: TLabel;
    lblContactFirstName: TLabel;
    lblContactLastName: TLabel;
    lblContactTitle: TLabel;
    lblGeneralComments: TLabel;
    edContactFirstName: TcxDBTextEdit;
    edContactLastName: TcxDBTextEdit;
    memoComments: TcxDBMemo;
    cbSalutation: TcxDBComboBox;
    cbContactTitle: TcxDBComboBox;
    gbContactMailingAddress: TGroupBox;
    lblContactStreetNum: TLabel;
    lblContactStreetName: TLabel;
    lblContactCity: TLabel;
    lblContactState: TLabel;
    lblContactZip: TLabel;
    edContactStreet_Number: TcxDBTextEdit;
    edContactStreet_Name: TcxDBTextEdit;
    edContactAddress2: TcxDBTextEdit;
    cbContactState: TcxDBComboBox;
    edContactZip: TcxDBTextEdit;
    cxCheckBox1: TcxCheckBox;
    cxLabel2: TcxLabel;
    cbContactCity: TcxDBComboBox;
    gbPhoneInformation: TGroupBox;
    lblOfficePhoneExt: TLabel;
    lblType: TLabel;
    Label1: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    rgPrimaryContact: TcxDBRadioGroup;
    edFaxPhone: TcxDBMaskEdit;
    edOfficePhone: TcxDBMaskEdit;
    edCellPhone: TcxDBMaskEdit;
    edPhoneExt: TcxDBMaskEdit;
    edHomePhone: TcxDBMaskEdit;
    edOtherPhone: TcxDBMaskEdit;
    cbBestContactTime: TcxDBComboBox;
    cbOtherType: TcxDBComboBox;
    edEmail: TcxDBHyperLinkEdit;
    btnOtherBids: TButton;
    dsContractor: TDataSource;
    qryContractor: TFDQuery;
    qryCities: TFDQuery;
    dsCities: TDataSource;
    qrySalesReps: TFDQuery;
    dsSalesReps: TDataSource;
    dsProjectType: TDataSource;
    qryProjectType: TFDQuery;
    dsBuyerContact: TDataSource;
    datBuyerContact: TFDQuery;
    datContact: TFDQuery;
    dsContact: TDataSource;
    dsCustomTeamLog: TDataSource;
    datCustomTeamLog: TFDQuery;
    dsLeadSources: TDataSource;
    qryLeadSources: TFDQuery;
    dsLeadCategories: TDataSource;
    qryLeadCategories: TFDQuery;
    dsLeadTypes: TDataSource;
    qryLeadTypes: TFDQuery;
    dsPCJobData: TDataSource;
    datPCJobData: TFDQuery;
    updCommand: TFDCommand;
    qrySearch: TFDQuery;
    updChangelogExpectedDate: TFDCommand;
    spSendSQLEmail: TFDStoredProc;
    qryContractors: TFDQuery;
    qryPriceScheduleID: TFDQuery;
    qryContractorAcctManager: TFDQuery;
    cmdCopyLeadsFollowUp: TFDCommand;
    qryPCProjectType: TFDQuery;
    dsPCProjectType: TDataSource;
    Label24: TLabel;
    cbPCProjectTypeID: TcxDBLookupComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbLeadCategoryEnter(Sender: TObject);
    procedure cbLeadSourceEnter(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure GetNextJobNumber;
    procedure btnPostClick(Sender: TObject);
    procedure cxCheckBox1Click(Sender: TObject);
    procedure EmailStaff;
    procedure EmailLead;
    procedure btnAddOnClick(Sender: TObject);
    procedure cxLabel1Click(Sender: TObject);
    procedure cxLabel1MouseEnter(Sender: TObject);
    procedure cxLabel1MouseLeave(Sender: TObject);
    procedure cbContContactEnter(Sender: TObject);
    procedure cxCheckBox2Click(Sender: TObject);
    procedure cbContractorLookupExit(Sender: TObject);
    procedure cbLeadTypePropertiesChange(Sender: TObject);
    procedure cbLeadCategoryPropertiesEditValueChanged(Sender: TObject);
    procedure btnOtherBidsClick(Sender: TObject);
  private
    { Private declarations }
    iContractorID : integer;
    FCity: String;
    FStreetName: String;
    FStreetNumber: String;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    function GetPriceScheduleID(): integer;
    function GetAccountManagerID(const aContractorID: integer): integer;
    procedure SetCity(const Value: String);
    procedure SetStreetName(const Value: String);
    procedure SetStreetNumber(const Value: String);
  public
    { Public declarations }
    sSelectedDashboardUser, sJobNum, sJobID, sContactID, sContContactID, sPart,
    sJobNumFull, sNextPart, sNextAddOn, sLeadID, sContContact, sCompanyName,
    sLeadProvider, sLeadType, sLeadCategory, sLeadSource : String;
    bIsAddOn, bContact, bContact2, bNewJob : Boolean;
    function VarNullToString(varValue: Variant):String;
    property City: String read FCity write SetCity;
    property StreetNumber: String read FStreetNumber write SetStreetNumber;
    property StreetName: String read FStreetName write SetStreetName;
  end;

var
  frmJobNumRequest: TfrmJobNumRequest;

implementation

uses
  udmPctToday, ufrmPctToday, uGasBinder, udmGasBinder, ufrmSearch, ufrmLinkLead,
  uHandleQuotes, udmProductLines, ufrmSelectProductLineBids;

{$R *.dfm}

procedure TfrmJobNumRequest.btnAddOnClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    if frmSearch = nil then
      Application.CreateForm(TfrmSearch, frmSearch);

    with frmSearch do
    begin
      frmSearch.ShowModal;
    end;
  finally
    //populate Job Information from original job # and new Part
    pnlBasicJobInfo.Visible := True;
    pnlContactData.Visible  := True;
    //find JobID of original job#
    with qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(1)ID, Role_Owner FROM PCJOBDATA WHERE JobNum = '''+sNextAddOn+''' ');
      Open;
      sJobID    := VarNullToString(FieldValues['ID']);
      sContactID:= VarNullToString(FieldValues['Role_Owner']);
    end;
    //populate from customteamlog
    datCustomTeamLog.Close;
    datCustomTeamLog.ParamByName('JobID').AsInteger := StrTointDef(sJobID,0);
    datCustomTeamLog.Open();

    sLeadProvider := VarToStr(datCustomTeamLog.FieldValues['Lead_Provider']);
    sLeadType     := VarToStr(datCustomTeamLog.FieldValues['Lead_Type']);
    sLeadCategory := VarToStr(datCustomTeamLog.FieldValues['Lead_Category']);
    sLeadSource   := VarToStr(datCustomTeamLog.FieldValues['Lead_Source']);

    //populate from pcJobData
    datPCJobData.Close;
    datPCJobData.ParamByName('JobID').AsInteger := StrToIntDef(sJobID,0);
    datPCJobData.OPen();

    bIsAddOn := True;
    edCustExpected.Clear;
    edFollowUpDate.Clear;
    edLead_Provider.EditingText := sLeadProvider;
    cbLeadType.EditingText      := sLeadType;
    cbLeadCategory.EditingText  := sLeadCategory;
    cbLeadSource.EditingText    := sLeadSource;
    FreeAndNil(frmSearch);
    Screen.Cursor := crDefault;
  end
end;

procedure TfrmJobNumRequest.btnCancelClick(Sender: TObject);
var
  sSql : String;
begin
  inherited;
  datPCJobData.Close;
  datCustomteamlog.Close;
  datContact.Close;

  bIsAddOn := False;
  edLeadNum.Text := '';
  self.Close;
end;

procedure TfrmJobNumRequest.btnOtherBidsClick(Sender: TObject);
var
  frmSelectProductLineBids: TfrmSelectProductLineBids;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmSelectProductLineBids := TfrmSelectProductLineBids.Create(Self);
    frmSelectProductLineBids.JobID := StrToIntDef(sJobID,0);
    frmSelectProductLineBids.UserID := gasBinder.UserID;
    frmSelectProductLineBids.RequiredMode := True;
    frmSelectProductLineBids.ShowAppliance := True;
    frmSelectProductLineBids.ShowCounterTop := True;
    frmSelectProductLineBids.ShowDesign := True;
    frmSelectProductLineBids.ShowFloor := True;
    frmSelectProductLineBids.ShowWindow := True;
    frmSelectProductLineBids.ShowModal;
  finally
    frmSelectProductLineBids.Release;
  end;
  Self.Close;
end;

procedure TfrmJobNumRequest.btnPostClick(Sender: TObject);
var
  sSql, sContractor, sJobName, sJobLocation, sCustExpDate, sSalesInitial,
  sProjectType, sStreetName, sStreetNum, sSuite, sNextFollowup, sLeadProvider,
  sLeadSource, sLeadType, sLeadCategory, sNumUnits, sState, sZip, sLoginDate,
  sLoginBy, sContact, sComments, sFollowup, sPriority, sRegion, sCloset,
  sCloAmnt, sFinal, sGFC, sSales: String;
  PriceScheduleID, AccountManagerID : integer;
begin
  inherited;
  Toolbar1.SetFocus;

  if edFollowUpDate.Date < Date then
  begin
    Toolbar1.SetFocus;
    MessageDlg('Next Follow Up date cannot be back-dated.', mtError, [mbOK],0);
    exit;
  end;

  //required fields for Contact Info
  if (cbContractorLookup.Text = '') OR  (edJobName.Text = '') OR (cbProjectType.Text = '') OR
      (cbJobLocation.Text = '') OR (edFollowUpDate.Text = '') OR (edLead_Provider.Text = '') OR
       (cbLeadType.Text = '') OR (cbLeadCategory.Text = '') OR (cbLeadSource.Text = '') OR
        (cbClosetBid.Text = '') then
  begin
    Toolbar1.SetFocus;
    MessageDlg('Please fill in all highlighted fields.', mtError, [mbOK],0);
    exit;
  end;

  //set variables before posting new records
  sContractor   := cbContractorLookup.Text;
  sContContact  := cbContContact.Text;
  sJobName      := edJobName.Text;
  sJobLocation  := cbJobLocation.Text;
  sCustExpDate  := edCustExpected.Text;
  sSalesInitial := sSelectedDashboardUser;
  sProjectType  := cbProjectType.Text;
  sStreetNum    := edStreetNum.Text;
  sStreetName   := edStreetName.Text;
  sSuite        := edSuitePOBox.Text;
  sNextFollowup := edFollowupDate.Text;
  sLeadProvider := edLead_Provider.Text;
  sLeadSource   := cbLeadSource.Text;
  sState        := cbState.Text;
  sZip          := edZip.Text;
  sNumUnits     := edNumOfUnits.Text;
  sCloset       := cbClosetBid.Text;
  sCloAmnt      := edClosetBidAmount.Text;

  PriceScheduleID := GetPriceScheduleID();
  AccountManagerID := GetAccountManagerID(iContractorID);

  //POST CODE FOR ADD-ONS ONLY
  if bIsAddOn then
  begin

    //find Lead Type ID
    with qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TypeID FROM Lead_Types WHERE Name = '''+cbLeadType.Text+''' ');
      Open;
      sLeadType := FieldValues['TypeID'];
    end;

    //find Lead Category ID
    with qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT CatID FROM Lead_Categories WHERE Name = '''+cbLeadCategory.Text+''' AND TypeID = '''+sLeadType+''' ');
      Open;
      sLeadCategory := FieldValues['CatID'];
    end;

    //INSERT to PCJobData
    sSql :=
      'INSERT INTO PCJobData ( '+
      '  Jobnum '+
      ', Part '+
      ', Sales_Class '+
      ', Contractor '+
      ', ContractorID '+
      ', ContContact '+
      ', Job_Name '+
      ', Job_Location '+
      ', Customer_Expected_Delivery '+
      ', PriceScheduleID '+
      ', AccountManagerID '+
      ', Sales_Initial) ';

    sSql := sSql +
      'VALUES('''+
        sNextAddOn+''','''+
        sNextPart+''',''Add'','''+
        sContractor+''', '+
        IntToStr(iContractorID)+','''+
        sContContact+''','''+
        sJobName+''','''+
        sJobLocation+''','''+
        sCustExpDate+''','''+
        IntToStr(PriceScheduleID)+''','''+
        IntToStr(AccountManagerID)+''','''+
        sSalesInitial+''') ';

    updCommand.CommandText.Text := sSql;
    updCommand.Execute;

    //find new JOB ID
    with qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT ID FROM PCJobData WHERE JobNum = '''+sNextAddOn+''' AND Part = '''+sNextPart+''' ');
      Open;
      sJobID := FieldValues['ID'];
    end;

    //combine JobNum and Part
    sJobNumFull := sNextAddOn + '-' + sNextPart;

    //INSERT to CUSTOMTEAMLOG
    sSql :=
       'INSERT into CustomTeamLog '+
       '  (Jobnum, '+
       '   loggedin, '+
       '   LoggedInBy, '+
       '   bidtype, '+
       '   Street_Num, '+
       '   Street_Name, '+
       '   State, '+
       '   Zip, '+
       '   Number_Of_Units, '+
       '   nextfollowupdate, '+
       '   SuitePOBox, '+
       '   Lead_Provider, '+
       '   Lead_Type, '+
       '   Lead_Category, '+
       '   Lead_Source, '+
       '   Closet_Bid, '+
       '   Closet_Bid_Amount) '+
       'VALUES('''+
           sJobID+''','''+
           DateToStr(Now)+''','''+
           gasBinder.UserID+''','''+
           sProjectType+''','''+
           sStreetNum+''','''+
           sStreetName+''','''+
           sState+''','''+
           sZip+''','''+
           sNumUnits+''', '''+
           sNextFollowup+''','''+
           sSuite+''','''+
           sLeadProvider+''','''+
           sLeadType+''','''+
           sLeadCategory+''','''+
           sLeadSource+''', '''+
           sCloset+''', '''+
           sCloAmnt+''') ';

    updCommand.CommandText.Text := sSql;
    updCommand.Execute;

    //post to Leads_Contact  OWNER INFORMATION
    if (datContact.State in [dsEdit, dsInsert]) then
    begin
      with datContact do
      begin
        Edit;
        FieldValues['Job_Number'] := sJobID;
        FieldbyName('JobNumber').Value := sNextAddOn;
        FieldValues['Contact_Type'] := 'Job';
        FieldValues['LogIn_Date'] := Now;
        FieldValues['LogIn_By'] := gasBinder.UserID;
        FieldValues['Assigned_Sales_Person'] := sSelectedDashboardUser;
        Post;

        sContactID := FieldValues['ID'];
          //link Contact to Job
        sSql := 'UPDATE PCJobData SET Role_Owner = '''+sContactID+''' WHERE ID = '''+sJobID+''' ';
        updCommand.CommandText.Text := sSql;
        updCommand.Execute;
      end;
    end;

    //post Contractor Contact
    if cbContContact.Text <> '' then
    begin
      with qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add(
          ' SELECT * '+
          ' FROM Leads_Contacts '+
          ' WHERE ContractorID = '+IntToStr(iContractorID)+
          '   AND Name = '+QuotedStr(cbContContact.Text));
        Open;
        sContContactID := FieldByName('ID').AsString;
          //link Contractor Contact to Job
        if sContContactID <> '' then
        begin
          sSql := 'UPDATE PCJobData SET Role_Contractor = '''+sContContactID+''' WHERE ID = '''+sJobID+''' ';
          updCommand.CommandText.Text := sSql;
          updCommand.Execute;
        end;
      end;
    end;

    if ContainsText(dmGasBinder.sServer,'LETO') then EmailStaff;

    //FIND DATES
    if Length(edCustExpected.Text) > 0 then // No Customer Expected Delivery Date
    begin
      with qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT TOP (25) CalendarDays FROM Calendar WHERE (CalendarDays < '''+edCustExpected.Text+''') AND (OfficeWorkdays LIKE ''Workday'') ORDER BY CalendarDays DESC ');
        Open;
        Last;
        sFinal := FieldValues['CalendarDays'];
        sql.Clear;
        sql.Add('SELECT TOP (30) CalendarDays FROM Calendar WHERE (CalendarDays < '''+edCustExpected.Text+''') AND (OfficeWorkdays LIKE ''Workday'') ORDER BY CalendarDays DESC');
        Open;
        Last;
        sGFC := FieldValues['CalendarDays'];
        sql.Clear;
        sql.Add('SELECT TOP (35) CalendarDays FROM Calendar WHERE (CalendarDays < '''+edCustExpected.Text+''') AND (OfficeWorkdays LIKE ''Workday'') ORDER BY CalendarDays DESC');
        Open;
        Last;
        sSales := FieldValues['CalendarDays'];
      end;

      //UPDATE Target Dates using Cust Expected Date
      sSql :=
        'UPDATE PCJobData '+
        '  SET Target_Sales_DT = '''+sSales+''', '+
        '      Target_GrnFldr_Complete_DT = '''+sGFC+''', '+
        '      Target_Finalized_DT = '''+sFinal+''' '+
        'WHERE ID = '''+sJobID+''' ';
      updCommand.CommandText.Text := sSql;
      updCommand.Execute;
    end;

    //post to Next Followup ChangeLog
    sSql :=
      'INSERT into ChangeLog '+
      ' (fielda, '+
      '  JobID, '+
      '  JobID_New, '+
      '  datelogged, '+
      '  userlogged, '+
      '  Contact, '+
      '  why, '+
      '  FollowUpSource, '+
      '  changeto) '+
      'VALUES (''FollowUp'','''+
         sJobNumFull+''', '''+
         sJobID+ ''', '''+
         DateTimeToStr(Now)+''', '''+
         gasBinder.UserID+''', ''SYSTEM'',''Initial Entry from Job Request Form'',''Cab'','''+
         edFollowUpDate.Text+''') ';
    updCommand.CommandText.Text := sSql;
    updCommand.Execute;

    //Post to Customer Expected Delivery ChangeLog
    sSql :=
      'INSERT into ChangeLog_CabinetCustExpectedDelvDate '+
      '  (JobID, '+
      '   LoginDate, '+
      '   LoginBy, '+
      '   ContactPerson, '+
      '   Comments, '+
      '   ExpectedDeliveryDate) '+
      'VALUES ('''+sJobID+''', '''+
          DateToStr(Now)+''', '''+
          gasBinder.UserID+''', ''SYSTEM'',''Initial Entry from Job Request Form'','''+
          edCustExpected.Text+''') ';
    updCommand.CommandText.Text := sSql;
    updCommand.Execute;

    //Close out lead if linked
    if edLeadNum.Text <> '' then
    begin
      sSql :=
          'UPDATE Leads_NewJobLeads SET Lead_Closed_Date = '''+
              DateToStr(Now)+''', Lead_Closed_Reason = ''2'', Lead_Closed_By = '''+
              gasBinder.UserID+''', ' +
              'Job_Number_Assigned = '''+
              sJobNumFull+''', Job_Number_Assigned_Date = '''+
              DateToStr(Now)+''', JobID = '''+
              sJobID+''' '+
          'WHERE Lead_Number = '''+sLeadID+''' ';
      updCommand.CommandText.Text := sSql;
      updCommand.Execute;

      sSql :=
        'UPDATE Leads_Contacts SET JobNumber = '+sJobNum+ ' '+
        'WHERE Lead_Number = '+edLeadNum.Text;
      updCommand.CommandText.Text := sSql;
      updCommand.Execute;

      //copy lead notes to job record
      with qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * FROM Leads_NewJobLeadsFollowup WHERE Lead_Number = '''+edLeadNum.Text+''' ORDER BY ID ');
        Open;
        First;
        while not eof do
        begin
          sLoginDate  := FieldValues['Login_Date'];
          sLoginBy    := FieldValues['User_Name'];
          sContact    := FieldValues['Contact'];
          sComments   := FieldValues['Comments'];
          sFollowup   := FieldValues['FollowUp_Date'];
          sSql :=
            'INSERT into ChangeLog '+
            ' (fielda, '+
            '  JobID, '+
            '  JobID_New, '+
            '  datelogged, '+
            '  userlogged, '+
            '  Contact, '+
            '  why, '+
            '  FollowUpSource, '+
            '  changeto) '+
            'VALUES (''Followup'', '''+
               sJobNumFull+''', '''+
               sJobID+''', '''+
               sLogInDate+''', '''+
               sLoginBy+''','''+
               sContact+''','''+
               HandleQuotes(sComments)+''',''Cab'','''+
               sFollowup+''') ';
          updCommand.CommandText.Text := sSql;
          updCommand.Execute;
          Next;
        end;
      end;
      if ContainsText(dmGasBinder.sServer,'LETO') then EmailLead;
    end;

    //FIND CS REGION
    with qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT Region FROM CSRegion_Reference WHERE SalesRep = '''+edSalesInitial.Text+'''  ') ;
      Open;
      sRegion := VarNullToString(FieldValues['Region']);
      sSql := ' UPDATE PCJobData SET CSRegion = '''+sRegion+''' WHERE ID = '''+sJobID+''' ';
      updCommand.CommandText.Text:= sSql;
      updCommand.Execute;
    end;

    edJobNum.Text     := sNextAddOn;
    cbPartNumber.Text := sNextPart;

    MessageDlg('                    Your New Job Add-On # is '''+ sJobNumFull + '''. ' +#13+#10
                + 'An email has been sent to Sales Support Staff for further processing.',
                mtInformation, [mbOK],0);

    //clear entries
    datPCJobData.Close;
    datCustomteamlog.Close;
    datContact.Close;
    edJobNum.Text     := '';
    cbPartNumber.Text := '';
    edLeadNum.Text    := '';

  end;
  //*****************************************************************************POST FOR ADDONS ONLY*END*

  //*****************************************************************************POST FOR REGULAR JOBS*BEGIN*
  if NOT bIsAddOn then
  begin
    if bNewJob then
    begin
      GetNextJobNumber;
      //update next JobNumber
      sSql := 'UPDATE SalesReps SET LastJob = '''+sJobNum+''' WHERE SalesRep = '''+sSelectedDashboardUser+''' ';
      updCommand.CommandText.Text := sSql;
      updCommand.Execute;
      edJobNum.Text := sJobNum;
      cbPartNumber.Text := sPart;
    end;

    //post to PCJobData REGULAR JOBS
    with datPCJobData do
    begin
      Edit;
      FieldValues['JobNum'] := sJobNum;
      FieldValues['Part'] := '';
      FieldValues['Sales_Initial']:= sSalesInitial;
      FieldValues['Sales_Class'] := 'Cont';
      FieldValues['Contractor'] := cbContractorLookup.Text;
      FieldValues['PriceScheduleID'] := PriceScheduleID;
      FieldValues['AccountManagerID'] := AccountManagerID;
      Post;
      sJobID := FieldValues['ID'];
        //update next JobNumber
      sSql :=
        'UPDATE SalesReps '+
        '   SET LastJob = '''+sJobNum+''' '+
        'WHERE SalesRep = '''+sSelectedDashboardUser+''' ';
      updCommand.CommandText.Text := sSql;
      updCommand.Execute;
    end;

    //combine JobNum and Part
    sPart := cbPartNumber.Text;
    if sPart <> '' then
      sJobNumFull := sJobNum + '-' + sPart
    else
      sJobNumFull:= sJobNum;

    //post to CustomTeamLog
    with datCustomTeamLog do
    begin
      Edit;
      FieldValues['jobnum']     := sJobID;
      FieldValues['loggedin']   := Now;
      FieldValues['LoggedInBy'] := gasBinder.UserID;
      Post;
    end;

    //post to Leads_Contact OWNER
    if datContact.State in [dsInsert, dsEdit] then
    begin
      with datContact do
      begin
        Edit;
        FieldValues['Job_Number']   := sJobID;
        FieldbyName('JobNumber').Value    := sJobNum;
        FieldValues['Contact_Type'] := 'Job';
        FieldValues['LogIn_Date']   := Now;
        FieldValues['LogIn_By']     := gasBinder.UserID;
        FieldValues['Assigned_Sales_Person'] := sSelectedDashboardUser;
        Post;
        sContactID := FieldValues['ID'];
          //link Contact to Job
          sSql := 'UPDATE PCJobData SET Role_Owner = '''+sContactID+''' WHERE ID = '''+sJobID+''' ';
          updCommand.CommandText.Text := sSql;
          updCommand.Execute;
      end;
    end;

    //post Contractor Contact
    if cbContContact.Text <> '' then
    begin
      with qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add(
          ' SELECT * '+
          ' FROM Leads_Contacts '+
          ' WHERE ContractorID = '+IntToStr(iContractorID)+
          ' AND Name = '+QuotedStr(cbContContact.Text));
        Open;
//        sql.Add('SELECT * FROM Leads_Contacts WHERE Name = '''+sContContact+''' ');
//        Open;
        sContContactID := FieldbyName('ID').AsString;
          //link Contractor Contact to Job
        if sContContactID <> '' then
        begin
          sSql := 'UPDATE PCJobData SET Role_Contractor = '''+sContContactID+''' WHERE ID = '''+sJobID+''' ';
          updCommand.CommandText.Text := sSql;
          updCommand.Execute;
        end;
      end;
    end;

    if ContainsText(dmGasBinder.sServer,'LETO') then EmailStaff;

    if Length(edCustExpected.Text) > 0 then // No Customer Expected Delivery Date
    begin
      //FIND DATES
      with qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT TOP (25) CalendarDays FROM Calendar WHERE (CalendarDays < '''+edCustExpected.Text+''') AND (OfficeWorkdays LIKE ''Workday'') ORDER BY CalendarDays DESC ');
        Open;
        Last;
        sFinal := FieldValues['CalendarDays'];
        sql.Clear;
        sql.Add('SELECT TOP (30) CalendarDays FROM Calendar WHERE (CalendarDays < '''+edCustExpected.Text+''') AND (OfficeWorkdays LIKE ''Workday'') ORDER BY CalendarDays DESC');
        Open;
        Last;
        sGFC := FieldValues['CalendarDays'];
        sql.Clear;
        sql.Add('SELECT TOP (35) CalendarDays FROM Calendar WHERE (CalendarDays < '''+edCustExpected.Text+''') AND (OfficeWorkdays LIKE ''Workday'') ORDER BY CalendarDays DESC');
        Open;
        Last;
        sSales := FieldValues['CalendarDays'];
      end;

      //UPDATE Target Dates using Cust Expected Date
      sSql := 'UPDATE PCJobData SET Target_Sales_DT = '''+sSales+''', Target_GrnFldr_Complete_DT = '''+sGFC+''', Target_Finalized_DT = '''+sFinal+''' WHERE ID = '''+sJobID+''' ';
      updCommand.CommandText.Text := sSql;
      updCommand.Execute;

    end;

    //post to Next Followup ChangeLog
    sSql := ' INSERT into ChangeLog (fielda, JobID, JobID_New, datelogged, userlogged, Contact, FollowUpSource, why, changeto) ';
    sSql := sSql + ' VALUES (''FollowUp'','''+sJobNumFull+''', '''+sJobID+''', '''+DateToStr(Now)+''', '''+gasBinder.UserID+''', ''SYSTEM'',''Cab'',''Initial Entry from Job Request Form'','''+edFollowUpDate.Text+''') ';
    updCommand.CommandText.Text := sSql;
    updCommand.Execute;

    //Post to Customer Expected Delivery ChangeLog
    sSql := ' INSERT into ChangeLog_CabinetCustExpectedDelvDate (JobID, LoginDate, LoginBy, ContactPerson, Comments, ExpectedDeliveryDate) ';
    sSql := sSql + ' VALUES ('''+sJobID+''', '''+DateToStr(Now)+''', '''+gasBinder.UserID+''', ''SYSTEM'',''Initial Entry from Job Request Form'','''+edCustExpected.Text+''') ';
    updCommand.CommandText.Text := sSql;
    updCommand.Execute;

    //Close out lead if linked
    if edLeadNum.Text <> '' then
    begin
      sSql := 'UPDATE Leads_NewJobLeads SET Lead_Closed_Date = '''+DateToStr(Now)+''', Lead_Closed_Reason = ''2'', Lead_Closed_By = '''+gasBinder.UserID+''', ' +
                  'Job_Number_Assigned = '''+sJobNumFull+''', Job_Number_Assigned_Date = '''+DateToStr(Now)+''', JobID = '''+sJobID+''' WHERE Lead_Number = '''+sLeadID+''' ';
      updCommand.CommandText.Text := sSql;
      updCommand.Execute;

      sSql :=
        'UPDATE Leads_Contacts SET JobNumber = '+sJobNum+ ' '+
        'WHERE Lead_Number = '+edLeadNum.Text;
      updCommand.CommandText.Text := sSql;
      updCommand.Execute;

      //copy lead notes to job record
      with qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * FROM Leads_NewJobLeadsFollowup WHERE Lead_Number = '''+edLeadNum.Text+''' ORDER BY ID ');
        Open;
        First;
        while not eof do
        begin
          sLoginDate  := FieldValues['Login_Date'];
          sLoginBy    := FieldValues['User_Name'];
          sContact    := VarNullToString(FieldValues['Contact']);
          sComments   := VarNullToString(FieldValues['Comments']);
          sFollowup   := VarNullToString(FieldValues['FollowUp_Date']);

          cmdCopyLeadsFollowUp.ParamByName('JobNumFull').Value := sJobNumFull;
          cmdCopyLeadsFollowUp.ParamByName('JobID').Value := sJobID;
          if not(FieldByName('Login_Date').IsNull) then
            cmdCopyLeadsFollowUp.ParamByName('LogInDate').Value := FieldByName('Login_Date').AsDateTime;
          cmdCopyLeadsFollowUp.ParamByName('LoginBy').Value := FieldByName('User_Name').AsString;
          cmdCopyLeadsFollowUp.ParamByName('Contact').Value := VarNullToString(FieldByName('Contact').AsString);
          cmdCopyLeadsFollowUp.ParamByName('Comments').Value := VarNullToString(FieldByName('Comments').AsString);
          if not(FieldByName('FollowUp_Date').IsNull) then
            cmdCopyLeadsFollowUp.ParamByName('FollowupDate').Value := FieldByName('FollowUp_Date').AsDateTime
          else
            cmdCopyLeadsFollowUp.ParamByName('FollowupDate').Value := NULL;
          cmdCopyLeadsFollowUp.Execute;

//          sSql := ' INSERT into ChangeLog (fielda, FollowUpSource, JobID, JobID_New, datelogged, userlogged, Contact, why, changeto) ';
//          sSql := sSql + ' VALUES (''Followup'', ''Cab'','''+sJobNumFull+''', '''+sJobID+''', '''+sLogInDate+''', '''+sLoginBy+''','''+sContact+''','''+HandleQuotes(sComments)+''','''+sFollowup+''') ';
//          updCommand.CommandText.Text := sSql;
//          updCommand.Execute;
          Next;
        end;
      end;
      if ContainsText(dmGasBinder.sServer,'LETO') then EmailLead;
    end;

    edJobNum.Text     := sJobNum;
    cbPartNumber.Text := sPart;

    MessageDlg('                    Your New Job # is '''+ sJobNum + '''. ' +#13+#10
                + 'An email has been sent to Sales Support Staff for further processing.',
                mtInformation, [mbOK],0);

    //clear entries
    datPCJobData.Close;
    datCustomteamlog.Close;
    datContact.Close;
    edJobNum.Text     := '';
    cbPartNumber.Text := '';
    edLeadNum.Text    := '';

  //*****************************************************************************POST FOR REFULAR JOBS*END*
  end;
  btnOtherBids.Visible := True;
  bIsAddOn := False;
  bNewJob  := False;
  self.Close;
end;

procedure TfrmJobNumRequest.cbContContactEnter(Sender: TObject);
begin
  inherited;
// if contractor is not defined, notify user and abort
  if cbContractorLookup.Text = '' then
  begin
    MessageDlg('You must select a Contractor before'+#13+#10+
               '      picking the contact.', mtError, [mbOK], 0);
    cbContractorLookup.SetFocus;
    Abort;
  end
  // otherwise, populate Contractor Contact dropdown list
  else
  begin
    // clear out existing values
    cbContContact.Properties.Items.Clear;
    with qrySearch do
    begin
      sql.Clear;
//      SQL.Add('SELECT DISTINCT Name FROM Leads_Contacts WHERE ((Company_Name = '''+cbContractor.Text+''') AND (Contact_Type = ''Contractor'') AND (CloseDate is NULL)) ');
      SQL.Add('SELECT DISTINCT Name FROM Leads_Contacts WHERE ((ContractorID = '+IntToStr(iContractorID)+') AND (Contact_Type = ''Contractor'') AND (CloseDate is NULL)) ');
      Open;
        while not Eof do
        begin
          cbContContact.Properties.Items.Add(Trim(FieldByName('Name').AsString));
          Next;
        end;    // while
        Close;
    end;
  end;
end;

procedure TfrmJobNumRequest.cbLeadCategoryEnter(Sender: TObject);
begin
  inherited;
  // if lead type is not defined, notify user and abort
  if cbLeadType.Text = '' then
  begin
    MessageDlg('You must select a lead type before'+#13+#10+
               '      defining the lead category.', mtError, [mbOK], 0);
    cbLeadType.SetFocus;
    Abort;
  end
  // otherwise, populate lead_categories dropdown list
  else
  begin
    // clear out existing values
    cbLeadCategory.Properties.Items.Clear;
    cbLeadSource.Properties.Items.Clear;

    with qryLeadCategories do
    begin
      qryLeadTypes.Locate('Name',sLeadType,[]);
      Close;
      ParamByName('TypeID').AsInteger := qryLeadTypes.FieldByName('TypeID').AsInteger;
      Open;
    end;
  end;
end;

procedure TfrmJobNumRequest.cbLeadCategoryPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (cbLeadCategory.Text = 'Contractor') or
      (cbLeadCategory.Text = 'Designer') or
        (cbLeadCategory.Text = 'Developer') or
         (cbLeadCategory.Text = 'Name Change') then
  begin
    cbLeadSourceContractor.Visible := True;
    cbLeadSource.Visible := False;
  end
  else begin
    cbLeadSourceContractor.Visible := False;
    cbLeadSource.Visible := True;
  end;
end;

procedure TfrmJobNumRequest.cbLeadSourceEnter(Sender: TObject);
var
  sSql : String;
begin
  inherited;
  // if category is not defined, notify user and abort
  if cbLeadCategory.Text = '' then
  begin
    MessageDlg('You must select a lead category before'+#13+#10+
               '      defining the lead source.', mtError, [mbOK], 0);
    cbLeadCategory.SetFocus;
    Abort;
  end

  // otherwise, populate the lead_source dropdown list
  else
  begin
    with cbLeadSource.Properties.Items do
    begin
      Clear;

      // contractor sources
      if (cbLeadCategory.Text = 'Contractor') OR
          (cbLeadCategory.Text = 'Designer')   OR
           (cbLeadCategory.Text = 'Developer')  OR
            (cbLeadCategory.Text = 'Name Change') then
      begin
        cbLeadSource.Properties.Items.Clear;
        qryContractor.First;
        while not qryContractor.eof do
        begin
          cbLeadSource.Properties.Items.Append(qryContractor.FieldByName('Name').AsString);
          qryContractor.Next;
        end;
        cbLeadSource.Properties.DropDownListStyle := lsEditFixedList;
        cbLeadSource.Invalidate;
      end

      // trade partner sources
      else
      if cbLeadCategory.Text = 'Trade Partner' then
      begin
        with qrySearch do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT DISTINCT Name FROM Leads_Contacts WHERE Contact_Type ' +
                  '= ''Trade Partner'' AND CloseDate IS NULL');
          Open;
          while not Eof do
          begin
            cbLeadSource.Properties.Items.Add(FieldByName('Name').AsString);
            Next;
          end;    // while
          Close;
        end;    // with
        cbLeadSource.Properties.DropDownListStyle := lsEditFixedList;
      end

      // job
      else
      if cbLeadCategory.Text = 'Job Owner' then
      begin
        with qrySearch do
        begin
          Close;
          SQL.Clear;
          Sql.Add('Select Jobnum, part from pcjobdata where NOT Finalized_Sales Is Null');
          Open;
          while not Eof do
          begin
            if FieldByName('Part').AsString <> '' then
              cbLeadSource.Properties.Items.Add(FieldByName('Jobnum').AsString + '-' + FieldByName('Part').AsString)
            else
              cbLeadSource.Properties.Items.Add(FieldByName('Jobnum').AsString);
            Next;
          end;    // while
          Close;
        end;
        cbLeadSource.Properties.Items.Add('Unknown');
      end

      // friend/family
      else
      if cbLeadcategory.Text = 'Friend/Family' then
      begin
        with cbLeadSource.Properties.Items do
        begin
          Add('Type Source Here');
        end;
      end

      // other  (multiple categories...)
      else
      if cbLeadcategory.Text = 'Other' then
      begin
        cbLeadSource.Properties.Items.Add('Type Source Here');
      end

      // Past Projects
      else
      if cbLeadcategory.Text = 'Past Project' then
      begin
        cbLeadSource.Properties.Items.Add('Type Source Here');
      end

      // Drive by Job Site & Permit Leads (both use city list)
      else
      if (cbLeadCategory.Text = 'Drive by Job Site') or (cbLeadCategory.Text = 'Permit Leads') then
      begin
        with qrySearch do
        begin
          Close;
          SQL.Clear;
          Sql.Add('Select City from Cities');
          Open;
          while not Eof do
          begin
            cbLeadSource.Properties.Items.Add(FieldByName('City').AsString);
            Next;
          end;    // while
          cbLeadSource.Properties.Items.Add('Unknown');
          Close;
        end;
        cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
      end

      // otherwise show items in lead_sources table.
      else
      begin
        cbLeadSource.Properties.Items.Clear;
        qryLeadSources.Close;
        qryLeadSources.ParamByName('CategoryID').AsInteger :=
          StrToIntDef(VarToStr(cbLeadCategory.DataBinding.DataSource.DataSet.FieldValues['Lead_Category']),0);
        qryLeadSources.Open();
        while not Eof do
        begin
          cbLeadSource.Properties.Items.Add(qryLeadSources.FieldByName('Name').AsString);
          Next;
        end;
      end;
    end;
  end;
end;


procedure TfrmJobNumRequest.cbLeadTypePropertiesChange(Sender: TObject);
begin
  inherited;
  sLeadType := cbLeadType.Text;
end;

procedure TfrmJobNumRequest.cxCheckBox1Click(Sender: TObject);
begin
  inherited;
  if cxCheckBox1.Checked = TRUE then
  begin
    datContact.Edit;
    edContactStreet_Number.Text := edStreetNum.Text;
    edContactStreet_Name.Text   := edStreetName.Text;
    edContactAddress2.Text      := edSuitePOBox.Text;
    cbContactCity.Text          := cbJobLocation.Text;
    cbContactState.Text         := cbState.Text;
    edContactZip.Text           := edZip.Text;
  end;
  if cxCheckBox1.Checked = FALSE then
  begin
    edContactStreet_Number.Text := '';
    edContactStreet_Name.Text   := '';
    edContactAddress2.Text      := '';
    cbContactCity.Text          := '';
    cbContactState.Text         := '';
    edContactZip.Text           := '';
  end;
end;

procedure TfrmJobNumRequest.cxCheckBox2Click(Sender: TObject);
begin
  inherited;
  if cxCheckBox2.Checked = TRUE then
  begin
    datBuyerContact.Edit;
    edContactStreet_Number2.Text := edStreetNum.Text;
    edContactStreet_Name2.Text   := edStreetName.Text;
    edContactAddress22.Text      := edSuitePOBox.Text;
    cbContactCity2.Text          := cbJobLocation.Text;
    cbContactState2.Text         := cbState.Text;
    edContactZip2.Text           := edZip.Text;
  end;
  if cxCheckBox2.Checked = FALSE then begin
    edContactStreet_Number2.Text := '';
    edContactStreet_Name2.Text   := '';
    edContactAddress22.Text      := '';
    cbContactCity2.Text          := '';
    cbContactState2.Text         := '';
    edContactZip2.Text           := '';
  end;
end;

procedure TfrmJobNumRequest.cbContractorLookupExit(Sender: TObject);
var
  iRecordindex: integer;
begin
  inherited;

  if cbContractorLookup.Text <> '' then
  begin
    iRecordIndex := cbContractorLookup.Properties.DataController.FocusedRecordIndex;
    iContractorID := cbContractorLookup.Properties.DataController.GetRecordId(iRecordIndex);
    cbContContact.Properties.Items.Clear;
    with qrySearch do
    begin
      sql.Clear;
      SQL.Add('SELECT DISTINCT Name FROM Leads_Contacts WHERE ((ContractorID = '+IntToStr(iContractorID)+') AND (Contact_Type = ''Contractor'') AND (CloseDate is NULL)) ');
      Open;
      while not Eof do
      begin
        cbContContact.Properties.Items.Add(Trim(FieldByName('Name').AsString));
        Next;
      end;    // while
      Close;
    end;
  end;
end;

procedure TfrmJobNumRequest.cxLabel1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    if frmLinkLead = nil then
      Application.CreateForm(TfrmLinkLead, frmLinkLead);

    with frmJobNumRequest do begin
    frmLinkLead.sSelectedDashboardUser := self.sSelectedDashboardUser;
    frmLinkLead.ShowModal;
  end;
  finally
    if sLeadID <> '' then
    //find new job lead contact if available
    with datContact do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * From Leads_Contacts WHERE Lead_Number = '''+sLeadID+''' ');
      Open;
      if RecordCount > 0 then
      begin
        cbSalutation.SetFocus;
        bContact := True;
      end;
      edLeadNum.Text              := sLeadID;
      edLead_Provider.EditingText := sLeadProvider;
      cbLeadType.EditingText      := sLeadType;
      cbLeadCategory.EditingText  := sLeadCategory;
      cbLeadSource.EditingText    := sLeadSource;
    end;
    FreeAndNil(frmLinkLead);
    Screen.Cursor := crDefault;
  end
end;

procedure TfrmJobNumRequest.cxLabel1MouseEnter(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHandPoint;
end;

procedure TfrmJobNumRequest.cxLabel1MouseLeave(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobNumRequest.FormCreate(Sender: TObject);
begin
  FormRev := '1.2e';
  inherited;
end;

procedure TfrmJobNumRequest.FormShow(Sender: TObject);
var
  sSql : String;
begin
  inherited;
  Toolbar1.SetFocus;
  btnOtherBids.Visible := False;
  //populate misc fields
  edSalesInitial.Text := sSelectedDashboardUser;

  qryContractors.Close;
  qryContractors.Open;

  qryProjectType.Close;
  qryProjectType.Open();

  qryContractor.Close;
  qryContractor.Open();

  //populate JobLocation list
  qryCities.Close;
  qryCities.Open();
  while not qryCities.Eof do
  begin
    cbJobLocation.Properties.Items.Add(Trim(qryCities.FieldByName('City').AsString));
    cbContactCity.Properties.Items.Add(Trim(qryCities.FieldByName('City').AsString));
    qryCities.Next;
  end;    // while
  qryCities.Close;

  //populate Lead Information Fields

  qryLeadTypes.Close;
  qryLeadTypes.Open();

  with dmPctToday do
  begin
//    qryLeadTypes.sql.Clear;
//    qryLeadTypes.sql.Add('SELECT * from lead_types');
//    qryLeadTypes.Open;
//    qryLeadCategories.sql.Clear;
//    qryLeadCategories.sql.Add('SELECT * from lead_Categories');
//    qryLeadCategories.Open;
//    qryLeadSources.sql.Clear;
//    qryLeadSources.sql.Add('SELECT * from lead_Sources');
//    qryLeadSources.Open;
  end;

  qryPCProjectType.Close;
  qryPCProjectType.Open();

  //Open job information datasets
  datPCJobData.Close;
  datPCJobData.ParamByName('JobID').AsInteger := 0;
  datPCJobData.Open();

  datCustomTeamLog.Close;
  datCustomTeamLog.ParamByName('JobID').AsInteger := 0;
  datCustomTeamLog.Open;

  datContact.Close;
  datContact.ParamByName('ContactID').AsInteger := 0;
  datContact.Open;

  if not(datCustomTeamLog.State in [dsInsert, dsEdit]) then datCustomTeamLog.Edit;
  datCustomTeamLog.FieldByName('Street_Num').AsString := FStreetNumber;
  datCustomTeamLog.FieldByName('Street_Name').AsString := FStreetName;

  if not(datPCJobData.State in [dsInsert, dsEdit]) then datPCJobData.Edit;
  datPCJobData.FieldByName('Job_Location').AsString := FCity;

  //ADD ON
  if bIsAddOn then
  begin
    try
      if frmSearch = nil then
        Application.CreateForm(TfrmSearch, frmSearch);

      with frmSearch do
      begin
        frmSearch.ShowModal;
      end;
    finally
      //populate Job Information from original job # and new Part
      pnlBasicJobInfo.Visible := True;
      pnlContactData.Visible  := True;
      //find JobID of original job#
      if sNextAddOn = '' then
        PostMessage(Handle,WM_CLOSE, 0, 0)
      else
      begin
        with qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT TOP(1)ID, Role_Owner, ContractorID FROM PCJOBDATA WHERE JobNum = '''+sNextAddOn+''' ');
          Open;
          sJobID    := VarNullToString(FieldValues['ID']);
          sContactID:= VarNullToString(FieldValues['Role_Owner']);
          iContractorID := FieldValues['ContractorID'];
        end;

        //populate from customteamlog
        datCustomTeamLog.Close;
        datCustomTeamLog.ParamByName('JobID').AsInteger := StrToIntDef(sJobID,0);
        datCustomTeamLog.Open();
        sLeadProvider := VarToStr(datCustomTeamLog.FieldValues['Lead_Provider']);
        sLeadType     := VarToStr(datCustomTeamLog.FieldValues['Lead_Type']);
        sLeadCategory := VarToStr(datCustomTeamLog.FieldValues['Lead_Category']);
        sLeadSource   := VarToStr(datCustomTeamLog.FieldValues['Lead_Source']);

        //populate from pcJobData
        datPCJobData.Close;
        datPCJobData.ParamByName('JobID').AsInteger := StrToIntDef(sJobID,0);
        datPCJobData.Open();

        //Open job information datasets
        datContact.Close;
        datContact.ParamByName('ContactID').AsInteger := StrToIntDef(sContactID,0);
        if datContact.RecordCount > 0 then
        begin
          memoComments.SetFocus;
          bContact := True;
        end;

        //OPEN OWNER CONTACT FOR NEW RECORD
        datContact.Close;
        datContact.ParamByName('ContactID').AsInteger := 0;
        datContact.Open;

        //OPEN BUYER CONTACT FOR NEW RECORD
        datBuyerContact.Close;
        datBuyerContact.Open();

        edJobNum.Text     := sNextAddOn;
        cbPartNumber.Text := sNextPart;

        bIsAddOn := True;
        edCustExpected.Clear;
        edFollowUpDate.Clear;
        edLead_Provider.EditingText := sLeadProvider;
        cbLeadType.EditingText      := sLeadType;
        cbLeadCategory.EditingText  := sLeadCategory;
        cbLeadSource.EditingText    := sLeadSource;
        FreeAndNil(frmSearch);
        Screen.Cursor := crDefault;
      end
    end;
  end;
end;

function TfrmJobNumRequest.GetAccountManagerID(
  const aContractorID: integer): integer;
begin
  Result := 0;
  qryContractorAcctManager.Close;
  qryContractorAcctManager.ParamByName('ContractorID').Value := iContractorID;
  qryContractorAcctManager.Open;
  if qryContractorAcctManager.RecordCount = 1 then
    Result := qryContractorAcctManager.FieldByName('AccountManagerID').AsInteger;

  qryContractorAcctManager.Close;
end;

procedure TfrmJobNumRequest.GetNextJobNumber;
begin
  qrySalesReps.Close;
  qrySalesReps.ParamByName('SalesRep').AsString := sSelectedDashboardUser;
  qrySalesReps.Open();
  sJobNum := IntToStr(qrySalesReps.FieldByName('LastJob').AsInteger + 1);
  sPart := '';
  qrySalesReps.Close;
end;


function TfrmJobNumRequest.GetPriceScheduleID: integer;
begin
  Result := 0;
  qryPriceScheduleID.Close;
  qryPriceScheduleID.Open;
  if qryPriceScheduleID.RecordCount = 1 then
    Result := qryPriceScheduleID.FieldByName('PriceScheduleID').AsInteger;
  qryPriceScheduleID.Close;
end;

procedure TfrmJobNumRequest.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmJobNumRequest.SetCity(const Value: String);
begin
  FCity := Value;
end;

procedure TfrmJobNumRequest.SetStreetName(const Value: String);
begin
  FStreetName := Value;
end;

procedure TfrmJobNumRequest.SetStreetNumber(const Value: String);
begin
  FStreetNumber := Value;
end;

function TfrmJobNumRequest.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmJobNumRequest.EmailStaff;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject, sCompanyName, sOwner, sContStreetNum, sContStreetName,
  sContCity, sPhone, sContState, sContZip, sContName, sContPhone, sContCell,
  sContFax, sContEmail, sPOBoxNum : String;
  sMAStreetNum, sMAStreetName, sMAPOBoxNum, sMACity, sMAState, sMAZip: String;
begin

  Screen.Cursor := crSQLWait;
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'New Job # ' + sJobNumFull + ' Requested'  ;

  // Find email address of Sales Team
  with dmGasBinder.qrySearch do
  begin
    sql.Clear;
    sql.Add('Select * from Users where ((UserInitials = '''+sSelectedDashboardUser+''') OR (NotifyNewJob = 1 )) ');
    Open;
    while not EOF do
    begin
      sRecipients := sRecipients + dmgasBinder.qrySearch.FieldByName('email').AsString+';';
      Next;
    end;
  end;

  sCompanyName := cbContractorLookup.Text;
  //Contractor Info
  with qrySearch do
  begin
    Close;
    SQL.Clear;
//    SQL.Add('SELECT * FROM Contractor WHERE Name = '''+sCompanyName+''' ');
    SQL.Add('SELECT * FROM Contractor WHERE ID = '+IntToStr(iContractorID)+' ');
    Open;
    sOwner          := VarNullToString(FieldValues['Owner']);
    sContStreetNum  := VarNullToString(FieldValues['Street_Number']);
    sContStreetName := VarNullToString(FieldValues['Street_Name']);
    sPOBoxNum       := VarNullToString(FieldValues['Address2']);
    sContCity       := VarNullToString(FieldValues['City']);
    sContState      := VarNullToString(FieldValues['State']);
    sContZip        := VarNullToString(FieldValues['Zip']);
    sPhone          := VarNullToString(FieldValues['Phone']);
  end;

  //Contractor Contact Info
  with qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Leads_Contacts WHERE ID = '''+sContContactID+''' ');
    Open;
    sContName   := VarNullToString(FieldValues['Name']);
    sContPhone  := VarNullToString(FieldValues['Phone']);
    sContCell   := VarNullToString(FieldValues['Cell']);
    sContFax    := VarNullToString(FieldValues['Fax']);
    sContEmail   := VarNullToString(FieldValues['Email']);

    // Mailing Address
    sMAStreetNum  := VarNullToString(FieldValues['Street_Number']);
    sMAStreetName := VarNullToString(FieldValues['Street_Name']);
    sMAPOBoxNum   := VarNullToString(FieldValues['Address2']);
    sMACity       := VarNullToString(FieldValues['City']);
    sMAState      := VarNullToString(FieldValues['State']);
    sMAZip        := VarNullToString(FieldValues['Zip']);
  end;


  // body
  with slBody do
  begin
//    Add(' ');
    Add('Job Site Information:');
    Add('<br><table>');
    Add('<tr><tdr>Job # </td>' + '<tdl>'+sJobNumFull+'</td></tr>');
    Add('<tr><tdr>Job Name: </td>' + '<tdl>'+edJobName.Text+'</td></tr>');
    Add('<tr><tdr>Street # </td>' + '<tdl>'+edStreetNum.Text+'</td></tr>');
    Add('<tr><tdr>Apt/Lot/PO Box# </td>' + '<tdl>'+edSuitePOBox.Text+'</td></tr>');
    Add('<tr><tdr>Street Name: </td>' + '<tdl>'+edStreetName.Text+'</td></tr>');
    Add('<tr><tdr>City: </td>' + '<tdl>'+cbJobLocation.Text+'</td></tr>');
    Add('<tr><tdr>State: </td>' + '<tdl>'+cbState.Text+'</td></tr>');
    Add('<tr><tdr>Zip: </td>' + '<tdl>'+edZip.Text+'</td></tr>');
    Add('<tr><td></td><td></td></tr>');
    Add('<tr><tdr>Owner: </td>' + '<tdl>'+edContactFirstName.Text + ' ' + edContactLastName.Text+'</td></tr>');
    Add('<tr><tdr>Office: </td>' + '<tdl>'+edOfficePhone.Text+'</td></tr>');
    Add('<tr><tdr>Cell: </td>' + '<tdl>'+edCellPhone.Text+'</td></tr>');
    Add('<tr><tdr>Home: </td>' + '<tdl>'+edHomePhone.Text+'</td></tr>');
    Add('<tr><tdr>Fax: </td>' + '<tdl>'+edFaxPhone.Text+'</td></tr>');
    Add('<tr><tdr>Email: </td>' + '<tdl>'+edEmail.Text+'</td></tr>');
    Add('</table>');
    Add('**************************************************************<br>');
    Add('<tr><td></td><td></td>');
    Add('Contractor Information:');
    Add('<br><table>');
    Add('<tr><tdr>Contractor: </td>' + '<tdl>'+sCompanyName+'</td></tr>');
    Add('<tr><tdr>Owner: </td>' + '<tdl>'+sOwner+'</td></tr>');
    Add('<tr><tdr>Main Phone: </td>' + '<tdl>'+sPhone+'</td></tr>');
    Add('<tr><tdr>Street # </td>' + '<tdl>'+sContStreetNum+'</td></tr>');
    Add('<tr><tdr>Street Name: </td>' + '<tdl>'+sContStreetName+'</td></tr>');
    Add('<tr><tdr>Suite/PO Box# </td>' + '<tdl>'+sPOBoxNum+'</td></tr>');
    Add('<tr><tdr>City: </td>' + '<tdl>'+sContCity+'</td></tr>');
    Add('<tr><tdr>State: </td>' + '<tdl>'+sContState+'</td></tr>');
    Add('<tr><tdr>Zip: </td>' + '<tdl>'+sContZip+'</td></tr>');
    Add('<tr><td></td><td></td></tr>');
    Add('<tr><tdr>Contact: </td>' + '<tdl>'+sContContact+'</td></tr>');
    Add('<tr><tdr>Phone: </td>' + '<tdl>'+sContPhone+'</td></tr>');
    Add('<tr><tdr>Cell: </td>' + '<tdl>'+sContCell+'</td></tr>');
    Add('<tr><tdr>Fax: </td>' + '<tdl>'+sContFax+'</td></tr>');
    Add('<tr><tdr>Email: </td>' + '<tdl>'+sContEmail+'</td></tr>');
    Add('</table>');


    edContactStreet_Number.Text := '';
    edContactStreet_Name.Text   := '';
    edContactAddress2.Text      := '';
    cbContactCity.Text          := '';
    cbContactState.Text         := '';
    edContactZip.Text           := '';

    // Not the same as site Address and has an address entered
    if (not(cxCheckBox1.Checked)) and (Length(Trim(sMAStreetName)) > 0) then
    begin
      Add('**************************************************************<br>');
      Add('Mailing Address Information:'+'<br>');
      Add('<br><table>');
      Add('<tr><tdr>Contractor: </td>' + '<tdl>'+sCompanyName+'</td></tr>');
      Add('<tr><tdr>Owner: </td>' + '<tdl>'+sOwner+'</td></tr>');
      Add('<tr><tdr>Main Phone: </td>' + '<tdl>'+sPhone+'</td></tr>');
      Add('<tr><tdr>Street # </td>' + '<tdl>'+sMAStreetNum+'</td></tr>');
      Add('<tr><tdr>Street Name: </td>' + '<tdl>'+sMAStreetName+'</td></tr>');
      Add('<tr><tdr>Suite/PO Box# </td>' + '<tdl>'+sMAPOBoxNum+'</td></tr>');
      Add('<tr><tdr>City: </td>' + '<tdl>'+sMACity+'</td></tr>');
      Add('<tr><tdr>State: </td>' + '<tdl>'+sMAState+'</td></tr>');
      Add('<tr><tdr>Zip: </td>' + '<tdl>'+sMAZip+'</td></tr>');
      Add('<tr><td></td><td></td></tr>');
      Add('<tr><tdr>Contact: </td>' + '<tdl>'+sContContact+'</td></tr>');
      Add('<tr><tdr>Phone: </td>' + '<tdl>'+sContPhone+'</td></tr>');
      Add('<tr><tdr>Cell: </td>' + '<tdl>'+sContCell+'</td></tr>');
      Add('<tr><tdr>Fax: </td>' + '<tdl>'+sContFax+'</td></tr>');
      Add('<tr><tdr>Email: </td>' + '<tdl>'+sContEmail+'</td></tr>');
      Add('</table>');
    end;

    Add('============================================================================<br>');
    Add('Sales Support staff has been notified of your new Job # Request and will be following up with you shortly. '+'<br>');
    Add('<br>');
    Add('Thank you for your patience. '+'<br>');
    if cbNoManila.Checked = True then Add('No Manila Folder Needed.'+'<br>');
    Add('============================================================================');
  end;  // with Body

  //attachments  NONE

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email
//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email

  screen.cursor := crDefault;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmJobNumRequest.EmailLead;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject : String;
begin

  Screen.Cursor := crSQLWait;

  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'New Job Lead # ' + sLeadID + ' Linked to New Job # ' + sJobNum  ;

  // Find email address of Sales Team
  with dmGasBinder.qrySearch do
  begin
    sql.Clear;
    sql.Add('Select * from Users where (NotifyLead = 1) ');
    Open;
      while not EOF do
      begin
        sRecipients := sRecipients+dmgasBinder.qrySearch.FieldByName('email').AsString+';';
        Next;
      end;
  end;

  // body
  with slBody do begin
//    Add(' ');
    Add('Lead Linked to Job Information:'+'<br>');
    Add('<br>');
    Add('        Lead # ' + sLeadID+'<br>');
    Add('         Job # ' + sJobNumFull+'<br>');
    Add('     Job Name: ' + edJobName.Text+'<br>');
    Add(' Job Location: ' + cbJobLocation.Text+'<br>');
    Add('Sales Initial: ' + edSalesInitial.Text+'<br>');
    Add('<br>');
    Add('============================================================================');
    Add('<br>');
    Add('Lead # ' + sLeadID + ' has been closed out and linked to Job # ' + sJobNum + ' . '+'<br>');
    Add('<br>');
    Add('============================================================================');
  end;  // with Body

  //attachments  NONE

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email
//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email

  Screen.Cursor := crDefault;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

end.
