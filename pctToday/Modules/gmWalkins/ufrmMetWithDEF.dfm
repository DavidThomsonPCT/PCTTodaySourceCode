object frmMetWithDEF: TfrmMetWithDEF
  Left = 0
  Top = 0
  Caption = 'Met With'
  ClientHeight = 617
  ClientWidth = 402
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 402
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
    ExplicitLeft = -403
    ExplicitWidth = 1027
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 402
    Height = 575
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Met With'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 48
    ExplicitTop = 64
    ExplicitWidth = 481
    ExplicitHeight = 329
    object grdPeople: TcxGrid
      Left = 1
      Top = 24
      Width = 394
      Height = 544
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 32
      ExplicitTop = 40
      ExplicitWidth = 521
      ExplicitHeight = 289
      object tvPeople: TcxGridDBTableView
        DataController.DataSource = dsMetWith
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPeopleBadgeNumber
          end>
        NewItemRow.InfoText = 'Click here to add a new Met With'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWalkins.styOddRow
        object tvPeopleID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPeopleBadgeNumber: TcxGridDBColumn
          Caption = 'Name'
          DataBinding.FieldName = 'BadgeNumber'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'BadgeNumber'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsEmployees
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
      end
      object lvPeople: TcxGridLevel
        GridView = tvPeople
      end
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmWalkins.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 136
    Top = 289
    StyleName = 'Platform Default'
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
    object acNew: TAction
      Caption = 'New'
      Hint = 'New Program'
      ImageIndex = 2
    end
  end
  object datMetWith: TFDQuery
    Connection = dmWalkins.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM WalkinMeetingWith')
    Left = 120
    Top = 170
  end
  object dsMetWith: TDataSource
    DataSet = datMetWith
    Left = 120
    Top = 218
  end
  object qryEmployees: TFDQuery
    Connection = dmWalkins.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT BadgeNumber'
      #9',FullName'
      'FROM HR.dbo.vEmployeeList'
      'WHERE EmployeeStatus = '#39'Active'#39
      'ORDER BY FullName')
    Left = 168
    Top = 170
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 168
    Top = 218
  end
end
