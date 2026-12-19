object dmApplianceScan: TdmApplianceScan
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 280
  Width = 540
  object conMPCS: TFDConnection
    Params.Strings = (
      'Database=mpcs'
      'Server=PCT-SQLPROD'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    LoginPrompt = False
    Left = 56
    Top = 32
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 56
    Top = 80
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
end
