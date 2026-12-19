object frmTimeCardsDEF: TfrmTimeCardsDEF
  Left = 0
  Top = 0
  Caption = 'Time Cards'
  ClientHeight = 769
  ClientWidth = 1699
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 41
    Width = 1699
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 249
    ExplicitWidth = 345
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1699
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
      Images = dmTimeCards.ButtonImageList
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
    Top = 44
    Width = 1699
    Height = 725
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Time Card Hours'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdDetail: TcxGrid
      Left = 1
      Top = 24
      Width = 1691
      Height = 694
      Align = alClient
      TabOrder = 0
      object tvDetail: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataModeController.GridMode = True
        DataController.DataSource = dsTimeCards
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
        OptionsData.Deleting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTimeCards.styOddRow
        Styles.Header = dmTimeCards.styBold
        object tvDetailID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvDetailSubmittedByID: TcxGridDBColumn
          Caption = 'Submitted By ID'
          DataBinding.FieldName = 'SubmittedByID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvDetailEmployeeID: TcxGridDBColumn
          Caption = 'Employee ID'
          DataBinding.FieldName = 'EmployeeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvDetailSubmittedBy: TcxGridDBColumn
          Caption = 'Submitted By'
          DataBinding.FieldName = 'SubmittedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvDetailSubmittedBadgeNumber: TcxGridDBColumn
          Caption = 'Submitted Badge Number'
          DataBinding.FieldName = 'SubmittedBadgeNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvDetailEmployee: TcxGridDBColumn
          DataBinding.FieldName = 'Employee'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvDetailEmployeeBadgeNumber: TcxGridDBColumn
          Caption = 'Employee Badge Number'
          DataBinding.FieldName = 'EmployeeBadgeNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvDetailDateWorked: TcxGridDBColumn
          Caption = 'Date Worked'
          DataBinding.FieldName = 'DateWorked'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvDetailJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvDetailJobHours: TcxGridDBColumn
          Caption = 'Job Hours'
          DataBinding.FieldName = 'JobHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 109
        end
        object tvDetailInstallHours: TcxGridDBColumn
          Caption = 'Install Hours'
          DataBinding.FieldName = 'InstallHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvDetailInstallFixHours: TcxGridDBColumn
          Caption = 'Install Fix Hours'
          DataBinding.FieldName = 'InstallFixHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvDetailWorkOrderhours: TcxGridDBColumn
          Caption = 'Work Order Hours'
          DataBinding.FieldName = 'WorkOrderhours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvDetailDeliveryHours: TcxGridDBColumn
          Caption = 'Delivery Hours'
          DataBinding.FieldName = 'DeliveryHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvDetailTouchUpDetailHours: TcxGridDBColumn
          Caption = 'TouchUp / Detail Hours'
          DataBinding.FieldName = 'TouchUpDetailHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvDetailFieldMeasureHours: TcxGridDBColumn
          Caption = 'Field Measure Hours'
          DataBinding.FieldName = 'FieldMeasureHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvDetailTileFloorHours: TcxGridDBColumn
          Caption = 'Tile Floor Hours'
          DataBinding.FieldName = 'TileFloorHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvDetailSolidSurfaceHours: TcxGridDBColumn
          Caption = 'Solid Surface Hours'
          DataBinding.FieldName = 'SolidSurfaceHours'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvDetailComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvDetailPrevailingWageJob: TcxGridDBColumn
          Caption = 'Prevailing Wage Job'
          DataBinding.FieldName = 'PrevailingWageJob'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvDetail: TcxGridLevel
        GridView = tvDetail
      end
    end
  end
  object alDB: TActionList
    Images = dmTimeCards.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 64
    Top = 312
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
      OnExecute = acNewExecute
    end
  end
  object datTimeCards: TADODataSet
    Connection = dmTimeCards.conMPCS
    CursorType = ctStatic
    CommandText = 
      'DECLARE @EMPLOYEENAME VARCHAR(150) = :EmployeeName'#13#10'DECLARE @DAT' +
      'EWORKED DATETIME = :Date '#13#10'DECLARE @ID INT = :ID'#13#10#13#10'IF ISNULL(@I' +
      'D, 0) = 0'#13#10'BEGIN'#13#10#9'SELECT * '#13#10#9'FROM TimeCards'#13#10#9'WHERE Employee =' +
      ' @EMPLOYEENAME'#13#10#9#9'AND DateWorked = @DATEWORKED'#13#10'END'#13#10'ELSE'#13#10'BEGIN' +
      #13#10#9'SELECT * '#13#10#9'FROM TimeCards'#13#10#9'WHERE ID = @ID'#13#10'END'
    Parameters = <
      item
        Name = 'EmployeeName'
        DataType = ftString
        Size = 50
        Value = 'Jonah Bolanos'
      end
      item
        Name = 'Date'
        DataType = ftDateTime
        Size = -1
        Value = 45569d
      end
      item
        Name = 'ID'
        Size = -1
        Value = Null
      end>
    Left = 72
    Top = 180
  end
  object dsTimeCards: TDataSource
    DataSet = datTimeCards
    Left = 72
    Top = 236
  end
end
