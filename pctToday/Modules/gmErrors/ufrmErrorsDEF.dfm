object frmErrorsDEF: TfrmErrorsDEF
  Left = 2104
  Top = 53
  Caption = 'Main / Sub / Process Steps - Process Improvement'
  ClientHeight = 677
  ClientWidth = 591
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 591
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 328
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmErrors.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object Separator1: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 172
        Top = 0
        Caption = 'New'
        ImageIndex = 2
        OnClick = btnNewClick
      end
      object ToolButton2: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 219
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 258
        Top = 0
        Action = acCancel
      end
    end
  end
  object pnlError: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 591
    Height = 636
    Align = alClient
    Buttons = []
    Caption = 'Errors'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdErrors: TcxGrid
      Left = 1
      Top = 24
      Width = 583
      Height = 605
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnActiveTabChanged = grdErrorsActiveTabChanged
      ExplicitLeft = -2
      object tvMainDept: TcxGridDBTableView
        OnDblClick = tvMainDeptDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMainDeptEditing
        DataController.DataSource = dsMainDept
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'DeptID'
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
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmErrors.styOddRow
        OnCustomDrawColumnHeader = tvMainDeptCustomDrawColumnHeader
        object tvMainDeptDeptID: TcxGridDBColumn
          DataBinding.FieldName = 'DeptID'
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
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 487
        end
        object tvMainDeptUsedCount: TcxGridDBColumn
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
      object tvSubDept: TcxGridDBTableView
        OnDblClick = tvSubDeptDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMainDeptEditing
        DataController.DataSource = dsSubDept
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSubDeptDeptID
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Sub Department'
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmErrors.styOddRow
        OnCustomDrawColumnHeader = tvMainDeptCustomDrawColumnHeader
        object tvSubDeptSubDeptID: TcxGridDBColumn
          Caption = 'Sub Dept ID'
          DataBinding.FieldName = 'SubDeptID'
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
          DataBinding.FieldName = 'DeptID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'DeptID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDepts
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvSubDeptDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 275
        end
        object tvSubDeptManager: TcxGridDBColumn
          DataBinding.FieldName = 'Manager'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object tvErrorMain: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsErrorMain
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvErrorMainMainDeptID
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Error Main'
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
        Styles.ContentOdd = dmErrors.styOddRow
        OnCustomDrawColumnHeader = tvMainDeptCustomDrawColumnHeader
        object tvErrorMainMainErrorID: TcxGridDBColumn
          Caption = 'Main Error ID'
          DataBinding.FieldName = 'MainErrorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvErrorMainMainDeptID: TcxGridDBColumn
          Caption = 'Main Dept.'
          DataBinding.FieldName = 'MainDeptID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'DeptID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDepts
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 178
        end
        object tvErrorMainDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 313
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
      object lvErrorMain: TcxGridLevel
        Caption = 'Main Error'
        GridView = tvErrorMain
      end
    end
  end
  object qryMainDept: TFDQuery
    Connection = dmErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT D.*'
      
        #9',(SELECT COUNT(*) FROM CompanyErrors WHERE MainDept = D.DeptID)' +
        ' AS UsedCount'
      'FROM ErrorDepartments D'
      'ORDER BY Description')
    Left = 56
    Top = 161
  end
  object qrySubDept: TFDQuery
    Connection = dmErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ErrorSubDepartments')
    Left = 152
    Top = 177
  end
  object datErrorMain: TFDQuery
    Connection = dmErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM ErrorsMain')
    Left = 264
    Top = 297
  end
  object dsMainDept: TDataSource
    DataSet = qryMainDept
    Left = 56
    Top = 217
  end
  object dsSubDept: TDataSource
    DataSet = qrySubDept
    Left = 152
    Top = 233
  end
  object dsErrorMain: TDataSource
    DataSet = datErrorMain
    Left = 264
    Top = 353
  end
  object qryDepts: TFDQuery
    Connection = dmErrors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ErrorDepartments'
      'ORDER BY Description')
    Left = 408
    Top = 297
  end
  object dsDepts: TDataSource
    DataSet = qryDepts
    Left = 448
    Top = 297
  end
  object ActionList1: TActionList
    Images = dmErrors.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 272
    Top = 169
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
  end
end
