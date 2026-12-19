object frmtagTimeTracker: TfrmtagTimeTracker
  Left = 0
  Top = 0
  Caption = 'tagTime Tracker'
  ClientHeight = 299
  ClientWidth = 815
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnltagTracker: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 815
    Height = 258
    Align = alClient
    Buttons = []
    Caption = 'tag Tracker'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdTime: TcxGrid
      Left = 1
      Top = 24
      Width = 807
      Height = 227
      Align = alClient
      TabOrder = 0
      object tvTime: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvTimeEditing
        DataController.DataSource = dsTime
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTagURIT.styOddRow
        OnCustomDrawColumnHeader = tvTimeCustomDrawColumnHeader
        object tvTimeID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          Width = 55
        end
        object tvTimetagMainID: TcxGridDBColumn
          Caption = 'tag ID'
          DataBinding.FieldName = 'tagMainID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimeTaskDate: TcxGridDBColumn
          Caption = 'Task Date'
          DataBinding.FieldName = 'TaskDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvTimeMinutesWorked: TcxGridDBColumn
          Caption = 'Mins Worked'
          DataBinding.FieldName = 'MinutesWorked'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTimeHoursWorked: TcxGridDBColumn
          Caption = 'Hours Worked'
          DataBinding.FieldName = 'HoursWorked'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvTimeUserID: TcxGridDBColumn
          Caption = 'User ID'
          DataBinding.FieldName = 'UserID'
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvTimeStart: TcxGridDBColumn
          DataBinding.FieldName = 'Start'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.AssignedValues.DisplayFormat = True
          Properties.DateButtons = [btnClear, btnNow, btnToday]
          Properties.Kind = ckDateTime
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTimeEnd: TcxGridDBColumn
          DataBinding.FieldName = 'End'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnNow, btnToday]
          Properties.Kind = ckDateTime
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvTimeStartEnd: TcxGridDBColumn
          Caption = 'Mins'
          DataBinding.FieldName = 'StartEnd'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvTimeAdd: TcxGridDBColumn
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Add'
              Default = True
              Kind = bkText
            end>
          Properties.OnButtonClick = tvTimeAddPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvTime: TcxGridLevel
        GridView = tvTime
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 815
    Height = 41
    Align = alTop
    TabOrder = 1
    DesignSize = (
      815
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmTagURIT.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object btnKill: TButton
      Left = 727
      Top = 9
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Kill Project'
      TabOrder = 1
    end
  end
  object datTime: TFDQuery
    OnCalcFields = datTimeCalcFields
    OnNewRecord = datTimeNewRecord
    CachedUpdates = True
    Connection = dmTagURIT.conITAssetsV2
    SQL.Strings = (
      'SELECT *'
      'FROM tagTime'
      'WHERE tagMainID = :tagMainID')
    Left = 72
    Top = 128
    ParamData = <
      item
        Name = 'TAGMAINID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 48
      end>
    object datTimeID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datTimetagMainID: TIntegerField
      FieldName = 'tagMainID'
      Origin = 'tagMainID'
    end
    object datTimeTaskDate: TSQLTimeStampField
      FieldName = 'TaskDate'
      Origin = 'TaskDate'
    end
    object datTimeMinutesWorked: TIntegerField
      FieldName = 'MinutesWorked'
      Origin = 'MinutesWorked'
    end
    object datTimeUserID: TStringField
      FieldName = 'UserID'
      Origin = 'UserID'
      Size = 50
    end
    object datTimeHoursWorked: TFMTBCDField
      FieldName = 'HoursWorked'
      Origin = 'HoursWorked'
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object datTimeStart: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'Start'
      ProviderFlags = []
      DisplayFormat = 'mm/dd/yy HH:MM'
    end
    object datTimeEnd: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'End'
      ProviderFlags = []
    end
    object datTimeStartEnd: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'StartEnd'
      ProviderFlags = []
    end
  end
  object dsTime: TDataSource
    DataSet = datTime
    Left = 144
    Top = 152
  end
  object alDB: TActionList
    Images = dmTagURIT.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 240
    Top = 24
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
    end
  end
end
