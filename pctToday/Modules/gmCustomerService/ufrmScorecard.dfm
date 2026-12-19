inherited frmScorecard: TfrmScorecard
  Left = 1735
  Top = 14
  Caption = 'CS Scorecard Report'
  ClientHeight = 974
  ClientWidth = 1242
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1260
  ExplicitHeight = 1015
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 955
    Width = 1242
    ExplicitTop = 955
    ExplicitWidth = 1242
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1242
    Height = 49
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmWorkorder.imgList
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
      GridLink = cxGrid
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object ToolButton3: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 10
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 98
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 139
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 180
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton2: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 229
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object ToolButton4: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnDateRange: TToolButton
      Left = 319
      Top = 0
      Hint = 'Select a specified date range'
      ImageIndex = 37
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDateRangeClick
    end
    object lblDateRange: TcxLabel
      Left = 360
      Top = 0
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 0
      Height = 38
      Width = 117
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 49
    Width = 1242
    Height = 24
    Align = alTop
    Color = clBtnFace
    ParentBackground = False
    ParentColor = False
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1242
    ClientRectTop = 24
  end
  object cxGrid: TcxGrid [3]
    Left = 0
    Top = 73
    Width = 1242
    Height = 882
    Align = alClient
    TabOrder = 3
    LookAndFeel.ScrollbarMode = sbmDefault
    LookAndFeel.SkinName = ''
    object gvScorecard: TcxGridDBTableView
      OnDblClick = gvScorecardDblClick
      DataController.DataSource = dmWorkorder.dsScorecard
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvScorecardwonum
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          FieldName = 'woappt_percent'
          Column = gvScorecardwoappt_complete
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          FieldName = 'woappt_ontimepercent'
          Column = gvScorecardwoapptontime
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvScorecardwonum
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          FieldName = 'woappt_percent'
          Column = gvScorecardwoappt_complete
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          FieldName = 'woappt_ontimepercent'
          Column = gvScorecardwoapptontime
        end>
      DataController.OnCompare = DataControllerCompare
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
      Styles.ContentOdd = dmWorkorder.cxStyle1
      OnCustomDrawColumnHeader = gvCurrentWeekCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvYearToDateCustomDrawGroupCell
      object gvScorecardID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvScorecardLogInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'wologgedin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'woCreatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvScorecardjobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'jobnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvScorecardpart: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvScorecardOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvScorecardSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvScorecardwoRegion: TcxGridDBColumn
        Caption = 'Region'
        DataBinding.FieldName = 'woRegion'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = gvScorecardwoRegionGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object gvScorecardwoclass: TcxGridDBColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvScorecardwodescription: TcxGridDBColumn
        Caption = 'Description'
        DataBinding.FieldName = 'wodescription'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvScorecardwocomments: TcxGridDBColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'wocomments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvScorecardwoby: TcxGridDBColumn
        Caption = 'CS Technician'
        DataBinding.FieldName = 'woby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvScorecardLength_Appt: TcxGridDBColumn
        Caption = 'Appt Length'
        DataBinding.FieldName = 'Length_Appt'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvScorecardArrival_Time: TcxGridDBColumn
        Caption = 'Appt Time'
        DataBinding.FieldName = 'Arrival_Time'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvScorecardwoapptstatus: TcxGridDBColumn
        Caption = 'Appt Status'
        DataBinding.FieldName = 'woapptstatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvScorecardwoCancel: TcxGridDBColumn
        Caption = 'WO Cancelled'
        DataBinding.FieldName = 'woCancel'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvScorecardwoapptdatecommit: TcxGridDBColumn
        Caption = 'Committed Appt Date'
        DataBinding.FieldName = 'woappt_commitdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvScorecardDaysBetween_Appt: TcxGridDBColumn
        AlternateCaption = 'Between Comm. WO Appt / WO Appt Complete'
        Caption = 'Days Past'
        DataBinding.FieldName = 'DaysBetween_Appt'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyph.SourceDPI = 96
        HeaderGlyph.Data = {
          424D1E040000000000003600000028000000190000000A000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FCFCFCFF747474FFF9F9F9FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFF7474
          74FFFAFAFAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00EFEFEFFF686868FF111111FFF6F6F6FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
          FAFF252525FF616161FFEAEAEAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FEFEFEFFC5C5C5FF262626FF101010FF111111FF898989FFD9D9
          D9FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD1D1D1FFD0D0D0FFD1D1D1FFDADA
          DAFF9B9B9BFF282828FF2C2C2CFF313131FFBCBCBCFFFEFEFEFFFFFFFF00FFFF
          FF00FFFFFF00F8F8F8FF7C7C7CFF0E0E0EFF0F0F0FFF101010FF121212FF1313
          13FF141414FF171717FF181818FF191919FF1B1B1BFF1D1D1DFF1F1F1FFF2121
          21FF232323FF252525FF262626FF292929FF2D2D2DFF2D2D2DFF747474FFF4F4
          F4FFFFFFFF00D6D6D6FF313131FF0C0C0CFF0D0D0DFF0F0F0FFF101010FF1111
          11FF121212FF141414FF161616FF171717FF191919FF1B1B1BFF1C1C1CFF1F1F
          1FFF202020FF232323FF252525FF262626FF2A2A2AFF2C2C2CFF303030FF3434
          34FF444444FFCFCFCFFFD4D4D4FF2A2A2AFF0B0B0BFF0D0D0DFF0E0E0EFF0F0F
          0FFF111111FF131313FF141414FF151515FF171717FF191919FF1B1B1BFF1C1C
          1CFF1F1F1FFF202020FF232323FF252525FF272727FF2B2B2BFF2D2D2DFF3131
          31FF363636FF444444FFCDCDCDFFFFFFFF00F8F8F8FF7B7B7BFF0D0D0DFF0E0E
          0EFF0F0F0FFF111111FF121212FF141414FF161616FF171717FF191919FF1B1B
          1BFF1C1C1CFF1E1E1EFF202020FF232323FF252525FF272727FF2A2A2AFF2F2F
          2FFF2E2E2EFF797979FFF5F5F5FFFFFFFF00FFFFFF00FFFFFF00FEFEFEFFC9C9
          C9FF282828FF0F0F0FFF111111FF898989FFE1E1E1FFD9D9D9FFD9D9D9FFD9D9
          D9FFD9D9D9FFDADADAFFDADADAFFDADADAFFE1E1E1FF9D9D9DFF282828FF2C2C
          2CFF383838FFC2C2C2FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00F1F1F1FF6E6E6EFF111111FFF4F4F4FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF2525
          25FF6D6D6DFFEEEEEEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFF7F7F7FFFF9F9F9FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
          FBFF7D7D7DFFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        HeaderGlyphAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaBottom
        Styles.Header = dmWorkorder.cxStyle3
        Width = 50
      end
      object gvScorecardwoappt_completedate: TcxGridDBColumn
        Caption = 'Completed Appt Date'
        DataBinding.FieldName = 'woappt_completedate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvScorecardwoappt_complete: TcxGridDBColumn
        Caption = 'Appt 100% Complete?'
        DataBinding.FieldName = 'woappt_complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvScorecardwoappt_percent: TcxGridDBColumn
        Caption = '% Appt Complete'
        DataBinding.FieldName = 'woappt_percent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvScorecardwoapptontime: TcxGridDBColumn
        Caption = 'Appt On Time?'
        DataBinding.FieldName = 'woapptontime'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvScorecardwoappt_ontimepercent: TcxGridDBColumn
        Caption = '% Appt On Time'
        DataBinding.FieldName = 'woappt_ontimepercent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvScorecardwoappt_missing: TcxGridDBColumn
        Caption = 'Appt Missing Items Description'
        DataBinding.FieldName = 'woappt_missing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvScorecardwoappt_reason: TcxGridDBColumn
        Caption = 'Appt Missed Reason'
        DataBinding.FieldName = 'woappt_reason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvScorecardwoappt_loggedindate: TcxGridDBColumn
        Caption = 'Appt Logged in Date'
        DataBinding.FieldName = 'woappt_loggedindate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardwoappt_loggedinby: TcxGridDBColumn
        Caption = 'Appt Logged In By'
        DataBinding.FieldName = 'woappt_loggedinby'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardMissing_MainDept: TcxGridDBColumn
        Caption = 'Main Dept'
        DataBinding.FieldName = 'Missing_MainDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvScorecardMissing_SubDept: TcxGridDBColumn
        Caption = 'Sub Dept'
        DataBinding.FieldName = 'Missing_SubDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvScorecardMissing_Category: TcxGridDBColumn
        Caption = 'Category'
        DataBinding.FieldName = 'Missing_Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvScorecardMissing_RootCause: TcxGridDBColumn
        Caption = 'Root Cause'
        DataBinding.FieldName = 'Missing_RootCause'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvScorecardMissing_Counter: TcxGridDBColumn
        Caption = 'Countermeasure'
        DataBinding.FieldName = 'Missing_Counter'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvScorecard
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 778
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 872
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 704
    Top = 10
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 646
    Top = 10
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid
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
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Scorecard')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45126.312225000000000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid
    PopupMenus = <>
    Left = 846
    Top = 6
  end
end
