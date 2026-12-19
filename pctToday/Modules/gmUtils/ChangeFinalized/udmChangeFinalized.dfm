object dmChangeFinalized: TdmChangeFinalized
  Height = 143
  Width = 249
  object conMPCS: TFDConnection
    Params.Strings = (
      'Server=PCT-SQLPROD'
      'Database=mpcs'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    LoginPrompt = False
    Left = 24
    Top = 8
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 120
    Top = 8
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
end
