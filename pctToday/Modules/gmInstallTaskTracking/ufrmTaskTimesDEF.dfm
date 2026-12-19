object frmTaskTimesDEF: TfrmTaskTimesDEF
  Left = 0
  Top = 0
  Caption = 'Task Time DEF'
  ClientHeight = 453
  ClientWidth = 549
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 549
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = dmInstallTaskTracking.ButtonImageList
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
  end
  object pnlLookups: TJvCaptionPanel
    Left = 0
    Top = 105
    Width = 549
    Height = 348
    Align = alClient
    Buttons = []
    Caption = 'Task Time'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdLookups: TcxGrid
      Left = -2
      Top = 24
      Width = 541
      Height = 317
      TabOrder = 0
      object tvLookups: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvLookupsEditing
        DataController.DataSource = dsTaskTimes
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLookupsDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Task Time'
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
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallTaskTracking.styOddRow
        OnCustomDrawColumnHeader = tvLookupsCustomDrawColumnHeader
        object tvLookupsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLookupsTaskID: TcxGridDBColumn
          Caption = 'Task ID'
          DataBinding.FieldName = 'TaskID'
          DataBinding.IsNullValueType = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLookupsDescription: TcxGridDBColumn
          Caption = 'Task Time'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 263
        end
        object tvLookupsTimePerTask: TcxGridDBColumn
          Caption = 'Time Per Unit (mins)'
          DataBinding.FieldName = 'TimePerTask'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvLookupsActive: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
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
          Width = 55
        end
        object tvLookupsLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLookupsLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvLookups: TcxGridLevel
        Caption = 'Type'
        GridView = tvLookups
      end
    end
  end
  object pnlTasks: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 549
    Height = 64
    Align = alTop
    Buttons = []
    Caption = 'Task Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel1: TcxLabel
      Left = 19
      Top = 25
      Caption = 'Task'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 45
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 51
      Top = 24
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsTask
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 206
    end
    object cxLabel2: TcxLabel
      Left = 285
      Top = 26
      Caption = 'UOM'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 317
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 323
      Top = 25
      DataBinding.DataField = 'UOM'
      DataBinding.DataSource = dsTask
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 126
    end
  end
  object alDB: TActionList
    Images = dmInstallTaskTracking.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 168
    Top = 200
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
  end
  object datTaskTimes: TFDQuery
    OnNewRecord = datTaskTimesNewRecord
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM InstallTaskTimes'
      'WHERE TaskID = :TaskID')
    Left = 88
    Top = 145
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsTaskTimes: TDataSource
    DataSet = datTaskTimes
    Left = 88
    Top = 201
  end
  object qryTask: TFDQuery
    Connection = dmInstallTaskTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT T.ID'
      #9',T.UOMID'
      #9',U.Description AS UOM'
      #9',T.Description'
      #9',T.Specialty'
      #9',T.LoggedBy'
      #9',T.LoggedDate'
      'FROM InstallTasks T'
      #9'LEFT OUTER JOIN InstallUOM U ON U.ID = T.UOMID'
      'WHERE T.ID = :TaskID')
    Left = 248
    Top = 214
    ParamData = <
      item
        Name = 'TASKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsTask: TDataSource
    DataSet = qryTask
    Left = 248
    Top = 270
  end
end
