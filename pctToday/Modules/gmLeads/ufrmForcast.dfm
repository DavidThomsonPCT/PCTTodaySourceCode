object frmForcast: TfrmForcast
  Left = 2097
  Top = 92
  Caption = 'Forecast'
  ClientHeight = 694
  ClientWidth = 676
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlTotals: TPanel
    Left = 0
    Top = 693
    Width = 676
    Height = 1
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitTop = 692
    ExplicitWidth = 672
    object lblYearlyTotal: TcxLabel
      Left = 760
      Top = 8
      Caption = 'Year'
    end
    object edYear: TcxDBCurrencyEdit
      Left = 712
      Top = 24
      DataBinding.DataField = 'NextYearTotal'
      DataBinding.DataSource = dmLeads.dsQryContractor
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.Color = clWindow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
  end
  object grdForcast: TcxGrid
    Left = 0
    Top = 45
    Width = 676
    Height = 648
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 672
    ExplicitHeight = 647
    object grdForcastDBTableView1: TcxGridDBTableView
      PopupMenu = PCTSecureForm.popmnuSystem
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = grdForcastDBTableView1Editing
      DataController.DataSource = dmLeads.dsForcast
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$0,;($0,)'
          Kind = skSum
          Position = spFooter
          Column = grdForcastDBTableView1Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$0,;($0,)'
          Kind = skSum
          Column = grdForcastDBTableView1Amount
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmLeads.styOddRowColor
      OnCustomDrawColumnHeader = grdForcastDBTableView1CustomDrawColumnHeader
      object grdForcastDBTableView1Contractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object grdForcastDBTableView1Start_Date: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Start_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object grdForcastDBTableView1Site_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.SaveTime = False
        Properties.ShowTime = False
        Visible = False
        Width = 100
      end
      object grdForcastDBTableView1Amount: TcxGridDBColumn
        DataBinding.FieldName = 'Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object grdForcastDBTableView1Comments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object grdForcastDBTableView1Quarter: TcxGridDBColumn
        Caption = 'Year - Quarter'
        DataBinding.FieldName = 'Quarter'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 96
      end
    end
    object grdForcastLevel1: TcxGridLevel
      GridView = grdForcastDBTableView1
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 676
    Height = 45
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Images = dmLeads.imgLstNavButtons
    TabOrder = 2
    ExplicitWidth = 672
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Hint = 'Post Changes'
      Caption = 'Post'
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Hint = 'Cancel Changes to Current Record'
      Caption = 'Cancel'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object ToolButton1: TToolButton
      Left = 90
      Top = 0
      Width = 11
      Caption = 'ToolButton1'
      ImageIndex = 3
      Style = tbsSeparator
    end
  end
  object JvPopupMenu1: TJvPopupMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 182
    Top = 6
    object ExpandAll1: TMenuItem
      Caption = 'Expand All'
      OnClick = ExpandAll1Click
    end
    object CollapseAll1: TMenuItem
      Caption = 'Collapse All'
      OnClick = CollapseAll1Click
    end
    object DeleteRecord1: TMenuItem
      Caption = 'Delete Record'
    end
    object Exit1: TMenuItem
      Caption = 'Exit'
      OnClick = Exit1Click
    end
  end
end
