object frmSalesRepsDEF: TfrmSalesRepsDEF
  Left = 0
  Top = 0
  Caption = 'Sales Rep'
  ClientHeight = 272
  ClientWidth = 1029
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1029
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1025
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 96
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmSalesReps.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
    end
  end
  object pnlSalesRep: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 751
    Height = 231
    Align = alClient
    Buttons = []
    Caption = 'Sales Rep'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 747
    ExplicitHeight = 230
    object Label1: TLabel
      Left = 38
      Top = 32
      Width = 81
      Height = 13
      Caption = 'Sales Rep Initials'
    end
    object Label2: TLabel
      Left = 73
      Top = 59
      Width = 46
      Height = 13
      Caption = 'Full Name'
    end
    object Label3: TLabel
      Left = 62
      Top = 167
      Width = 57
      Height = 13
      Caption = 'Design Eng.'
    end
    object Label4: TLabel
      Left = 624
      Top = 31
      Width = 30
      Height = 13
      Caption = 'Active'
    end
    object Label5: TLabel
      Left = 68
      Top = 86
      Width = 51
      Height = 13
      Caption = 'Last Job #'
    end
    object Label6: TLabel
      Left = 318
      Top = 33
      Width = 73
      Height = 13
      Caption = 'Is Sales Person'
    end
    object Label7: TLabel
      Left = 487
      Top = 32
      Width = 31
      Height = 13
      Caption = 'Is PDS'
    end
    object Label8: TLabel
      Left = 349
      Top = 65
      Width = 42
      Height = 13
      Caption = 'Cabinets'
    end
    object Label9: TLabel
      Left = 340
      Top = 97
      Width = 51
      Height = 13
      Caption = 'Appliances'
    end
    object Label10: TLabel
      Left = 503
      Top = 107
      Width = 67
      Height = 13
      Caption = 'Woods'
    end
    object Label11: TLabel
      Left = 600
      Top = 107
      Width = 38
      Height = 13
      Caption = 'Flooring'
    end
    object User: TLabel
      Left = 97
      Top = 113
      Width = 22
      Height = 13
      Caption = 'User'
    end
    object Label13: TLabel
      Left = 13
      Top = 195
      Width = 106
      Height = 13
      Caption = 'Customer Service Rep'
    end
    object Label12: TLabel
      Left = 86
      Top = 140
      Width = 33
      Height = 13
      Caption = 'Region'
    end
    object Label14: TLabel
      Left = 316
      Top = 162
      Width = 75
      Height = 13
      Caption = 'Design Services'
    end
    object Label15: TLabel
      Left = 307
      Top = 195
      Width = 84
      Height = 13
      Caption = 'Window Covering'
    end
    object Label16: TLabel
      Left = 288
      Top = 130
      Width = 103
      Height = 13
      Caption = 'Countertop / Flooring'
    end
    object edtSalesRep: TcxDBTextEdit
      Left = 125
      Top = 29
      DataBinding.DataField = 'SalesRep'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 130
    end
    object edtName: TcxDBTextEdit
      Left = 125
      Top = 56
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 130
    end
    object edtActive: TcxDBImageComboBox
      Left = 660
      Top = 29
      DataBinding.DataField = 'Active'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
        end
        item
          Description = 'No'
          Value = False
        end
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end>
      TabOrder = 10
      Width = 65
    end
    object edtIsSalesPerson: TcxDBImageComboBox
      Left = 397
      Top = 29
      DataBinding.DataField = 'IsSalesPerson'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 8
      Width = 65
    end
    object edtIsPDS: TcxDBImageComboBox
      Left = 524
      Top = 29
      DataBinding.DataField = 'IsPDS'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 9
      Width = 65
    end
    object edtIsCab: TcxDBImageComboBox
      Left = 397
      Top = 61
      DataBinding.DataField = 'IsCab'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 11
      Width = 65
    end
    object edtIsApp: TcxDBImageComboBox
      Left = 397
      Top = 93
      DataBinding.DataField = 'IsApp'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 12
      Width = 65
    end
    object edtIsSS: TcxDBImageComboBox
      Left = 503
      Top = 126
      DataBinding.DataField = 'IsSS'
      DataBinding.DataSource = dsSalesReps
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 65
    end
    object edtLastJob: TcxDBCurrencyEdit
      Left = 125
      Top = 83
      Hint = 'Please contact IT to create Job # Range'
      TabStop = False
      DataBinding.DataField = 'LastJob'
      DataBinding.DataSource = dsSalesReps
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 130
    end
    object edtIsFL: TcxDBImageComboBox
      Left = 589
      Top = 126
      DataBinding.DataField = 'IsFL'
      DataBinding.DataSource = dsSalesReps
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 65
    end
    object edtUserID: TcxDBLookupComboBox
      Left = 125
      Top = 110
      DataBinding.DataField = 'UserID'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListSource = dsUsers
      TabOrder = 4
      Width = 130
    end
    object edtDesignEng: TcxDBLookupComboBox
      Left = 125
      Top = 164
      DataBinding.DataField = 'DesignEng'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListSource = dsUsers
      TabOrder = 6
      Width = 130
    end
    object edtCustomerRep: TcxDBLookupComboBox
      Left = 125
      Top = 191
      DataBinding.DataField = 'CustomerRep'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListSource = dsUsers
      TabOrder = 7
      Width = 130
    end
    object edtRegion: TcxDBLookupComboBox
      Left = 125
      Top = 137
      DataBinding.DataField = 'Region'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'RegionID'
      Properties.ListColumns = <
        item
          FieldName = 'Desc'
        end>
      Properties.ListSource = dsRegion
      TabOrder = 5
      Width = 130
    end
    object btnJobNum: TButton
      Left = 256
      Top = 83
      Width = 23
      Height = 21
      ImageIndex = 0
      Images = cxImageList1
      TabOrder = 3
      OnClick = btnJobNumClick
    end
    object edtIsDS: TcxDBImageComboBox
      Left = 397
      Top = 158
      DataBinding.DataField = 'IsDS'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 16
      Width = 65
    end
    object edtIsWC: TcxDBImageComboBox
      Left = 397
      Top = 191
      DataBinding.DataField = 'IsWC'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 17
      Width = 65
    end
    object edtIsCF: TcxDBImageComboBox
      Left = 397
      Top = 126
      DataBinding.DataField = 'IsCF'
      DataBinding.DataSource = dsSalesReps
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 13
      Width = 65
    end
  end
  object pnlProductLineReps: TJvCaptionPanel
    Left = 751
    Top = 41
    Width = 278
    Height = 231
    Align = alRight
    Buttons = []
    Caption = 'Assign Product Line Reps'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    OnExit = edtAppliancePropertiesCloseUp
    ExplicitLeft = 747
    ExplicitHeight = 230
    object cxLabel1: TcxLabel
      Left = 27
      Top = 23
      Caption = 'Appliance Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 99
    end
    object cxLabel2: TcxLabel
      Left = 11
      Top = 48
      Caption = 'Wood Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 99
    end
    object cxLabel3: TcxLabel
      Left = 57
      Top = 99
      Caption = 'Tile Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 99
    end
    object cxLabel4: TcxLabel
      Left = 45
      Top = 125
      Caption = 'Wood Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 99
    end
    object cxLabel5: TcxLabel
      Left = 35
      Top = 176
      Caption = 'Window Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 99
    end
    object cxLabel6: TcxLabel
      Left = 41
      Top = 202
      Caption = 'Design Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 99
    end
    object cxLabel7: TcxLabel
      Left = 40
      Top = 150
      Caption = 'Carpet Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 99
    end
    object cxLabel8: TcxLabel
      Left = 60
      Top = 74
      Caption = 'CF Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 99
    end
    object cbDesignRep: TcxDBLookupComboBox
      Left = 105
      Top = 201
      DataBinding.DataField = 'DesignRep'
      DataBinding.DataSource = dsAssigned
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesRepsList
      Properties.OnCloseUp = edtAppliancePropertiesCloseUp
      Properties.OnInitPopup = edtAppliancePropertiesInitPopup
      TabOrder = 15
      OnExit = edtAppliancePropertiesCloseUp
      Width = 150
    end
    object cbWindowRep: TcxDBLookupComboBox
      Left = 105
      Top = 175
      DataBinding.DataField = 'WindowRep'
      DataBinding.DataSource = dsAssigned
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesRepsList
      Properties.OnCloseUp = edtAppliancePropertiesCloseUp
      Properties.OnInitPopup = edtAppliancePropertiesInitPopup
      TabOrder = 14
      OnExit = edtAppliancePropertiesCloseUp
      Width = 150
    end
    object cbCarpetRep: TcxDBLookupComboBox
      Left = 105
      Top = 149
      DataBinding.DataField = 'CarpetRep'
      DataBinding.DataSource = dsAssigned
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesRepsList
      Properties.OnCloseUp = edtAppliancePropertiesCloseUp
      Properties.OnInitPopup = edtAppliancePropertiesInitPopup
      TabOrder = 13
      OnExit = edtAppliancePropertiesCloseUp
      Width = 150
    end
    object cbWoodRep: TcxDBLookupComboBox
      Left = 105
      Top = 124
      DataBinding.DataField = 'WoodRep'
      DataBinding.DataSource = dsAssigned
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesRepsList
      Properties.OnCloseUp = edtAppliancePropertiesCloseUp
      Properties.OnInitPopup = edtAppliancePropertiesInitPopup
      TabOrder = 12
      OnExit = edtAppliancePropertiesCloseUp
      Width = 150
    end
    object cbTileRep: TcxDBLookupComboBox
      Left = 105
      Top = 98
      DataBinding.DataField = 'TileRep'
      DataBinding.DataSource = dsAssigned
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesRepsList
      Properties.OnCloseUp = edtAppliancePropertiesCloseUp
      Properties.OnInitPopup = edtAppliancePropertiesInitPopup
      TabOrder = 11
      OnExit = edtAppliancePropertiesCloseUp
      Width = 150
    end
    object cbFloorRep: TcxDBLookupComboBox
      Left = 105
      Top = 73
      DataBinding.DataField = 'FloorRep'
      DataBinding.DataSource = dsAssigned
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesRepsList
      Properties.OnCloseUp = edtAppliancePropertiesCloseUp
      Properties.OnInitPopup = edtAppliancePropertiesInitPopup
      TabOrder = 10
      OnExit = edtAppliancePropertiesCloseUp
      Width = 150
    end
    object cbCounterTopRep: TcxDBLookupComboBox
      Left = 105
      Top = 47
      DataBinding.DataField = 'CounterTopRep'
      DataBinding.DataSource = dsAssigned
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesRepsList
      Properties.OnCloseUp = edtAppliancePropertiesCloseUp
      Properties.OnInitPopup = edtAppliancePropertiesInitPopup
      TabOrder = 9
      OnExit = edtAppliancePropertiesCloseUp
      Width = 150
    end
    object cbApplianceRep: TcxDBLookupComboBox
      Left = 105
      Top = 22
      DataBinding.DataField = 'ApplianceRep'
      DataBinding.DataSource = dsAssigned
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesRepsList
      Properties.OnCloseUp = edtAppliancePropertiesCloseUp
      Properties.OnInitPopup = edtAppliancePropertiesInitPopup
      TabOrder = 8
      OnExit = edtAppliancePropertiesCloseUp
      Width = 150
    end
  end
  object alDB: TActionList
    Images = dmSalesReps.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 224
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 9
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 8
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datSalesReps: TADODataSet
    Connection = dmSalesReps.conMPCS
    CursorType = ctStatic
    BeforePost = datSalesRepsBeforePost
    CommandText = 'SELECT * '#13#10'FROM SalesReps'#13#10'WHERE SalesRep = :SalesRep'
    Parameters = <
      item
        Name = 'SalesRep'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = 'IT'
      end>
    Left = 176
    Top = 96
  end
  object dsSalesReps: TDataSource
    DataSet = datSalesReps
    Left = 176
    Top = 128
  end
  object qryUsers: TADODataSet
    Connection = dmSalesReps.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT UserID, FullName'#13#10'FROM gasBinder.dbo.Users'
    Parameters = <>
    Left = 472
    Top = 104
  end
  object dsUsers: TDataSource
    DataSet = qryUsers
    Left = 472
    Top = 152
  end
  object qryRegion: TADODataSet
    Connection = dmSalesReps.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Regions'
    Parameters = <>
    Left = 320
    Top = 116
  end
  object dsRegion: TDataSource
    DataSet = qryRegion
    Left = 320
    Top = 152
  end
  object qrySalesRepExists: TADODataSet
    Connection = dmSalesReps.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS SalesRepExists'#13#10'FROM SalesReps'#13#10'WHERE SalesRe' +
      'p = :SalesRep'
    Parameters = <
      item
        Name = 'SalesRep'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 136
    Top = 9
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 590208
    ImageInfo = <
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
          6100000026744558745469746C65005175657374696F6E3B48656C703B446F63
          756D656E746174696F6E3B576861746DE9F9460000022649444154785EA5915F
          48536114C0BF9BB9456414F4143DF4E2C3B096D5A215982F45D8266D7A6916AC
          AD6C3D6881C1DA62A145A56DBEAC55776E6A7738B7D8166EB4B61EC664FD5BE1
          9F4867593ED81F425A324B119B3D9DBECF2E62702F221DF8712F87737E9CEF1C
          04008BC4DE7D478181AF0807C5B10A5340BE1C94BA318ED497E38B3DFF0802FD
          7F9BADA1BEEDD6F0B0BFE5C1F00F67620C6E84DE4C9CB225DA0F9DF3141391D2
          FC905F409AAFFB9ECB1DF1D1FCA34C16AC8101303A5390FE320D6C6A1CB4CD89
          E9F2336E19A913121498D9977DA9F19F70ED7E3FD4DE8C455B23AF630D6D4FE1
          45EE37F806B370B03EF80A0B0A850485A76DC97CF46D16AA2D11D84DB7D24626
          C99A3AD290FC360FCCE02C9419FC792C100B4E506E602D52BA6D68077DC77E58
          63D87CF462E473289383CE915FD0E0FB00722DDB8B0522C11D60569302CC1A73
          C7335B4BCF2878866640618EC19EE3EDE1E203755BC9227905FBF45E24D775A1
          C79FE6894C5C7FABF7FDEDD404284DF1FCB68A2B15444A9AF76ABDFC57909D60
          D1AE9A7B68A7A69308449A4BC1A0B4DA8D77E1B0102186929FEC46187E819476
          23A9DA854821F78C8D984D98B564ECFD7A3FE2E017482A192451DE5DB8466DA3
          47D5E449674CAE2799AAF38C9AE496152C8975676D895C786C0E9AA31F4176CC
          95C3B9A22505CB0A8A54C69EC90BF86C3AD7089428EC9338B77E25025169E555
          5D6915332539629FDA22ABD39325AE44407127DB40E0FE2921C17FF107A751E7
          8D9716647A0000000049454E44AE426082}
      end>
  end
  object datAssigned: TADODataSet
    Connection = dmSalesReps.conMPCS
    CursorType = ctStatic
    OnNewRecord = datAssignedNewRecord
    CommandText = 'SELECT *'#13#10'FROM AssignedProductReps'#13#10'WHERE SalesRep = :SalesRep'
    Parameters = <
      item
        Name = 'SalesRep'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 352
    Top = 115
  end
  object dsAssigned: TDataSource
    DataSet = datAssigned
    Left = 352
    Top = 147
  end
  object qrySalesRepList: TADODataSet
    Connection = dmSalesReps.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT SalesRep, Name'#13#10'FROM SalesReps'#13#10'ORDER BY SalesRep'
    Parameters = <>
    Left = 384
    Top = 115
  end
  object dsSalesRepsList: TDataSource
    DataSet = qrySalesRepList
    Left = 384
    Top = 144
  end
  object qryActiveSalesReps: TADODataSet
    Connection = dmSalesReps.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT SalesRep, Name'#13#10'FROM SalesReps'#13#10'WHERE ISNULL(Active,0) = ' +
      '1'#13#10'ORDER BY SalesRep'
    Parameters = <>
    Left = 416
    Top = 115
  end
  object dsActiveSalesReps: TDataSource
    DataSet = qryActiveSalesReps
    Left = 416
    Top = 144
  end
end
