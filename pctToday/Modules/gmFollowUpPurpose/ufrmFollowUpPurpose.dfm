inherited frmFollowUpPurpose: TfrmFollowUpPurpose
  Left = 2104
  Top = 53
  Caption = 'FollowUp Purpose'
  ClientHeight = 381
  ClientWidth = 1209
  Position = poOwnerFormCenter
  ExplicitWidth = 1227
  ExplicitHeight = 422
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 362
    Width = 1209
    ExplicitTop = 362
    ExplicitWidth = 1209
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1209
    Height = 41
    Align = alTop
    TabOrder = 1
    object lblDateRange: TLabel
      Left = 318
      Top = 6
      Width = 104
      Height = 13
      Caption = 'Start Date: 1/1/2007 '
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 297
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmFollowUpPurpose.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPurpose
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPurpose
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 211
        Top = 0
        Hint = 'Create a New Permit P F L'
        Caption = 'New Reason'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewClick
      end
      object ToolButton2: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 258
        Top = 0
        Hint = 'Date Range for Reason Used Count'
        Caption = 'Date Range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
    end
  end
  object grdPurpose: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1209
    Height = 321
    Align = alClient
    TabOrder = 2
    object tvPurpose: TcxGridDBTableView
      OnDblClick = tvPurposeDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvPurposeEditing
      DataController.DataSource = dsPurpose
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPurposeDescription
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPurposeUsed
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmFollowUpPurpose.styOddRow
      OnCustomDrawColumnHeader = tvPurposeCustomDrawColumnHeader
      object tvPurposePurposeID: TcxGridDBColumn
        Caption = 'Reason ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPurposeUsed: TcxGridDBColumn
        Caption = 'Reason Count by Date Range'
        DataBinding.FieldName = 'Used'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvPurposeDescription: TcxGridDBColumn
        Caption = 'FollowUp Purpose'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 171
      end
      object tvPurposeRequirement: TcxGridDBColumn
        Caption = 'FollowUp Purpose "Requirement"'
        DataBinding.FieldName = 'Requirement'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 400
      end
      object tvPurposeClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPurposeClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPurposeClosedReason: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'ClosedReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 400
      end
    end
    object lvPurpose: TcxGridLevel
      GridView = tvPurpose
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 60
  end
  object qryPurpose: TADODataSet
    Connection = dmFollowUpPurpose.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10'SELECT '#13#10#9'FP.* '#13#10#9',(SELECT COUNT(LF.ID) FROM Lea' +
      'ds_FollowUp LF '#13#10#9'  WHERE LF.PurposeID = FP.ID'#13#10#9#9'AND CONVERT(VA' +
      'RCHAR(10),LF.EntryDate,120) BETWEEN CONVERT(VARCHAR(10),@STARTDA' +
      'TE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)) AS Used'#13#10'FROM Fol' +
      'lowUpPurpose FP'
    FieldDefs = <
      item
        Name = 'ID'
        Attributes = [faReadonly, faFixed]
        DataType = ftInteger
      end
      item
        Name = 'Description'
        DataType = ftWideString
        Size = 200
      end
      item
        Name = 'Requirement'
        DataType = ftWideString
        Size = 500
      end
      item
        Name = 'ClosedBy'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'ClosedDate'
        Attributes = [faFixed]
        DataType = ftDateTime
      end
      item
        Name = 'ClosedReason'
        DataType = ftWideString
        Size = 500
      end
      item
        Name = 'Used'
        Attributes = [faReadonly, faFixed]
        DataType = ftInteger
      end>
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44243d
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        Size = -1
        Value = 44608d
      end>
    StoreDefs = True
    Left = 496
    Top = 200
  end
  object dsPurpose: TDataSource
    DataSet = qryPurpose
    Left = 496
    Top = 264
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 208
    Top = 264
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 288
    Top = 128
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPurpose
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44635.511656851850000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
