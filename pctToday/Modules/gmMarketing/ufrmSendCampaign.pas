unit ufrmSendCampaign;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxGraphics, dxSkinsCore,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, StdCtrls, ToolWin, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvDialogs, cxGridCustomPopupMenu, cxGridPopupMenu, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, Vcl.AppEvnts;

type
  TfrmSendCampaign = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSendCampaign: TToolButton;
    ToolButton4: TToolButton;
    pnlMailingListRecipinets: TJvCaptionPanel;
    pnlCampaignInfo: TJvCaptionPanel;
    lblIssueName: TLabel;
    cbIssues: TcxLookupComboBox;
    Label1: TLabel;
    cbMailingList: TcxComboBox;
    gvEMarketingRecipients: TcxGridDBTableView;
    lvJournal: TcxGridLevel;
    grdJournal: TcxGrid;
    gvEMarketingRecipientsID: TcxGridDBColumn;
    gvEMarketingRecipientsCompany_Name: TcxGridDBColumn;
    gvEMarketingRecipientsTitle: TcxGridDBColumn;
    gvEMarketingRecipientsEmail: TcxGridDBColumn;
    gvEMarketingRecipientsContact_Type: TcxGridDBColumn;
    gvEMarketingRecipientsFirst_Name: TcxGridDBColumn;
    gvEMarketingRecipientsLast_Name: TcxGridDBColumn;
    JvSaveDialog1: TJvSaveDialog;
    tvJournal: TcxGridDBTableView;
    tvJournalID: TcxGridDBColumn;
    tvJournalCompany_Name: TcxGridDBColumn;
    tvJournalCompany_Street_Number: TcxGridDBColumn;
    tvJournalCompany_Street_Name: TcxGridDBColumn;
    tvJournalCompany_Address2: TcxGridDBColumn;
    tvJournalCompany_City: TcxGridDBColumn;
    tvJournalCompany_State: TcxGridDBColumn;
    tvJournalCompany_Zip: TcxGridDBColumn;
    tvJournalFirst_Name: TcxGridDBColumn;
    tvJournalLast_Name: TcxGridDBColumn;
    Label2: TLabel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvJournalSales_Person: TcxGridDBColumn;
    gvEMarketingRecipientsSales_Person: TcxGridDBColumn;
    gvEMarketingRecipientsAcctStatus: TcxGridDBColumn;
    gvEMarketingRecipientsAcctStage: TcxGridDBColumn;
    tvJournalAcctStatus: TcxGridDBColumn;
    tvJournalAcctStage: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnSendCampaignClick(Sender: TObject);
    procedure cbMailingListPropertiesEditValueChanged(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }
    sIssue, sExportBy, sExportDate, sSender : String;
  end;

var
  frmSendCampaign: TfrmSendCampaign;

implementation
uses udmMarketing, ufrmExport, ufrmProgress, cxGridExportLink, uGasBinder;

{$R *.dfm}

procedure TfrmSendCampaign.btnSendCampaignClick(Sender: TObject);
var
  J, iRecIndex, iContactID : Integer;
  sEmail, sExportBy, sExportDate: String;
  fciAddress: TcxFilterCriteriaItemList;
begin
  inherited;

  //make sure Issue Name is not blank
  if cbIssues.Text = '' then
  begin
    messagedlg('Please choose an Issue.', mtError, [mbOK], 0);
    exit;
  end;

  //Export to Excel.
  if JvSaveDialog1.Execute then
  begin
    frmProgress := TfrmProgress.Create(Self);

    with frmProgress do
    begin
      lblCaption.Caption := 'Exporting...';
      lblStatement.Caption := 'Please wait while we export and update the recipients lists...';
      ProgressBar.Position := 0;
      btnCancel.Visible := False;
      ProgressBar.Max := gvEMarketingRecipients.DataController.FilteredRecordCount;
      Show;
      Refresh;
      Application.ProcessMessages;
    end;

    // export the grid after all table updates
    ExportGridToExcel(JvSaveDialog1.FileName, grdJournal, True, True, True, 'xls');

    // now update appropriate info.
    frmProgress.lblStatement.Caption := 'Saving and branding export information';
    frmProgress.Refresh;
    sIssue := cbIssues.Text;
    dmMarketing.tblEMarketingHistory.Open;

    // insert new record in Marketing_EMarketing_History
    if sSender = 'EMARKETING' then
    begin
      with gvEMarketingRecipients do
      begin
        //Update the datacontroller with the new date values.
        for J := 0 to gvEMarketingRecipients.DataController.FilteredRecordCount - 1 do
        begin
          iRecIndex   := DataController.FilteredRecordIndex[J];
          iContactID  := gvEMarketingRecipients.DataController.GetValue(iRecIndex, gvEMarketingRecipientsID.Index);
          // update Marketing_Emarketing_History table with new contact info.
          with dmMarketing.qrySearch do
          begin
            Close;
            sql.Clear;
            SQL.Add('SELECT * FROM Marketing_EMarketing_History WHERE ContactID = ' + IntToStr(-1) + ' AND Issue =''' + sIssue + '''');
            Open;
            Insert;
            FieldByName('ContactID').AsInteger    := iContactID;
            FieldByName('Issue').AsString         := sIssue;
            FieldByName('Address2').AsString      := gvEMarketingRecipients.DataController.GetValue(iRecIndex, gvEMarketingRecipientsEmail.Index);
            FieldByName('ExportDate').AsString    := DateToStr(Now);
            FieldByName('ExportBy').AsString      := gasBinder.UserID;
            Post;
          end;  // with qrySearch2
        frmProgress.ProgressBar.StepBy(1);
        frmProgress.Refresh;
        end; //for
      end;  // with
      FreeAndNil(frmProgress);
    end;
    if  sSender = 'JOURNAL' then
    begin
      with tvJournal do
      begin
        //Update the datacontroller with the new date values.
        for J := 0 to tvJournal.DataController.FilteredRecordCount - 1 do
        begin
          iRecIndex   := DataController.FilteredRecordIndex[J];
          iContactID  := tvJournal.DataController.GetValue(iRecIndex, tvJournalID.Index);
          // update Marketing_Emarketing_History table with new contact info.
          with dmMarketing.qrySearch do
          begin
            Close;
            sql.Clear;
            SQL.Add('SELECT * FROM Marketing_Journal_History WHERE ContactID = ' + IntToStr(-1) + ' AND Issue =''' + sIssue + '''');
            Open;
            Insert;
            FieldByName('ContactID').AsInteger      := iContactID;
            FieldByName('Issue').AsString           := sIssue;
            FieldByName('Street_Num').AsString      := VARNULLTOSTRING(tvJournal.DataController.GetValue(iRecIndex, tvJournalCompany_Street_Number.Index));
            FieldByName('Street_Name').AsString     := VARNULLTOSTRING(tvJournal.DataController.GetValue(iRecIndex, tvJournalCompany_Street_Name.Index));
            FieldByName('SuitePOBox').AsString      := VARNULLTOSTRING(tvJournal.DataController.GetValue(iRecIndex, tvJournalCompany_Address2.Index));
            FieldByName('City').AsString            := VARNULLTOSTRING(tvJournal.DataController.GetValue(iRecIndex, tvJournalCompany_City.Index));
            FieldByName('State').AsString           := VARNULLTOSTRING(tvJournal.DataController.GetValue(iRecIndex, tvJournalCompany_State.Index));
            FieldByName('Zip').AsString             := VARNULLTOSTRING(tvJournal.DataController.GetValue(iRecIndex, tvJournalCompany_Zip.Index));
            FieldByName('ExportDate').AsString      := DateToStr(Now);
            FieldByName('ExportBy').AsString        := gasBinder.UserID;
            Post;
          end;  // with qrySearch2
        frmProgress.ProgressBar.StepBy(1);
        frmProgress.Refresh;
        end; //for
      end;  // with
      FreeAndNil(frmProgress);
    end;
  end;
end;

function TfrmSendCampaign.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;
procedure TfrmSendCampaign.cbMailingListPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;

  if sSender = 'EMARKETING' then
  begin
    lvJournal.GridView := gvEMarketingRecipients;
    if cbMailingList.Text = 'Customers' then
    begin
      with dmMarketing.qryEMarketingRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Primary AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Email is not null AND Email <> '''' AND Unsubscribe_Primary is null AND CloseDate is null AND AcctStatus = ''Customer'' ');
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Alternate_Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Alternate AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Alternate_Email is not null AND Alternate_Email <> '''' AND Unsubscribe_Alternate is null AND Unsubscribe_Primary IS NULL AND CloseDate is null AND AcctStatus = ''Customer'' ');
        Open;
      end;
    end;
    if cbMailingList.Text = 'Prospects' then
    begin
      with dmMarketing.qryEMarketingRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Primary AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Email is not null AND Email <> '''' AND Unsubscribe_Primary is null AND CloseDate is null AND AcctStatus = ''Prospect'' AND AcctStatus NOT LIKE ''%CLOSED%''');
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Alternate_Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Alternate AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Alternate_Email is not null AND Alternate_Email <> '''' AND Unsubscribe_Alternate is null AND CloseDate is null AND AcctStatus = ''Prospect'' AND AcctStatus NOT LIKE ''%CLOSED%''');
        Open;
      end;
    end;
    if cbMailingList.Text = 'Trade Partners' then
    begin
      with dmMarketing.qryEMarketingRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Primary AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Email is not null AND Email <> '''' AND Unsubscribe_Primary is null AND CloseDate is null AND Contact_Type = ''Trade Partner'' AND AcctStatus NOT LIKE ''%CLOSED%''');
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Alternate_Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Alternate AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Alternate_Email is not null AND Alternate_Email <> '''' AND Unsubscribe_Alternate is null AND CloseDate is null AND Contact_Type = ''Trade Partner'' AND AcctStatus NOT LIKE ''%CLOSED%''');
        Open;
      end;
    end;
    if cbMailingList.Text = 'Designers' then
    begin
      with dmMarketing.qryEMarketingRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Primary AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Email is not null AND Email <> '''' AND Unsubscribe_Primary is null AND CloseDate is null AND AcctStatus = ''Customer'' AND Customer_Type = ''Designer''');
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Alternate_Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Alternate AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Alternate_Email is not null AND Alternate_Email <> '''' AND Unsubscribe_Alternate is null AND CloseDate is null AND AcctStatus = ''Customer'' AND Customer_Type = ''Designer'' AND AcctStatus NOT LIKE ''%CLOSED%''');
        Open;
      end;
    end;
    if cbMailingList.Text = 'Architects' then
    begin
      with dmMarketing.qryEMarketingRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Primary AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Email is not null AND Email <> '''' AND Unsubscribe_Primary is null AND CloseDate is null AND AcctStatus = ''Customer'' AND Customer_Type = ''Architect''');
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Alternate_Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Alternate AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Alternate_Email is not null AND Alternate_Email <> '''' AND Unsubscribe_Alternate is null AND CloseDate is null AND AcctStatus = ''Customer'' AND Customer_Type = ''Architect'' AND AcctStatus NOT LIKE ''%CLOSED%''');
        Open;
      end;
    end;
    if cbMailingList.Text = 'All Contacts' then
    begin
      with dmMarketing.qryEMarketingRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Primary AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Email is not null AND Email <> '''' AND Unsubscribe_Primary is null AND CloseDate is null AND AcctStatus = ''Customer'' ');
        sql.Add(' AND ((AcctStatus = ''Customer'') OR (AcctStatus = ''Trade Partner'') OR (AcctStatus = ''Prospect'')) ');
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, Company_Name, First_Name, Last_Name, Title, Alternate_Email as Email, Contact_Type, Sales_Person, ');
        sql.Add('Unsubscribe_Alternate AS UNSUBSCRIBE, Trade, AcctStatus ');
        sql.Add('FROM ContactsView ');
        sql.Add('WHERE Alternate_Email is not null AND Alternate_Email <> '''' AND Unsubscribe_Alternate is null AND CloseDate is null AND ((AcctStatus = ''Customer'') OR (AcctStatus = ''Trade Partner'') OR (AcctStatus = ''Prospect'')) ');
        Open;
      end;
    end;
  gvEMarketingRecipients.DataController.Filter.Clear;
  end;


 //Journal Tab
  if sSender = 'JOURNAL' then
  begin
    lvJournal.GridView := tvJournal;

    if cbMailingList.Text = 'Customers - Active' then
    begin
      with dmMarketing.qryJournalRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Company_Street_Number, Company_Street_Name AS Company_Street_Name, Company_Address2 AS Company_Address2, ');
        sql.Add('Company_City AS Company_City, Company_State AS Company_State, Company_Zip AS Company_Zip, AcctStatus ');
        sql.Add('FROM ContactsView WHERE ((AcctStatus LIKE ''Customer'') AND Contact_Type = ''Contractor'' AND (Company_City IS NOT NULL) AND (Company_Primary_Address = ''True'') AND (CloseDate is null)) ');
        sql.Add('AND AcctStage IN(''Active'', ''New'', ''Sold'', ''Qualified'')') ;
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Alt_Street_Number AS Company_Street_Number, Alt_Street_Name AS Company_Street_Name, ');
        sql.Add('Alt_Address2 AS Company_Address2, Alt_City AS Company_City, Alt_State AS Company_State, Alt_Zip AS Company_Zip, AcctStatus ');
        sql.Add('FROM ContactsView AS ContactsView_1 WHERE ((AcctStatus LIKE ''Customer'') AND Contact_Type = ''Contractor'' AND (Alt_City IS NOT NULL) AND (Contact_Primary_Address = ''True'') AND (CloseDate is null)) ');
        sql.Add('AND AcctStage IN(''Active'', ''Sold'', ''Qualified'')') ;
        sql.Add('ORDER BY Last_Name');
        Open;
      end;
    end;

    if cbMailingList.Text = 'Customers - New' then
    begin
      with dmMarketing.qryJournalRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Company_Street_Number, Company_Street_Name AS Company_Street_Name, Company_Address2 AS Company_Address2, ');
        sql.Add('Company_City AS Company_City, Company_State AS Company_State, Company_Zip AS Company_Zip, AcctStatus ');
        sql.Add('FROM ContactsView WHERE ((AcctStatus LIKE ''Customer'') AND Contact_Type = ''Contractor'' AND (Company_City IS NOT NULL) AND (Company_Primary_Address = ''True'') AND (CloseDate is null)) ');
        sql.Add('AND AcctStage IN(''Active'', ''New'', ''Sold'', ''Qualified'')') ;
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Alt_Street_Number AS Company_Street_Number, Alt_Street_Name AS Company_Street_Name, ');
        sql.Add('Alt_Address2 AS Company_Address2, Alt_City AS Company_City, Alt_State AS Company_State, Alt_Zip AS Company_Zip, AcctStatus ');
        sql.Add('FROM ContactsView AS ContactsView_1 WHERE ((AcctStatus LIKE ''Customer'') AND Contact_Type = ''Contractor'' AND (Alt_City IS NOT NULL) AND (Contact_Primary_Address = ''True'') AND (CloseDate is null)) ');
        sql.Add('AND AcctStage IN(''New'', ''Sold'', ''Qualified'')') ;
        sql.Add('ORDER BY Last_Name');
        Open;
      end;
    end;


    if cbMailingList.Text = 'Trade Partners' then
    begin
      with dmMarketing.qryJournalRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Company_Street_Number AS Company_Street_Number, Company_Street_Name AS Company_Street_Name, ');
        sql.Add('Company_Address2 AS Company_Address2, Company_City AS Company_City, Company_State AS Company_State, Company_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView WHERE (AcctStatus = ''Trade Partner'') AND (Company_City IS NOT NULL) AND (CloseDate is null) AND (Company_Primary_Address = ''True'')   ');
        sql.Add('AND AcctStage IN(''Active'', ''New'', ''Sold'', ''Qualified'')') ;
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Alt_Street_Number AS Company_Street_Number, Alt_Street_Name AS Company_Street_Name, ');
        sql.Add('Alt_Address2 AS Company_Address2, Alt_City AS Company_City, Alt_State AS Company_State, Alt_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView AS ContactsView1 WHERE (AcctStatus = ''Trade Partner'') AND (Alt_City IS NOT NULL) AND (CloseDate is null) AND (Contact_Primary_Address = ''True'') ');
        sql.Add('AND AcctStage IN(''Active'', ''New'', ''Sold'', ''Qualified'')') ;
        Open;
      end;
    end;

    if cbMailingList.Text = 'Architect' then
    begin
      with dmMarketing.qryJournalRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Company_Street_Number AS Company_Street_Number, Company_Street_Name AS Company_Street_Name, ');
        sql.Add('Company_Address2 AS Company_Address2, Company_City AS Company_City, Company_State AS Company_State, Company_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView WHERE (AcctStatus = ''Architect'') AND (Company_City IS NOT NULL) AND (CloseDate is null) AND (Company_Primary_Address = ''True'')   ');
        sql.Add('AND AcctStage IN(''Active'', ''New'', ''Sold'', ''Qualified'')') ;
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Alt_Street_Number AS Company_Street_Number, Alt_Street_Name AS Company_Street_Name, ');
        sql.Add('Alt_Address2 AS Company_Address2, Alt_City AS Company_City, Alt_State AS Company_State, Alt_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView AS ContactsView1 WHERE (AcctStatus = ''Architect'') AND (Alt_City IS NOT NULL) AND (CloseDate is null) AND (Contact_Primary_Address = ''True'') ');
        sql.Add('AND AcctStage IN(''Active'', ''New'', ''Sold'', ''Qualified'')') ;
        Open;
      end;
    end;


    if cbMailingList.Text = 'Designer' then
    begin
      with dmMarketing.qryJournalRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Company_Street_Number AS Company_Street_Number, Company_Street_Name AS Company_Street_Name, ');
        sql.Add('Company_Address2 AS Company_Address2, Company_City AS Company_City, Company_State AS Company_State, Company_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView WHERE (AcctStatus = ''Designer'') AND (Company_City IS NOT NULL) AND (CloseDate is null) AND (Company_Primary_Address = ''True'')   ');
        sql.Add('AND AcctStage IN(''Active'', ''New'', ''Sold'', ''Qualified'')') ;
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Alt_Street_Number AS Company_Street_Number, Alt_Street_Name AS Company_Street_Name, ');
        sql.Add('Alt_Address2 AS Company_Address2, Alt_City AS Company_City, Alt_State AS Company_State, Alt_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView AS ContactsView1 WHERE (AcctStatus = ''Designer'') AND (Alt_City IS NOT NULL) AND (CloseDate is null) AND (Contact_Primary_Address = ''True'') ');
        sql.Add('AND AcctStage IN(''Active'', ''New'', ''Sold'', ''Qualified'')') ;
        Open;
      end;
    end;


    if cbMailingList.Text = 'Prospects - Qualified' then
    begin
      with dmMarketing.qryJournalRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Company_Street_Number AS Company_Street_Number, Company_Street_Name AS Company_Street_Name, ');
        sql.Add('Company_Address2 AS Company_Address2, Company_City AS Company_City, Company_State AS Company_State, Company_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView WHERE (AcctStatus = ''Prospect'') AND (Contact_Type = ''Contractor'') AND (Company_City IS NOT NULL) AND (CloseDate is null) AND (Company_Primary_Address = ''True'')  ');
        sql.Add('AND AcctStage IN(''Qualified'')') ;
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Alt_Street_Number AS Company_Street_Number, Alt_Street_Name AS Company_Street_Name, ');
        sql.Add('Alt_Address2 AS Company_Address2, Alt_City AS Company_City, Alt_State AS Company_State, Alt_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView AS ContactsView1 WHERE (AcctStatus = ''Prospect'') AND (Contact_Type = ''Contractor'') AND (Alt_City IS NOT NULL) AND (CloseDate is null) AND (Contact_Primary_Address = ''True'')  ');
        sql.Add('AND AcctStage IN(''Qualified'')') ;
        Open;
      end;
    end;

    if cbMailingList.Text = 'Prospects - Qualifying' then
    begin
      with dmMarketing.qryJournalRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Company_Street_Number AS Company_Street_Number, Company_Street_Name AS Company_Street_Name, ');
        sql.Add('Company_Address2 AS Company_Address2, Company_City AS Company_City, Company_State AS Company_State, Company_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView WHERE (AcctStatus = ''Prospect'') AND (Contact_Type = ''Contractor'') AND (Company_City IS NOT NULL) AND (CloseDate is null) AND (Company_Primary_Address = ''True'')  ');
        sql.Add('AND AcctStage IN(''Qualifying'')') ;
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Alt_Street_Number AS Company_Street_Number, Alt_Street_Name AS Company_Street_Name, ');
        sql.Add('Alt_Address2 AS Company_Address2, Alt_City AS Company_City, Alt_State AS Company_State, Alt_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView AS ContactsView1 WHERE (AcctStatus = ''Prospect'') AND (Contact_Type = ''Contractor'') AND (Alt_City IS NOT NULL) AND (CloseDate is null) AND (Contact_Primary_Address = ''True'')  ');
        sql.Add('AND AcctStage IN(''Qualifying'')') ;
        Open;
      end;
    end;

    if cbMailingList.Text = 'Prospects - Bid' then
    begin
      with dmMarketing.qryJournalRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Company_Street_Number AS Company_Street_Number, Company_Street_Name AS Company_Street_Name, ');
        sql.Add('Company_Address2 AS Company_Address2, Company_City AS Company_City, Company_State AS Company_State, Company_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView WHERE (AcctStatus = ''Prospect'') AND  Contact_Type = ''Contractor'' AND (Company_City IS NOT NULL) AND (CloseDate is null) AND (Company_Primary_Address = ''True'') ');
        sql.Add('AND AcctStage IN(''Bid'')') ;
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Alt_Street_Number AS Company_Street_Number, Alt_Street_Name AS Company_Street_Name, ');
        sql.Add('Alt_Address2 AS Company_Address2, Alt_City AS Company_City, Alt_State AS Company_State, Alt_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView AS ContactsView1 WHERE (AcctStatus = ''Prospect'') AND  Contact_Type = ''Contractor'' AND (Alt_City IS NOT NULL) AND (CloseDate is null) AND (Contact_Primary_Address = ''True'') ');
        sql.Add('AND AcctStage IN(''Bid'')') ;
        Open;
      end;
    end;

    if cbMailingList.Text = 'Prospects - Sold' then
    begin
      with dmMarketing.qryJournalRecipients do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Company_Street_Number AS Company_Street_Number, Company_Street_Name AS Company_Street_Name, ');
        sql.Add('Company_Address2 AS Company_Address2, Company_City AS Company_City, Company_State AS Company_State, Company_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView WHERE (AcctStatus = ''Prospect'') AND  Contact_Type = ''Contractor'' AND (Company_City IS NOT NULL) AND (CloseDate is null) AND (Company_Primary_Address = ''True'') ');
        sql.Add('AND AcctStage IN(''Sold'')') ;
        sql.Add('UNION ALL');
        sql.Add('SELECT ID, AcctStatus, AcctStage, Company_Name, First_Name, Last_Name, Sales_Person, Alt_Street_Number AS Company_Street_Number, Alt_Street_Name AS Company_Street_Name, ');
        sql.Add('Alt_Address2 AS Company_Address2, Alt_City AS Company_City, Alt_State AS Company_State, Alt_Zip AS Company_Zip ');
        sql.Add('FROM ContactsView AS ContactsView1 WHERE (AcctStatus = ''Prospect'') AND  Contact_Type = ''Contractor'' AND (Alt_City IS NOT NULL) AND (CloseDate is null) AND (Contact_Primary_Address = ''True'') ');
        sql.Add('AND AcctStage IN(''Sold'')') ;
        Open;
      end;
    end;

    tvJournal.DataController.Filter.Clear;
  end;
end;

procedure TfrmSendCampaign.FormCreate(Sender: TObject);
begin
  FormRev := '1.0f';
  inherited;
end;

procedure TfrmSendCampaign.FormShow(Sender: TObject);
begin
  inherited;

  Toolbar1.SetFocus;
  cbIssues.Clear;
  cbMailingList.Clear;

  dmMarketing.qryEMarketingRecipients.Close;

  dmMarketing.qryJournalRecipients.Close;

  if sSender = 'EMARKETING' then
  begin
    with dmMarketing.qryIssue do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT Issue_Name FROM Marketing_EMarketing where Stage = ''4 - Update Constant Contact''');
      Open;
    end;
    with cbMailingList.Properties.Items do
    begin
      Clear;
      Add('Customers');
      Add('Prospects');
      Add('Trade Partners');
      Add('Designers');
      Add('Architects');
      Add('All Contacts');
    end;
  end;

  if sSender = 'JOURNAL' then
  begin
    with dmMarketing.qryIssue do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT Issue_Name FROM Marketing_Journal where Stage = ''3 - Labels''');
      Open;
    end;

    with cbMailingList.Properties.Items do
    begin
      Clear;
      Add('Customers - Active');
      Add('Customers - New');
      Add('Prospects - Qualified');
      Add('Prospects - Qualifying');
      Add('Prospects - Bid');
      Add('Prospects - Sold');
      Add('Architect');
      Add('Designer');
      Add('Trade Partners');
     end;
  end;
end;

end.
