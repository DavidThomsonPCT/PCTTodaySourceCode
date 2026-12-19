object frmCabinetContract: TfrmCabinetContract
  Left = 0
  Top = 0
  Caption = 'Cabinet Contract'
  ClientHeight = 849
  ClientWidth = 1261
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1261
    Height = 185
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 8
      Top = 24
      Width = 390
      Height = 145
      Caption = 'Job Info'
      TabOrder = 0
      object cxLabel1: TcxLabel
        Left = 47
        Top = 21
        Caption = 'Job #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 79
      end
      object cxLabel2: TcxLabel
        Left = 255
        Top = 21
        Caption = 'Part'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 280
      end
      object cxLabel3: TcxLabel
        Left = 18
        Top = 50
        Caption = 'Contractor'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 79
      end
      object cxLabel4: TcxLabel
        Left = 3
        Top = 79
        Caption = 'Project Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 79
      end
      object cxLabel5: TcxLabel
        Left = 22
        Top = 108
        Caption = 'Job Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 79
      end
      object edtJobNum: TcxDBTextEdit
        Left = 85
        Top = 20
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 84
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 85
        Top = 49
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 250
      end
      object edtProjectName: TcxDBTextEdit
        Left = 85
        Top = 78
        DataBinding.DataField = 'ProjectName'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 250
      end
      object edtJobName: TcxDBTextEdit
        Left = 85
        Top = 107
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 250
      end
      object edtPart: TcxDBTextEdit
        Left = 286
        Top = 20
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 49
      end
    end
    object GroupBox2: TGroupBox
      Left = 424
      Top = 24
      Width = 390
      Height = 145
      Caption = 'Buyer info'
      TabOrder = 1
      object cxLabel6: TcxLabel
        Left = 18
        Top = 21
        Caption = 'Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 54
      end
      object edtBuyerName: TcxDBTextEdit
        Left = 60
        Top = 17
        DataBinding.DataField = 'BuyerName'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 300
      end
      object cxLabel7: TcxLabel
        Left = 8
        Top = 47
        Caption = 'Address'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 54
      end
      object edtBuyerAddress: TcxDBTextEdit
        Left = 60
        Top = 46
        DataBinding.DataField = 'BuyerAddress'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 300
      end
      object cxLabel8: TcxLabel
        Left = 29
        Top = 76
        Caption = 'City'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 54
      end
      object edtBuyerCity: TcxDBTextEdit
        Left = 60
        Top = 75
        DataBinding.DataField = 'BuyerCity'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 193
      end
      object cxLabel9: TcxLabel
        Left = 16
        Top = 105
        Caption = 'Phone'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 54
      end
      object edtBuyerPhone: TcxDBTextEdit
        Left = 60
        Top = 104
        DataBinding.DataField = 'BuyerPhone'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 125
      end
      object edtBuyerState: TcxDBTextEdit
        Left = 273
        Top = 75
        DataBinding.DataField = 'BuyerState'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 29
      end
      object edtBuyerZip: TcxDBTextEdit
        Left = 308
        Top = 75
        DataBinding.DataField = 'BuyerZip'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 52
      end
      object cxLabel10: TcxLabel
        Left = 205
        Top = 105
        Caption = 'Cell'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 229
      end
      object edtBuyerCell: TcxDBTextEdit
        Left = 235
        Top = 104
        DataBinding.DataField = 'BuyerCell'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 125
      end
    end
    object GroupBox3: TGroupBox
      Left = 824
      Top = 24
      Width = 393
      Height = 145
      Caption = 'Delivery Address'
      TabOrder = 2
      object cxLabel12: TcxLabel
        Left = 8
        Top = 47
        Caption = 'Address'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 54
      end
      object edtJobAddress: TcxDBTextEdit
        Left = 68
        Top = 46
        DataBinding.DataField = 'JobAddress'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 300
      end
      object cxLabel13: TcxLabel
        Left = 29
        Top = 76
        Caption = 'City'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 54
      end
      object edtJobLocation: TcxDBTextEdit
        Left = 68
        Top = 75
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 193
      end
      object cxDBTextEdit16: TcxDBTextEdit
        Left = 281
        Top = 75
        DataBinding.DataField = 'JobState'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 29
      end
      object edtJobZip: TcxDBTextEdit
        Left = 316
        Top = 75
        DataBinding.DataField = 'JobZip'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 52
      end
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 185
    Width = 1261
    Height = 664
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 664
    ClientRectRight = 1261
    ClientRectTop = 26
    object cxTabSheet1: TcxTabSheet
      Caption = 'Contract Worksheet'
      ImageIndex = 0
      object btnAddRoom: TJvCaptionPanel
        Left = 0
        Top = 172
        Width = 1261
        Height = 397
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Room Info'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object cxButton1: TcxButton
          Left = 87
          Top = 0
          Width = 75
          Height = 18
          Caption = 'Add Room'
          TabOrder = 0
        end
      end
      object JvCaptionPanel3: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1261
        Height = 172
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Cabinet Information'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object cxLabel11: TcxLabel
          Left = 37
          Top = 24
          Caption = 'Exterior'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 81
        end
        object cxLabel14: TcxLabel
          Left = 39
          Top = 53
          Caption = 'Interior'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 1
          AnchorX = 81
        end
        object cxLabel15: TcxLabel
          Left = 11
          Top = 82
          Caption = 'Drawer Faces'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 84
        end
        object cxLabel16: TcxLabel
          Left = 9
          Top = 111
          Caption = 'Drawer Boxes'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          AnchorX = 84
        end
        object cxLabel17: TcxLabel
          Left = 366
          Top = 24
          Caption = 'Lower Doors'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 4
          AnchorX = 436
        end
        object cxLabel18: TcxLabel
          Left = 366
          Top = 53
          Caption = 'Upper Doors'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 5
          AnchorX = 436
        end
        object cxLabel19: TcxLabel
          Left = 362
          Top = 82
          Caption = 'Drawer Slides'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 6
          AnchorX = 436
        end
        object cxLabel20: TcxLabel
          Left = 329
          Top = 111
          Caption = 'Outside Edge Detail'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 7
          AnchorX = 436
        end
        object cxLabel21: TcxLabel
          Left = 339
          Top = 140
          Caption = 'Decorative Panels'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 8
          AnchorX = 436
        end
        object cxLabel22: TcxLabel
          Left = 784
          Top = 24
          Caption = 'Hinges'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 9
          AnchorX = 825
        end
        object cxLabel23: TcxLabel
          Left = 727
          Top = 53
          Caption = 'Cabinet Toppings'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 10
          AnchorX = 823
        end
        object cxLabel24: TcxLabel
          Left = 729
          Top = 87
          Caption = 'Crown on Uppers'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 11
          AnchorX = 825
        end
        object cxLabel25: TcxLabel
          Left = 711
          Top = 120
          Caption = 'Cabinet Construction'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 12
          AnchorX = 828
        end
        object cxLabel26: TcxLabel
          Left = 751
          Top = 145
          Caption = 'Factory Finish'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 13
          AnchorX = 828
        end
        object cbExterior: TcxDBLookupComboBox
          Left = 87
          Top = 23
          DataBinding.DataField = 'ExteriorID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'WoodTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsExterior
          TabOrder = 14
          Width = 200
        end
        object cbInterior: TcxDBLookupComboBox
          Left = 87
          Top = 52
          DataBinding.DataField = 'InteriorID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'WoodTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsInterior
          TabOrder = 15
          Width = 200
        end
        object cbDoorBoxes: TcxDBLookupComboBox
          Left = 87
          Top = 110
          DataBinding.DataField = 'DrawerBoxID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDoorBoxes
          TabOrder = 16
          Width = 200
        end
        object cbLowerDoors: TcxDBLookupComboBox
          Left = 442
          Top = 23
          DataBinding.DataField = 'LowerDoorsID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsLowerDoors
          TabOrder = 17
          Width = 200
        end
        object cbUpperDoors: TcxDBLookupComboBox
          Left = 442
          Top = 52
          DataBinding.DataField = 'UpperDoorsID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUpperDoors
          TabOrder = 18
          Width = 200
        end
        object cxDBLookupComboBox1: TcxDBLookupComboBox
          Left = 442
          Top = 81
          DataBinding.DataField = 'DrawerSlidesID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUpperDoors
          TabOrder = 19
          Width = 200
        end
        object cxDBLookupComboBox2: TcxDBLookupComboBox
          Left = 442
          Top = 110
          DataBinding.DataField = 'OuterEdgeDetailID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUpperDoors
          TabOrder = 20
          Width = 200
        end
        object cxDBLookupComboBox3: TcxDBLookupComboBox
          Left = 442
          Top = 139
          DataBinding.DataField = 'DecorativePanelID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUpperDoors
          TabOrder = 21
          Width = 200
        end
      end
    end
  end
  object qryJobInfo: TFDQuery
    Active = True
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      
        #9',LTRIM(ISNULL(CTL.Street_Num,'#39#39')+'#39' '#39')+ISNULL(CTL.Street_Name,'#39#39 +
        ')+'#39' '#39'+ISNULL(CTL.SuitePOBox,'#39#39') AS JobAddress'
      #9',CTL.State AS JobState'
      #9',CTL.Zip AS JobZip'
      #9',JD.Job_Location'
      #9',JD.Owner'
      #9',JD.ContractorID'
      #9',JD.Role_Owner'
      
        #9',ISNULL(LC.First_Name,'#39#39') + ISNULL(LC.Last_Name,'#39#39') AS BuyerNam' +
        'e'
      
        #9',LTRIM(ISNULL(LC.Street_Number,'#39#39')+'#39' '#39')+ISNULL(LC.Street_Name,'#39 +
        #39') AS BuyerAddress'
      #9',C.Name AS Contractor'
      #9',P.ProjectName'
      #9',LC.City AS BuyerCity'
      #9',LC.State AS BuyerState'
      #9',LC.Zip AS BuyerZip'
      #9',LC.Phone AS BuyerPhone'
      #9',LC.Cell AS BuyerCell'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Owner'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      'WHERE JD.ID = :JobID')
    Left = 848
    Top = 128
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 375503
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 880
    Top = 128
  end
  object qryExterior: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT WoodTypeID'
      #9',Description'
      #9',Active'
      'FROM _MfgWoodType'
      'WHERE Active = 1'
      'ORDER BY Description'
      '')
    Left = 200
    Top = 236
  end
  object qryInterior: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT WoodTypeID'
      #9',Description'
      #9',Active'
      'FROM _MfgWoodType'
      'WHERE Active = 1'
      'ORDER BY Description'
      '')
    Left = 104
    Top = 268
  end
  object dsExterior: TDataSource
    DataSet = qryExterior
    Left = 232
    Top = 236
  end
  object dsInterior: TDataSource
    DataSet = qryInterior
    Left = 128
    Top = 268
  end
  object qryDoorBoxes: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OPID'
      #9',Terminology'
      #9',DoorLinkValue'
      'FROM OptionsPricing'
      'WHERE Type = '#39'Doors'#39
      #9'AND Discontinued IS NOT NULL')
    Left = 216
    Top = 316
  end
  object dsDoorBoxes: TDataSource
    DataSet = qryDoorBoxes
    Left = 248
    Top = 316
  end
  object qryLowerDoors: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OPID'
      #9',Terminology'
      #9',DoorLinkValue'
      'FROM OptionsPricing'
      'WHERE Type = '#39'Doors'#39
      #9'AND Discontinued IS NOT NULL')
    Left = 456
    Top = 236
  end
  object dsLowerDoors: TDataSource
    DataSet = qryLowerDoors
    Left = 488
    Top = 236
  end
  object qryUpperDoors: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OPID'
      #9',Terminology'
      #9',DoorLinkValue'
      'FROM OptionsPricing'
      'WHERE Type = '#39'Doors'#39
      #9'AND Discontinued IS NOT NULL')
    Left = 568
    Top = 260
  end
  object dsUpperDoors: TDataSource
    DataSet = qryUpperDoors
    Left = 600
    Top = 260
  end
  object qryDrawerSlides: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OPID'
      #9',Terminology'
      'FROM OptionsPricing'
      'WHERE Type = '#39'Drawer Slides'#39
      'ORDER BY Terminology')
    Left = 448
    Top = 292
  end
  object dsDrawerSlides: TDataSource
    DataSet = qryDrawerSlides
    Left = 480
    Top = 292
  end
  object datContract: TFDQuery
    Connection = dmCabinetContract.conContracts
    SQL.Strings = (
      'SELECT *'
      'FROM JobContracts'
      'WHERE JobID = :JobID')
    Left = 72
    Top = 439
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 407017
      end>
  end
  object dsContract: TDataSource
    DataSet = datContract
    Left = 72
    Top = 495
  end
end
