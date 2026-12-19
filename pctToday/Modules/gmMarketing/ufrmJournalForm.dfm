object frmJournalForm: TfrmJournalForm
  Left = 1264
  Top = 223
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Journal Data Entry Form'
  ClientHeight = 779
  ClientWidth = 427
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 427
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMarketing.imgList
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Action = acCancel
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnCampaign: TToolButton
      Left = 94
      Top = 0
      Caption = 'btnCancelCampaign'
      ImageIndex = 14
      OnClick = btnCampaignClick
    end
    object ToolButton4: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 105
    Width = 427
    Height = 214
    Align = alTop
    Buttons = []
    Caption = 'Stage 1 - Design'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblCollect_Photo: TLabel
      Left = 65
      Top = 23
      Width = 73
      Height = 13
      Caption = 'Design Meeting'
      Color = clBtnFace
      ParentColor = False
    end
    object Label1: TLabel
      Left = 80
      Top = 50
      Width = 58
      Height = 13
      Caption = 'Testimonials'
      Color = clBtnFace
      ParentColor = False
    end
    object Label2: TLabel
      Left = 52
      Top = 77
      Width = 86
      Height = 13
      Caption = 'Featured Projects'
      Color = clBtnFace
      ParentColor = False
    end
    object Label3: TLabel
      Left = 81
      Top = 104
      Width = 57
      Height = 13
      Caption = 'What'#39's New'
      Color = clBtnFace
      ParentColor = False
    end
    object Label4: TLabel
      Left = 75
      Top = 131
      Width = 63
      Height = 13
      Caption = 'Draft Articles'
      Color = clBtnFace
      ParentColor = False
    end
    object Label5: TLabel
      Left = 74
      Top = 158
      Width = 64
      Height = 13
      Caption = 'Photo Shoots'
      Color = clBtnFace
      ParentColor = False
    end
    object Label6: TLabel
      Left = 79
      Top = 185
      Width = 59
      Height = 13
      Caption = 'Rough Draft'
      Color = clBtnFace
      ParentColor = False
    end
    object edDesignMeeting: TcxDBDateEdit
      Left = 144
      Top = 20
      DataBinding.DataField = 'Actual_DesignMeeting'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      OnExit = edDesignMeetingExit
      Width = 121
    end
    object edPlannedDesignMeeting: TcxDBDateEdit
      Left = 271
      Top = 20
      DataBinding.DataField = 'Planned_DesignMeeting'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 121
    end
    object edTestimonials: TcxDBDateEdit
      Left = 144
      Top = 47
      DataBinding.DataField = 'Actual_Testimonials'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      OnExit = edTestimonialsExit
      Width = 121
    end
    object edPlannedTestimonials: TcxDBDateEdit
      Left = 271
      Top = 47
      DataBinding.DataField = 'Planned_Testimonials'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 121
    end
    object edActualRoughDraft: TcxDBDateEdit
      Left = 144
      Top = 182
      DataBinding.DataField = 'Actual_Testimonials'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      OnExit = edActualRoughDraftExit
      Width = 121
    end
    object edPlannedRoughDraft: TcxDBDateEdit
      Left = 271
      Top = 182
      DataBinding.DataField = 'Planned_RoughDraft'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 121
    end
    object edPhotoShoots: TcxDBDateEdit
      Left = 144
      Top = 155
      DataBinding.DataField = 'Actual_PhotoShoots'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      OnExit = edPhotoShootsExit
      Width = 121
    end
    object edPlannedPhotoShoots: TcxDBDateEdit
      Left = 271
      Top = 155
      DataBinding.DataField = 'Planned_PhotoShoots'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 121
    end
    object edFeatured_Projects: TcxDBDateEdit
      Left = 144
      Top = 74
      DataBinding.DataField = 'Actual_FeaturedProjects'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      OnExit = edFeatured_ProjectsExit
      Width = 121
    end
    object edPlannedFeaturedProjects: TcxDBDateEdit
      Left = 271
      Top = 74
      DataBinding.DataField = 'Planned_FeaturedProjects'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      Width = 121
    end
    object edWhatsNew: TcxDBDateEdit
      Left = 144
      Top = 101
      DataBinding.DataField = 'Actual_WhatsNew'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      OnExit = edWhatsNewExit
      Width = 121
    end
    object edPlannedWhatsNew: TcxDBDateEdit
      Left = 271
      Top = 101
      DataBinding.DataField = 'Planned_WhatsNew'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 12
      Width = 121
    end
    object edDraft_Articles: TcxDBDateEdit
      Left = 144
      Top = 128
      DataBinding.DataField = 'Actual_DraftArticles'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      OnExit = edDraft_ArticlesExit
      Width = 121
    end
    object edPlannedDraftArticles: TcxDBDateEdit
      Left = 271
      Top = 128
      DataBinding.DataField = 'Planned_DraftArticles'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      Width = 121
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 39
    Width = 427
    Height = 66
    Align = alTop
    TabOrder = 2
    object lblIssueName: TLabel
      Left = 79
      Top = 14
      Width = 56
      Height = 13
      Caption = 'Issue Name'
      Color = clBtnFace
      ParentColor = False
    end
    object lblActual: TLabel
      Left = 184
      Top = 47
      Width = 30
      Height = 13
      Caption = 'Actual'
      Color = clBtnFace
      ParentColor = False
    end
    object lblPlanned: TLabel
      Left = 310
      Top = 47
      Width = 38
      Height = 13
      Caption = 'Planned'
      Color = clBtnFace
      ParentColor = False
    end
    object edIssueName: TcxDBTextEdit
      Left = 141
      Top = 11
      DataBinding.DataField = 'Issue_Name'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 251
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 427
    Width = 427
    Height = 164
    Align = alTop
    Buttons = []
    Caption = 'Stage 3 - Labels'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label16: TLabel
      Left = 36
      Top = 76
      Width = 105
      Height = 13
      Caption = 'Prospects - Qualifying'
      Color = clBtnFace
      ParentColor = False
    end
    object Label17: TLabel
      Left = 39
      Top = 103
      Width = 99
      Height = 13
      Caption = 'Prospects - Qualified'
      Color = clBtnFace
      ParentColor = False
    end
    object Label18: TLabel
      Left = 67
      Top = 130
      Width = 71
      Height = 13
      Caption = 'Prospects - Bid'
      Color = clBtnFace
      ParentColor = False
    end
    object Label19: TLabel
      Left = 25
      Top = 22
      Width = 116
      Height = 13
      Caption = 'Customers - New/Active'
      Color = clBtnFace
      ParentColor = False
    end
    object Label20: TLabel
      Left = 69
      Top = 49
      Width = 72
      Height = 13
      Caption = 'Trade Partners'
      Color = clBtnFace
      ParentColor = False
    end
    object edProspect_Qualifying_Bid: TcxDBDateEdit
      Left = 144
      Top = 73
      DataBinding.DataField = 'Actual_LabelProspectsQualifying'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      OnExit = edProspect_Qualifying_BidExit
      Width = 121
    end
    object edPlannedLabelProspectQ: TcxDBDateEdit
      Left = 271
      Top = 73
      DataBinding.DataField = 'Planned_LabelProspectsQualifying'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 121
    end
    object edPlannedLabelProspectB: TcxDBDateEdit
      Left = 271
      Top = 100
      DataBinding.DataField = 'Planned_LabelProspectsBid'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 121
    end
    object edProspect_Bid: TcxDBDateEdit
      Left = 144
      Top = 100
      DataBinding.DataField = 'Actual_LabelProspectsBid'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      OnExit = edProspect_BidExit
      Width = 121
    end
    object edActualLabelRemProspect: TcxDBDateEdit
      Left = 144
      Top = 127
      DataBinding.DataField = 'Actual_LabelRemainderProspects'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 121
    end
    object edPlannedLabelRemProspect: TcxDBDateEdit
      Left = 271
      Top = 127
      DataBinding.DataField = 'Planned_LabelRemainderProspects'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 121
    end
    object edCustomerActive: TcxDBDateEdit
      Left = 144
      Top = 19
      DataBinding.DataField = 'Actual_LabelCustomers'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      OnExit = edCustomerActiveExit
      Width = 121
    end
    object edPlannedLabelCustomer: TcxDBDateEdit
      Left = 271
      Top = 19
      DataBinding.DataField = 'Planned_LabelCustomers'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 121
    end
    object edPlannedLabelRemCustomer: TcxDBDateEdit
      Left = 271
      Top = 46
      DataBinding.DataField = 'Planned_LabelRemainderCustomers'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 121
    end
    object edRemainder_Customer: TcxDBDateEdit
      Left = 144
      Top = 46
      DataBinding.DataField = 'Actual_LabelRemainderCustomers'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      OnExit = edRemainder_CustomerExit
      Width = 121
    end
  end
  object JvCaptionPanel4: TJvCaptionPanel
    Left = 0
    Top = 319
    Width = 427
    Height = 108
    Align = alTop
    Buttons = []
    Caption = 'Stage 2 - Final'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    object Label9: TLabel
      Left = 68
      Top = 24
      Width = 70
      Height = 13
      Caption = 'Final Revisions'
      Color = clBtnFace
      ParentColor = False
    end
    object Label10: TLabel
      Left = 44
      Top = 51
      Width = 94
      Height = 13
      Caption = 'Approve Final Draft'
      Color = clBtnFace
      ParentColor = False
    end
    object Label11: TLabel
      Left = 43
      Top = 78
      Width = 95
      Height = 13
      Caption = 'Final Sent to Printer'
      Color = clBtnFace
      ParentColor = False
    end
    object edFinal_Revisions: TcxDBDateEdit
      Left = 144
      Top = 21
      DataBinding.DataField = 'Actual_FinalRevisions'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      OnExit = edFinal_RevisionsExit
      Width = 121
    end
    object edPlannedFinalRevisions: TcxDBDateEdit
      Left = 271
      Top = 21
      DataBinding.DataField = 'Planned_FinalRevisions'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 121
    end
    object edApprove_Final_Draft: TcxDBDateEdit
      Left = 144
      Top = 48
      DataBinding.DataField = 'Actual_ApproveFinal'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      OnExit = edApprove_Final_DraftExit
      Width = 121
    end
    object edPlannedApproveFinal: TcxDBDateEdit
      Left = 271
      Top = 48
      DataBinding.DataField = 'Planned_ApproveFinal'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 121
    end
    object edActualFinalSent: TcxDBDateEdit
      Left = 144
      Top = 75
      DataBinding.DataField = 'Actual_FinalSent'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      OnExit = edActualFinalSentExit
      Width = 121
    end
    object edPlannedFinalSent: TcxDBDateEdit
      Left = 271
      Top = 75
      DataBinding.DataField = 'Planned_FinalSent'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 121
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 591
    Width = 427
    Height = 188
    Align = alClient
    Buttons = []
    Caption = 'Stage 4 - Mailing'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object Label7: TLabel
      Left = 33
      Top = 76
      Width = 105
      Height = 13
      Caption = 'Prospects - Qualifying'
      Color = clBtnFace
      ParentColor = False
    end
    object Label8: TLabel
      Left = 39
      Top = 103
      Width = 99
      Height = 13
      Caption = 'Prospects - Qualified'
      Color = clBtnFace
      ParentColor = False
    end
    object Label12: TLabel
      Left = 67
      Top = 130
      Width = 71
      Height = 13
      Caption = 'Prospects - Bid'
      Color = clBtnFace
      ParentColor = False
    end
    object Label13: TLabel
      Left = 51
      Top = 22
      Width = 87
      Height = 13
      Caption = 'Received in Office'
      Color = clBtnFace
      ParentColor = False
    end
    object Label14: TLabel
      Left = 22
      Top = 49
      Width = 116
      Height = 13
      Caption = 'Customers - New/Active'
      Color = clBtnFace
      ParentColor = False
    end
    object Label15: TLabel
      Left = 179
      Top = 159
      Width = 86
      Height = 13
      Caption = 'Mailing Completed'
      Color = clBtnFace
      ParentColor = False
    end
    object edRemainder_Customer2: TcxDBDateEdit
      Left = 144
      Top = 73
      DataBinding.DataField = 'Actual_MailRemainderCustomers'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      OnExit = edRemainder_Customer2Exit
      Width = 121
    end
    object edPlannedMailRemCustomer: TcxDBDateEdit
      Left = 271
      Top = 73
      DataBinding.DataField = 'Planned_MailRemainderCustomers'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 121
    end
    object edPlannedProspect: TcxDBDateEdit
      Left = 271
      Top = 100
      DataBinding.DataField = 'Planned_MailProspects'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 121
    end
    object edRemainder_Prospect2: TcxDBDateEdit
      Left = 144
      Top = 100
      DataBinding.DataField = 'Actual_MailProspects'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      OnExit = edRemainder_Prospect2Exit
      Width = 121
    end
    object edActualMailRemProspect: TcxDBDateEdit
      Left = 144
      Top = 127
      DataBinding.DataField = 'Actual_MailRemainderProspects'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      OnExit = edActualMailRemProspectExit
      Width = 121
    end
    object edPlannedRemProspect: TcxDBDateEdit
      Left = 271
      Top = 127
      DataBinding.DataField = 'Planned_MailRemainderProspects'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 121
    end
    object edReceived_in_Office: TcxDBDateEdit
      Left = 144
      Top = 19
      DataBinding.DataField = 'Actual_MailReceived'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      OnExit = edReceived_in_OfficeExit
      Width = 121
    end
    object edPlannedMailReceived: TcxDBDateEdit
      Left = 271
      Top = 19
      DataBinding.DataField = 'Planned_MailReceived'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 121
    end
    object edPlannedMailCustomer: TcxDBDateEdit
      Left = 271
      Top = 46
      DataBinding.DataField = 'Planned_MailCustomers'
      DataBinding.DataSource = dsJournal
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 121
    end
    object edCustomerActive2: TcxDBDateEdit
      Left = 144
      Top = 46
      DataBinding.DataField = 'Actual_MailCustomers'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      OnExit = edCustomerActive2Exit
      Width = 121
    end
    object edMailingCompleted: TcxDBDateEdit
      Left = 271
      Top = 154
      DataBinding.DataField = 'Planned_MailingComplete'
      DataBinding.DataSource = dsJournal
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 121
    end
  end
  object ActionList1: TActionList
    Images = dmMarketing.imgList
    OnUpdate = ActionList1Update
    Left = 24
    Top = 56
    object acSave: TAction
      Caption = 'acSave'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datJournal: TADODataSet
    Connection = dmMarketing.dbMPCS
    CursorType = ctStatic
    BeforePost = datJournalBeforePost
    OnNewRecord = datJournalNewRecord
    CommandText = 'SELECT * '#13#10'FROM Marketing_Journal '#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 16
    Top = 200
  end
  object dsJournal: TDataSource
    DataSet = datJournal
    Left = 16
    Top = 256
  end
end
