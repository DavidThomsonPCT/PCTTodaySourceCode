object dmMTOItemScan: TdmMTOItemScan
  OnCreate = DataModuleCreate
  Height = 255
  Width = 444
  object conMPCS: TFDConnection
    Params.Strings = (
      'Database=mpcs'
      'Server=PCT-SQLPROD'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'OSAuthent=No'
      'Password=scanmto'
      'User_Name=ScanMTO'
      'DriverID=MSSQL')
    LoginPrompt = False
    Left = 40
    Top = 24
  end
  object srStyles: TcxStyleRepository
    Left = 136
    Top = 24
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styGoodScan: TcxStyle
      AssignedValues = [svColor]
      Color = 2938919
    end
    object styBadScan: TcxStyle
      AssignedValues = [svColor]
      Color = clRed
    end
  end
end
