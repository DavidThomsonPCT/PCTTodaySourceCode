object frmEmployeePTOYear: TfrmEmployeePTOYear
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
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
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
      Left = 280
      Top = 14
      Width = 83
      Height = 13
      Caption = 'Employee Name: '
    end
    object Label2: TLabel
      Left = 30
      Top = 14
      Width = 61
      Height = 13
      Caption = 'Department:'
    end
    object lbTotalDays: TLabel
      Left = 504
      Top = 14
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
      Left = 369
      Top = 11
      Properties.Items = <>
      Properties.OnChange = lkEmployeesPropertiesChange
      TabOrder = 0
      Width = 121
    end
    object cbDepartment: TcxComboBox
      Left = 97
      Top = 11
      Properties.OnChange = cbDepartmentPropertiesChange
      TabOrder = 1
      Text = 'cbDepartment'
      Width = 121
    end
    object cbYear: TcxComboBox
      Left = 1459
      Top = 11
      Properties.OnChange = cbYearPropertiesChange
      TabOrder = 2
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
    ExplicitTop = 38
    object FlowPanel1: TFlowPanel
      Left = 4
      Top = 3
      Width = 557
      Height = 350
      ParentBackground = False
      TabOrder = 0
    end
  end
  object qryEmployees: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @DEPARTMENT VARCHAR(150) = :Department'#13#10#13#10'IF LEN(@DEPART' +
      'MENT) > 0'#13#10'BEGIN'#13#10#9'SET @DEPARTMENT = '#39'%'#39'+@DEPARTMENT+'#39'%'#39#13#10'END'#13#10'E' +
      'LSE'#13#10'BEGIN'#13#10#9'SET @DEPARTMENT = '#39'%'#39#13#10'END'#13#10#13#10'SELECT ID, MainDept, ' +
      'SubDept, FullName '#13#10'FROM Training_Employees '#13#10'WHERE TermDate IS ' +
      'NULL '#13#10#9'AND MainDept LIKE @DEPARTMENT'#13#10'ORDER BY FullName'
    Parameters = <
      item
        Name = 'Department'
        Size = -1
        Value = Null
      end>
    Left = 240
    Top = 88
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 240
    Top = 120
  end
  object qryPTO: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @START DATETIME = :StartDate'#13#10'DECLARE @END DATETIME '#13#10#13#10 +
      'SET @START = (SELECT DATEADD(yy, DATEDIFF(yy, 0, @START), 0) AS ' +
      'StartOfYear)'#13#10'SET @END = (SELECT DATEADD(yy, DATEDIFF(yy, 0, @ST' +
      'ART) + 1, -1))'#13#10#13#10'SELECT E.*, TE.FullName'#13#10'FROM Employee_PTO E '#13 +
      #10#9'INNER JOIN Training_Employees TE ON TE.ID = E .EmployeeID'#13#10'WHE' +
      'RE E.EmployeeID = :EmployeeID '#13#10#9'AND CONVERT(VARCHAR(10),E.PTODa' +
      'te,120) BETWEEN CONVERT(VARCHAR(10),@START,120) AND CONVERT(VARC' +
      'HAR(10),@END,120)'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'EmployeeID'
        DataType = ftInteger
        Size = -1
        Value = 12
      end>
    Left = 112
    Top = 104
  end
  object dsPTO: TDataSource
    DataSet = qryPTO
    Left = 112
    Top = 136
  end
  object qryDepartment: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @DEPARTMENT VARCHAR(150) = :Department'#13#10#13#10'IF LEN(@DEPART' +
      'MENT) > 0'#13#10'BEGIN'#13#10#9'SET @DEPARTMENT = '#39'%'#39'+@DEPARTMENT+'#39'%'#39#13#10'END'#13#10'E' +
      'LSE'#13#10'BEGIN'#13#10#9'SET @DEPARTMENT = '#39'%'#39#13#10'END'#13#10#13#10'SELECT DISTINCT MainD' +
      'ept '#13#10'FROM Training_Employees '#13#10'WHERE MainDept IS NOT NULL AND T' +
      'ermDate IS NULL'#13#10#9'AND MainDept LIKE @DEPARTMENT'#13#10'ORDER BY MainDe' +
      'pt'
    Parameters = <
      item
        Name = 'Department'
        Size = -1
        Value = Null
      end>
    Left = 208
    Top = 88
  end
  object dsDepartment: TDataSource
    DataSet = qryDepartment
    Left = 208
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
    Left = 112
    Top = 168
  end
  object qryTotalDaysOff: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TE.ID,TE.FullName, COUNT(EP.PTODate) AS TotalDays'#13#10'FROM E' +
      'mployee_PTO EP'#13#10#9'INNER JOIN Training_Employees TE ON TE.ID = EP.' +
      'EmployeeID'#13#10'WHERE TE.ID = :EmployeeID'#13#10'GROUP BY TE.ID,TE.FullNam' +
      'e'
    Parameters = <
      item
        Name = 'EmployeeID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 18
        Size = 19
        Value = 47
      end>
    Left = 280
    Top = 88
  end
  object qryYears: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT YEAR((E.PTODate)) AS TheYear FROM Employee_PTO E' +
      ' ORDER BY YEAR((E.PTODate))'#13#10
    Parameters = <>
    Left = 320
    Top = 88
  end
end
