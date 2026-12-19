object frmInstallCrewsDEF: TfrmInstallCrewsDEF
  Left = 0
  Top = 0
  Caption = 'frmInstallCrewsDEF'
  ClientHeight = 450
  ClientWidth = 407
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
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 407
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
    ExplicitWidth = 624
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 407
    Height = 408
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Install Crew'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 24
    ExplicitTop = 64
    ExplicitWidth = 529
    ExplicitHeight = 337
    object grdCrews: TcxGrid
      Left = 1
      Top = 24
      Width = 399
      Height = 377
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 32
      ExplicitTop = 40
      ExplicitWidth = 561
      ExplicitHeight = 313
      object tvCrews: TcxGridDBTableView
        DataController.DataSource = dsInstallCrews
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvCrewsDescription
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Install Crew'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationSorted = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallersSchedule.styOddRow
        object tvCrewsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvCrewsDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvCrewsLeadBadgeNumber: TcxGridDBColumn
          Caption = 'Lead Badge #'
          DataBinding.FieldName = 'LeadBadgeNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvCrewsActive: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Active'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'Inactive'
              Value = False
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lvCrews: TcxGridLevel
        GridView = tvCrews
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
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmInstallersSchedule.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 256
    Top = 8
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
  end
  object datInstallCrews: TFDQuery
    Connection = dmInstallersSchedule.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM InstallCrews')
    Left = 184
    Top = 186
  end
  object dsInstallCrews: TDataSource
    DataSet = datInstallCrews
    Left = 184
    Top = 242
  end
end
