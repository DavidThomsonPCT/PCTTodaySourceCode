object frmTimeCardsDEF: TfrmTimeCardsDEF
  Left = 0
  Top = 0
  Caption = 'Time Cards'
  ClientHeight = 769
  ClientWidth = 740
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 297
    Width = 740
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 249
    ExplicitWidth = 345
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 740
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 263
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmJobHours.ButtonImageList
      TabOrder = 0
      object btnNewStatus: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 7
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlDetails: TJvCaptionPanel
    Left = 0
    Top = 300
    Width = 740
    Height = 469
    Align = alClient
    Buttons = []
    Caption = 'Time Card Hours'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdDetail: TcxGrid
      Left = 1
      Top = 24
      Width = 732
      Height = 438
      Align = alClient
      TabOrder = 0
      object tvDetail: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataModeController.GridMode = True
        DataController.DataSource = dsDetail
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a Hours'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmJobHours.styOddRow
        Styles.Header = dmJobHours.styBold
        object tvDetailID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvDetailHeaderID: TcxGridDBColumn
          Caption = 'Header ID'
          DataBinding.FieldName = 'HeaderID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvDetailJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 56
        end
        object tvDetailInstallHours: TcxGridDBColumn
          Caption = 'Install Hours'
          DataBinding.FieldName = 'InstallHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvDetailFixInstallHours: TcxGridDBColumn
          Caption = 'Fix Install Hours'
          DataBinding.FieldName = 'FixInstallHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvDetailWorkorderHours: TcxGridDBColumn
          Caption = 'Workorder Hours'
          DataBinding.FieldName = 'WorkorderHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvDetailDeliveryHours: TcxGridDBColumn
          Caption = 'Delivery Hours'
          DataBinding.FieldName = 'DeliveryHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvDetailComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvDetail: TcxGridLevel
        GridView = tvDetail
      end
    end
  end
  object pnlSubmissions: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 740
    Height = 256
    Align = alTop
    Buttons = []
    Caption = 'Time Card'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdHeader: TcxGrid
      Left = 1
      Top = 24
      Width = 732
      Height = 225
      Align = alClient
      TabOrder = 0
      object tvHeader: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataModeController.GridMode = True
        DataController.DataSource = dsHeader
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvHeadersubmittingUser
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new TimeCard'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmJobHours.styOddRow
        Styles.Header = dmJobHours.styBold
        object tvHeaderID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvHeadersubmittingUser: TcxGridDBColumn
          Caption = 'Submitted By'
          DataBinding.FieldName = 'submittingUser'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvHeaderInstallerName: TcxGridDBColumn
          Caption = 'Installer Name'
          DataBinding.FieldName = 'InstallerName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvHeaderEmployeeID: TcxGridDBColumn
          Caption = 'Employee ID'
          DataBinding.FieldName = 'EmployeeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 89
        end
        object tvHeaderDateStartTime: TcxGridDBColumn
          Caption = 'Worked Date'
          DataBinding.FieldName = 'DateStartTime'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvHeaderTotalHours: TcxGridDBColumn
          Caption = 'Total Hours'
          DataBinding.FieldName = 'TotalHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
      end
      object lvHeader: TcxGridLevel
        GridView = tvHeader
      end
    end
  end
  object datHeader: TADODataSet
    Connection = dmJobHours.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9'ID'#13#10#9',InstallerName'#13#10#9',EmployeeID'#13#10#9',DateStartTime'#13#10#9',T' +
      'otalHours'#13#10#9',submittingUser'#13#10'FROM _dmJobHoursHeader'#13#10'WHERE submi' +
      'ttingUser = :SubmittedUser '#13#10#9'AND InstallerName = :InstallerName' +
      ' '#13#10#9'AND DateStartTime = :WorkedDate'
    Parameters = <
      item
        Name = 'SubmittedUser'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'Carlos Galvan'
      end
      item
        Name = 'InstallerName'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 100
        Value = Null
      end
      item
        Name = 'WorkedDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 44515d
      end>
    Left = 40
    Top = 112
  end
  object datDetail: TADODataSet
    Connection = dmJobHours.conMPCS
    CursorType = ctStatic
    OnNewRecord = datDetailNewRecord
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',HeaderID'#13#10#9',JobNum'#13#10#9',InstallHours'#13#10#9',FixInstall' +
      'Hours'#13#10#9',WorkorderHours'#13#10#9',DeliveryHours'#13#10#9',Comments'#13#10'FROM _dmJo' +
      'bHoursDetail'#13#10'WHERE HeaderID = :ID'
    DataSource = dsHeader
    IndexFieldNames = 'HeaderID'
    MasterFields = 'ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 22864
      end>
    Left = 56
    Top = 376
  end
  object dsHeader: TDataSource
    DataSet = datHeader
    Left = 40
    Top = 160
  end
  object dsDetail: TDataSource
    DataSet = datDetail
    Left = 56
    Top = 424
  end
  object alDB: TActionList
    Images = dmJobHours.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 200
    Top = 160
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 5
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 6
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 7
    end
  end
  object cmdChangeLog: TADOCommand
    Connection = dmJobHours.conMPCS
    Parameters = <>
    Left = 200
    Top = 105
  end
  object qryEmployeeID: TADODataSet
    Connection = dmJobHours.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT MAX(ID) AS ID FROM Training_Employees WHERE FullName = :I' +
      'nstallerName'
    Parameters = <
      item
        Name = 'InstallerName'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 101
        Value = Null
      end>
    Left = 208
    Top = 396
  end
end
