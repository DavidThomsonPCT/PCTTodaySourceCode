inherited frmCustomAppsChangelog: TfrmCustomAppsChangelog
  Left = 2337
  Top = 243
  Caption = 'Custom Apps Changelog'
  ClientHeight = 474
  ClientWidth = 634
  Position = poDesigned
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 652
  ExplicitHeight = 515
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 455
    Width = 634
    ExplicitTop = 455
    ExplicitWidth = 634
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 634
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    GradientEndColor = clLime
    Images = dmCustomAppsForm.imgList
    ParentColor = False
    TabOrder = 1
    Transparent = False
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
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlRevisions: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 634
    Height = 416
    Align = alClient
    Buttons = []
    Caption = 'Revision History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 2
    object cxGrid1: TcxGrid
      Left = 1
      Top = 26
      Width = 618
      Height = 375
      Align = alClient
      TabOrder = 0
      object gvCAChangelog: TcxGridDBTableView
        OnKeyDown = gvCAChangelogKeyDown
        OnMouseDown = gvCAChangelogMouseDown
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
        OnCanFocusRecord = gvCAChangelogCanFocusRecord
        OnEditing = gvCAChangelogEditing
        OnEditKeyDown = gvCAChangelogEditKeyDown
        DataController.DataSource = dmCustomAppsForm.dsCAChangelog
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.Visible = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        OnColumnHeaderClick = gvCAChangelogColumnHeaderClick
        OnCustomDrawColumnHeader = gvCAChangelogCustomDrawColumnHeader
        object gvCAChangelogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvCAChangelogCAID: TcxGridDBColumn
          DataBinding.FieldName = 'CAID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvCAChangelogLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvCAChangelogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvCAChangelogContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvCAChangelogRevisionNum: TcxGridDBColumn
          Caption = 'Revision #'
          DataBinding.FieldName = 'RevisionNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnValidate = gvCAChangelogRevisionNumPropertiesValidate
          OnGetDataText = gvCAChangelogRevisionNumGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvCAChangelogRevisionComments: TcxGridDBColumn
          Caption = 'Revision Comments'
          DataBinding.FieldName = 'RevisionComments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object gvCAChangelogRevLogOut: TcxGridDBColumn
          Caption = 'Revision Log Out'
          DataBinding.FieldName = 'RevLogOut'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Kind = ckDateTime
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvCAChangelog
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 474
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 506
  end
  inherited tmrCheckUpdate: TTimer
    Left = 442
  end
end
