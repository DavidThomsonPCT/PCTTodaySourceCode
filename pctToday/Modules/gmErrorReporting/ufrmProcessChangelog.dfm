inherited frmProcessChangelog: TfrmProcessChangelog
  Left = 1966
  Top = 54
  Caption = 'Document Management'
  ClientHeight = 927
  ClientWidth = 1776
  ExplicitWidth = 1794
  ExplicitHeight = 968
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 908
    Width = 1776
    ExplicitTop = 908
    ExplicitWidth = 1776
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1776
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmErrors.imgLstButtonGlyphs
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
      ImageIndex = 11
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 50
      Top = 0
      Hint = 'Cancel Changes'
      Enabled = False
      ImageIndex = 10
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
    Width = 1776
    Height = 869
    Align = alClient
    TabOrder = 2
    object gvProcessCL: TcxGridDBTableView
      OnKeyDown = gvProcessCLKeyDown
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
      OnCanFocusRecord = gvProcessCLCanFocusRecord
      OnEditing = gvProcessCLEditing
      OnEditKeyDown = gvProcessCLEditKeyDown
      DataController.DataSource = dmErrors.dsProcessCL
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
      Styles.ContentEven = dmErrors.styOddRow
      OnColumnHeaderClick = gvProcessCLColumnHeaderClick
      object gvProcessCLPolicyID: TcxGridDBColumn
        Caption = 'Policy ID'
        DataBinding.FieldName = 'PolicyID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvProcessCLErrorID: TcxGridDBColumn
        Caption = 'Error ID'
        DataBinding.FieldName = 'ErrorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvProcessCLLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvProcessCLLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvProcessCLMain_Dept: TcxGridDBColumn
        Caption = 'Main Department'
        DataBinding.FieldName = 'Main_Dept'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'MainDept'
        Properties.ListColumns = <
          item
            FieldName = 'MainDept'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmErrors.dsMainD
        Properties.OnValidate = gvProcessCLMain_DeptPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvProcessCLSub_Dept: TcxGridDBColumn
        Caption = 'Sub-Department'
        DataBinding.FieldName = 'Sub_Dept'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownSizeable = True
        Properties.DropDownWidth = 160
        Properties.KeyFieldNames = 'SubDept'
        Properties.ListColumns = <
          item
            FieldName = 'SubDept'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmErrors.dsSubD
        Properties.OnValidate = gvProcessCLSub_DeptPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 145
      end
      object gvProcessCLProcess_Step: TcxGridDBColumn
        Caption = 'Process Step'
        DataBinding.FieldName = 'Process_Step'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.DropDownSizeable = True
        Properties.KeyFieldNames = 'ProcessStep'
        Properties.ListColumns = <
          item
            FieldName = 'ProcessStep'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmErrors.dsProcessStep
        Properties.OnValidate = gvProcessCLProcess_StepPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvProcessCLContact: TcxGridDBColumn
        DataBinding.FieldName = 'Contact'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvProcessCLPolicy_Type: TcxGridDBColumn
        Caption = 'Type'
        DataBinding.FieldName = 'Policy_Type'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Policy'
          'Process'
          'Specs')
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvProcessCLPolicy_Sort: TcxGridDBColumn
        Caption = 'Sort'
        DataBinding.FieldName = 'Policy_Sort'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvProcessCLPolicy_Title: TcxGridDBColumn
        Caption = 'Title'
        DataBinding.FieldName = 'Policy_Title'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object gvProcessCLPolicy_Desc: TcxGridDBColumn
        Caption = 'Description'
        DataBinding.FieldName = 'Policy_Desc'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object gvProcessCLPolicy_Link: TcxGridDBColumn
        Caption = 'Old Link'
        DataBinding.FieldName = 'Policy_Link'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = gvProcessCLPolicy_LinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvProcessCLLink_Timeline: TcxGridDBColumn
        Caption = 'Timeline'
        DataBinding.FieldName = 'Link_Timeline'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = gvProcessCLPolicy_LinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvProcessCLLink_Process: TcxGridDBColumn
        Caption = 'Process'
        DataBinding.FieldName = 'Link_Process'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = gvProcessCLPolicy_LinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvProcessCLLink_UserGuide: TcxGridDBColumn
        Caption = 'User Guide'
        DataBinding.FieldName = 'Link_UserGuide'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = gvProcessCLPolicy_LinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvProcessCLLink_TechSpecs: TcxGridDBColumn
        Caption = 'Tech Specs'
        DataBinding.FieldName = 'Link_TechSpecs'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        OnGetDisplayText = gvProcessCLPolicy_LinkGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvProcessCLApproved_CustomSales_By: TcxGridDBColumn
        Caption = 'Approved Custom Sales'
        DataBinding.FieldName = 'Approved_CustomSales_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvProcessCLApproved_CustomSales_Date: TcxGridDBColumn
        Caption = 'Approved Date Custom Sales'
        DataBinding.FieldName = 'Approved_CustomSales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvProcessCLApproved_CustomSales_DatePropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvProcessCLApproved_ProdSales_By: TcxGridDBColumn
        Caption = 'Approved Prod Sales'
        DataBinding.FieldName = 'Approved_ProdSales_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvProcessCLApproved_ProdSales_Date: TcxGridDBColumn
        Caption = 'Approved Date Prod Sales'
        DataBinding.FieldName = 'Approved_ProdSales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvProcessCLApproved_ProdSales_DatePropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvProcessCLApproved_Mfg_By: TcxGridDBColumn
        Caption = 'Approved Mfg'
        DataBinding.FieldName = 'Approved_Mfg_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvProcessCLApproved_Mfg_Date: TcxGridDBColumn
        Caption = 'Approved Date Mfg'
        DataBinding.FieldName = 'Approved_Mfg_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvProcessCLApproved_Mfg_DatePropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvProcessCLApproved_OS_By: TcxGridDBColumn
        Caption = 'Approved Outside Services'
        DataBinding.FieldName = 'Approved_OS_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvProcessCLApproved_OS_Date: TcxGridDBColumn
        Caption = 'Approved Date Outside Services'
        DataBinding.FieldName = 'Approved_OS_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvProcessCLApproved_OS_DatePropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvProcessCLApproved_Process_By: TcxGridDBColumn
        Caption = 'Approved Process'
        DataBinding.FieldName = 'Approved_Process_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvProcessCLApproved_Process_Date: TcxGridDBColumn
        Caption = 'Approved Date Process'
        DataBinding.FieldName = 'Approved_Process_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvProcessCLApproved_Process_DatePropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object gvProcessCLPolicyImp_Date: TcxGridDBColumn
        Caption = 'Implemented Date'
        DataBinding.FieldName = 'PolicyImp_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvProcessCLPolicyImp_By: TcxGridDBColumn
        Caption = 'Implemented By'
        DataBinding.FieldName = 'PolicyImp_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvProcessCLPolicy_FollowUpDate: TcxGridDBColumn
        Caption = 'Follow-Up Date'
        DataBinding.FieldName = 'Policy_FollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvProcessCL
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 506
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 538
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 474
    Top = 6
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Document Manager'
    Version = 0
    Left = 610
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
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
      ReportDocument.CreationDate = 44119.343807210650000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        546F6F6C426172310D0A546F6F6C427574746F6E310D0A62746E506F73740D0A
        62746E43616E63656C0D0A546F6F6C427574746F6E320D0A62746E5072696E74
        0D0A62746E507265766965770D0A62746E5061676553657475700D0A546F6F6C
        427574746F6E330D0A62746E436F6C6C61707365477269640D0A62746E457870
        616E64477269640D0A546F6F6C427574746F6E340D0A}
      AggregatedReportLinks = {}
    end
  end
end
