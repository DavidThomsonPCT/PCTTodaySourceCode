object frmInstallersPTOYear: TfrmInstallersPTOYear
  Left = 0
  Top = 0
  Caption = 'Employee PTO'
  ClientHeight = 835
  ClientWidth = 1600
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1600
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object Label1: TLabel
      Left = 48
      Top = 13
      Width = 83
      Height = 13
      Caption = 'Employee Name: '
    end
    object lbTotalDays: TLabel
      Left = 272
      Top = 13
      Width = 87
      Height = 13
      Caption = 'Total Days Taken:'
    end
    object Label3: TLabel
      Left = 1427
      Top = 14
      Width = 26
      Height = 13
      Caption = 'Year:'
    end
    object lkEmployees: TcxImageComboBox
      Left = 137
      Top = 10
      Properties.Alignment.Horz = taCenter
      Properties.Items = <>
      Properties.OnChange = lkEmployeesPropertiesChange
      TabOrder = 0
      Width = 121
    end
    object cbYear: TcxComboBox
      Left = 1459
      Top = 11
      Properties.OnChange = cbYearPropertiesChange
      TabOrder = 1
      Text = 'cbYear'
      Width = 68
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 41
    Width = 1600
    Height = 794
    Align = alClient
    Color = clBtnFace
    ParentColor = False
    TabOrder = 0
    object FlowPanel1: TFlowPanel
      Left = 3
      Top = 3
      Width = 557
      Height = 350
      ParentBackground = False
      TabOrder = 0
    end
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 136
    Top = 128
  end
  object dsPTO: TDataSource
    DataSet = qryPTO
    Left = 40
    Top = 120
  end
  object daySourceMonth1: TDBActiveDaySource
    AutoIncKey = False
    DataSource = dsPTO
    ResourceMap = <>
    StartTimeField = 'PTODate'
    EndTimeField = 'PTODate'
    KeyField = 'ID'
    ReadOnly = True
    SubjectField = 'FullName'
    UpdateByQuery = False
    DateFormat = 'mm/dd/yyyy'
    Mode = dmMultiDay
    Left = 40
    Top = 176
  end
  object qryPTO: TFDQuery
    Connection = dmInstallersPTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @BADGENUMBER INT = :BadgeNumber'
      'DECLARE @START DATETIME = :StartDate'
      'DECLARE @END DATETIME '
      ''
      
        'SET @START = (SELECT DATEADD(yy, DATEDIFF(yy, 0, @START), 0) AS ' +
        'StartOfYear)'
      'SET @END = (SELECT DATEADD(yy, DATEDIFF(yy, 0, @START) + 1, -1))'
      ''
      'SELECT E.*, TE.FullName'
      'FROM InstallersPTO E '
      
        #9'INNER JOIN HR.dbo.vEmployeeList TE ON TE.BadgeNumber = E .Badge' +
        'Number'
      'WHERE E.BadgeNumber = @BADGENUMBER '
      
        #9'AND CAST(E.PTODate AS DATE) BETWEEN CAST(@START AS DATE) AND CA' +
        'ST(@END AS DATE)')
    Left = 44
    Top = 60
    ParamData = <
      item
        Name = 'BADGENUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryEmployees: TFDQuery
    Connection = dmInstallersPTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT CE.InstallerBadgeNumber, C.Description AS Crew, EL.FullNa' +
        'me'
      'FROM InstallCrewEmployees CE'
      #9'LEFT OUTER JOIN InstallCrews C ON C.ID = CE.CrewID '
      
        #9'LEFT OUTER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = CE.' +
        'InstallerBadgeNumber'
      '')
    Left = 132
    Top = 76
  end
  object qryTotalDaysOff: TFDQuery
    Connection = dmInstallersPTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @BADGENUMER INT = :BadgeNumber'
      ''
      
        'SELECT TE.BadgeNumber,TE.FullName, COUNT(EP.PTODate) AS TotalDay' +
        's'
      'FROM InstallersPTO EP'
      
        #9'INNER JOIN Training_Employees TE ON TE.BadgeNumber = EP.BadgeNu' +
        'mber'
      'WHERE TE.BadgeNumber = @BADGENUMER'
      'GROUP BY TE.BadgeNumber,TE.FullName')
    Left = 260
    Top = 76
    ParamData = <
      item
        Name = 'BADGENUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryYears: TFDQuery
    Connection = dmInstallersPTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT YEAR((E.PTODate)) AS TheYear '
      'FROM InstallersPTO E '
      'ORDER BY YEAR((E.PTODate))'
      '')
    Left = 260
    Top = 132
  end
end
