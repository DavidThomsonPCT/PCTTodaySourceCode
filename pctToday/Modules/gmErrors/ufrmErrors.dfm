inherited frmErrors: TfrmErrors
  Left = 2104
  Top = 53
  Caption = 'Errors'
  ClientHeight = 778
  ClientWidth = 813
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 831
  ExplicitHeight = 819
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 759
    Width = 813
    ExplicitTop = 759
    ExplicitWidth = 813
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 813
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
      Images = dmErrors.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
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
        GridLink = grdErrors
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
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
    object btnMainDepartments: TButton
      Left = 375
      Top = 8
      Width = 114
      Height = 25
      Caption = 'Main Departments'
      TabOrder = 1
      OnClick = btnMainDepartmentsClick
    end
    object btnSubDepartments: TButton
      Left = 511
      Top = 8
      Width = 114
      Height = 25
      Caption = 'Sub Departments'
      TabOrder = 2
      OnClick = btnSubDepartmentsClick
    end
    object btnProcessSteps: TButton
      Left = 647
      Top = 8
      Width = 114
      Height = 25
      Caption = 'Process Steps'
      TabOrder = 3
      OnClick = btnProcessStepsClick
    end
  end
  object grdErrors: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 813
    Height = 718
    Align = alClient
    TabOrder = 2
    object tvErrors: TcxGridDBTableView
      OnEditing = tvErrorsEditing
      DataController.DataSource = dsErrors
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'KeyField'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvErrorsMainDepartment
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvErrorsUsed
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvErrorsMainDepartment
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvErrorsUsed
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmErrors.styOddRow
      OnCustomDrawColumnHeader = tvErrorsCustomDrawColumnHeader
      object tvErrorsKeyField: TcxGridDBColumn
        DataBinding.FieldName = 'KeyField'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvErrorsDeptID: TcxGridDBColumn
        Caption = 'Dept ID'
        DataBinding.FieldName = 'DeptID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvErrorsMainDepartment: TcxGridDBColumn
        Caption = 'Main Department'
        DataBinding.FieldName = 'MainDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvErrorsSubDeptID: TcxGridDBColumn
        Caption = 'Sub Dept ID'
        DataBinding.FieldName = 'SubDeptID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvErrorsSubDepartment: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'SubDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvErrorsManager: TcxGridDBColumn
        DataBinding.FieldName = 'Manager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvErrorsMainErrorID: TcxGridDBColumn
        Caption = 'Main Error ID'
        DataBinding.FieldName = 'MainErrorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvErrorsErrorMain: TcxGridDBColumn
        Caption = 'Error Main'
        DataBinding.FieldName = 'ErrorMain'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvErrorsUsed: TcxGridDBColumn
        DataBinding.FieldName = 'Used'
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
    object lvErrors: TcxGridLevel
      GridView = tvErrors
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
  object dsErrors: TDataSource
    DataSet = qryErrors
    Left = 264
    Top = 144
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
      Component = grdErrors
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
      ReportDocument.CreationDate = 44960.423211284720000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryErrors: TFDQuery
    Connection = dmErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ED.DeptID'
      #9',ED.Description AS MainDepartment'
      #9',SD.SubDeptID'
      #9',SD.Description AS SubDepartment'
      #9',SD.Manager'
      #9',EM.MainErrorID'
      #9',EM.Description AS ErrorMain'
      
        #9',CAST(ISNULL(ED.DeptID,'#39#39') AS VARCHAR(10))+ CAST(ISNULL(SD.SubD' +
        'eptID,'#39#39') AS VARCHAR(10))+ CAST(ISNULL(EM.MainErrorID,'#39#39') AS VAR' +
        'CHAR(10)) AS KeyField'
      #9',C.Used'
      'FROM ErrorDepartments ED'
      
        #9'LEFT OUTER JOIN ErrorSubDepartments SD ON ISNULL(SD.DeptID,0) =' +
        ' ISNULL(ED.DeptID,0)'
      
        #9'LEFT OUTER JOIN ErrorsMain EM ON ISNULL(EM.MainDeptID,0) = ISNU' +
        'LL(ED.DeptID,0)'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT MainDept, SubDept, MainError, COUNT(*) AS Used '
      #9#9' FROM CompanyErrors '
      
        #9#9' GROUP BY MainDept, SubDept, MainError) C ON ISNULL(C.MainDept' +
        ',0) = ISNULL(ED.DeptID,0) AND ISNULL(C.SubDept,0) = ISNULL(SD.Su' +
        'bDeptID,0) AND ISNULL(C.MainError,0) = ISNULL(EM.MainErrorID,0)')
    Left = 232
    Top = 144
  end
end
