inherited frmTaskRate: TfrmTaskRate
  Left = 1153
  Top = 193
  Caption = 'Task Rates Data Entry Form'
  ClientHeight = 361
  ClientWidth = 427
  ExplicitWidth = 445
  ExplicitHeight = 402
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 342
    Width = 427
    ExplicitTop = 343
    ExplicitWidth = 517
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 427
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmDesEngSched.imgList
    TabOrder = 1
    ExplicitWidth = 431
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnPost'
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 12
      OnClick = btnCancelClick
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 427
    Height = 98
    Align = alTop
    Buttons = []
    Caption = ''
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    ExplicitWidth = 431
    object Label1: TLabel
      Left = 20
      Top = 33
      Width = 57
      Height = 13
      Caption = 'Department'
    end
    object Label2: TLabel
      Left = 218
      Top = 33
      Width = 22
      Height = 13
      Caption = 'Task'
    end
    object Label3: TLabel
      Left = 11
      Top = 57
      Width = 66
      Height = 26
      Alignment = taRightJustify
      Caption = 'Current Rate (Mins)'
      WordWrap = True
    end
    object edRate: TcxDBTextEdit
      Left = 83
      Top = 59
      DataBinding.DataField = 'CurrentRate'
      DataBinding.DataSource = dmDesEngSched.dsCurrentRate
      Enabled = False
      TabOrder = 2
      Width = 110
    end
    object cbDept: TcxComboBox
      Left = 83
      Top = 30
      Properties.DropDownWidth = 150
      Properties.Items.Strings = (
        'Design Engineering'
        'Production Sales'
        'Sales Engineering'
        'Company')
      TabOrder = 0
      OnEnter = cbDeptEnter
      Width = 110
    end
    object cbTask: TcxLookupComboBox
      Left = 246
      Top = 30
      Properties.DropDownWidth = 300
      Properties.KeyFieldNames = 'TaskID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListSource = dmDesEngSched.dsTaskName
      Properties.OnChange = cbTaskPropertiesChange
      EditValue = '0'
      TabOrder = 1
      OnEnter = cbTaskEnter
      Width = 165
    end
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 137
    Width = 427
    Height = 205
    Align = alClient
    TabOrder = 3
    ExplicitWidth = 431
    ExplicitHeight = 206
    object gvTaskRate: TcxGridDBTableView
      OnKeyDown = gvTaskRateKeyDown
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = gvTaskRateCanFocusRecord
      OnEditing = gvTaskRateEditing
      OnEditKeyDown = gvTaskRateEditKeyDown
      DataController.DataSource = dmDesEngSched.dsTaskRates
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      OnColumnHeaderClick = gvTaskRateColumnHeaderClick
      object gvTaskRateID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object gvTaskRateTaskNameID: TcxGridDBColumn
        Caption = 'Task Name'
        DataBinding.FieldName = 'TaskNameID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.KeyFieldNames = 'TaskID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmDesEngSched.dsTaskNameLookup
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 200
      end
      object gvTaskRateTaskRate: TcxGridDBColumn
        Caption = 'Task Rate Per LF'
        DataBinding.FieldName = 'TaskRate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object gvTaskRateLoggedIn: TcxGridDBColumn
        Caption = 'Logged In'
        DataBinding.FieldName = 'LoggedIn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 100
      end
      object gvTaskRateLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvTaskRate
    end
  end
end
