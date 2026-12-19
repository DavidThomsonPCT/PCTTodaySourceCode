object dmDocumentProcess: TdmDocumentProcess
  Height = 199
  Width = 350
  object conMPCS: TFDConnection
    Params.Strings = (
      'Database=mpcs'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'Server=PCT-SQLTEST'
      'OSAuthent=Yes'
      'DriverID=mssQL')
    LoginPrompt = False
    Left = 96
    Top = 16
  end
  object FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink
    Left = 136
    Top = 96
  end
end
