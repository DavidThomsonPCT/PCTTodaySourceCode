object frmUserPermissions: TfrmUserPermissions
  Left = 0
  Top = 0
  Caption = 'User Permissions'
  ClientHeight = 835
  ClientWidth = 478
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 478
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 131
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmWorkFlows.ButtonImageList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Action = acAdd
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 478
    Height = 794
    Align = alClient
    Buttons = []
    Caption = 'User Permissions'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdPermissions: TcxGrid
      Left = 1
      Top = 24
      Width = 470
      Height = 763
      Align = alClient
      TabOrder = 0
      object tvPermissions: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsUsers
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'UserID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPermissionsUserID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPermissionsUserID
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        Styles.ContentOdd = dmWorkFlows.styOddRow
        object tvPermissionsUserID: TcxGridDBColumn
          Caption = 'Employee'
          DataBinding.FieldName = 'UserID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.DropDownWidth = 250
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              Width = 75
              FieldName = 'FullName'
            end
            item
              Width = 75
              FieldName = 'Status'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsEmployees
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 225
        end
        object tvPermissionsSecurityLevel: TcxGridDBColumn
          Caption = 'Security Level'
          DataBinding.FieldName = 'SecurityLevel'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Document Admin'
              Value = 1
            end
            item
              Description = 'Executive'
              Value = 2
            end>
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
      end
      object lvPermissions: TcxGridLevel
        GridView = tvPermissions
      end
    end
  end
  object ActionList1: TActionList
    Images = dmWorkFlows.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 168
    Top = 8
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
    object acAdd: TAction
      Caption = 'Add'
      Hint = 'Add a new Workflow'
      ImageIndex = 2
      OnExecute = acAddExecute
    end
  end
  object datUsers: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT *'
      'FROM UserPermissions')
    Left = 256
    Top = 191
  end
  object dsUsers: TDataSource
    DataSet = datUsers
    Left = 256
    Top = 239
  end
  object qryEmployees: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT UserID, FullName, Status'
      'FROM gasBinder.dbo.Users'
      'ORDER BY FullName')
    Left = 64
    Top = 183
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 64
    Top = 239
  end
end
