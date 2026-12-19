object dmSUID: TdmSUID
  OldCreateOrder = False
  Height = 243
  Width = 291
  object conGasBinder: TFDConnection
    Params.Strings = (
      'Database=gasBinder'
      'Server=PCT-SQLPROD'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    LoginPrompt = False
    Left = 56
    Top = 24
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 59
    Top = 88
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
    object styDifferent: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clRed
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object stySame: TcxStyle
      AssignedValues = [svColor]
      Color = clLime
    end
  end
end
