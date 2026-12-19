object dmgasGUM: TdmgasGUM
  OnCreate = DataModuleCreate
  Height = 191
  Width = 302
  object conGasBinder: TFDConnection
    Params.Strings = (
      'Database=gasBinder'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'Server=PCT-SQLPROD'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    Left = 56
    Top = 32
  end
end
