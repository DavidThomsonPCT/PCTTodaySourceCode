object dmWOScan: TdmWOScan
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 190
  Width = 298
  object cxStyleRepository1: TcxStyleRepository
    Left = 136
    Top = 22
    PixelsPerInch = 96
    object styHeader: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object conMPCS: TFDConnection
    Params.Strings = (
      'Server=PCT-SQLPROD'
      'Database=mpcs'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    LoginPrompt = False
    OnRecover = conMPCSRecover
    Left = 48
    Top = 24
  end
end
