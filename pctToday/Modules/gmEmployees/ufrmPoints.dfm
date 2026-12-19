object frmPoints: TfrmPoints
  Left = 0
  Top = 0
  Caption = 'Points'
  ClientHeight = 411
  ClientWidth = 827
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 827
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 927
      Height = 39
      Align = alLeft
      ButtonHeight = 40
      ButtonWidth = 40
      Caption = 'ToolBar1'
      Images = dmEmployees.pctImages
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPoints
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 40
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPoints
      end
      object ToolButton1: TToolButton
        Left = 80
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNewEmployee: TToolButton
        Left = 88
        Top = 0
        Hint = 'Enter a New Employee'
        Caption = 'New Employee'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewEmployeeClick
      end
    end
  end
  object grdPoints: TcxGrid
    Left = 0
    Top = 41
    Width = 827
    Height = 370
    Align = alClient
    TabOrder = 1
    object tvPoints: TcxGridDBTableView
      OnDblClick = tvPointsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvPointsEditing
      DataController.DataSource = dsPoints
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvPointsReason
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmEmployees.styOdd
      object tvPointsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPointsReason: TcxGridDBColumn
        DataBinding.FieldName = 'Reason'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 640
      end
      object tvPointsPointValue: TcxGridDBColumn
        DataBinding.FieldName = 'PointValue'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
      end
      object tvPointsExpireDate: TcxGridDBColumn
        Caption = 'Expires in Days'
        DataBinding.FieldName = 'ExpireDays'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
    end
    object lvPoints: TcxGridLevel
      GridView = tvPoints
    end
  end
  object dsPoints: TDataSource
    DataSet = qryPoints
    Left = 312
    Top = 248
  end
  object qryPoints: TFDQuery
    Connection = dmEmployees.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Points')
    Left = 312
    Top = 208
  end
end
