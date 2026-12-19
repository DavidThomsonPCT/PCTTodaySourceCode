inherited frmProductPIDepartmentsDEF: TfrmProductPIDepartmentsDEF
  Left = 2104
  Top = 53
  Caption = 'ProductPIDepartments Data Entry'
  ClientHeight = 677
  ClientWidth = 544
  Position = poOwnerFormCenter
  ExplicitWidth = 562
  ExplicitHeight = 718
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 658
    Width = 544
    ExplicitTop = 658
    ExplicitWidth = 544
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 544
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProductPIDepartments.ButtonImageList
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlError: TJvCaptionPanel [2]
    Left = 0
    Top = 41
    Width = 544
    Height = 617
    Align = alClient
    Buttons = []
    Caption = 'ProductPIDepartments'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdProductPIDepartments: TcxGrid
      Left = 1
      Top = 24
      Width = 536
      Height = 586
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdProductPIDepartmentsActiveTabChanged
      object tvMainDept: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsMainDept
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvMainDeptDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Department'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductPIDepartments.styOddRow
        object tvMainDeptDeptID: TcxGridDBColumn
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
        object tvMainDeptDescription: TcxGridDBColumn
          DataBinding.FieldName = 'MainDepartment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 487
        end
      end
      object tvSubDept: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsSubDept
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSubDeptDeptID
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Sub Department'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductPIDepartments.styOddRow
        object tvSubDeptSubDeptID: TcxGridDBColumn
          Caption = 'Sub Dept ID'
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
        object tvSubDeptDeptID: TcxGridDBColumn
          Caption = 'Main Dept.'
          DataBinding.FieldName = 'MainDepartmentID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'MainDepartment'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDepts
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 204
        end
        object tvSubDeptDescription: TcxGridDBColumn
          DataBinding.FieldName = 'SubDepartment'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 287
        end
      end
      object lvMainDept: TcxGridLevel
        Caption = 'Main Department'
        GridView = tvMainDept
      end
      object lvSubDept: TcxGridLevel
        Caption = 'Sub Department'
        GridView = tvSubDept
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 269
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 326
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 212
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 156
    Top = 8
  end
  object alDB: TActionList
    Images = dmProductPIDepartments.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 336
    Top = 144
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
  object datMainDept: TFDQuery
    Connection = dmProductPIDepartments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROm ProductPIMainDepartments')
    Left = 136
    Top = 169
  end
  object datSubDept: TFDQuery
    Connection = dmProductPIDepartments.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductPISubDepartments')
    Left = 136
    Top = 217
  end
  object dsMainDept: TDataSource
    DataSet = datMainDept
    Left = 200
    Top = 169
  end
  object dsSubDept: TDataSource
    DataSet = datSubDept
    Left = 200
    Top = 217
  end
  object qryDepts: TFDQuery
    Connection = dmProductPIDepartments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductPIMainDepartments'
      'ORDER BY MainDepartment')
    Left = 392
    Top = 161
  end
  object dsDepts: TDataSource
    DataSet = qryDepts
    Left = 392
    Top = 209
  end
end
