inherited frmBusinessType: TfrmBusinessType
  Left = 2104
  Top = 53
  Caption = 'Business Type'
  ClientHeight = 381
  ClientWidth = 986
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1004
  ExplicitHeight = 422
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 362
    Width = 986
    ExplicitTop = 362
    ExplicitWidth = 986
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 986
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 258
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmBusinessType.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBusinessType
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBusinessType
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
    end
  end
  object grdBusinessType: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 986
    Height = 321
    Align = alClient
    TabOrder = 2
    object tvBusinessType: TcxGridDBTableView
      OnDblClick = tvBusinessTypeDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvBusinessTypeEditing
      DataController.DataSource = dsBusinessType
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvBusinessTypeDescription
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvBusinessTypeUsed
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
      Styles.ContentOdd = dmBusinessType.styOddRow
      OnCustomDrawColumnHeader = tvBusinessTypeCustomDrawColumnHeader
      object tvBusinessTypeID: TcxGridDBColumn
        Caption = 'Reason ID'
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvBusinessTypeUsed: TcxGridDBColumn
        Caption = 'Reason Count by Date Range'
        DataBinding.FieldName = 'Used'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object tvBusinessTypeDescription: TcxGridDBColumn
        Caption = 'Business Type'
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 171
      end
      object tvBusinessTypeRequirement: TcxGridDBColumn
        Caption = 'BusinessType "Requirement"'
        DataBinding.FieldName = 'Requirement'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 486
      end
      object tvBusinessTypeCalculateStatusStage: TcxGridDBColumn
        Caption = 'Calculate Status & Stage'
        DataBinding.FieldName = 'CalculateStatusStage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 89
      end
      object tvBusinessTypeClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvBusinessTypeClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvBusinessType: TcxGridLevel
      GridView = tvBusinessType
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
  object qryBusinessType: TADODataSet
    Connection = dmBusinessType.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'B.* '#13#10#9',(SELECT COUNT(C.ID) FROM Contractor C '#13#10#9'  WHE' +
      'RE C.BusinessTypeID = B.ID) AS Used'#13#10'FROM BusinessType B'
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
        Name = 'CalculateStatusStage'
        Attributes = [faFixed]
        DataType = ftBoolean
      end
      item
        Name = 'Used'
        Attributes = [faReadonly, faFixed]
        DataType = ftInteger
      end>
    Parameters = <>
    StoreDefs = True
    Left = 496
    Top = 200
  end
  object dsBusinessType: TDataSource
    DataSet = qryBusinessType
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
      Component = grdBusinessType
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
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44910.656940393520000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
