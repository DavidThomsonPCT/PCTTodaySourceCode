object frmErrorsProcessSteps: TfrmErrorsProcessSteps
  Left = 0
  Top = 0
  Caption = 'Errors Process Steps'
  ClientHeight = 844
  ClientWidth = 982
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
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 982
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    ExplicitLeft = 1
    ExplicitTop = 1
    ExplicitWidth = 912
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmProcessImprovementTasks.ButtonImageList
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 982
    Height = 803
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Giveaways'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 47
    ExplicitWidth = 881
    ExplicitHeight = 570
    object grdErrors: TcxGrid
      Left = 1
      Top = 24
      Width = 974
      Height = 772
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 24
      ExplicitTop = 32
      ExplicitWidth = 817
      ExplicitHeight = 521
      object tvErrors: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsErrorsProcessSteps
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvErrorsMainDept
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProcessImprovementTasks.styOddRow
        object tvErrorsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvErrorsMainDept: TcxGridDBColumn
          Caption = 'Main Department'
          DataBinding.FieldName = 'MainDept'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'MainDept'
          Properties.ListColumns = <
            item
              FieldName = 'MainDept'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsMainDept
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvErrorsSubDept: TcxGridDBColumn
          Caption = 'Sub Department'
          DataBinding.FieldName = 'SubDept'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'SubDept'
          Properties.ListColumns = <
            item
              FieldName = 'SubDept'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSubDept
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvErrorsProcessStep: TcxGridDBColumn
          Caption = 'Process Step'
          DataBinding.FieldName = 'ProcessStep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvErrorsInactiveDate: TcxGridDBColumn
          Caption = 'Inactive Date'
          DataBinding.FieldName = 'InactiveDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsInactiveBy: TcxGridDBColumn
          Caption = 'Inactive By'
          DataBinding.FieldName = 'InactiveBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvErrorsInactiveComments: TcxGridDBColumn
          Caption = 'Inactive Comments'
          DataBinding.FieldName = 'InactiveComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lvErrors: TcxGridLevel
        GridView = tvErrors
      end
    end
  end
  object alDB: TActionList
    Images = dmProcessImprovementTasks.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 472
    Top = 100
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
  object datErrorsProcessSteps: TFDQuery
    Connection = dmProcessImprovementTasks.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ErrorsProcessSteps')
    Left = 160
    Top = 127
  end
  object dsErrorsProcessSteps: TDataSource
    DataSet = datErrorsProcessSteps
    Left = 160
    Top = 183
  end
  object qryMainDept: TFDQuery
    Connection = dmProcessImprovementTasks.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT MainDept'
      'FROM ErrorsProcessSteps '
      'ORDER BY MainDept')
    Left = 136
    Top = 329
  end
  object dsMainDept: TDataSource
    DataSet = qryMainDept
    Left = 136
    Top = 385
  end
  object qrySubDept: TFDQuery
    Connection = dmProcessImprovementTasks.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT SubDept'
      'FROM ErrorsProcessSteps '
      'ORDER BY SubDept')
    Left = 208
    Top = 329
  end
  object dsSubDept: TDataSource
    DataSet = qrySubDept
    Left = 208
    Top = 385
  end
end
