object frmDepartmentDEF: TfrmDepartmentDEF
  Left = 2104
  Top = 53
  Caption = 'Department'
  ClientHeight = 505
  ClientWidth = 362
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 362
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmTaskTrackingMaintenance.ButtonImageList
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    ExplicitWidth = 364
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
  end
  object pnlMain: TPanel
    Left = 0
    Top = 39
    Width = 362
    Height = 466
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 364
    ExplicitHeight = 465
    object grdDept: TcxGrid
      Left = 1
      Top = 1
      Width = 360
      Height = 464
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 362
      ExplicitHeight = 463
      object tvDept: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsDept
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvDeptDepartment
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Department'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmTaskTrackingMaintenance.styOddRow
        Styles.Header = dmTaskTrackingMaintenance.styBold
        object tvDeptID: TcxGridDBColumn
          Caption = 'Dept. ID'
          DataBinding.FieldName = 'ID'
          Visible = False
        end
        object tvDeptDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 200
        end
        object tvDeptAssignedEmployees: TcxGridDBColumn
          Caption = 'Dept. Employees'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Assigned Employees'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvDeptAssignedEmployeesPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
      end
      object lvDept: TcxGridLevel
        GridView = tvDept
      end
    end
  end
  object datDept: TADODataSet
    Connection = dmTaskTrackingMaintenance.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT ID, Department'#13#10'FROM DesEngDepartments'#13#10
    Parameters = <>
    Left = 128
    Top = 88
  end
  object dspDept: TDataSetProvider
    DataSet = datDept
    Left = 160
    Top = 88
  end
  object cdsDept: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspDept'
    Left = 192
    Top = 88
  end
  object dsDept: TDataSource
    DataSet = cdsDept
    Left = 224
    Top = 88
  end
  object alDB: TActionList
    Images = dmTaskTrackingMaintenance.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 184
    Top = 200
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
end
