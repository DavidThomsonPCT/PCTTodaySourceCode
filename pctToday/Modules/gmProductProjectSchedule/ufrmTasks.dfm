object frmTasks: TfrmTasks
  Left = 0
  Top = 0
  Caption = 'Tasks'
  ClientHeight = 461
  ClientWidth = 583
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 583
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 258
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductProjectSchedule.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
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
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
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
  object pnlTasks: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 583
    Height = 420
    Align = alClient
    Buttons = []
    Caption = 'Tasks'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdTasks: TcxGrid
      Left = 1
      Top = 24
      Width = 575
      Height = 389
      Align = alClient
      TabOrder = 0
      object tvTasks: TcxGridDBTableView
        OnDblClick = tvTasksDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvTasksEditing
        DataController.DataSource = dsTaskList
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvTasksTaskName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvTasksTaskName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductProjectSchedule.styOddRow
        OnCustomDrawColumnHeader = tvTasksCustomDrawColumnHeader
        object tvTasksID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
        end
        object tvTasksProductLineID: TcxGridDBColumn
          DataBinding.FieldName = 'ProductLineID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
        end
        object tvTasksProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvTasksProductLineStylesGetContentStyle
          Width = 99
        end
        object tvTasksTaskName: TcxGridDBColumn
          Caption = 'Task Name'
          DataBinding.FieldName = 'TaskName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 212
        end
        object tvTasksTaskReferenceStart: TcxGridDBColumn
          Caption = 'Task Reference Start'
          DataBinding.FieldName = 'TaskReferenceStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'TaskReferenceStart'
          Properties.ListColumns = <
            item
              FieldName = 'TaskReferenceStart'
            end>
          Properties.ListSource = dsStartReference
          HeaderAlignmentHorz = taCenter
          Width = 176
        end
        object tvTasksUsedCount: TcxGridDBColumn
          Caption = 'Used Count'
          DataBinding.FieldName = 'UsedCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvTasks: TcxGridLevel
        GridView = tvTasks
      end
    end
  end
  object qryTaskList: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' T.ID'
      #9',T.ProductLineID'
      #9',T.TaskName'
      #9',T.TaskReferenceStart'
      #9',P.ProductLine'
      
        #9',(SELECT COUNT(*) FROM ProjectJobTaskSchedule WHERE TaskID = T.' +
        'ID) AS UsedCount'
      'FROM ProductProjectTasks T'
      #9'INNER JOIN ProductLine P ON P.ID = T.ProductLineID')
    Left = 132
    Top = 208
  end
  object dsTaskList: TDataSource
    DataSet = qryTaskList
    Left = 164
    Top = 208
  end
  object qryStartReference: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ProductProjectReferenceStart'
      'ORDER BY TaskReferenceStart')
    Left = 120
    Top = 281
  end
  object dsStartReference: TDataSource
    DataSet = qryStartReference
    Left = 160
    Top = 281
  end
end
