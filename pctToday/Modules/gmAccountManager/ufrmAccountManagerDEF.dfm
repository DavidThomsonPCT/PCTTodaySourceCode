object frmAccountManagerDEF: TfrmAccountManagerDEF
  Left = 0
  Top = 0
  Caption = 'Account Managers'
  ClientHeight = 221
  ClientWidth = 452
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 452
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 160
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmAccountManager.imgLstNavButtons
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object tbSeparator1: TToolButton
        Left = 0
        Top = 0
        Width = 10
        Caption = 'tbSeparator1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 10
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 51
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 92
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 100
        Top = 0
        Action = acNew
      end
    end
  end
  object grd: TcxGrid
    Left = 0
    Top = 41
    Width = 452
    Height = 180
    Align = alClient
    TabOrder = 1
    object tvManagers: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsAccountManager
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to add a new Account Manager'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAccountManager.styOddRow
      object tvManagersID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 44
      end
      object tvManagersUserID: TcxGridDBColumn
        Caption = 'Name'
        DataBinding.FieldName = 'UserID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'UserID'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsUsers
        HeaderAlignmentHorz = taCenter
        Width = 313
      end
      object tvManagersActive: TcxGridDBColumn
        DataBinding.FieldName = 'Active'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 52
      end
      object tvManagersAssignPermits: TcxGridDBColumn
        Caption = 'Assign Permits'
        DataBinding.FieldName = 'AssignPermits'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 47
      end
    end
    object lvManagers: TcxGridLevel
      GridView = tvManagers
    end
  end
  object ActionList1: TActionList
    Images = dmAccountManager.imgLstNavButtons
    OnUpdate = ActionList1Update
    Left = 40
    Top = 88
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 19
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 18
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 17
      OnExecute = acNewExecute
    end
  end
  object dsAccountManager: TDataSource
    DataSet = datAccountManager
    Left = 96
    Top = 152
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 208
    Top = 136
  end
  object datAccountManager: TFDQuery
    Connection = dmAccountManager.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM AccountManagers')
    Left = 96
    Top = 112
  end
  object qryUsers: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID, FullName'
      'FROM gasBinder.dbo.Users')
    Left = 208
    Top = 88
  end
end
