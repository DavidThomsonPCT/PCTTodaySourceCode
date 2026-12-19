inherited frmSalesKPI: TfrmSalesKPI
  Left = 2104
  Top = 53
  BorderStyle = bsSingle
  Caption = 'KPIs'
  Position = poOwnerFormCenter
  TextHeight = 13
  object Panel1: TPanel [1]
    Left = 0
    Top = 0
    Width = 658
    Height = 339
    Align = alClient
    Color = clWhite
    ParentBackground = False
    TabOrder = 1
    ExplicitWidth = 318
    ExplicitHeight = 710
    object cxLabel1: TcxLabel
      Left = 97
      Top = 8
      Caption = 'Sales Rep'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      AnchorX = 146
    end
    object cxLabel2: TcxLabel
      Left = 122
      Top = 96
      Caption = 'Year'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      AnchorX = 146
    end
    object cxLabel3: TcxLabel
      Left = 13
      Top = 184
      Caption = 'Week/Month/Quarter Ending'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      AnchorX = 156
    end
    object cxLabel4: TcxLabel
      Left = 55
      Top = 280
      Caption = 'Individual Reports'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      AnchorX = 146
    end
    object cxLabel5: TcxLabel
      Left = 77
      Top = 432
      Caption = 'Team Reports'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      AnchorX = 146
    end
    object btnSalesRepCabinetsPerformance: TcxButton
      Left = 32
      Top = 313
      Width = 250
      Height = 41
      Action = acIndCabinets
      Colors.DefaultText = 14459249
      Colors.Normal = clWhite
      TabOrder = 8
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cbSalesRep: TcxLookupComboBox
      Left = 32
      Top = 41
      AutoSize = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ButtonGlyph.SourceDPI = 96
      Properties.ButtonGlyph.Data = {
        EFBBBF3C3F786D6C2076657273696F6E3D27312E302720656E636F64696E673D
        275554462D38273F3E0D0A3C7376672076657273696F6E3D22312E3122206964
        3D224C61796572312220786D6C6E733D22687474703A2F2F7777772E77332E6F
        72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
        2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
        793D22307078222076696577426F783D2230203020333220333222207374796C
        653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
        33323B2220786D6C3A73706163653D227072657365727665223E0D0A20203C73
        74796C6520747970653D22746578742F637373223E0D0A202020202E426C7565
        0D0A202020207B0D0A20202020202066696C6C3A233131373744373B0D0A2020
        20202020666F6E742D66616D696C793A2764782D666F6E742D69636F6E73273B
        0D0A202020202020666F6E742D73697A653A333270783B0D0A202020207D0D0A
        20203C2F7374796C653E0D0A20203C7465787420783D22302220793D22333222
        20636C6173733D22426C7565223EEE9C8D3C2F746578743E0D0A3C2F7376673E
        223B}
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesReps
      Properties.OnChange = cbSalesRepPropertiesChange
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 5
      Height = 35
      Width = 250
    end
    object cbYears: TcxLookupComboBox
      Left = 32
      Top = 129
      AutoSize = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ButtonGlyph.SourceDPI = 96
      Properties.ButtonGlyph.Data = {
        EFBBBF3C3F786D6C2076657273696F6E3D27312E302720656E636F64696E673D
        275554462D38273F3E0D0A3C7376672076657273696F6E3D22312E3122206964
        3D224C61796572312220786D6C6E733D22687474703A2F2F7777772E77332E6F
        72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
        2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
        793D22307078222076696577426F783D2230203020333220333222207374796C
        653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
        33323B2220786D6C3A73706163653D227072657365727665223E0D0A20203C73
        74796C6520747970653D22746578742F637373223E0D0A202020202E426C7565
        0D0A202020207B0D0A20202020202066696C6C3A233131373744373B0D0A2020
        20202020666F6E742D66616D696C793A2764782D666F6E742D69636F6E73273B
        0D0A202020202020666F6E742D73697A653A333270783B0D0A202020207D0D0A
        20203C2F7374796C653E0D0A20203C7465787420783D22302220793D22333222
        20636C6173733D22426C7565223EEE9C8D3C2F746578743E0D0A3C2F7376673E
        223B}
      Properties.DropDownAutoSize = True
      Properties.DropDownListStyle = lsFixedList
      Properties.DropDownWidth = 95
      Properties.GridMode = True
      Properties.KeyFieldNames = 'TheYear'
      Properties.ListColumns = <
        item
          FieldName = 'TheYear'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsYears
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 6
      Height = 35
      Width = 250
    end
    object cbDates: TcxLookupComboBox
      Left = 32
      Top = 217
      AutoSize = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ButtonGlyph.SourceDPI = 96
      Properties.ButtonGlyph.Data = {
        EFBBBF3C3F786D6C2076657273696F6E3D27312E302720656E636F64696E673D
        275554462D38273F3E0D0A3C7376672076657273696F6E3D22312E3122206964
        3D224C61796572312220786D6C6E733D22687474703A2F2F7777772E77332E6F
        72672F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F
        2F7777772E77332E6F72672F313939392F786C696E6B2220783D223070782220
        793D22307078222076696577426F783D2230203020333220333222207374796C
        653D22656E61626C652D6261636B67726F756E643A6E65772030203020333220
        33323B2220786D6C3A73706163653D227072657365727665223E0D0A20203C73
        74796C6520747970653D22746578742F637373223E0D0A202020202E426C7565
        0D0A202020207B0D0A20202020202066696C6C3A233131373744373B0D0A2020
        20202020666F6E742D66616D696C793A2764782D666F6E742D69636F6E73273B
        0D0A202020202020666F6E742D73697A653A333270783B0D0A202020207D0D0A
        20203C2F7374796C653E0D0A20203C7465787420783D22302220793D22333222
        20636C6173733D22426C7565223EEE9C8D3C2F746578743E0D0A3C2F7376673E
        223B}
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDates
      Properties.OnChange = cbDatesPropertiesChange
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 7
      Height = 35
      Width = 250
    end
    object btnSalesRepAppliancePerformance: TcxButton
      Left = 32
      Top = 360
      Width = 250
      Height = 41
      Action = acIndAppliance
      Colors.DefaultText = 6471328
      Colors.Normal = clWhite
      TabOrder = 9
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnTeamCabinetsPerformance: TcxButton
      Left = 32
      Top = 465
      Width = 250
      Height = 41
      Action = acTeamCabinets
      Colors.DefaultText = 14459249
      Colors.Normal = clWhite
      TabOrder = 10
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnTeamAppliancePerformance: TcxButton
      Left = 32
      Top = 512
      Width = 250
      Height = 41
      Action = acTeamAppliance
      Colors.DefaultText = 6471328
      Colors.Normal = clWhite
      TabOrder = 11
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnGreen: TcxButton
      Left = 32
      Top = 559
      Width = 250
      Height = 41
      Action = acGreen
      Colors.DefaultText = 6925206
      Colors.Normal = clWhite
      TabOrder = 12
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnCloseRatio: TcxButton
      Left = 32
      Top = 606
      Width = 250
      Height = 41
      Action = acCloseRatio
      Colors.DefaultText = 4230634
      Colors.Normal = clWhite
      TabOrder = 13
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnRework: TcxButton
      Left = 32
      Top = 653
      Width = 250
      Height = 41
      Action = acRework
      Colors.DefaultText = 3882392
      Colors.Normal = clWhite
      TabOrder = 14
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 122
    Top = 372
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 119
    Top = 236
  end
  inherited tmrCheckUpdate: TTimer
    Left = 86
    Top = 236
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 147
    Top = 372
  end
  object dsSalesReps: TDataSource
    DataSet = qrySalesReps
    Left = 56
    Top = 32
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 150
    Top = 237
  end
  object qrySalesReps: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SalesRep, Name, UserID'
      'FROM SalesReps '
      'WHERE Active = 1 '
      #9'AND IsSalesPerson = 1 '
      #9'AND LastJob > 0')
    Left = 24
    Top = 32
  end
  object qryYears: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT YEAR(Finalized_Sales) AS TheYear'
      'FROM PCJobData'
      'ORDER BY YEAR(Finalized_Sales) DESC')
    Left = 24
    Top = 144
  end
  object dsYears: TDataSource
    DataSet = qryYears
    Left = 56
    Top = 144
  end
  object qryDates: TFDQuery
    MasterSource = dsYears
    MasterFields = 'TheYear'
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :TheYear; -- Change to your desired year'
      ''
      ';WITH Dates AS'
      '('
      '    -- Generate all dates for the given year'
      '    SELECT DATEFROMPARTS(@YEAR, 1, 1) AS dt'
      ''
      '    UNION ALL'
      ''
      '    SELECT DATEADD(DAY, 1, dt)'
      '    FROM Dates'
      '    WHERE dt < DATEFROMPARTS(@YEAR, 12, 31)'
      '),'
      'EndOfWeeks AS'
      '('
      '    -- All Sundays'
      '    SELECT dt AS EndOfWeek'
      '    FROM Dates'
      '    WHERE DATEPART(WEEKDAY, dt) = 1'
      '),'
      'EndOfMonths AS'
      '('
      '    -- Last day of each month'
      '    SELECT EOMONTH(dt) AS EndOfMonth'
      '    FROM Dates'
      '    GROUP BY EOMONTH(dt)'
      '),'
      'EndOfQuarters AS'
      '('
      '    -- Last day of each quarter'
      '    SELECT MAX(EOMONTH(dt)) AS EndOfQuarter'
      '    FROM Dates'
      '    GROUP BY DATEPART(QUARTER, dt)'
      ')'
      ''
      'SELECT ROW_NUMBER() OVER(ORDER BY DateValue) AS ID'
      '    ,*'
      'FROM'
      '    (SELECT'
      '        @YEAR AS TheYear,'
      '        '#39'End Of Week'#39' AS DateType,'
      '        EndOfWeek AS DateValue,'
      
        '        '#39'End Of Week: '#39' + CONVERT(VARCHAR(10), EndOfWeek, 101) A' +
        'S Description'
      '    FROM EndOfWeeks'
      '    WHERE EndOfWeek <= GETDATE()'
      ''
      '    UNION ALL'
      ''
      '    SELECT'
      '        @YEAR,'
      '        '#39'End Of Month'#39','
      '        EndOfMonth,'
      '        '#39'End Of Month: '#39' + CONVERT(VARCHAR(10), EndOfMonth, 101)'
      '    FROM EndOfMonths'
      '    WHERE EndOfMonth <= GETDATE()'
      ''
      '    UNION ALL'
      ''
      '    SELECT'
      '        @YEAR,'
      '        '#39'End Of Quarter'#39','
      '        EndOfQuarter,'
      
        '        '#39'End Of Quarter: '#39' + CONVERT(VARCHAR(10), EndOfQuarter, ' +
        '101)'
      '    FROM EndOfQuarters'
      '    WHERE EndOfQuarter <= GETDATE()'
      '    ) D'
      '    ORDER BY DateValue DESC'
      '    OPTION (MAXRECURSION 366) ;')
    Left = 24
    Top = 88
    ParamData = <
      item
        Name = 'THEYEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2026
      end>
  end
  object dsDates: TDataSource
    DataSet = qryDates
    Left = 56
    Top = 88
  end
  object ActionList1: TActionList
    OnUpdate = ActionList1Update
    Left = 208
    Top = 80
    object acIndCabinets: TAction
      Caption = 'Cabinets Performance'
      OnExecute = acIndCabinetsExecute
    end
    object acIndAppliance: TAction
      Caption = 'Appliance Performance'
      OnExecute = acIndApplianceExecute
    end
    object acTeamCabinets: TAction
      Caption = 'Cabinets Performance'
      OnExecute = acTeamCabinetsExecute
    end
    object acTeamAppliance: TAction
      Caption = 'Appliance Performance'
      OnExecute = acTeamApplianceExecute
    end
    object acCloseRatio: TAction
      Caption = 'Close Ratio'
      Hint = 'Close Ration'
      OnExecute = acCloseRatioExecute
    end
    object acRework: TAction
      Caption = 'Rework'
      Hint = 'Rework'
      OnExecute = acReworkExecute
    end
    object acGreen: TAction
      Caption = 'Green Folder Complete'
      Hint = 'Green Folder Complete'
      OnExecute = acGreenExecute
    end
  end
end
