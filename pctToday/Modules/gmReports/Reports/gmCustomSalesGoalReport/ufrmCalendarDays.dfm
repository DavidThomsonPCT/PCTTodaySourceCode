object frmCalendarDays: TfrmCalendarDays
  Left = 0
  Top = 0
  Caption = 'Calendar Days'
  ClientHeight = 749
  ClientWidth = 411
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object grdCal: TcxGrid
    Left = 0
    Top = 39
    Width = 411
    Height = 710
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 32
    ExplicitTop = 47
    ExplicitWidth = 577
    ExplicitHeight = 369
    object tvCal: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvCalEditing
      DataController.DataSource = dsCalendar
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvCalPDSWorkDays
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvCalPDSWorkDays
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
      object tvCalCalendarDays: TcxGridDBColumn
        Caption = 'Calendar Days'
        DataBinding.FieldName = 'CalendarDays'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 122
      end
      object tvCalPDSWorkDays: TcxGridDBColumn
        Caption = 'PDS Work Days'
        DataBinding.FieldName = 'PDSWorkDays'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvCalYEAR: TcxGridDBColumn
        Caption = 'Year'
        DataBinding.FieldName = 'YEAR'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCalMONTH: TcxGridDBColumn
        Caption = 'Month'
        DataBinding.FieldName = 'MONTH'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvCal: TcxGridLevel
      GridView = tvCal
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 411
    Height = 39
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 628
    object Label1: TLabel
      Left = 44
      Top = 11
      Width = 22
      Height = 15
      Caption = 'Year'
    end
    object cbYear: TcxComboBox
      Left = 72
      Top = 8
      Properties.OnChange = cbYearPropertiesChange
      TabOrder = 0
      Text = 'cbYear'
      Width = 121
    end
  end
  object qryCalendar: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT CalendarDays'
      #9',PDSWorkDays'
      #9',FORMAT(MONTH(CalendarDays),'#39'00'#39') AS MONTH'
      #9',FORMAT(YEAR(CalendarDays),'#39'0000'#39') AS YEAR'
      'FROM Calendar'
      'WHERE  YEAR(CalendarDays) = :Year')
    Left = 136
    Top = 176
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2023
      end>
  end
  object dsCalendar: TDataSource
    DataSet = qryCalendar
    Left = 136
    Top = 248
  end
end
