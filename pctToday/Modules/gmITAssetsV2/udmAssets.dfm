object dmAssets: TdmAssets
  OnCreate = DataModuleCreate
  Height = 348
  Width = 779
  object qryLocations: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Location'
      'ORDER BY Description')
    Left = 55
    Top = 70
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 55
    Top = 118
  end
  object conAssets: TFDConnection
    Params.Strings = (
      'Server=PCT-SQLPROD'
      'Database=ITAssetsV2'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    LoginPrompt = False
    Left = 32
    Top = 16
  end
  object qryPhoneTabletTypes: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM PhoneTabletType'
      'ORDER BY Description')
    Left = 273
    Top = 70
  end
  object qryStatus: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Status'
      'ORDER BY Description')
    Left = 382
    Top = 70
  end
  object qryCameraTypes: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CameraType'
      'ORDER BY Description')
    Left = 164
    Top = 70
  end
  object dsCameraTypes: TDataSource
    DataSet = qryCameraTypes
    Left = 164
    Top = 118
  end
  object dsPhoneTabletTypes: TDataSource
    DataSet = qryPhoneTabletTypes
    Left = 273
    Top = 118
  end
  object dsStatus: TDataSource
    DataSet = qryStatus
    Left = 382
    Top = 118
  end
  object datAssetTag: TFDQuery
    Connection = conAssets
    SQL.Strings = (
      'DECLARE @ASSETTYPE VARCHAR(150) = :AssetType'
      'DECLARE @ASSETID INT'
      ''
      'INSERT INTO AssetTag VALUES (@ASSETTYPE)'
      ''
      'SET @ASSETID = @@IDENTITY'
      ''
      'SELECT @ASSETID AS AssetID')
    Left = 120
    Top = 16
    ParamData = <
      item
        Name = 'ASSETTYPE'
        DataType = ftString
        ParamType = ptInput
        Size = 150
        Value = Null
      end>
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 224
    Top = 16
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styBold: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object styLime: TcxStyle
      AssignedValues = [svColor]
      Color = clLime
    end
    object styOrange: TcxStyle
      AssignedValues = [svColor]
      Color = 33023
    end
    object styRed: TcxStyle
      AssignedValues = [svColor]
      Color = 8421631
    end
  end
  object qryComputerType: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ComputerType'
      'ORDER BY Description')
    Left = 164
    Top = 198
  end
  object dsComputerType: TDataSource
    DataSet = qryComputerType
    Left = 164
    Top = 246
  end
  object qryNetworkType: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM NetworkType'
      'ORDER BY Description')
    Left = 52
    Top = 198
  end
  object dsNetworkType: TDataSource
    DataSet = qryNetworkType
    Left = 52
    Top = 246
  end
  object qryModels: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vModels'
      'ORDER BY Model')
    Left = 472
    Top = 71
  end
  object dsModels: TDataSource
    DataSet = qryModels
    Left = 472
    Top = 119
  end
  object qryIPDescription: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM IPListDescription')
    Left = 552
    Top = 68
  end
  object dsIPDescription: TDataSource
    DataSet = qryIPDescription
    Left = 552
    Top = 124
  end
  object qryLicenseStatus: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM LicenseStatus'
      'ORDER BY Description')
    Left = 590
    Top = 190
  end
  object dsLicenseStatus: TDataSource
    DataSet = qryLicenseStatus
    Left = 590
    Top = 238
  end
  object qryEmployees: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vEmployees'
      'ORDER BY FullName')
    Left = 344
    Top = 190
  end
  object dsActiveEmployees: TDataSource
    DataSet = qryEmployees
    Left = 344
    Top = 238
  end
  object qryIsActiveEmployee: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      
        'SELECT CAST(CASE WHEN COUNT(*) <> 0 THEN 1 ELSE 0 END AS BIT) AS' +
        ' RecordFound'
      'FROM vActiveEmployees'
      'WHERE EmployeeID = :EmployeeID')
    Left = 680
    Top = 120
    ParamData = <
      item
        Name = 'EMPLOYEEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 785
      end>
  end
  object qryActiveITEmployees: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vActiveEmployees'
      'WHERE SubDept = '#39'IT'#39
      'ORDER BY FullName')
    Left = 472
    Top = 190
  end
  object dsActiveITEmployees: TDataSource
    DataSet = qryActiveITEmployees
    Left = 472
    Top = 238
  end
  object qryActiveUsers: TFDQuery
    Connection = conAssets
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vActiveUsers'
      'ORDER BY UserID')
    Left = 688
    Top = 208
  end
  object dsActiveUsers: TDataSource
    DataSet = qryActiveUsers
    Left = 696
    Top = 272
  end
end
