object frmWorkFlowDepartments: TfrmWorkFlowDepartments
  Left = 0
  Top = 0
  Caption = 'Departments'
  ClientHeight = 610
  ClientWidth = 490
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
    Width = 490
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmWorkFlows.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acPost
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 490
    Height = 569
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object grdWorkFlowDepartments: TcxGrid
      Left = 1
      Top = 1
      Width = 488
      Height = 567
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvWorkFlowDepartments: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsWorkFlowDepartments
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvWorkFlowDepartmentsDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Department'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWorkFlows.styOddRow
        Styles.Header = dmWorkFlows.styBold
        OnCustomDrawColumnHeader = tvWorkFlowDepartmentsCustomDrawColumnHeader
        object tvWorkFlowDepartmentsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvWorkFlowDepartmentsDescription: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvWorkFlowDepartmentsApplication: TcxGridDBColumn
          Caption = 'Sort Order'
          DataBinding.FieldName = 'SortOrder'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lvWorkFlowDepartments: TcxGridLevel
        GridView = tvWorkFlowDepartments
      end
    end
  end
  object alDB: TActionList
    Images = dmWorkFlows.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 152
    Top = 120
    object acNew: TAction
      Category = 'DBAction'
      Caption = '&New'
      Hint = 'Click to create a Finish Type'
      ShortCut = 16429
      OnExecute = acNewExecute
    end
    object acPost: TAction
      Category = 'DBAction'
      Caption = '&Post'
      Hint = 'Post all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acPostExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsWorkFlowDepartments: TDataSource
    DataSet = datWorkFlowDepartments
    Left = 160
    Top = 176
  end
  object datWorkFlowDepartments: TFDQuery
    BeforePost = datWorkFlowDepartmentsBeforePost
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT * '
      'FROM WorkFlowDepartments')
    Left = 128
    Top = 177
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT COUNT(*) AS TypeCount '
      'FROM WorkFlowDepartments'
      'WHERE Description = :Description'
      '')
    Left = 320
    Top = 153
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
