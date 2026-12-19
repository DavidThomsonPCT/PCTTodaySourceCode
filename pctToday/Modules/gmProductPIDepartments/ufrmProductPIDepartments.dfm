inherited frmProductPIDepartments: TfrmProductPIDepartments
  Left = 2104
  Top = 53
  Caption = 'Product Process Improvement Departments'
  ClientHeight = 778
  ClientWidth = 660
  Position = poOwnerFormCenter
  ExplicitWidth = 678
  ExplicitHeight = 819
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 759
    Width = 660
    ExplicitTop = 759
    ExplicitWidth = 660
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 660
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 368
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductPIDepartments.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProductPIDepartments
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProductPIDepartments
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = frmProductPIDepartmentsDEF.grdProductPIDepartments
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton4: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 172
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 211
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 250
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 297
        Top = 0
        Hint = 'Create a New Permit P F L'
        Caption = 'New Reason'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewClick
      end
      object ToolButton2: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
  end
  object grdProductPIDepartments: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 660
    Height = 718
    Align = alClient
    TabOrder = 2
    object tvProductPIDepartments: TcxGridDBTableView
      OnDblClick = tvProductPIDepartmentsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvProductPIDepartmentsEditing
      DataController.DataSource = dsProductPIDepartments
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'KeyField'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvProductPIDepartmentsMainDepartment
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProductPIDepartmentsUsed
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProductPIDepartmentsMainDepartment
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProductPIDepartmentsUsed
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductPIDepartments.styOddRow
      OnCustomDrawColumnHeader = tvProductPIDepartmentsCustomDrawColumnHeader
      object tvProductPIDepartmentsKeyField: TcxGridDBColumn
        DataBinding.FieldName = 'KeyField'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvProductPIDepartmentsDeptID: TcxGridDBColumn
        Caption = 'Dept ID'
        DataBinding.FieldName = 'DepartmentID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductPIDepartmentsMainDepartment: TcxGridDBColumn
        Caption = 'Main Department'
        DataBinding.FieldName = 'MainDepartment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvProductPIDepartmentsSubDeptID: TcxGridDBColumn
        Caption = 'Sub Dept ID'
        DataBinding.FieldName = 'SubDepartmentID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductPIDepartmentsSubDepartment: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'SubDepartment'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvProductPIDepartmentsUsed: TcxGridDBColumn
        DataBinding.FieldName = 'Used'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
    end
    object lvProductPIDepartments: TcxGridLevel
      GridView = tvProductPIDepartments
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 120
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 150
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 92
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 60
    Top = 184
  end
  object dsProductPIDepartments: TDataSource
    DataSet = qryProductPIDepartments
    Left = 232
    Top = 176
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
    Left = 232
    Top = 80
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdProductPIDepartments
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
      ReportDocument.CreationDate = 44986.585925810180000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryProductPIDepartments: TFDQuery
    Connection = dmProductPIDepartments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ED.ID AS DepartmentID'
      #9',ED.MainDepartment'
      #9',SD.MainDepartmentID'
      #9',SD.ID AS SubDepartmentID'
      #9',SD.SubDepartment'
      
        #9',CAST(ISNULL(ED.ID,'#39#39') AS VARCHAR(10))+ CAST(ISNULL(SD.ID,'#39#39') A' +
        'S VARCHAR(10)) AS KeyField'
      #9',C.Used'
      'FROM ProductPIMainDepartments ED'
      
        #9'LEFT OUTER JOIN ProductPISubDepartments SD ON ISNULL(SD.MainDep' +
        'artmentID,0) = ISNULL(ED.ID,0)'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT MainDepartmentID, SubDepartmentID, COUNT(*) AS Used '
      #9#9' FROM ProductReWorks '
      
        #9#9' GROUP BY MainDepartmentID, SubDepartmentID) C ON ISNULL(C.Mai' +
        'nDepartmentID,0) = ISNULL(ED.ID,0) AND ISNULL(C.SubDepartmentID,' +
        '0) = ISNULL(SD.ID,0)')
    Left = 232
    Top = 144
  end
end
