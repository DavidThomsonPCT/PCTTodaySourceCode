unit ufrmMarketing;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxPC, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPScxCommon, cxTextEdit,
  cxCalendar, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxBarBuiltInMenu,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts,
  Data.Win.ADODB;

type
  TfrmMarketing = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    Grid1: TdxGridReportLink;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    SaveDialog1: TSaveDialog;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    PCTRefreshButton2: TPCTRefreshButton;
    PCTResetGrid2: TPCTResetGrid;
    ToolButton7: TToolButton;
    PCTPrint2: TPCTPrint;
    PCTPrintPreview2: TPCTPrintPreview;
    PCTPageSetup2: TPCTPageSetup;
    ToolButton9: TToolButton;
    PCTCollapseAll2: TPCTCollapseAll;
    PCTExpandAll2: TPCTExpandAll;
    ToolButton10: TToolButton;
    btnAddNewIssue: TToolButton;
    ToolButton16: TToolButton;
    btnSubscribers: TToolButton;
    ToolButton2: TToolButton;
    btnSendCampaign: TToolButton;
    ToolButton1: TToolButton;
    btnExport: TToolButton;
    ToolButton3: TToolButton;
    pnlMain: TPanel;
    cxTabControl1: TcxTabControl;
    grdMarketing: TcxGrid;
    tveMarketing: TcxGridDBTableView;
    tveMarketingID: TcxGridDBColumn;
    tveMarketingIssue_Name: TcxGridDBColumn;
    tveMarketingComplete_Photoshoot: TcxGridDBColumn;
    tveMarketingDue_Photoshoot: TcxGridDBColumn;
    tveMarketingComplete_Create_Graphics: TcxGridDBColumn;
    tveMarketingDue_Create_Graphics: TcxGridDBColumn;
    tveMarketingComplete_Update_Website: TcxGridDBColumn;
    tveMarketingDue_Update_Website: TcxGridDBColumn;
    tveMarketingComplete_Update_CC: TcxGridDBColumn;
    tveMarketingDue_Update_CC: TcxGridDBColumn;
    tveMarketingComplete_Send_Campaign: TcxGridDBColumn;
    tveMarketingDue_Send_Campaign: TcxGridDBColumn;
    tveMarketingStage: TcxGridDBColumn;
    tveMarketingLoggedInBy: TcxGridDBColumn;
    tveMarketingLoggedInDate: TcxGridDBColumn;
    tvMailings: TcxGridDBTableView;
    tvMailingsID: TcxGridDBColumn;
    tvMailingsIssue_Name: TcxGridDBColumn;
    tvMailingsStage: TcxGridDBColumn;
    tvMailingsLoggedInBy: TcxGridDBColumn;
    tvMailingsLoggedInDate: TcxGridDBColumn;
    tvMailingsActual_DesignMeeting: TcxGridDBColumn;
    tvMailingsPlanned_DesignMeeting: TcxGridDBColumn;
    tvMailingsActual_Testimonials: TcxGridDBColumn;
    tvMailingsPlanned_Testimonials: TcxGridDBColumn;
    tvMailingsActual_FeaturedProjects: TcxGridDBColumn;
    tvMailingsPlanned_FeaturedProjects: TcxGridDBColumn;
    tvMailingsActual_WhatsNew: TcxGridDBColumn;
    tvMailingsPlanned_WhatsNew: TcxGridDBColumn;
    tvMailingsActual_DraftArticles: TcxGridDBColumn;
    tvMailingsPlanned_DraftArticles: TcxGridDBColumn;
    tvMailingsActual_PhotoShoots: TcxGridDBColumn;
    tvMailingsPlanned_PhotoShoots: TcxGridDBColumn;
    tvMailingsActual_RoughDraft: TcxGridDBColumn;
    tvMailingsPlanned_RoughDraft: TcxGridDBColumn;
    tvMailingsActual_FinalRevisions: TcxGridDBColumn;
    tvMailingsPlanned_FinalRevisions: TcxGridDBColumn;
    tvMailingsActual_ApproveFinal: TcxGridDBColumn;
    tvMailingsPlanned_ApproveFinal: TcxGridDBColumn;
    tvMailingsActual_FinalSent: TcxGridDBColumn;
    tvMailingsPlanned_FinalSent: TcxGridDBColumn;
    tvMailingsActual_LabelCustomers: TcxGridDBColumn;
    tvMailingsPlanned_LabelCustomers: TcxGridDBColumn;
    tvMailingsActual_LabelRemainderCustomers: TcxGridDBColumn;
    tvMailingsPlanned_LabelRemainderCustomers: TcxGridDBColumn;
    tvMailingsActual_LabelProspectsQualifying: TcxGridDBColumn;
    tvMailingsPlanned_LabelProspectsQualifying: TcxGridDBColumn;
    tvMailingsActual_LabelProspectsBid: TcxGridDBColumn;
    tvMailingsPlanned_LabelProspectsBid: TcxGridDBColumn;
    tvMailingsActual_LabelRemainderProspects: TcxGridDBColumn;
    tvMailingsPlanned_LabelRemainderProspects: TcxGridDBColumn;
    tvMailingsActual_MailReceived: TcxGridDBColumn;
    tvMailingsPlanned_MailReceived: TcxGridDBColumn;
    tvMailingsActual_MailCustomers: TcxGridDBColumn;
    tvMailingsPlanned_MailCustomers: TcxGridDBColumn;
    tvMailingsActual_MailRemainderCustomers: TcxGridDBColumn;
    tvMailingsPlanned_MailRemainderCustomers: TcxGridDBColumn;
    tvMailingsActual_MailProspects: TcxGridDBColumn;
    tvMailingsPlanned_MailProspects: TcxGridDBColumn;
    tvMailingsActual_MailRemainderProspects: TcxGridDBColumn;
    tvMailingsPlanned_MailRemainderProspects: TcxGridDBColumn;
    tvMailingsPlanned_MailingComplete: TcxGridDBColumn;
    tvPackets: TcxGridDBTableView;
    tvPacketsID: TcxGridDBColumn;
    tvPacketsContact_Type: TcxGridDBColumn;
    tvPacketsLead_Number: TcxGridDBColumn;
    tvPacketsJob_Number: TcxGridDBColumn;
    tvPacketsCompany_Name: TcxGridDBColumn;
    tvPacketsAcctStatus: TcxGridDBColumn;
    tvPacketsStatusDetail: TcxGridDBColumn;
    tvPacketsSales_Person: TcxGridDBColumn;
    tvPacketsTitle: TcxGridDBColumn;
    tvPacketsFirst_Name: TcxGridDBColumn;
    tvPacketsLast_Name: TcxGridDBColumn;
    tvPacketsCompany_Street_Number: TcxGridDBColumn;
    tvPacketsCompany_Street_Name: TcxGridDBColumn;
    tvPacketsCompany_Address2: TcxGridDBColumn;
    tvPacketsCompany_City: TcxGridDBColumn;
    tvPacketsCompany_State: TcxGridDBColumn;
    tvPacketsCompany_Zip: TcxGridDBColumn;
    tvPacketsPhone: TcxGridDBColumn;
    tvPacketsPhone_ext: TcxGridDBColumn;
    tvPacketsCell: TcxGridDBColumn;
    tvPacketsFax: TcxGridDBColumn;
    tvPacketsEmail: TcxGridDBColumn;
    tvPacketsLogin_Date: TcxGridDBColumn;
    tvPacketsLogin_By: TcxGridDBColumn;
    tvPacketsLinkID: TcxGridDBColumn;
    tvPacketsLastSent: TcxGridDBColumn;
    tvPacketsLastSentBy: TcxGridDBColumn;
    lvMarketing: TcxGridLevel;
    qryeMarketing: TADODataSet;
    dseMarketing: TDataSource;
    qryMailings: TADODataSet;
    dsMailings: TDataSource;
    qryPackets: TADODataSet;
    dsPackets: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tveMarketingDblClick(Sender: TObject);
    procedure btnAddNewIssueClick(Sender: TObject);
    procedure btnSubscribersClick(Sender: TObject);
    procedure tveMarketingComplete_PhotoshootStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tveMarketingComplete_Create_GraphicsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tveMarketingComplete_Update_WebsiteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tveMarketingComplete_Update_CCStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tveMarketingComplete_Send_CampaignStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnSendCampaignClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvMailingsDblClick(Sender: TObject);
    procedure tvMailingsActual_DesignMeetingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_TestimonialsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_FeaturedProjectsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_WhatsNewStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_DraftArticlesStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_PhotoShootsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_RoughDraftStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_FinalRevisionsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_ApproveFinalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_FinalSentStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_LabelCustomersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_LabelRemainderCustomersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_LabelProspectsQualifyingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_LabelProspectsBidStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_LabelRemainderProspectsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_MailReceivedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_MailCustomersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_MailRemainderCustomersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_MailProspectsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMailingsActual_MailRemainderProspectsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPacketsDblClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sIssueID, sAction, sSender, sContactID, sContractor : String;
  end;

var
  frmMarketing: TfrmMarketing;

implementation

uses udmMarketing, ufrmEMarketingForm, ufrmSubscribers, ufrmSendCampaign,
     ufrmJournalForm, ufrmPacketsForm, ufrmAbout, cxGridExportLink ;

{$R *.dfm}

procedure TfrmMarketing.btnAddNewIssueClick(Sender: TObject);
var
  frmJournalForm: TfrmJournalForm;
begin
  inherited;

  //calling from eMarketing
  if lvMarketing.GridView = tveMarketing then
  begin
    try
      if frmEMarketingForm = nil then
        Application.CreateForm(TfrmEMarketingForm, frmEMarketingForm);

      frmEMarketingForm.IssueID := 0;
      frmEMarketingForm.Action := 'INSERT';
      frmEMarketingForm.ShowModal;
    finally
      PCTRefreshButton2.Click;
      PCTExpandAll2.Click;
      FreeAndNil(frmEMarketingForm);
    end;
  end; //eMarketing

  //calling from Journal
  if lvMarketing.GridView = tvMailings then
  begin
    frmJournalForm := TfrmJournalForm.Create(Self);
    try
      frmJournalForm.IssueID    := 0;
      frmJournalForm.Action     := 'INSERT';
      frmJournalForm.ShowModal;
    finally
      PCTRefreshButton2.Click;
      PCTExpandAll2.Click;
      frmJournalForm.Release;
    end;
  end; //eMarketing
end;

procedure TfrmMarketing.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdMarketing, False, True, True, 'xls');
  end;
end;

procedure TfrmMarketing.btnSendCampaignClick(Sender: TObject);
begin
  inherited;

  if lvMarketing.GridView = tveMarketing then
  begin
    if frmSendCampaign = nil then Application.CreateForm(TfrmSendCampaign, frmSendCampaign);
    frmSendCampaign.sSender := 'EMARKETING';
    frmSendCampaign.ShowModal;
  end;

  if lvMarketing.GridView = tvMailings then
  begin
    if frmSendCampaign = nil then Application.CreateForm(TfrmSendCampaign, frmSendCampaign);
    frmSendCampaign.sSender := 'JOURNAL';
    frmSendCampaign.ShowModal;
  end;
end;

procedure TfrmMarketing.btnSubscribersClick(Sender: TObject);
var
  frmSubscribers: TfrmSubscribers;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmSubscribers := TfrmSubscribers.Create(Self);
  try
    frmSubscribers.ShowModal;
  finally
    frmSubscribers.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMarketing.cxTabControl1Change(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  {$region 'e-Marketing'}
  if cxTabControl1.TabIndex = 0 then
  begin  //e-Marketing
    lvMarketing.GridView:= tveMarketing;
    qryeMarketing.Close;
    qryeMarketing.Open;
//    PCTExpandAll2.Click;
  end
  else
  {$endregion}

  {$region 'Mailings'}
  if cxTabControl1.TabIndex = 1 then
  begin  //Journal
    lvMarketing.GridView:= tvMailings;
    qryMailings.Close;
    qryMailings.Open;
  end
  else
  {$endregion}

  {$region 'Packets'}
  if cxTabControl1.TabIndex = 2 then
  begin
    lvMarketing.GridView := tvPackets;
    Toolbar1.Setfocus;
    qryPackets.Close;
    qryPackets.Open;
  end;
  {$endregion}
  Screen.Cursor := crDefault;
end;

procedure TfrmMarketing.FormCreate(Sender: TObject);
begin
  FormRev := '1.0e';
  inherited;
end;

procedure TfrmMarketing.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.Setfocus;
  cxTabControl1Change(Self);
end;

procedure TfrmMarketing.tveMarketingComplete_Create_GraphicsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tveMarketingComplete_Create_Graphics.Index] = NULL) and
       (ARecord.Values[tveMarketingDue_Create_Graphics.Index] <= Now))
    or
     ((ARecord.Values[tveMarketingComplete_Create_Graphics.Index] <> NULL) and
      ((ARecord.Values[tveMarketingComplete_Create_Graphics.Index]) > (ARecord.Values[tveMarketingDue_Create_Graphics.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tveMarketingComplete_PhotoshootStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tveMarketingComplete_Photoshoot.Index] = NULL) and
       (ARecord.Values[tveMarketingDue_Photoshoot.Index] <= Now))
  OR
    ((ARecord.Values[tveMarketingComplete_Photoshoot.Index] <> NULL) and
    ((ARecord.Values[tveMarketingComplete_Photoshoot.Index]) > (ARecord.Values[tveMarketingDue_Photoshoot.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tveMarketingComplete_Send_CampaignStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tveMarketingComplete_Send_Campaign.Index] = NULL) and
       (ARecord.Values[tveMarketingDue_Send_Campaign.Index] <= Now))
  OR
    ((ARecord.Values[tveMarketingComplete_Send_Campaign.Index] <> NULL) and
    ((ARecord.Values[tveMarketingComplete_Send_Campaign.Index]) > (ARecord.Values[tveMarketingDue_Send_Campaign.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tveMarketingComplete_Update_CCStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tveMarketingComplete_Update_CC.Index] = NULL) AND (ARecord.Values[tveMarketingDue_Update_CC.Index] <= Now))
  OR
    ((ARecord.Values[tveMarketingComplete_Update_CC.Index] <> NULL) AND
    ((ARecord.Values[tveMarketingComplete_Update_CC.Index]) > (ARecord.Values[tveMarketingDue_Update_CC.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tveMarketingComplete_Update_WebsiteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tveMarketingComplete_Update_Website.Index] = NULL) AND (ARecord.Values[tveMarketingDue_Update_Website.Index] <= Now))
  OR
    ((ARecord.Values[tveMarketingComplete_Update_Website.Index] <> NULL) AND
    ((ARecord.Values[tveMarketingComplete_Update_Website.Index]) > (ARecord.Values[tveMarketingDue_Update_Website.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tveMarketingDblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  iRecordID   := tveMarketing.Controller.SelectedRecords[0].RecordIndex;
  try
    if frmEMarketingForm = nil then
      Application.CreateForm(TfrmEMarketingForm, frmEMarketingForm);

    frmEMarketingForm.IssueID := tveMarketing.DataController.GetValue(iRecordID, tveMarketingID.Index);
    frmEMarketingForm.ShowModal;
  finally
    PCTRefreshButton2.Click;
    PCTExpandAll2.Click;
    FreeAndNil(frmEMarketingForm);
  end;
end;

procedure TfrmMarketing.tvMailingsActual_ApproveFinalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_ApproveFinal.Index] = NULL) and
       (ARecord.Values[tvMailingsPlanned_ApproveFinal.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_ApproveFinal.Index] <> NULL) and
    ((ARecord.Values[tvMailingsActual_ApproveFinal.Index]) > (ARecord.Values[tvMailingsPlanned_ApproveFinal.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_DesignMeetingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_DesignMeeting.Index] = NULL) and
       (ARecord.Values[tvMailingsPlanned_DesignMeeting.Index] <= Now)) or
       ((ARecord.Values[tvMailingsActual_DesignMeeting.Index] <> NULL) and
        ((ARecord.Values[tvMailingsActual_DesignMeeting.Index]) >
          (ARecord.Values[tvMailingsPlanned_DesignMeeting.Index]))) then
    AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_DraftArticlesStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_DraftArticles.Index] = NULL) AND
       (ARecord.Values[tvMailingsPlanned_DraftArticles.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_DraftArticles.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_DraftArticles.Index]) > (ARecord.Values[tvMailingsPlanned_DraftArticles.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_FeaturedProjectsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_FeaturedProjects.Index] = NULL) AND
       (ARecord.Values[tvMailingsPlanned_FeaturedProjects.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_FeaturedProjects.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_FeaturedProjects.Index]) > (ARecord.Values[tvMailingsPlanned_FeaturedProjects.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_FinalRevisionsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_FinalRevisions.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_FinalRevisions.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_FinalRevisions.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_FinalRevisions.Index]) > (ARecord.Values[tvMailingsPlanned_FinalRevisions.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_FinalSentStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_FinalSent.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_FinalSent.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_FinalSent.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_FinalSent.Index]) > (ARecord.Values[tvMailingsPlanned_FinalSent.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_LabelCustomersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_LabelCustomers.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_LabelCustomers.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_LabelCustomers.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_LabelCustomers.Index]) > (ARecord.Values[tvMailingsPlanned_LabelCustomers.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_LabelProspectsBidStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
 if ((ARecord.Values[tvMailingsActual_LabelProspectsBid.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_LabelProspectsBid.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_LabelProspectsBid.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_LabelProspectsBid.Index]) > (ARecord.Values[tvMailingsPlanned_LabelProspectsBid.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_LabelProspectsQualifyingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
 if ((ARecord.Values[tvMailingsActual_LabelProspectsQualifying.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_LabelProspectsQualifying.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_LabelProspectsQualifying.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_LabelProspectsQualifying.Index]) > (ARecord.Values[tvMailingsPlanned_LabelProspectsQualifying.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_LabelRemainderCustomersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
 if ((ARecord.Values[tvMailingsActual_LabelRemainderCustomers.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_LabelRemainderCustomers.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_LabelRemainderCustomers.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_LabelRemainderCustomers.Index]) > (ARecord.Values[tvMailingsPlanned_LabelRemainderCustomers.Index])))
  then AStyle := cxStyle2;
end;
procedure TfrmMarketing.tvMailingsActual_LabelRemainderProspectsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
 if ((ARecord.Values[tvMailingsActual_LabelRemainderProspects.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_LabelRemainderProspects.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_LabelRemainderProspects.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_LabelRemainderProspects.Index]) > (ARecord.Values[tvMailingsPlanned_LabelRemainderProspects.Index])))
  then AStyle := cxStyle2;
end;
procedure TfrmMarketing.tvMailingsActual_MailCustomersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
 if ((ARecord.Values[tvMailingsActual_MailCustomers.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_MailCustomers.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_MailCustomers.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_MailCustomers.Index]) > (ARecord.Values[tvMailingsPlanned_MailCustomers.Index])))
  then AStyle := cxStyle2;
end;
procedure TfrmMarketing.tvMailingsActual_MailProspectsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
 if ((ARecord.Values[tvMailingsActual_MailProspects.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_MailProspects.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_MailProspects.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_MailProspects.Index]) > (ARecord.Values[tvMailingsPlanned_MailProspects.Index])))
  then AStyle := cxStyle2;
end;


procedure TfrmMarketing.tvMailingsActual_MailReceivedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
 if ((ARecord.Values[tvMailingsActual_MailReceived.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_MailReceived.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_MailReceived.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_MailReceived.Index]) > (ARecord.Values[tvMailingsPlanned_MailReceived.Index])))
  then AStyle := cxStyle2;
end;
procedure TfrmMarketing.tvMailingsActual_MailRemainderCustomersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
 if ((ARecord.Values[tvMailingsActual_MailRemainderCustomers.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_MailRemainderCustomers.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_MailRemainderCustomers.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_MailRemainderCustomers.Index]) > (ARecord.Values[tvMailingsPlanned_MailRemainderCustomers.Index])))
  then AStyle := cxStyle2;
end;
procedure TfrmMarketing.tvMailingsActual_MailRemainderProspectsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
 if ((ARecord.Values[tvMailingsActual_MailRemainderProspects.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_MailRemainderProspects.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_MailRemainderProspects.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_MailRemainderProspects.Index]) > (ARecord.Values[tvMailingsPlanned_MailRemainderProspects.Index])))
  then AStyle := cxStyle2;
end;



procedure TfrmMarketing.tvMailingsActual_PhotoShootsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_PhotoShoots.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_PhotoShoots.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_PhotoShoots.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_PhotoShoots.Index]) > (ARecord.Values[tvMailingsPlanned_PhotoShoots.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_RoughDraftStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_RoughDraft.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_RoughDraft.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_RoughDraft.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_RoughDraft.Index]) > (ARecord.Values[tvMailingsPlanned_RoughDraft.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsActual_TestimonialsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_Testimonials.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_Testimonials.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_Testimonials.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_Testimonials.Index]) > (ARecord.Values[tvMailingsPlanned_Testimonials.Index])))
  then AStyle := cxStyle2;
end;


procedure TfrmMarketing.tvMailingsActual_WhatsNewStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ((ARecord.Values[tvMailingsActual_WhatsNew.Index] = NULL) AND (ARecord.Values[tvMailingsPlanned_WhatsNew.Index] <= Now))
  OR
    ((ARecord.Values[tvMailingsActual_WhatsNew.Index] <> NULL) AND
    ((ARecord.Values[tvMailingsActual_WhatsNew.Index]) > (ARecord.Values[tvMailingsPlanned_WhatsNew.Index])))
  then AStyle := cxStyle2;
end;

procedure TfrmMarketing.tvMailingsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmJournalForm: TfrmJournalForm;
begin
  inherited;
  iRecordID := tvMailings.Controller.SelectedRecords[0].RecordIndex;

  frmJournalForm := TfrmJournalForm.Create(Self);
  try
    frmJournalForm.IssueID := tvMailings.DataController.GetValue(iRecordID, tvMailingsID.Index);
    frmJournalForm.ShowModal;
  finally
    PCTRefreshButton2.Click;
    PCTExpandAll2.Click;
    frmJournalForm.Release;
  end;
end;

procedure TfrmMarketing.tvPacketsDblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  iRecordID := tvPackets.Controller.SelectedRecords[0].RecordIndex;
    try
    if frmPacketsForm = nil then
      Application.CreateForm(TfrmPacketsForm, frmPacketsForm);

    frmPacketsForm.sContactID := tvPackets.DataController.GetValue(iRecordID, tvPacketsID.Index);
    frmPacketsForm.ShowModal;
  finally
    PCTRefreshButton2.Click;
    PCTExpandAll2.Click;
    FreeAndNil(frmPacketsForm);
  end;
end;

end.
