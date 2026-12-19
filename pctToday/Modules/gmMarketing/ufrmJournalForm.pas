unit ufrmJournalForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, StdCtrls,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, cxMaskEdit, cxDropDownEdit,
  cxCalendar, DateUtils, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  System.UITypes, Vcl.AppEvnts, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList;

type
  TfrmJournalForm = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    Panel1: TPanel;
    edIssueName: TcxDBTextEdit;
    lblIssueName: TLabel;
    JvCaptionPanel3: TJvCaptionPanel;
    JvCaptionPanel4: TJvCaptionPanel;
    lblCollect_Photo: TLabel;
    edDesignMeeting: TcxDBDateEdit;
    edPlannedDesignMeeting: TcxDBDateEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edTestimonials: TcxDBDateEdit;
    edPlannedTestimonials: TcxDBDateEdit;
    edActualRoughDraft: TcxDBDateEdit;
    edPlannedRoughDraft: TcxDBDateEdit;
    edPhotoShoots: TcxDBDateEdit;
    edPlannedPhotoShoots: TcxDBDateEdit;
    edFeatured_Projects: TcxDBDateEdit;
    edPlannedFeaturedProjects: TcxDBDateEdit;
    edWhatsNew: TcxDBDateEdit;
    edPlannedWhatsNew: TcxDBDateEdit;
    edDraft_Articles: TcxDBDateEdit;
    edPlannedDraftArticles: TcxDBDateEdit;
    Label9: TLabel;
    edFinal_Revisions: TcxDBDateEdit;
    edPlannedFinalRevisions: TcxDBDateEdit;
    Label10: TLabel;
    edApprove_Final_Draft: TcxDBDateEdit;
    edPlannedApproveFinal: TcxDBDateEdit;
    Label11: TLabel;
    edActualFinalSent: TcxDBDateEdit;
    edPlannedFinalSent: TcxDBDateEdit;
    lblActual: TLabel;
    lblPlanned: TLabel;
    Label16: TLabel;
    edProspect_Qualifying_Bid: TcxDBDateEdit;
    edPlannedLabelProspectQ: TcxDBDateEdit;
    edPlannedLabelProspectB: TcxDBDateEdit;
    edProspect_Bid: TcxDBDateEdit;
    Label17: TLabel;
    Label18: TLabel;
    edActualLabelRemProspect: TcxDBDateEdit;
    edPlannedLabelRemProspect: TcxDBDateEdit;
    Label19: TLabel;
    edCustomerActive: TcxDBDateEdit;
    edPlannedLabelCustomer: TcxDBDateEdit;
    edPlannedLabelRemCustomer: TcxDBDateEdit;
    edRemainder_Customer: TcxDBDateEdit;
    Label20: TLabel;
    JvCaptionPanel2: TJvCaptionPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    edRemainder_Customer2: TcxDBDateEdit;
    edPlannedMailRemCustomer: TcxDBDateEdit;
    edPlannedProspect: TcxDBDateEdit;
    edRemainder_Prospect2: TcxDBDateEdit;
    edActualMailRemProspect: TcxDBDateEdit;
    edPlannedRemProspect: TcxDBDateEdit;
    edReceived_in_Office: TcxDBDateEdit;
    edPlannedMailReceived: TcxDBDateEdit;
    edPlannedMailCustomer: TcxDBDateEdit;
    edCustomerActive2: TcxDBDateEdit;
    Label15: TLabel;
    edMailingCompleted: TcxDBDateEdit;
    btnCampaign: TToolButton;
    ToolButton4: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datJournal: TADODataSet;
    dsJournal: TDataSource;
    procedure edDesignMeetingExit(Sender: TObject);
    procedure edTestimonialsExit(Sender: TObject);
    procedure edFeatured_ProjectsExit(Sender: TObject);
    procedure edWhatsNewExit(Sender: TObject);
    procedure edDraft_ArticlesExit(Sender: TObject);
    procedure edPhotoShootsExit(Sender: TObject);
    procedure edActualRoughDraftExit(Sender: TObject);
    procedure edFinal_RevisionsExit(Sender: TObject);
    procedure edApprove_Final_DraftExit(Sender: TObject);
    procedure edCustomerActiveExit(Sender: TObject);
    procedure edRemainder_CustomerExit(Sender: TObject);
    procedure edProspect_Qualifying_BidExit(Sender: TObject);
    procedure edProspect_BidExit(Sender: TObject);
    procedure edReceived_in_OfficeExit(Sender: TObject);
    procedure edCustomerActive2Exit(Sender: TObject);
    procedure edRemainder_Customer2Exit(Sender: TObject);
    procedure edRemainder_Prospect2Exit(Sender: TObject);
    procedure edActualMailRemProspectExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCampaignClick(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datJournalNewRecord(DataSet: TDataSet);
    procedure datJournalBeforePost(DataSet: TDataSet);
    procedure edActualFinalSentExit(Sender: TObject);

  private
    { Private declarations }
    FIssueID: integer;
    FAction: String;
    FUserID: String;
    procedure LockDownFields;
    procedure SetIssueID(const Value: integer);
    procedure SetAction(const Value: String);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property IssueID: integer read FIssueID write SetIssueID;
    property Action: String read FAction write SetAction;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmJournalForm: TfrmJournalForm;

implementation

uses udmMarketing, uGasbinder, ufrmCancelJournal;

{$R *.dfm}

procedure TfrmJournalForm.acCancelExecute(Sender: TObject);
begin
  datJournal.Cancel;
end;

procedure TfrmJournalForm.acSaveExecute(Sender: TObject);
begin
  if datJournal.State in [dsEdit, dsInsert] then datJournal.Post;
end;

procedure TfrmJournalForm.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datJournal.Active and (datJournal.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJournalForm.btnCampaignClick(Sender: TObject);
var
  frmCancelJournal: TfrmCancelJournal;
begin
  Screen.Cursor := crSQLWait;
  frmCancelJournal := TfrmCancelJournal.Create(Self);
  try
    frmCancelJournal.IssueID := FIssueID;
    frmCancelJournal.ShowModal;
  finally
    frmCancelJournal.Release;
  end;
end;

procedure TfrmJournalForm.datJournalBeforePost(DataSet: TDataSet);
begin
  if Length(Dataset.FieldByName('Issue_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter an Issue Name.', mtError, [mbOK], 0);
    edIssueName.SetFocus;
    Abort;
  end;

  if not(DataSet.FieldByName('Actual_FinalSent').IsNull) then
  begin
    if DataSet.FieldByName('Actual_ApproveFinal').IsNull then
    begin
      MessageDlg('Please enter a Approve Final Draft Date', mtError, [mbOk], 0);
      edApprove_Final_Draft.SetFocus;
      Abort;
    end;

    if DataSet.FieldByName('Actual_FinalSent').AsDateTime < (Today - 7) then
    begin
      MessageDlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
      edActualFinalSent.SetFocus;
      Abort;
    end;
  end;

  if DataSet.FieldByName('Planned_MailingComplete').IsNull then
  begin
    MessageDlg('Please enter a Mailing Completed Date.', mtError, [mbOK], 0);
    edMailingCompleted.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('Planned_MailingComplete').IsNull then exit;

  DataSet.FieldByName('Planned_DesignMeeting').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 91;

  DataSet.FieldByName('Planned_Testimonials').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 56;

  DataSet.FieldByName('Planned_FeaturedProjects').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 56;

  DataSet.FieldByName('Planned_WhatsNew').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 56;

  DataSet.FieldByName('Planned_DraftArticles').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 56;

  DataSet.FieldByName('Planned_PhotoShoots').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 56;

  DataSet.FieldByName('Planned_RoughDraft').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 56;

  DataSet.FieldByName('Planned_FinalRevisions').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 42;

  DataSet.FieldByName('Planned_ApproveFinal').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 42;

  DataSet.FieldByName('Planned_FinalSent').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 42;

  DataSet.FieldByName('Planned_LabelCustomers').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 35;

  DataSet.FieldByName('Planned_LabelRemainderCustomers').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 35;

  DataSet.FieldByName('Planned_LabelProspectsQualifying').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 35;

  DataSet.FieldByName('Planned_LabelProspectsBid').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 35;

  DataSet.FieldByName('Planned_LabelRemainderProspects').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 35;

  DataSet.FieldByName('Planned_MailReceived').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 28;

  DataSet.FieldByName('Planned_MailCustomers').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 21;

  DataSet.FieldByName('Planned_MailRemainderCustomers').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 14;

  DataSet.FieldByName('Planned_MailProspects').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime - 7;

  DataSet.FieldByName('Planned_MailRemainderProspects').AsDateTime :=
    DataSet.FieldByName('Planned_MailingComplete').AsDateTime;

  if not(DataSet.FieldByName('Actual_Testimonials').IsNull) then
  begin
    DataSet.FieldByName('Stage1CompleteDate').AsDateTime := DataSet.FieldByName('Actual_Testimonials').AsDateTime;
    DataSet.FieldByName('Stage1CompleteBy').AsString := FUserID;
  end;

  if not(DataSet.FieldByName('Actual_FinalSent').IsNull) then
  begin
    DataSet.FieldByName('Stage2CompleteDate').AsDateTime := DataSet.FieldByName('Actual_FinalSent').AsDateTime;
    DataSet.FieldByName('Stage2CompleteBy').AsString := FUserID;
  end;

  if not(DataSet.FieldByName('Actual_LabelRemainderProspects').IsNull) then
  begin
    DataSet.FieldByName('Stage3CompleteDate').AsDateTime := DataSet.FieldByName('Actual_LabelRemainderProspects').AsDateTime;
    DataSet.FieldByName('Stage3CompleteBy').AsString := FUserID;
  end;

  if not(DataSet.FieldByName('Actual_MailRemainderProspects').IsNull) then
  begin
    DataSet.FieldByName('Stage4CompleteDate').AsDateTime := DataSet.FieldByName('Actual_MailRemainderProspects').AsDateTime;
    DataSet.FieldByName('Stage4CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmJournalForm.datJournalNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
end;

procedure TfrmJournalForm.edActualFinalSentExit(Sender: TObject);
begin
  if edActualFinalSent.Text <> '' then
  begin
    if edApprove_Final_Draft.Text = '' then
    begin
      datJournal.Edit;
      datJournal.FieldByName('Actual_FinalSent').Clear;
      MessageDlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edActualFinalSent.Text <> '' then
  begin
    if datJournal.FieldValues['Actual_FinalSent'] < (Today - 7) then
    begin
      datJournal.Edit;
      datJournal.FieldByName('Actual_FinalSent').Clear;
      messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
      edActualFinalSent.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edActualMailRemProspectExit(Sender: TObject);
begin
  if edActualMailRemProspect.Text <> '' then begin
    if edRemainder_Prospect2.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_MailRemainderProspects').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edActualMailRemProspect.Text <> '' then begin
    if datJournal.FieldValues['Actual_MailRemainderProspects'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_MailRemainderProspects').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edActualMailRemProspect.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edActualRoughDraftExit(Sender: TObject);
begin
  if edActualRoughDraft.Text <> '' then begin
    if edPhotoShoots.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_RoughDraft').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edActualRoughDraft.Text <> '' then begin
    if  datJournal.FieldValues['Actual_RoughDraft'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_RoughDraft').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edActualRoughDraft.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edDesignMeetingExit(Sender: TObject);
begin
  if edDesignMeeting.Text <> '' then begin
    if  datJournal.FieldValues['Actual_DesignMeeting'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_DesignMeeting').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edDesignMeeting.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edApprove_Final_DraftExit(Sender: TObject);
begin
  if edApprove_Final_Draft.Text <> '' then begin
    if edFinal_Revisions.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_ApproveFinal').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edApprove_Final_Draft.Text <> '' then begin
    if  datJournal.FieldValues['Actual_ApproveFinal'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_ApproveFinal').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edApprove_Final_Draft.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edCustomerActive2Exit(Sender: TObject);
begin
  if edCustomerActive2.Text <> '' then begin
    if edReceived_in_Office.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_MailCustomers').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edCustomerActive2.Text <> '' then begin
    if  datJournal.FieldValues['Actual_MailCustomers'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_MailCustomers').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edCustomerActive2.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edCustomerActiveExit(Sender: TObject);
begin
  if edCustomerActive.Text <> '' then begin
    if edActualFinalSent.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_LabelCustomers').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edCustomerActive.Text <> '' then begin
    if  datJournal.FieldValues['Actual_LabelCustomers'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_LabelCustomers').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edCustomerActive.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edDraft_ArticlesExit(Sender: TObject);
begin
  if edDraft_Articles.Text <> '' then begin
    if edWhatsNew.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_DraftArticles').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edDraft_Articles.Text <> '' then begin
    if  datJournal.FieldValues['Actual_DraftArticles'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_DraftArticles').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edDraft_Articles.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edFeatured_ProjectsExit(Sender: TObject);
begin
  if edFeatured_Projects.Text <> '' then begin
    if edTestimonials.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_FeaturedProjects').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edFeatured_Projects.Text <> '' then begin
    if  datJournal.FieldValues['Actual_FeaturedProjects'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_FeaturedProjects').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edFeatured_Projects.SetFocus
    end;
    end;
end;

procedure TfrmJournalForm.edFinal_RevisionsExit(Sender: TObject);
begin
  if edFinal_Revisions.Text <> '' then begin
    if edActualRoughDraft.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_FinalRevisions').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edFinal_Revisions.Text <> '' then begin
    if  datJournal.FieldValues['Actual_FinalRevisions'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_FinalRevisions').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edFinal_Revisions.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edPhotoShootsExit(Sender: TObject);
begin
  if edPhotoShoots.Text <> '' then begin
    if edDraft_Articles.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_PhotoShoots').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edPhotoShoots.Text <> '' then begin
    if  datJournal.FieldValues['Actual_PhotoShoots'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_PhotoShoots').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edPhotoShoots.SetFocus
    end;
    end;
end;

procedure TfrmJournalForm.edProspect_BidExit(Sender: TObject);
begin
  if edProspect_Bid.Text <> '' then begin
    if edProspect_Qualifying_Bid.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_LabelProspectsBid').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edProspect_Bid.Text <> '' then begin
    if  datJournal.FieldValues['Actual_LabelProspectsBid'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_LabelProspectsBid').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edProspect_Bid.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edProspect_Qualifying_BidExit(Sender: TObject);
begin
  if edProspect_Qualifying_Bid.Text <> '' then begin
    if edRemainder_Customer.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_LabelProspectsQualifying').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edProspect_Qualifying_Bid.Text <> '' then begin
    if  datJournal.FieldValues['Actual_LabelProspectsQualifying'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_LabelProspectsQualifying').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edProspect_Qualifying_Bid.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edReceived_in_OfficeExit(Sender: TObject);
begin
  if edReceived_in_Office.Text <> '' then begin
    if edActualLabelRemProspect.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_MailReceived').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edReceived_in_Office.Text <> '' then begin
    if  datJournal.FieldValues['Actual_MailReceived'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_MailReceived').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edReceived_in_Office.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edRemainder_Customer2Exit(Sender: TObject);
begin
  if edRemainder_Customer2.Text <> '' then begin
    if edCustomerActive2.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_MailRemainderCustomers').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edRemainder_Customer2.Text <> '' then begin
    if  datJournal.FieldValues['Actual_MailRemainderCustomers'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_MailRemainderCustomers').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edRemainder_Customer2.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edRemainder_CustomerExit(Sender: TObject);
begin
  if edRemainder_Customer.Text <> '' then begin
    if edCustomerActive.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_LabelRemainderCustomers').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edRemainder_Customer.Text <> '' then begin
    if  datJournal.FieldValues['Actual_LabelRemainderCustomers'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_LabelRemainderCustomers').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edRemainder_Customer.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edRemainder_Prospect2Exit(Sender: TObject);
begin
  if edRemainder_Prospect2.Text <> '' then begin
    if edRemainder_Customer2.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_MailProspects').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edRemainder_Prospect2.Text <> '' then begin
    if  datJournal.FieldValues['Actual_MailProspects'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_MailProspects').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
     edRemainder_Prospect2.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edTestimonialsExit(Sender: TObject);
begin
  if edTestimonials.Text <> '' then begin
    if edDesignMeeting.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_Testimonials').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edTestimonials.Text <> '' then begin
    if  datJournal.FieldValues['Actual_Testimonials'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_Testimonials').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edTestimonials.SetFocus
    end;
  end;
end;

procedure TfrmJournalForm.edWhatsNewExit(Sender: TObject);
begin
  if edWhatsNew.Text <> '' then begin
    if edFeatured_Projects.Text = '' then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_WhatsNew').Clear;
        messagedlg('Please complete previous step', mtError, [mbOk], 0);
    end;
  end;
  if edWhatsNew.Text <> '' then begin
    if  datJournal.FieldValues['Actual_WhatsNew'] < (Today - 7) then begin
        datJournal.Edit;
        datJournal.FieldByName('Actual_WhatsNew').Clear;
        messagedlg('Please enter a date no earlier than 7 days ago.', mtError, [mbOK], 0);
    edWhatsNew.SetFocus
    end;
    end;
end;


procedure TfrmJournalForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datJournal.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datJournal.Post
    else
      datJournal.Cancel;
  end;
end;

procedure TfrmJournalForm.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  datJournal.Close;
  datJournal.Parameters.ParamByName('ID').Value := FIssueID;
  datJournal.Open;

  LockDownFields;
end;

procedure TfrmJournalForm.LockDownFields;
begin
  if edDesignMeeting.Text = '' then edDesignMeeting.Enabled := True else edDesignMeeting.Enabled := False;
  if edTestimonials.Text = '' then edTestimonials.Enabled := True else edTestimonials.Enabled := False;
  if edFeatured_Projects.Text = '' then edFeatured_Projects.Enabled := True else edFeatured_Projects.Enabled := False;
  if edWhatsNew.Text = '' then edWhatsNew.Enabled := True else edWhatsNew.Enabled := False;
  if edDraft_Articles.Text = '' then edDraft_Articles.Enabled := True else edDraft_Articles.Enabled := False;
  if edPhotoShoots.Text = '' then edPhotoShoots.Enabled := True else edPhotoShoots.Enabled := False;
  if edActualRoughDraft.Text = '' then edActualRoughDraft.Enabled := True else edActualRoughDraft.Enabled := False;
  if edFinal_Revisions.Text = '' then edFinal_Revisions.Enabled := True else edFinal_Revisions.Enabled := False;
  if edApprove_Final_Draft.Text = '' then edApprove_Final_Draft.Enabled := True else edApprove_Final_Draft.Enabled := False;
  if edActualFinalSent.Text = '' then edActualFinalSent.Enabled := True else edActualFinalSent.Enabled := False;
  if edCustomerActive.Text = '' then edCustomerActive.Enabled := True else edCustomerActive.Enabled := False;
  if edRemainder_Customer.Text = '' then edRemainder_Customer.Enabled := True else edRemainder_Customer.Enabled := False;
  if edProspect_Qualifying_Bid.Text = '' then edProspect_Qualifying_Bid.Enabled := True else edProspect_Qualifying_Bid.Enabled := False;
  if edProspect_Bid.Text = '' then edProspect_Bid.Enabled := True else edProspect_Bid.Enabled := False;
  if edActualLabelRemProspect.Text = '' then edActualLabelRemProspect.Enabled := True else edActualLabelRemProspect.Enabled := False;
  if edReceived_in_Office.Text = '' then edReceived_in_Office.Enabled := True else edReceived_in_Office.Enabled := False;
  if edCustomerActive2.Text = '' then edCustomerActive2.Enabled := True else edCustomerActive2.Enabled := False;
  if edRemainder_Customer2.Text = '' then edRemainder_Customer2.Enabled := True else edRemainder_Customer2.Enabled := False;
  if edRemainder_Prospect2.Text = '' then edRemainder_Prospect2.Enabled := True else edRemainder_Prospect2.Enabled := False;
  if edActualMailRemProspect.Text = '' then edActualMailRemProspect.Enabled := True else edActualMailRemProspect.Enabled := False;
  if edMailingCompleted.Text = '' then edMailingCompleted.Enabled := True else edMailingCompleted.Enabled := False;
end;

procedure TfrmJournalForm.SetAction(const Value: String);
begin
  FAction := Value;
end;

procedure TfrmJournalForm.SetIssueID(const Value: integer);
begin
  FIssueID := Value;
end;

procedure TfrmJournalForm.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
