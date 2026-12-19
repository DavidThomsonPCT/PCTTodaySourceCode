object dmDocumentProcess: TdmDocumentProcess
  Height = 199
  Width = 350
  object ConnDocManagement: TFDConnection
    Params.Strings = (
      'Database=DocManagement'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'Server=PCT-SQLTEST'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    LoginPrompt = False
    Left = 56
    Top = 40
  end
  object ConnMPCS: TFDConnection
    Params.Strings = (
      'Database=mpcs'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'Server=PCT-SQLTEST\PCTDEVSQL2025'
      'OSAuthent=Yes'
      'DriverID=mssQL')
    LoginPrompt = False
    Left = 56
    Top = 96
  end
  object FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink
    Left = 200
    Top = 40
  end
end
