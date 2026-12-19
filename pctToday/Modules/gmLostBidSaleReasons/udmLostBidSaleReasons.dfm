object dmLostBidSaleReasons: TdmLostBidSaleReasons
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 191
  Width = 208
  object conMPCS: TFDConnection
    Params.Strings = (
      'Database=mpcs'
      'Server=PCT-SQLPROD'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    Connected = True
    LoginPrompt = False
    Left = 72
    Top = 57
  end
end
