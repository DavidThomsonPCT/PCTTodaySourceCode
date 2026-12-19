inherited frmDoorOrderReport: TfrmDoorOrderReport
  Left = 2277
  Top = 28
  Caption = 'Door Orders Module'
  ClientHeight = 822
  ClientWidth = 1355
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 803
    Width = 1355
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1355
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmDoorOrderReport.imgList
    TabOrder = 1
    ExplicitWidth = 658
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnRefresh: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnRefresh'
      ImageIndex = 1
      OnClick = btnRefreshClick
    end
    object btnReset: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnReset'
      ImageIndex = 0
      OnClick = btnResetClick
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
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
    object ToolButton5: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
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
    object ToolButton6: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 305
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 15
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 344
      Top = 0
      Caption = 'btnDateRange'
      ImageIndex = 10
      OnClick = btnDateRangeClick
    end
    object ToolButton9: TToolButton
      Left = 383
      Top = 0
      Width = 8
      Caption = 'ToolButton9'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object lblDateRange: TcxLabel
      Left = 391
      Top = 10
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 0
    end
    object ToolButton3: TToolButton
      Left = 499
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object btnJobSearch: TToolButton
      Left = 507
      Top = 0
      Caption = 'Job # Search'
      ImageIndex = 16
      OnClick = btnJobSearchClick
    end
    object btnRemake: TToolButton
      Left = 546
      Top = 0
      Caption = 'Order Remake...'
      ImageIndex = 17
      OnClick = btnRemakeClick
    end
    object ToolButton2: TToolButton
      Left = 585
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 17
      Style = tbsSeparator
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 39
    Width = 1355
    Height = 26
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Door Orders to Process'
      'Remakes to Process'
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1351
    ClientRectTop = 24
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 65
    Width = 1355
    Height = 738
    Align = alClient
    TabOrder = 3
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 658
    ExplicitHeight = 274
    object gvDoorOrderReport: TcxGridDBTableView
      OnDblClick = gvDoorOrderReportDblClick
      OnKeyDown = gvDoorOrderReportKeyDown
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
      OnCanFocusRecord = gvDoorOrderReportCanFocusRecord
      OnEditing = gvDoorOrderReportEditing
      OnEditKeyDown = gvDoorOrderReportEditKeyDown
      DataController.DataSource = dmDoorOrderReport.dsReport
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvDoorOrderReportDoor_PONum
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvDoorOrderReportDoors_TotalQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvDoorOrderReportDrawerFaces_TotalQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvDoorOrderReportPullOuts_TotalQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvDoorOrderReportDoorDept_TotalQty
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = gvDoorOrderReportDovetails_TotalQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvDoorOrderReportDoor_PONum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvDoorOrderReportDoors_TotalQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvDoorOrderReportDrawerFaces_TotalQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvDoorOrderReportPullOuts_TotalQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvDoorOrderReportDoorDept_TotalQty
        end
        item
          Format = ',0'
          Kind = skSum
          Column = gvDoorOrderReportDovetails_TotalQty
        end>
      DataController.OnCompare = gvDoorOrderReportDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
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
      Styles.ContentOdd = dmDoorOrderReport.styOddRow
      OnColumnHeaderClick = gvDoorOrderReportColumnHeaderClick
      OnCustomDrawColumnHeader = gvDoorOrderReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvDoorOrderReportCustomDrawGroupCell
      object gvDoorOrderReportID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportDoor_PONum: TcxGridDBColumn
        Caption = 'PO #'
        DataBinding.FieldName = 'Door_PONum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvDoorOrderReportDoor_Confirmed_Box: TcxGridDBColumn
        Caption = 'Order Confirmed'
        DataBinding.FieldName = 'Door_Confirmed_Box'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvDoorOrderReportDoor_Received_Box: TcxGridDBColumn
        Caption = 'Order Received'
        DataBinding.FieldName = 'Door_Received_Box'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Properties.OnValidate = gvDoorOrderReportDoor_Received_BoxPropertiesValidate
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvDoorOrderReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvDoorOrderReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvDoorOrderReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvDoorOrderReportMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start Date'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDoorOrderReportDoor_Ordered_Date: TcxGridDBColumn
        Caption = 'Ordered Date'
        DataBinding.FieldName = 'Door_Ordered_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDoorOrderReportDoor_Scheduled_Date: TcxGridDBColumn
        Caption = 'Expected Date'
        DataBinding.FieldName = 'Door_Scheduled_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDoorOrderReportDoor_Vendor: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'Door_Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportStyle: TcxGridDBColumn
        DataBinding.FieldName = 'Style'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvDoorOrderReportWood: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvDoorOrderReportFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvDoorOrderReportFinish_Color: TcxGridDBColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorOrderReportDoors_TotalQty: TcxGridDBColumn
        Caption = 'Doors Total Qty'
        DataBinding.FieldName = 'Doors_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportDrawerFaces_TotalQty: TcxGridDBColumn
        Caption = 'Drawer Faces Total Qty'
        DataBinding.FieldName = 'DrawerFaces_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportPullOuts_TotalQty: TcxGridDBColumn
        Caption = 'PullOuts Total Qty'
        DataBinding.FieldName = 'PullOuts_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportDoorDept_TotalQty: TcxGridDBColumn
        Caption = 'DDP Total Qty'
        DataBinding.FieldName = 'DoorDept_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmDoorOrderReport.cxStyle1
        Width = 60
      end
      object gvDoorOrderReportDovetails_TotalQty: TcxGridDBColumn
        Caption = 'Dovetails Total Qty'
        DataBinding.FieldName = 'Dovetails_TotalQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportDoor_Confirmed_Date: TcxGridDBColumn
        Caption = 'Order Confirmed Date'
        DataBinding.FieldName = 'Door_Confirmed_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDoorOrderReportDoor_Confirmed_By: TcxGridDBColumn
        Caption = 'Order Confirmed By'
        DataBinding.FieldName = 'Door_Confirmed_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvDoorOrderReportDoor_Received_Date: TcxGridDBColumn
        Caption = 'Order Received Date'
        DataBinding.FieldName = 'Door_Received_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDoorOrderReportDoor_Received_By: TcxGridDBColumn
        Caption = 'Order Received By'
        DataBinding.FieldName = 'Door_Received_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvDoorOrderReportDoor_Stage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'Door_Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorOrderReportRemake: TcxGridDBColumn
        DataBinding.FieldName = 'Remake'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportRemake_OriginalPO: TcxGridDBColumn
        Caption = 'Original PO#'
        DataBinding.FieldName = 'Remake_OriginalPO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvDoorOrderReportRemake_Reason: TcxGridDBColumn
        Caption = 'Reason for Remake'
        DataBinding.FieldName = 'Remake_Reason'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvDoorOrderReportRemake_Resp_Company: TcxGridDBColumn
        Caption = 'Company Responsible for Defect'
        DataBinding.FieldName = 'Remake_Resp_Company'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDoorOrderReportRemake_Resp_Dept: TcxGridDBColumn
        Caption = 'Defect occured in (process)'
        DataBinding.FieldName = 'Remake_Resp_Dept'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorOrderReportRemake_Identified_During: TcxGridDBColumn
        Caption = 'Defect identified by (process)'
        DataBinding.FieldName = 'Remake_Identified_During'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvDoorOrderReportRemake_CabNum: TcxGridDBColumn
        Caption = 'Cab #'
        DataBinding.FieldName = 'Remake_CabNum'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvDoorOrderReportRemake_WO: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'Remake_WO'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvDoorOrderReport
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 278
    Top = 256
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 278
    Top = 320
  end
  inherited tmrCheckUpdate: TTimer
    Left = 278
    Top = 192
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 146
    Top = 260
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 144
    Top = 196
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 148
    Top = 391
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 144
    Top = 325
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]'
        '')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Door Orders Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45481.462236944450000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
