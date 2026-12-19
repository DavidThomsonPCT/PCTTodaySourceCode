inherited frmErrorsSubDeptUsers: TfrmErrorsSubDeptUsers
  Left = 2104
  Top = 53
  Caption = 'Users Allow to see SubDepartments'
  ClientHeight = 791
  ClientWidth = 508
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 526
  ExplicitHeight = 832
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 772
    Width = 508
    ExplicitTop = 772
    ExplicitWidth = 508
  end
  object grdErrorsSubDeptUsers: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 508
    Height = 731
    Align = alClient
    TabOrder = 1
    object tvErrorsSubDeptUsers: TcxGridDBTableView
      DataController.DataSource = dsAllow
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'SubDepartmentID;UserID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmErrorsSubDeptUsers.styOddRow
      OnCustomDrawColumnHeader = tvErrorsSubDeptUsersCustomDrawColumnHeader
      object tvErrorsSubDeptUsersUserID: TcxGridDBColumn
        Caption = 'User'
        DataBinding.FieldName = 'UserID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'UserID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsUsers
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvErrorsSubDeptUsersSubDepartmentID: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'SubDepartmentID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SubDeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSubDepts
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvErrorsSubDeptUsersAllow: TcxGridDBColumn
        DataBinding.FieldName = 'Allow'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 91
      end
    end
    object lvErrorsSubDeptUsers: TcxGridLevel
      GridView = tvErrorsSubDeptUsers
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 508
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 416
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmErrorsSubDeptUsers.ButtonImageList
      TabOrder = 0
      object ToolButton4: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton5: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 86
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrorsSubDeptUsers
      end
      object btnResetGrid: TPCTResetGrid
        Left = 125
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrorsSubDeptUsers
      end
      object ToolButton1: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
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
      object btnCollapseAll: TPCTCollapseAll
        Left = 297
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrorsSubDeptUsers
      end
      object btnExpandAll: TPCTExpandAll
        Left = 336
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrorsSubDeptUsers
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 250
    Top = 116
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 287
    Top = 116
  end
  inherited tmrCheckUpdate: TTimer
    Left = 214
    Top = 116
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 323
    Top = 116
  end
  object dsAllow: TDataSource
    DataSet = datAllow
    Left = 112
    Top = 352
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 360
    Top = 116
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdErrorsSubDeptUsers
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
      ReportDocument.CreationDate = 45590.559822488420000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object datAllow: TFDQuery
    Connection = dmErrorsSubDeptUsers.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM ErrorsSubDeptUsers')
    Left = 112
    Top = 296
  end
  object qrySubDepts: TFDQuery
    Connection = dmErrorsSubDeptUsers.conMPCS
    SQL.Strings = (
      'SELECT SubDeptID, Description '
      'FROM ErrorSubDepartments '
      'WHERE DeptID = 1'
      'ORDER BY Description')
    Left = 272
    Top = 312
  end
  object qryUsers: TFDQuery
    Connection = dmErrorsSubDeptUsers.conMPCS
    SQL.Strings = (
      'SELECT UserID'
      'FROM gasBinder.dbo.Users'
      'WHERE Status = '#39'ENABLED'#39
      'ORDER BY UserID')
    Left = 272
    Top = 368
  end
  object dsSubDepts: TDataSource
    DataSet = qrySubDepts
    Left = 304
    Top = 312
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 304
    Top = 368
  end
  object ActionList1: TActionList
    Images = dmErrorsSubDeptUsers.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 104
    Top = 200
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
end
