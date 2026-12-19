inherited frmBidChangelog: TfrmBidChangelog
  Left = 2046
  Top = 153
  Caption = 'Bid Sales Rep Changelog'
  ClientHeight = 496
  ClientWidth = 866
  ExplicitWidth = 884
  ExplicitHeight = 537
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 477
    Width = 866
    ExplicitTop = 477
    ExplicitWidth = 866
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 866
    Height = 47
    ButtonHeight = 45
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    TabOrder = 1
    object Separator1: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'Separator1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Hint = 'Post Data to the Database'
      Enabled = False
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 50
      Top = 0
      Hint = 'Cancel Changes'
      Enabled = False
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 47
    Width = 866
    Height = 430
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvBidChangelog: TcxGridDBTableView
      OnKeyDown = gvBidChangelogKeyDown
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
      OnCanFocusRecord = gvBidChangelogCanFocusRecord
      OnEditing = gvBidChangelogEditing
      OnEditKeyDown = gvBidChangelogEditKeyDown
      DataController.DataSource = dmLeads.dsBidChangelog
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmLeads.styOddRowColor
      OnColumnHeaderClick = gvBidChangelogColumnHeaderClick
      OnCustomDrawColumnHeader = gvBidChangelogCustomDrawColumnHeader
      object gvBidChangelogID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 75
      end
      object gvBidChangelogJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvBidChangelogLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.ReadOnly = True
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvBidChangelogtxfr_from: TcxGridDBColumn
        Caption = 'Transfer From'
        DataBinding.FieldName = 'txfr_from'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvBidChangelogtxfr_to: TcxGridDBColumn
        Caption = 'Transfer To'
        DataBinding.FieldName = 'txfr_to'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownAutoSize = True
        Properties.DropDownSizeable = True
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end>
        Properties.ListSource = dmLeads.dsSalesReps
        Properties.OnValidate = gvBidChangelogtxfr_toPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object gvBidChangelogjob_status: TcxGridDBColumn
        Caption = 'Job Status'
        DataBinding.FieldName = 'job_status'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownRows = 4
        Properties.Items.Strings = (
          'Bid'
          'Sale'
          'Finalized')
        HeaderAlignmentHorz = taCenter
      end
      object gvBidChangelogComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ScrollBars = ssBoth
        HeaderAlignmentHorz = taCenter
        Width = 460
      end
      object gvBidChangelogLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvBidChangelog
    end
  end
end
