object frmGroupsDEF: TfrmGroupsDEF
  Left = 0
  Top = 0
  Caption = 'Groups'
  ClientHeight = 513
  ClientWidth = 394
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
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 394
    Height = 472
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Groups'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 491
    object grdGroups: TcxGrid
      Left = 1
      Top = 24
      Width = 386
      Height = 441
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 483
      object tvGroups: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsOptionsGroups
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvGroupsDescription
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvGroupsDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionsSelector.styOddRow
        object tvGroupsID: TcxGridDBColumn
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
        object tvGroupsDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvGroupsMandatory: TcxGridDBColumn
          DataBinding.FieldName = 'Mandatory'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
      end
      object lvGroups: TcxGridLevel
        GridView = tvGroups
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 394
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 491
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmOptionsSelector.ButtonImageList
      TabOrder = 0
      object btnNewVersion: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
        Style = tbsCheck
      end
    end
  end
  object datGroups: TFDQuery
    CachedUpdates = True
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CompanyOptions.dbo.Groups '
      ''
      ''
      ''
      '             ')
    Left = 88
    Top = 177
  end
  object dsOptionsGroups: TDataSource
    DataSet = datGroups
    Left = 216
    Top = 185
  end
  object ActionList1: TActionList
    Images = dmOptionsSelector.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 208
    Top = 8
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
end
