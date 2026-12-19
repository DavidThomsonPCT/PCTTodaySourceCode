object frmEmployeeSkillMatrix: TfrmEmployeeSkillMatrix
  Left = 0
  Top = 0
  Caption = 'Employee Skill Matrix'
  ClientHeight = 828
  ClientWidth = 1505
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1505
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1096
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 469
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmShopStaffing.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSkills
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetGridClick
        GridLink = grdSkills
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
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxPrinter
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxPrinter
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxPrinter
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSkills
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSkills
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 7
      end
      object ToolButton4: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object ToolButton6: TToolButton
        Left = 344
        Top = 0
        Action = acSave
        ImageIndex = 8
      end
      object ToolButton7: TToolButton
        Left = 383
        Top = 0
        Action = acCancel
        ImageIndex = 9
      end
      object ToolButton5: TToolButton
        Left = 422
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object ToolButton8: TToolButton
        Left = 430
        Top = 0
        Action = acAdd
        ImageIndex = 10
      end
    end
  end
  object grdSkills: TcxGrid
    Left = 0
    Top = 41
    Width = 1505
    Height = 787
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1096
    object tvSkills: TcxGridDBTableView
      OnEditing = tvSkillsEditing
      DataController.DataSource = dsSkills
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'EmployeeID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.HideSelection = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      OnCustomDrawColumnHeader = tvSkillsCustomDrawColumnHeader
      object tvSkillsEmployeeID: TcxGridDBColumn
        Caption = 'Emp. ID'
        DataBinding.FieldName = 'EmployeeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSkillsFullName: TcxGridDBColumn
        Caption = 'Emp. Name'
        DataBinding.FieldName = 'FullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSkillsHomeDept: TcxGridDBColumn
        Caption = 'Home Dept.'
        DataBinding.FieldName = 'HomeDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSkillsEngineering: TcxGridDBColumn
        DataBinding.FieldName = 'Engineering'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsMilling: TcxGridDBColumn
        DataBinding.FieldName = 'Milling'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsFaceFrame: TcxGridDBColumn
        DataBinding.FieldName = 'Face Frame'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsNailing: TcxGridDBColumn
        DataBinding.FieldName = 'Nailing'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsSanding: TcxGridDBColumn
        DataBinding.FieldName = 'Sanding'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsDoor: TcxGridDBColumn
        DataBinding.FieldName = 'Door'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsFinishing: TcxGridDBColumn
        DataBinding.FieldName = 'Finishing'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsFinishingSwing: TcxGridDBColumn
        DataBinding.FieldName = 'Finishing Swing Shift'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsCustom: TcxGridDBColumn
        DataBinding.FieldName = 'Custom'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsFinalAssembly: TcxGridDBColumn
        DataBinding.FieldName = 'Final Assembly'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsStorage: TcxGridDBColumn
        DataBinding.FieldName = 'Storage'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsWorkOrder: TcxGridDBColumn
        DataBinding.FieldName = 'Work Order'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSkillsMouldingMaintenance: TcxGridDBColumn
        DataBinding.FieldName = 'Moulding & Maintenance'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = '1'
          end
          item
            Description = 'No'
            Value = '0'
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object lvSkills: TcxGridLevel
      GridView = tvSkills
    end
  end
  object dsSkills: TDataSource
    DataSet = datSkills
    Left = 320
    Top = 160
  end
  object ActionList1: TActionList
    Images = dmShopStaffing.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 560
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acAdd: TAction
      Caption = 'Add Employee'
      Hint = 'Add Employee'
      ImageIndex = 2
      OnExecute = acAddExecute
    end
  end
  object dxPrinter: TdxComponentPrinter
    CurrentLink = dxPrinterLink1
    Version = 0
    Left = 608
    PixelsPerInch = 96
    object dxPrinterLink1: TdxCustomContainerReportLink
      PrinterPage.DMPaper = 5
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 200
      PrinterPage.Margins.Left = 170
      PrinterPage.Margins.Right = 170
      PrinterPage.Margins.Top = 200
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 14000
      PrinterPage.ScaleFactor = 90
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45534.303834432870000000
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object datSkills: TFDQuery
    AfterOpen = datSkillsAfterOpen
    CachedUpdates = True
    Connection = dmShopStaffing.conMPCS
    SQL.Strings = (
      'SELECT CT.EmployeeID'
      #9',E.FullName'
      #9',E.SubDept As HomeDept'
      
        #9',MIN(CASE WHEN D.Department = '#39'Engineering'#39' THEN CAST(CT.CrossT' +
        'rained AS CHAR(1)) END) AS '#39'Engineering'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Milling'#39' THEN CAST(CT.CrossTrain' +
        'ed AS CHAR(1)) END) AS '#39'Milling'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Face Frame'#39' THEN CAST(CT.CrossTr' +
        'ained AS CHAR(1)) END) AS '#39'Face Frame'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Nailing'#39' THEN CAST(CT.CrossTrain' +
        'ed AS CHAR(1)) END) AS '#39'Nailing'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Sanding'#39' THEN CAST(CT.CrossTrain' +
        'ed AS CHAR(1)) END) AS '#39'Sanding'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Door'#39' THEN CAST(CT.CrossTrained ' +
        'AS CHAR(1)) END) AS '#39'Door'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Finishing'#39' THEN CAST(CT.CrossTra' +
        'ined AS CHAR(1)) END) AS '#39'Finishing'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Finishing Swing Shift'#39' THEN CAST' +
        '(CT.CrossTrained AS CHAR(1)) END) AS '#39'Finishing Swing Shift'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Custom'#39' THEN CAST(CT.CrossTraine' +
        'd AS CHAR(1)) END) AS '#39'Custom'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Final Assembly'#39' THEN CAST(CT.Cro' +
        'ssTrained AS CHAR(1)) END) AS '#39'Final Assembly'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Storage'#39' THEN CAST(CT.CrossTrain' +
        'ed AS CHAR(1)) END) AS '#39'Storage'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Work Order'#39' THEN CAST(CT.CrossTr' +
        'ained AS CHAR(1)) END) AS '#39'Work Order'#39' '
      
        #9',MIN(CASE WHEN D.Department = '#39'Moulding & Maintenance'#39' THEN CAS' +
        'T(CT.CrossTrained AS CHAR(1)) END) AS '#39'Moulding & Maintenance'#39' '
      'FROM Training_CrossTrained CT'
      #9'INNER JOIN Training_Employees E ON E.ID = CT.EmployeeID'
      
        #9'INNER JOIN Training_Department D ON D.Department = CT.CrossDepa' +
        'rtment'
      'GROUP BY '
      #9'CT.EmployeeID'
      #9',E.FullName'
      #9',E.SubDept'
      'ORDER BY E.SubDept, E.FullName')
    Left = 240
    Top = 160
    object datSkillsEmployeeID: TIntegerField
      FieldName = 'EmployeeID'
      Origin = 'EmployeeID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object datSkillsFullName: TWideStringField
      FieldName = 'FullName'
      Origin = 'FullName'
      ReadOnly = True
      Size = 101
    end
    object datSkillsHomeDept: TWideStringField
      FieldName = 'HomeDept'
      Origin = 'HomeDept'
      Size = 50
    end
    object datSkillsEngineering: TStringField
      FieldName = 'Engineering'
      Origin = 'Engineering'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsMilling: TStringField
      FieldName = 'Milling'
      Origin = 'Milling'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsFaceFrame: TStringField
      FieldName = 'Face Frame'
      Origin = '[Face Frame]'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsNailing: TStringField
      FieldName = 'Nailing'
      Origin = 'Nailing'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsSanding: TStringField
      FieldName = 'Sanding'
      Origin = 'Sanding'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsDoor: TStringField
      FieldName = 'Door'
      Origin = 'Door'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsFinishing: TStringField
      FieldName = 'Finishing'
      Origin = 'Finishing'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsFinishingSwingShift: TStringField
      FieldName = 'Finishing Swing Shift'
      Origin = '[Finishing Swing Shift]'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsCustom: TStringField
      FieldName = 'Custom'
      Origin = 'Custom'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsFinalAssembly: TStringField
      FieldName = 'Final Assembly'
      Origin = '[Final Assembly]'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsStorage: TStringField
      FieldName = 'Storage'
      Origin = 'Storage'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsWorkOrder: TStringField
      FieldName = 'Work Order'
      Origin = '[Work Order]'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
    object datSkillsMouldingMaintenance: TStringField
      FieldName = 'Moulding & Maintenance'
      Origin = '[Moulding & Maintenance]'
      ProviderFlags = []
      FixedChar = True
      Size = 1
    end
  end
  object datCrossTrained: TFDQuery
    Connection = dmShopStaffing.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM Training_CrossTrained')
    Left = 144
    Top = 160
  end
end
