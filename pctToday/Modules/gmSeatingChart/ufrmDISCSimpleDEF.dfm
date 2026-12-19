object frmDISCSimpleDEF: TfrmDISCSimpleDEF
  Left = 0
  Top = 0
  Caption = 'DISC Simple DEF'
  ClientHeight = 752
  ClientWidth = 783
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdSimple: TcxGrid
    Left = 0
    Top = 0
    Width = 783
    Height = 752
    Align = alClient
    TabOrder = 0
    object tvSimple: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvSimpleEditing
      DataController.DataSource = dsEmployees
      DataController.KeyFieldNames = 'EmployeeID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      Styles.ContentOdd = dmSeatingChart.styOddRow
      object tvSimpleEmployeeID: TcxGridDBColumn
        DataBinding.FieldName = 'EmployeeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 70
      end
      object tvSimpleLastName: TcxGridDBColumn
        DataBinding.FieldName = 'LastName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        SortIndex = 0
        SortOrder = soAscending
        Width = 100
      end
      object tvSimpleFirstName: TcxGridDBColumn
        DataBinding.FieldName = 'FirstName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        SortIndex = 1
        SortOrder = soAscending
        Width = 100
      end
      object tvSimpleDominance: TcxGridDBColumn
        DataBinding.FieldName = 'Dominance'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0%'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSimpleInfluence: TcxGridDBColumn
        DataBinding.FieldName = 'Influence'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0%'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSimpleSteadiness: TcxGridDBColumn
        DataBinding.FieldName = 'Steadiness'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0%'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSimpleConscientious: TcxGridDBColumn
        DataBinding.FieldName = 'Conscientious'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0%'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSimpleFullName: TcxGridDBColumn
        DataBinding.FieldName = 'FullName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 100
      end
    end
    object lvSimple: TcxGridLevel
      GridView = tvSimple
    end
  end
  object datEmployees: TFDQuery
    Connection = dmSeatingChart.conHR
    SQL.Strings = (
      '/****** Script for SelectTopNRows command from SSMS  ******/'
      'SELECT ED.[EmployeeID]'
      #9',ED.Dominance'
      #9',ED.Influence'
      #9',ED.Steadiness'
      #9',ED.Conscientious'
      #9',EL.LastName'
      #9',EL.FirstName'
      #9',EL.FullName'
      #9'--,ED.DoDontLink'
      'FROM [HR].[dbo].[EmployeeDiscs] ED'
      #9'INNER JOIN HR.dbo.vEmployeeList EL ON EL.ID = ED.EmployeeID'
      'WHERE EL.EmployeeStatus = '#39'Active'#39' ')
    Left = 152
    Top = 168
  end
  object dsEmployees: TDataSource
    DataSet = datEmployees
    Left = 152
    Top = 232
  end
end
