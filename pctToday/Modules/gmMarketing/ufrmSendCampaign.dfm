inherited frmSendCampaign: TfrmSendCampaign
  Left = 2203
  Top = 201
  Caption = 'Send Campaign Data Entry Form'
  ClientHeight = 719
  ClientWidth = 889
  ExplicitWidth = 907
  ExplicitHeight = 760
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel [0]
    Left = 598
    Top = 10
    Width = 31
    Height = 13
    Caption = 'Label2'
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 700
    Width = 889
    ExplicitTop = 700
    ExplicitWidth = 889
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 889
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMarketing.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnSendCampaign: TToolButton
      Left = 8
      Top = 0
      Hint = 'Send Campaign...'
      Caption = 'btnSendCampaign'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSendCampaignClick
    end
    object ToolButton4: TToolButton
      Left = 47
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlMailingListRecipinets: TJvCaptionPanel [3]
    Left = 0
    Top = 125
    Width = 889
    Height = 575
    Align = alClient
    Buttons = []
    Caption = 'Mailing List Recipients'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object grdJournal: TcxGrid
      Left = 1
      Top = 24
      Width = 873
      Height = 536
      Align = alClient
      TabOrder = 0
      object gvEMarketingRecipients: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dmMarketing.dsEMarketingRecipients
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            FieldName = 'Company_Name'
            Column = gvEMarketingRecipientsCompany_Name
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            FieldName = 'Company_Name'
            Column = gvEMarketingRecipientsCompany_Name
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentEven = dmMarketing.styOddRow
        object gvEMarketingRecipientsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvEMarketingRecipientsCompany_Name: TcxGridDBColumn
          Caption = 'Company Name'
          DataBinding.FieldName = 'Company_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object gvEMarketingRecipientsSales_Person: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'Sales_Person'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvEMarketingRecipientsFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvEMarketingRecipientsLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvEMarketingRecipientsTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvEMarketingRecipientsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object gvEMarketingRecipientsContact_Type: TcxGridDBColumn
          Caption = 'Contact Type'
          DataBinding.FieldName = 'Contact_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvEMarketingRecipientsAcctStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'AcctStatus'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvEMarketingRecipientsAcctStage: TcxGridDBColumn
          Caption = 'Stage'
          DataBinding.FieldName = 'AcctStage'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 232
        end
      end
      object tvJournal: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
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
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dmMarketing.dsJournalRecipients
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            FieldName = 'Company_Name'
            Column = tvJournalCompany_Name
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            FieldName = 'Company_Name'
            Column = tvJournalCompany_Name
          end>
        DataController.Summary.SummaryGroups = <>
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
        object tvJournalID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvJournalCompany_Name: TcxGridDBColumn
          Caption = 'Company Name'
          DataBinding.FieldName = 'Company_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJournalSales_Person: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'Sales_Person'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJournalFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJournalLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJournalCompany_Street_Number: TcxGridDBColumn
          Caption = 'Street Number'
          DataBinding.FieldName = 'Company_Street_Number'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvJournalCompany_Street_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Company_Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJournalCompany_Address2: TcxGridDBColumn
          Caption = 'Suite / PO Box'
          DataBinding.FieldName = 'Company_Address2'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJournalCompany_City: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Company_City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJournalCompany_State: TcxGridDBColumn
          Caption = 'State'
          DataBinding.FieldName = 'Company_State'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvJournalCompany_Zip: TcxGridDBColumn
          Caption = 'Zip'
          DataBinding.FieldName = 'Company_Zip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvJournalAcctStatus: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'AcctStatus'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJournalAcctStage: TcxGridDBColumn
          Caption = 'Stage'
          DataBinding.FieldName = 'AcctStage'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lvJournal: TcxGridLevel
        GridView = tvJournal
      end
    end
  end
  object pnlCampaignInfo: TJvCaptionPanel [4]
    Left = 0
    Top = 39
    Width = 889
    Height = 86
    Align = alTop
    Buttons = []
    Caption = 'Campaign Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 3
    object lblIssueName: TLabel
      Left = 72
      Top = 39
      Width = 56
      Height = 13
      Caption = 'Issue Name'
      Color = clBtnFace
      ParentColor = False
    end
    object Label1: TLabel
      Left = 455
      Top = 38
      Width = 51
      Height = 13
      Caption = 'Mailing List'
      Color = clBtnFace
      ParentColor = False
    end
    object cbIssues: TcxLookupComboBox
      Left = 134
      Top = 36
      Properties.KeyFieldNames = 'Issue_Name'
      Properties.ListColumns = <
        item
          FieldName = 'Issue_Name'
        end>
      Properties.ListSource = dmMarketing.dsIssue
      TabOrder = 0
      Width = 200
    end
    object cbMailingList: TcxComboBox
      Left = 512
      Top = 35
      Properties.DropDownListStyle = lsFixedList
      Properties.OnEditValueChanged = cbMailingListPropertiesEditValueChanged
      TabOrder = 1
      Width = 200
    end
  end
  object JvSaveDialog1: TJvSaveDialog
    Filter = 'Excel Files|*.xls'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Title = 'Export Mailing List To Excel'
    Height = 0
    Width = 0
    Left = 498
    Top = 2
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdJournal
    PopupMenus = <>
    Left = 636
    Top = 8
  end
end
