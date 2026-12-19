object dmTemplate: TdmTemplate
  Height = 353
  Width = 482
  object conn: TFDConnection
    Params.Strings = (
      'Database=DelphiTemplate'
      'Server=PCT-SQLPROD'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    LoginPrompt = False
    Left = 120
    Top = 80
  end
end
