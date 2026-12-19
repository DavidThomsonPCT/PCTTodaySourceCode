inherited frmManufRef: TfrmManufRef
  Left = 2387
  Top = 341
  Caption = 'Manufacturing Reference Table'
  ClientHeight = 532
  ClientWidth = 756
  Color = clWhite
  ExplicitWidth = 774
  ExplicitHeight = 572
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 513
    Width = 756
    ExplicitTop = 756
    ExplicitWidth = 687
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 756
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton3: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 94
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 133
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 172
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton4: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 219
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton2: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 9
      Style = tbsSeparator
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 63
    Width = 756
    Height = 450
    Align = alClient
    TabOrder = 2
    object gvMfgGroup: TcxGridDBTableView
      OnKeyDown = gvMfgGroupKeyDown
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
      OnEditing = gvMfgGroupEditing
      DataController.DataSource = dmMfgQuantities.dsMfgGroup
      DataController.KeyFieldNames = 'Group_ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvMfgGroupJobID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvMfgGroupJobID
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMfgQuantities.styOddRow
      OnCustomDrawColumnHeader = gvMfgGroupCustomDrawColumnHeader
      object gvMfgGroupGroup_ID: TcxGridDBColumn
        Caption = 'Group ID'
        DataBinding.FieldName = 'Group_ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvMfgGroupJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMfgGroupJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMfgGroupPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvMfgGroupDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMfgGroupTask_ID: TcxGridDBColumn
        Caption = 'Task ID'
        DataBinding.FieldName = 'Task_ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMfgGroupTask_Group: TcxGridDBColumn
        Caption = 'Task Group'
        DataBinding.FieldName = 'Task_Group'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMfgGroupTask_Type: TcxGridDBColumn
        Caption = 'Task'
        DataBinding.FieldName = 'Task_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object gvMfgGroupTotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvMfgGroupTotalQtyPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.cxStyle6
        Width = 60
      end
      object gvMfgGroupCompletedQty: TcxGridDBColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'CompletedQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMfgGroupRemainingQty: TcxGridDBColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'RemainingQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMfgGroupNailing: TcxGridDBColumn
        Caption = 'Send To Nailing'
        DataBinding.FieldName = 'Nailing'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'True'
          'False')
        Properties.OnValidate = gvMfgGroupNailingPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.cxStyle6
        Width = 60
      end
      object gvMfgGroupGroup_Comments: TcxGridDBColumn
        Caption = 'Group Comments'
        DataBinding.FieldName = 'Group_Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.OnValidate = gvMfgGroupGroup_CommentsPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.cxStyle6
        Width = 200
      end
      object gvMfgGroupLastUpdated_Date: TcxGridDBColumn
        Caption = 'Last Updated Date'
        DataBinding.FieldName = 'LastUpdated_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvMfgGroupLastUpdated_DatePropertiesValidate
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMfgGroupLastUpdatedBy: TcxGridDBColumn
        Caption = 'Last Updated By'
        DataBinding.FieldName = 'LastUpdatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object gvMfgCustom: TcxGridDBTableView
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
      OnEditing = gvMfgCustomEditing
      DataController.DataSource = dmMfgQuantities.dsMfgCustom
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvMfgCustomJobID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvMfgCustomJobID
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMfgQuantities.styOddRow
      OnCustomDrawColumnHeader = gvMfgCustomCustomDrawColumnHeader
      object gvMfgCustomID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMfgCustomJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMfgCustomCustomItem: TcxGridDBColumn
        Caption = 'Custom Item'
        DataBinding.FieldName = 'CustomItem'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMfgCustomTotalQty: TcxGridDBColumn
        Caption = 'Total Qty'
        DataBinding.FieldName = 'TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnValidate = gvMfgCustomTotalQtyPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.cxStyle6
        Width = 60
      end
      object gvMfgCustomCompleted: TcxGridDBColumn
        Caption = 'Completed Qty'
        DataBinding.FieldName = 'Completed'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMfgCustomRemaining: TcxGridDBColumn
        Caption = 'Remaining Qty'
        DataBinding.FieldName = 'Remaining'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvMfgCustomSend_Nailing: TcxGridDBColumn
        Caption = 'Send To Nailing'
        DataBinding.FieldName = 'Send_Nailing'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'True'
          'False')
        Properties.OnValidate = gvMfgCustomSend_NailingPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.cxStyle6
        Width = 60
      end
      object gvMfgCustomComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.OnValidate = gvMfgCustomCommentsPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmMfgQuantities.cxStyle6
        Width = 200
      end
      object gvMfgCustomLastUpdated_Date: TcxGridDBColumn
        Caption = 'Last Updated Date'
        DataBinding.FieldName = 'LastUpdated_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvMfgCustomLastUpdatedBy: TcxGridDBColumn
        Caption = 'Last Updated By'
        DataBinding.FieldName = 'LastUpdatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvMfgCustom
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 39
    Width = 756
    Height = 24
    Align = alTop
    TabOrder = 3
    Properties.CustomButtons.Buttons = <>
    Properties.Style = 8
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Mfg Group Quantities'
      'Custom Items'
      '')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 756
    ClientRectTop = 24
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 456
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 522
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 384
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link2
    Version = 0
    Left = 602
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link2: TdxCustomContainerReportLink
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
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 43599.393264282410000000
      ReportDocument.IsCaptionAssigned = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
