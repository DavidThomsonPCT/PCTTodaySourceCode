inherited frmMarketing: TfrmMarketing
  Left = 1980
  Top = 57
  Caption = 'Marketing Manager'
  ClientHeight = 845
  ClientWidth = 1238
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 826
    Width = 1238
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1238
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 1236
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMarketing.imgList
      TabOrder = 0
      object ToolButton5: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTRefreshButton2: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMarketing
      end
      object PCTResetGrid2: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMarketing
      end
      object ToolButton7: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint2: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview2: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup2: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton9: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll2: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMarketing
      end
      object PCTExpandAll2: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMarketing
      end
      object ToolButton10: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnAddNewIssue: TToolButton
        Left = 305
        Top = 0
        Hint = 'Add New Issue...'
        Caption = 'btnAddNewIssue'
        ImageIndex = 17
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAddNewIssueClick
      end
      object ToolButton16: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton16'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnSubscribers: TToolButton
        Left = 352
        Top = 0
        Hint = 'View All Subscribers...'
        Caption = 'btnSubscribers'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSubscribersClick
      end
      object ToolButton2: TToolButton
        Left = 391
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnSendCampaign: TToolButton
        Left = 399
        Top = 0
        Hint = 'Send Campaign...'
        Caption = 'btnSendCampaign'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSendCampaignClick
      end
      object ToolButton1: TToolButton
        Left = 438
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 446
        Top = 0
        Hint = 'Expor to Excel'
        Caption = 'btnExport'
        ImageIndex = 18
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportClick
      end
      object ToolButton3: TToolButton
        Left = 485
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 4
        Style = tbsSeparator
      end
    end
  end
  object pnlMain: TPanel [2]
    Left = 0
    Top = 41
    Width = 1238
    Height = 785
    Align = alClient
    TabOrder = 2
    object cxTabControl1: TcxTabControl
      Left = 1
      Top = 1
      Width = 1236
      Height = 29
      Align = alTop
      TabOrder = 0
      Properties.CustomButtons.Buttons = <>
      Properties.TabIndex = 0
      Properties.Tabs.Strings = (
        'e-Marketing'
        'Mailings'
        'Packets')
      OnChange = cxTabControl1Change
      ClientRectBottom = 29
      ClientRectRight = 1236
      ClientRectTop = 24
    end
    object grdMarketing: TcxGrid
      Left = 1
      Top = 30
      Width = 1236
      Height = 754
      Align = alClient
      TabOrder = 1
      object tveMarketing: TcxGridDBTableView
        OnDblClick = tveMarketingDblClick
        FilterBox.Visible = fvAlways
        DataController.DataSource = dseMarketing
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            FieldName = 'Issue_Name'
            Column = tveMarketingIssue_Name
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            FieldName = 'Issue_Name'
            Column = tveMarketingIssue_Name
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentEven = dmMarketing.styOddRow
        object tveMarketingID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          Width = 46
        end
        object tveMarketingIssue_Name: TcxGridDBColumn
          Caption = 'Issue Name'
          DataBinding.FieldName = 'Issue_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tveMarketingComplete_Photoshoot: TcxGridDBColumn
          Caption = 'Receive Photos'
          DataBinding.FieldName = 'Complete_Photoshoot'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tveMarketingComplete_PhotoshootStylesGetContentStyle
          Width = 75
        end
        object tveMarketingDue_Photoshoot: TcxGridDBColumn
          Caption = 'Receive Photos (Planned)'
          DataBinding.FieldName = 'Due_Photoshoot'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tveMarketingComplete_Create_Graphics: TcxGridDBColumn
          Caption = 'Create Email Graphics'
          DataBinding.FieldName = 'Complete_Create_Graphics'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tveMarketingComplete_Create_GraphicsStylesGetContentStyle
          Width = 75
        end
        object tveMarketingDue_Create_Graphics: TcxGridDBColumn
          Caption = 'Create Email Graphics (Planned)'
          DataBinding.FieldName = 'Due_Create_Graphics'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tveMarketingComplete_Update_Website: TcxGridDBColumn
          Caption = 'Update Website'
          DataBinding.FieldName = 'Complete_Update_Website'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tveMarketingComplete_Update_WebsiteStylesGetContentStyle
          Width = 75
        end
        object tveMarketingDue_Update_Website: TcxGridDBColumn
          Caption = 'Update Website (Planned)'
          DataBinding.FieldName = 'Due_Update_Website'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tveMarketingComplete_Update_CC: TcxGridDBColumn
          Caption = 'Update Constant Contact'
          DataBinding.FieldName = 'Complete_Update_CC'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tveMarketingComplete_Update_CCStylesGetContentStyle
          Width = 75
        end
        object tveMarketingDue_Update_CC: TcxGridDBColumn
          Caption = 'Update Constant Contact (Planned)'
          DataBinding.FieldName = 'Due_Update_CC'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tveMarketingComplete_Send_Campaign: TcxGridDBColumn
          Caption = 'Send Campaign'
          DataBinding.FieldName = 'Complete_Send_Campaign'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tveMarketingComplete_Send_CampaignStylesGetContentStyle
          Width = 75
        end
        object tveMarketingDue_Send_Campaign: TcxGridDBColumn
          Caption = 'Send Campaign (Planned)'
          DataBinding.FieldName = 'Due_Send_Campaign'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tveMarketingStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tveMarketingLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tveMarketingLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object tvMailings: TcxGridDBTableView
        OnDblClick = tvMailingsDblClick
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        DataController.DataSource = dsMailings
        DataController.KeyFieldNames = 'ID'
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentEven = dmMarketing.styOddRow
        object tvMailingsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 30
        end
        object tvMailingsIssue_Name: TcxGridDBColumn
          Caption = 'Issue Name'
          DataBinding.FieldName = 'Issue_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvMailingsStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvMailingsLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvMailingsLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvMailingsActual_DesignMeeting: TcxGridDBColumn
          Caption = 'Design Meeting'
          DataBinding.FieldName = 'Actual_DesignMeeting'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_DesignMeetingStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_DesignMeeting: TcxGridDBColumn
          Caption = 'Design Meeting (Planned)'
          DataBinding.FieldName = 'Planned_DesignMeeting'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_Testimonials: TcxGridDBColumn
          Caption = 'Testimonials'
          DataBinding.FieldName = 'Actual_Testimonials'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_TestimonialsStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_Testimonials: TcxGridDBColumn
          Caption = 'Testimonials (Planned)'
          DataBinding.FieldName = 'Planned_Testimonials'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_FeaturedProjects: TcxGridDBColumn
          Caption = 'Featured Projects'
          DataBinding.FieldName = 'Actual_FeaturedProjects'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_FeaturedProjectsStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_FeaturedProjects: TcxGridDBColumn
          Caption = 'Featured Projects (Planned)'
          DataBinding.FieldName = 'Planned_FeaturedProjects'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_WhatsNew: TcxGridDBColumn
          Caption = 'What'#39's New'
          DataBinding.FieldName = 'Actual_WhatsNew'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_WhatsNewStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_WhatsNew: TcxGridDBColumn
          Caption = 'What'#39's New (Planned)'
          DataBinding.FieldName = 'Planned_WhatsNew'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_DraftArticles: TcxGridDBColumn
          Caption = 'Draft Articles'
          DataBinding.FieldName = 'Actual_DraftArticles'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_DraftArticlesStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_DraftArticles: TcxGridDBColumn
          Caption = 'Draft Articles (Planned)'
          DataBinding.FieldName = 'Planned_DraftArticles'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_PhotoShoots: TcxGridDBColumn
          Caption = 'Photo Shoots'
          DataBinding.FieldName = 'Actual_PhotoShoots'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_PhotoShootsStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_PhotoShoots: TcxGridDBColumn
          Caption = 'Photo Shoots (Planned)'
          DataBinding.FieldName = 'Planned_PhotoShoots'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_RoughDraft: TcxGridDBColumn
          Caption = 'Rough Draft'
          DataBinding.FieldName = 'Actual_RoughDraft'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_RoughDraftStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_RoughDraft: TcxGridDBColumn
          Caption = 'Rough Draft (Planned)'
          DataBinding.FieldName = 'Planned_RoughDraft'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_FinalRevisions: TcxGridDBColumn
          Caption = 'Final Revisions'
          DataBinding.FieldName = 'Actual_FinalRevisions'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_FinalRevisionsStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_FinalRevisions: TcxGridDBColumn
          Caption = 'Final Revisions (Planned)'
          DataBinding.FieldName = 'Planned_FinalRevisions'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_ApproveFinal: TcxGridDBColumn
          Caption = 'Approve Final Draft'
          DataBinding.FieldName = 'Actual_ApproveFinal'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_ApproveFinalStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_ApproveFinal: TcxGridDBColumn
          Caption = 'Approve Final Draft (Planned)'
          DataBinding.FieldName = 'Planned_ApproveFinal'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_FinalSent: TcxGridDBColumn
          Caption = 'Final Sent to Printer'
          DataBinding.FieldName = 'Actual_FinalSent'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_FinalSentStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_FinalSent: TcxGridDBColumn
          Caption = 'Final Sent to Printer (Planned)'
          DataBinding.FieldName = 'Planned_FinalSent'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_LabelCustomers: TcxGridDBColumn
          Caption = 'Label Customers / Active'
          DataBinding.FieldName = 'Actual_LabelCustomers'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_LabelCustomersStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_LabelCustomers: TcxGridDBColumn
          Caption = 'Label Customers / Active (Planned)'
          DataBinding.FieldName = 'Planned_LabelCustomers'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_LabelRemainderCustomers: TcxGridDBColumn
          Caption = 'Label Remainder Customers'
          DataBinding.FieldName = 'Actual_LabelRemainderCustomers'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_LabelRemainderCustomersStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_LabelRemainderCustomers: TcxGridDBColumn
          Caption = 'Label Remainder Customers (Planned)'
          DataBinding.FieldName = 'Planned_LabelRemainderCustomers'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_LabelProspectsQualifying: TcxGridDBColumn
          Caption = 'Label Prospects Qualifying / Bid'
          DataBinding.FieldName = 'Actual_LabelProspectsQualifying'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_LabelProspectsQualifyingStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_LabelProspectsQualifying: TcxGridDBColumn
          Caption = 'Label Prospects Qualifying / Bid (Planned)'
          DataBinding.FieldName = 'Planned_LabelProspectsQualifying'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_LabelProspectsBid: TcxGridDBColumn
          Caption = 'Label Prospects / Bid'
          DataBinding.FieldName = 'Actual_LabelProspectsBid'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_LabelProspectsBidStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_LabelProspectsBid: TcxGridDBColumn
          Caption = 'Label Prospects / Bid (Planned)'
          DataBinding.FieldName = 'Planned_LabelProspectsBid'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_LabelRemainderProspects: TcxGridDBColumn
          Caption = 'Label Remainder Prospects'
          DataBinding.FieldName = 'Actual_LabelRemainderProspects'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_LabelRemainderProspectsStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_LabelRemainderProspects: TcxGridDBColumn
          Caption = 'Label Remainder Prospects (Planned)'
          DataBinding.FieldName = 'Planned_LabelRemainderProspects'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_MailReceived: TcxGridDBColumn
          Caption = 'Received in Office'
          DataBinding.FieldName = 'Actual_MailReceived'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_MailReceivedStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_MailReceived: TcxGridDBColumn
          Caption = 'Received in Office (Planned)'
          DataBinding.FieldName = 'Planned_MailReceived'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_MailCustomers: TcxGridDBColumn
          Caption = 'Mail Customer / Active'
          DataBinding.FieldName = 'Actual_MailCustomers'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_MailCustomersStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_MailCustomers: TcxGridDBColumn
          Caption = 'Mail Customer / Active (Planned)'
          DataBinding.FieldName = 'Planned_MailCustomers'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_MailRemainderCustomers: TcxGridDBColumn
          Caption = 'Mail Remainder Customers'
          DataBinding.FieldName = 'Actual_MailRemainderCustomers'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_MailRemainderCustomersStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_MailRemainderCustomers: TcxGridDBColumn
          Caption = 'Remainder Customers (Planned)'
          DataBinding.FieldName = 'Planned_MailRemainderCustomers'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_MailProspects: TcxGridDBColumn
          Caption = 'Mail Prospects Qualifying / Bid'
          DataBinding.FieldName = 'Actual_MailProspects'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_MailProspectsStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_MailProspects: TcxGridDBColumn
          Caption = 'Mail Prospects Qualifying / Bid (Planned)'
          DataBinding.FieldName = 'Planned_MailProspects'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsActual_MailRemainderProspects: TcxGridDBColumn
          Caption = 'Mail Remainder Prospects'
          DataBinding.FieldName = 'Actual_MailRemainderProspects'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMailingsActual_MailRemainderProspectsStylesGetContentStyle
          Width = 75
        end
        object tvMailingsPlanned_MailRemainderProspects: TcxGridDBColumn
          Caption = 'Mail Remainder Prospects (Planned)'
          DataBinding.FieldName = 'Planned_MailRemainderProspects'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
        object tvMailingsPlanned_MailingComplete: TcxGridDBColumn
          Caption = 'Mailing Completed (Planned)'
          DataBinding.FieldName = 'Planned_MailingComplete'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = cxStyle1
          Width = 75
        end
      end
      object tvPackets: TcxGridDBTableView
        OnDblClick = tvPacketsDblClick
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        FilterBox.Visible = fvAlways
        DataController.DataSource = dsPackets
        DataController.KeyFieldNames = 'ID'
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmMarketing.styOddRow
        object tvPacketsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 35
        end
        object tvPacketsContact_Type: TcxGridDBColumn
          Caption = 'Contact Type'
          DataBinding.FieldName = 'Contact_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 100
        end
        object tvPacketsLead_Number: TcxGridDBColumn
          Caption = 'Lead ID'
          DataBinding.FieldName = 'Lead_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 50
        end
        object tvPacketsJob_Number: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'Job_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 50
        end
        object tvPacketsCompany_Name: TcxGridDBColumn
          Caption = 'Company Name'
          DataBinding.FieldName = 'Company_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 160
        end
        object tvPacketsAcctStatus: TcxGridDBColumn
          Caption = 'Account Status'
          DataBinding.FieldName = 'AcctStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
        end
        object tvPacketsStatusDetail: TcxGridDBColumn
          Caption = 'Status Detail'
          DataBinding.FieldName = 'StatusDetail'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
        end
        object tvPacketsSales_Person: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Person'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 40
        end
        object tvPacketsTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 75
        end
        object tvPacketsFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 75
        end
        object tvPacketsLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 85
        end
        object tvPacketsCompany_Street_Number: TcxGridDBColumn
          Caption = 'Street #'
          DataBinding.FieldName = 'Company_Street_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 50
        end
        object tvPacketsCompany_Street_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Company_Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 125
        end
        object tvPacketsCompany_Address2: TcxGridDBColumn
          Caption = 'Suite/PO Box'
          DataBinding.FieldName = 'Company_Address2'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 85
        end
        object tvPacketsCompany_City: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Company_City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 85
        end
        object tvPacketsCompany_State: TcxGridDBColumn
          Caption = 'State'
          DataBinding.FieldName = 'Company_State'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 35
        end
        object tvPacketsCompany_Zip: TcxGridDBColumn
          Caption = 'Zip'
          DataBinding.FieldName = 'Company_Zip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 45
        end
        object tvPacketsPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 90
        end
        object tvPacketsPhone_ext: TcxGridDBColumn
          Caption = 'Phone Ext'
          DataBinding.FieldName = 'Phone_ext'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 35
        end
        object tvPacketsCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 90
        end
        object tvPacketsFax: TcxGridDBColumn
          DataBinding.FieldName = 'Fax'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 90
        end
        object tvPacketsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 200
        end
        object tvPacketsLogin_Date: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'Login_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 65
        end
        object tvPacketsLogin_By: TcxGridDBColumn
          Caption = 'Login By'
          DataBinding.FieldName = 'Login_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          Width = 50
        end
        object tvPacketsLinkID: TcxGridDBColumn
          DataBinding.FieldName = 'LinkID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taRightJustify
          VisibleForCustomization = False
          Width = 35
        end
        object tvPacketsLastSent: TcxGridDBColumn
          Caption = 'Last Sent'
          DataBinding.FieldName = 'LastSent'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPacketsLastSentBy: TcxGridDBColumn
          Caption = 'Last Sent By'
          DataBinding.FieldName = 'LastSentBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvMarketing: TcxGridLevel
        GridView = tvMailings
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 760
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 852
    Top = 6
    object TMenuItem [0]
    end
  end
  inherited tmrCheckUpdate: TTimer
    Left = 674
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 140
    Top = 312
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = Grid1
    Version = 0
    Left = 550
    Top = 8
    PixelsPerInch = 96
    object Grid1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 604
    Top = 8
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor]
      Color = 13027071
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 980
    Top = 8
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 144
    Top = 256
  end
  object qryeMarketing: TADODataSet
    Connection = dmMarketing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Marketing_EMarketing'
    Parameters = <>
    Left = 368
    Top = 305
  end
  object dseMarketing: TDataSource
    DataSet = qryeMarketing
    Left = 368
    Top = 361
  end
  object qryMailings: TADODataSet
    Connection = dmMarketing.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Marketing_Journal'
    Parameters = <>
    Left = 504
    Top = 305
  end
  object dsMailings: TDataSource
    DataSet = qryMailings
    Left = 504
    Top = 369
  end
  object qryPackets: TADODataSet
    Connection = dmMarketing.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ContactsView'
    Parameters = <>
    Left = 640
    Top = 305
  end
  object dsPackets: TDataSource
    DataSet = qryPackets
    Left = 640
    Top = 369
  end
end
