inherited frmPolicyChangeLog: TfrmPolicyChangeLog
  Left = 525
  Top = 107
  Caption = 'Document Manager'
  ClientHeight = 916
  ClientWidth = 1385
  Color = clActiveCaption
  ExplicitWidth = 1403
  ExplicitHeight = 957
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 897
    Width = 1385
    ExplicitTop = 897
    ExplicitWidth = 1385
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1385
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton1'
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
    object ToolButton2: TToolButton
      Left = 91
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object btnPrint: TToolButton
      Left = 99
      Top = 0
      Hint = 'Print Grid'
      Caption = 'Print'
      ImageIndex = 3
      OnClick = btnPrintClick
    end
    object btnPreview: TToolButton
      Left = 140
      Top = 0
      Hint = 'Print Preview'
      Caption = 'Preview'
      ImageIndex = 4
      OnClick = btnPreviewClick
    end
    object btnPageSetup: TToolButton
      Left = 181
      Top = 0
      Hint = 'Setup printer page'
      Caption = 'Page Setup'
      ImageIndex = 5
      OnClick = btnPageSetupClick
    end
    object ToolButton3: TToolButton
      Left = 222
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 17
      Style = tbsSeparator
    end
    object btnCollapseGrid: TToolButton
      Left = 230
      Top = 0
      Hint = 'Collapse All'
      Caption = 'Collapse All'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCollapseGridClick
    end
    object btnExpandGrid: TToolButton
      Left = 271
      Top = 0
      Hint = 'Expand All'
      Caption = 'Expand All'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExpandGridClick
    end
    object ToolButton4: TToolButton
      Left = 312
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 9
      Style = tbsSeparator
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1385
    Height = 858
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvPolicyCL: TcxGridDBTableView
      OnKeyDown = gvPolicyCLKeyDown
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
      OnCanFocusRecord = gvPolicyCLCanFocusRecord
      OnEditing = gvPolicyCLEditing
      OnEditKeyDown = gvPolicyCLEditKeyDown
      DataController.DataSource = dmLeads.dsPolicyCL
      DataController.KeyFieldNames = 'PolicyID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      OnColumnHeaderClick = gvPolicyCLColumnHeaderClick
      object gvPolicyCLPolicyID: TcxGridDBColumn
        Caption = 'Policy ID'
        DataBinding.FieldName = 'PolicyID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvPolicyCLLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvPolicyCLLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvPolicyCLMain_Dept: TcxGridDBColumn
        Caption = 'Main Department'
        DataBinding.FieldName = 'Main_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvPolicyCLSub_Dept: TcxGridDBColumn
        Caption = 'Sub-Department'
        DataBinding.FieldName = 'Sub_Dept'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownAutoSize = True
        Properties.KeyFieldNames = 'Description'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmLeads.dsSDept
        Properties.OnValidate = gvPolicyCLSub_DeptPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvPolicyCLContact: TcxGridDBColumn
        DataBinding.FieldName = 'Contact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvPolicyCLPolicy_Type: TcxGridDBColumn
        Caption = 'Type'
        DataBinding.FieldName = 'Policy_Type'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          'Policy'
          'Process'
          'Specs')
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvPolicyCLPolicy_Sort: TcxGridDBColumn
        Caption = 'Sort'
        DataBinding.FieldName = 'Policy_Sort'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 45
      end
      object gvPolicyCLPolicy_Title: TcxGridDBColumn
        Caption = 'Title'
        DataBinding.FieldName = 'Policy_Title'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvPolicyCLPolicy_Desc: TcxGridDBColumn
        Caption = 'Description'
        DataBinding.FieldName = 'Policy_Desc'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object gvPolicyCLPolicy_Link: TcxGridDBColumn
        Caption = 'Link'
        DataBinding.FieldName = 'Policy_Link'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = gvPolicyCLPolicy_LinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvPolicyCLPolicyImp_Date: TcxGridDBColumn
        Caption = 'Implemented Date'
        DataBinding.FieldName = 'PolicyImp_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvPolicyCLPolicyImp_By: TcxGridDBColumn
        Caption = 'Implemented By'
        DataBinding.FieldName = 'PolicyImp_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvPolicyCLPolicy_FollowUpDate: TcxGridDBColumn
        Caption = 'Follow-Up Date'
        DataBinding.FieldName = 'Policy_FollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvPolicyCL
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 678
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 710
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 646
    Top = 6
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link2
    PrintTitle = 'Document Manager'
    Version = 0
    Left = 574
    Top = 26
    PixelsPerInch = 96
    object dxComponentPrinter1Link2: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44348.337176412040000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
