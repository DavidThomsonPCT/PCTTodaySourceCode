inherited frmActiveBids: TfrmActiveBids
  Left = 1897
  Top = 344
  Caption = 'Active Bid Report'
  ClientHeight = 724
  ClientWidth = 1252
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1270
  ExplicitHeight = 765
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 705
    Width = 1252
    ExplicitTop = 705
    ExplicitWidth = 1252
  end
  object grdActiveBids: TcxGrid [1]
    Left = 0
    Top = 39
    Width = 1252
    Height = 666
    Align = alClient
    TabOrder = 1
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    object gvActiveBids: TcxGridDBTableView
      OnDblClick = gvActiveBidsDblClick
      DataController.DataSource = dmActiveBids.dsReport
      DataController.KeyFieldNames = 'ctjobid'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveBidsNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveBidsLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveBidsbidamount
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          Column = gvActiveBidsbidsubmitted
        end
        item
          Format = '0.00%;(0.00%)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '0.00%;(0.00%)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveBidsPercentOfTotal_LFBid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveBidsSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = gvActiveBidsFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvActiveBidsNumber_Of_Units
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = gvActiveBidsLFbid
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvActiveBidsbidamount
        end
        item
          Format = ',0;(,0)'
          Kind = skCount
          Column = gvActiveBidsbidsubmitted
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvActiveBidsSales_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = gvActiveBidsFinalized_Sales_Amount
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
      Styles.ContentOdd = dmActiveBids.styOddRow
      OnCustomDrawColumnHeader = gvActiveBidsCustomDrawColumnHeader
      object gvActiveBidsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object gvActiveBidsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object gvActiveBidsTotalTimeOnJob: TcxGridDBColumn
        Caption = 'Time on Job (Design Eng)'
        DataBinding.FieldName = 'TotalTimeOnJob'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvActiveBidsTotalTimeOnJobEng: TcxGridDBColumn
        Caption = 'Time on Job (Sales Eng)'
        DataBinding.FieldName = 'TotalTimeOnJobEng'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvActiveBidsSales_Class: TcxGridDBColumn
        Caption = 'Sales Class'
        DataBinding.FieldName = 'Sales_Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 40
      end
      object gvActiveBidsBidtype: TcxGridDBColumn
        Caption = 'Markets'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvActiveBidsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvActiveBidsBuyer: TcxGridDBColumn
        DataBinding.FieldName = 'Buyer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvActiveBidsOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvActiveBidsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvActiveBidsstreet_num: TcxGridDBColumn
        Caption = 'Street #'
        DataBinding.FieldName = 'street_num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object gvActiveBidsstreet_name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'street_name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object gvActiveBidsJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 100
      end
      object gvActiveBidsSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 60
      end
      object gvActiveBidsDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvActiveBidsteam: TcxGridDBColumn
        Caption = 'Team'
        DataBinding.FieldName = 'team'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object gvActiveBidsbidsubmitted: TcxGridDBColumn
        Tag = 1
        Caption = 'Bid Date'
        DataBinding.FieldName = 'bidsubmitted'
        PropertiesClassName = 'TcxDateEditProperties'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object gvActiveBidsbidamount: TcxGridDBColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 75
      end
      object gvActiveBidsLFbid: TcxGridDBColumn
        Caption = 'LF Bid'
        DataBinding.FieldName = 'LFbid'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object gvActiveBidsPercentOfTotal_LFBid: TcxGridDBColumn
        Caption = '% LF Bid'
        DataBinding.FieldName = 'PcntLF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 63
      end
      object gvActiveBidsNumber_Of_Units: TcxGridDBColumn
        Caption = '# Of Units'
        DataBinding.FieldName = 'Number_Of_Units'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
      end
      object gvActiveBidsbidlogtype: TcxGridDBColumn
        Caption = 'Bid Type'
        DataBinding.FieldName = 'bidlogtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvActiveBidsctJobID: TcxGridDBColumn
        DataBinding.FieldName = 'ctJobID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvActiveBidsbidresultdate: TcxGridDBColumn
        Caption = 'Lost Bid Date'
        DataBinding.FieldName = 'bidresultdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsbidresult: TcxGridDBColumn
        Caption = 'Lost Bid Reason'
        DataBinding.FieldName = 'bidresult'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsawardedto: TcxGridDBColumn
        Caption = 'Awarded To'
        DataBinding.FieldName = 'awardedto'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsawardreason: TcxGridDBColumn
        Caption = 'Lost Bid Comments'
        DataBinding.FieldName = 'awardreason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsApproved_Sales: TcxGridDBColumn
        Caption = 'Sales Date'
        DataBinding.FieldName = 'Approved_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsLost_Sales_Date: TcxGridDBColumn
        Caption = 'Lost Sales Date'
        DataBinding.FieldName = 'Lost_Sales_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsSales_Amount: TcxGridDBColumn
        Caption = 'Sales Amount'
        DataBinding.FieldName = 'Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsLF_SIZE: TcxGridDBColumn
        Caption = 'Sales LF'
        DataBinding.FieldName = 'LF_SIZE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsLF_Size_Final: TcxGridDBColumn
        Caption = 'Final LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvActiveBidsJobStage: TcxGridDBColumn
        Caption = 'Job Stage'
        DataBinding.FieldName = 'JobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object grdActiveBidsLevel1: TcxGridLevel
      GridView = gvActiveBids
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1252
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    GradientEndColor = clBtnFace
    Images = dmActiveBids.imgList
    ParentColor = False
    TabOrder = 2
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
      GridLink = grdActiveBids
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 49
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdActiveBids
    end
    object ToolButton3: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 1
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
    object ToolButton4: TToolButton
      Left = 221
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 5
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
      GridLink = grdActiveBids
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 270
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdActiveBids
    end
    object ToolButton2: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 9
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 319
      Top = 0
      Caption = 'btnExport'
      ImageIndex = 15
      OnClick = btnExportClick
    end
    object btnDateRange: TToolButton
      Left = 360
      Top = 0
      Caption = 'btnDateRange'
      ImageIndex = 10
      OnClick = btnDateRangeClick
    end
    object lblDateRange: TcxLabel
      Left = 401
      Top = 10
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 0
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 580
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 612
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 548
    Top = 4
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 448
    Top = 242
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdActiveBids
    PopupMenus = <>
    Left = 446
    Top = 138
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Active Bids for Week Ending'
    Version = 0
    Left = 448
    Top = 187
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdActiveBids
      DateFormat = 1
      PrinterPage.CenterOnPageH = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 300
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed][Page #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        '')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Bid Report'
      ReportDocument.CreationDate = 45427.644371087960000000
      ReportTitle.Font.Charset = ANSI_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -13
      ReportTitle.Font.Name = 'Tahoma'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 446
    Top = 296
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 264
    Top = 344
  end
end
