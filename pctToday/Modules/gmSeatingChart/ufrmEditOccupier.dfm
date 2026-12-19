object frmEditOccupier: TfrmEditOccupier
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Edit Occupier'
  ClientHeight = 421
  ClientWidth = 615
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  Scaled = False
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 16
  object pnlBody: TPanel
    Left = 0
    Top = 0
    Width = 615
    Height = 380
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 59
      Width = 106
      Height = 16
      Caption = 'First Name / Initial'
    end
    object Label2: TLabel
      Left = 16
      Top = 183
      Width = 54
      Height = 16
      Caption = 'Extension'
    end
    object Label3: TLabel
      Left = 16
      Top = 213
      Width = 46
      Height = 16
      Caption = 'Login ID'
    end
    object Label4: TLabel
      Left = 16
      Top = 273
      Width = 51
      Height = 16
      Caption = 'Phone(s)'
    end
    object Label5: TLabel
      Left = 16
      Top = 243
      Width = 81
      Height = 16
      Caption = 'Email Address'
    end
    object Label6: TLabel
      Left = 16
      Top = 331
      Width = 77
      Height = 16
      Caption = 'Administrator'
    end
    object Label7: TLabel
      Left = 16
      Top = 91
      Width = 60
      Height = 16
      Caption = 'Last Name'
    end
    object Label8: TLabel
      Left = 16
      Top = 303
      Width = 67
      Height = 16
      Caption = 'Key Card ID'
    end
    object Label9: TLabel
      Left = 16
      Top = 29
      Width = 28
      Height = 16
      Caption = 'Type'
    end
    object Label10: TLabel
      Left = 16
      Top = 121
      Width = 67
      Height = 16
      Caption = 'Department'
    end
    object Label11: TLabel
      Left = 16
      Top = 151
      Width = 25
      Height = 16
      Caption = 'Title'
    end
    object txtFirstName: TDBEdit
      Left = 144
      Top = 56
      Width = 177
      Height = 24
      DataField = 'FirstName'
      DataSource = dsOccupier
      TabOrder = 1
    end
    object DBEdit2: TDBEdit
      Left = 327
      Top = 56
      Width = 33
      Height = 24
      DataField = 'Initial'
      DataSource = dsOccupier
      TabOrder = 2
    end
    object txtLastName: TDBEdit
      Left = 144
      Top = 88
      Width = 177
      Height = 24
      DataField = 'LastName'
      DataSource = dsOccupier
      TabOrder = 3
    end
    object txtExtension: TDBEdit
      Left = 144
      Top = 180
      Width = 53
      Height = 24
      DataField = 'Extension'
      DataSource = dsOccupier
      TabOrder = 6
    end
    object txtLoginID: TDBEdit
      Left = 144
      Top = 210
      Width = 53
      Height = 24
      DataField = 'LoginID'
      DataSource = dsOccupier
      TabOrder = 7
    end
    object txtEmail: TDBEdit
      Left = 144
      Top = 240
      Width = 216
      Height = 24
      DataField = 'EmailAddress'
      DataSource = dsOccupier
      TabOrder = 8
    end
    object txtPhone: TDBEdit
      Left = 144
      Top = 270
      Width = 216
      Height = 24
      DataField = 'Phone'
      DataSource = dsOccupier
      TabOrder = 9
    end
    object DBCheckBox1: TDBCheckBox
      Left = 144
      Top = 332
      Width = 21
      Height = 17
      DataField = 'IsAdmin'
      DataSource = dsOccupier
      TabOrder = 11
    end
    object txtKeyCard: TDBEdit
      Left = 144
      Top = 300
      Width = 53
      Height = 24
      DataField = 'KeyCardID'
      DataSource = dsOccupier
      TabOrder = 10
    end
    object txtTitle: TDBEdit
      Left = 144
      Top = 148
      Width = 216
      Height = 24
      DataField = 'Title'
      DataSource = dsOccupier
      TabOrder = 5
    end
    object cbType: TcxDBLookupComboBox
      Left = 144
      Top = 25
      DataBinding.DataField = 'FKTypeID'
      DataBinding.DataSource = dsOccupier
      Properties.KeyFieldNames = 'OccupierTypeID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListSource = dsHotSpot
      TabOrder = 0
      Width = 145
    end
    object cbDepartment: TcxDBLookupComboBox
      Left = 144
      Top = 118
      DataBinding.DataField = 'FKDepartmentID'
      DataBinding.DataSource = dsOccupier
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FriendlyName'
        end>
      Properties.ListSource = dsDepartment
      TabOrder = 4
      Width = 145
    end
    object btnLoadImage: TButton
      Left = 431
      Top = 297
      Width = 121
      Height = 25
      Caption = 'Load Image'
      ImageIndex = 0
      TabOrder = 12
      OnClick = btnLoadImageClick
    end
    object imgPerson: TcxDBImage
      Left = 389
      Top = 25
      DataBinding.DataField = 'Image'
      DataBinding.DataSource = dsOccupier
      Properties.GraphicClassName = 'TdxSmartImage'
      TabOrder = 13
      Height = 260
      Width = 211
    end
  end
  object pnlButton: TPanel
    Left = 0
    Top = 380
    Width = 615
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      615
      41)
    object btnCancel: TButton
      Left = 521
      Top = 7
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Cancel'
      ImageIndex = 0
      TabOrder = 0
      OnClick = btnCancelClick
    end
    object btnOk: TButton
      Left = 433
      Top = 7
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Ok'
      ImageIndex = 0
      TabOrder = 1
      OnClick = btnOkClick
    end
    object btnNew: TButton
      Left = 16
      Top = 7
      Width = 75
      Height = 25
      Caption = 'New'
      ImageIndex = 0
      TabOrder = 2
      OnClick = btnNewClick
    end
    object btnDelete: TButton
      Left = 104
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Delete'
      ImageIndex = 0
      TabOrder = 3
      OnClick = btnDeleteClick
    end
    object btnAssign: TButton
      Left = 236
      Top = 7
      Width = 137
      Height = 25
      Caption = 'Assign to Location'
      ImageIndex = 0
      TabOrder = 4
      Visible = False
    end
  end
  object datHotSpot: TADODataSet
    CursorType = ctStatic
    CommandText = 'SELECT * FROM HotSpot'#13#10'WHERE HotSpotID = :HotSpotID'
    Parameters = <
      item
        Name = 'HotSpotID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 336
    Top = 112
  end
  object datOccupier: TADODataSet
    CursorType = ctStatic
    CommandText = 'SELECT * FROM Occupier WHERE OccupierID = :OccupierID'
    Parameters = <
      item
        Name = 'OccupierID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 424
    Top = 48
  end
  object dspOccupier: TDataSetProvider
    DataSet = datOccupier
    Left = 456
    Top = 48
  end
  object dsOccupier: TDataSource
    DataSet = cdsOccupier
    OnStateChange = dsOccupierStateChange
    Left = 528
    Top = 48
  end
  object cdsOccupier: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspOccupier'
    OnNewRecord = cdsOccupierNewRecord
    Left = 488
    Top = 48
  end
  object ADOCommand: TADOCommand
    Parameters = <>
    Left = 576
    Top = 48
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'JPG'
    Filter = 'JPEG Files|*.jpg;*.jpeg'
    Left = 560
    Top = 144
  end
  object datDepartment: TADODataSet
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM HR.dbo.Departments'#13#10'ORDER BY FriendlyName'
    Parameters = <>
    Left = 352
    Top = 272
  end
  object HotSpotType: TADODataSet
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID'#13#10#9',Description'#13#10'FROM HotSpotType'#13#10
    Parameters = <>
    Left = 504
    Top = 220
  end
  object dsHotSpot: TDataSource
    DataSet = HotSpotType
    Left = 504
    Top = 248
  end
  object dsDepartment: TDataSource
    DataSet = datDepartment
    Left = 352
    Top = 304
  end
  object qryHotSpotID: TADODataSet
    LockType = ltReadOnly
    CommandText = 'SELECT FKOccupierID'#13#10'FROM HotSpot'#13#10'WHERE HotSpotID = :HotSpotID'
    Parameters = <
      item
        Name = 'HotSpotID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 296
    Top = 184
  end
end
