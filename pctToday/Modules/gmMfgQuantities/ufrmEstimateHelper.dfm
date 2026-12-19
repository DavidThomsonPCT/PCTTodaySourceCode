object frmEstimateHelper: TfrmEstimateHelper
  Left = 0
  Top = 0
  Caption = 'Estimate Helper'
  ClientHeight = 441
  ClientWidth = 1036
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1036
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
  end
  object grdHelper: TcxGrid
    Left = 0
    Top = 42
    Width = 1036
    Height = 399
    Align = alClient
    TabOrder = 1
    object btvHelper: TcxGridDBBandedTableView
      DataController.DataSource = dsHelper
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'Year;JobType'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = btvHelperYear
        end>
      NewItemRow.InfoText = 'Click here to add a new Values'
      NewItemRow.Visible = True
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      Styles.ContentOdd = dmMfgQuantities.styOdder
      Bands = <
        item
          Caption = 'General Info'
          Width = 250
        end
        item
          Caption = 'Revenue & LF Values'
        end
        item
          Caption = 'Revenue Values Only'
        end>
      object btvHelperYear: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Year'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvHelperJobType: TcxGridDBBandedColumn
        Caption = 'Job Type'
        DataBinding.FieldName = 'JobType'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Custom'
          'Production')
        HeaderAlignmentHorz = taCenter
        Width = 180
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvHelperRLFIntercept: TcxGridDBBandedColumn
        Caption = 'Intercept'
        DataBinding.FieldName = 'RLFIntercept'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 9
        Properties.DisplayFormat = ',0.000000000;-,0.000000000'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvHelperRLFLFCoefficient: TcxGridDBBandedColumn
        Caption = 'LF Coefficient'
        DataBinding.FieldName = 'RLFLFCoefficient'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 9
        Properties.DisplayFormat = ',0.000000000;-,0.000000000'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvHelperRLFRevenueCoefficient: TcxGridDBBandedColumn
        Caption = 'Revenue Coefficient'
        DataBinding.FieldName = 'RLFRevenueCoefficient'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 9
        Properties.DisplayFormat = ',0.000000000;-,0.000000000'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvHelperIntercept: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Intercept'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 9
        Properties.DisplayFormat = ',0.000000000;-,0.000000000'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvHelperRevenueCoefficient: TcxGridDBBandedColumn
        Caption = 'Revenue Coefficient'
        DataBinding.FieldName = 'RevenueCoefficient'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 9
        Properties.DisplayFormat = ',0.000000000;-,0.000000000'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
    end
    object lvHelper: TcxGridLevel
      GridView = btvHelper
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 11
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 12
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmMfgQuantities.imgList
    OnUpdate = ActionManager1Update
    Left = 56
    Top = 48
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datHelper: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [Year]'#13#10#9',JobType'#13#10#9',RLFIntercept'#13#10#9',RLFLFCoefficient'#13#10#9',' +
      'RLFRevenueCoefficient'#13#10#9',Intercept'#13#10#9',RevenueCoefficient'#13#10'FROM E' +
      'stimateHelper'
    Parameters = <>
    Left = 624
    Top = 160
  end
  object dsHelper: TDataSource
    DataSet = datHelper
    Left = 672
    Top = 168
  end
end
