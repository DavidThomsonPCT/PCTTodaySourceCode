object frmItemScanOut: TfrmItemScanOut
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Item Scan Out'
  ClientHeight = 134
  ClientWidth = 1007
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1007
    Height = 93
    Align = alClient
    Buttons = []
    Caption = 'Appliance Item'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 20
      Top = 32
      Width = 11
      Height = 13
      Caption = 'ID'
    end
    object Label2: TLabel
      Left = 216
      Top = 32
      Width = 28
      Height = 13
      Caption = 'Brand'
      FocusControl = edtBrand
    end
    object Label3: TLabel
      Left = 744
      Top = 32
      Width = 49
      Height = 13
      Caption = 'Order Qty'
    end
    object Label4: TLabel
      Left = 440
      Top = 32
      Width = 28
      Height = 13
      Caption = 'Model'
      FocusControl = edtModelNumber
    end
    object Label5: TLabel
      Left = 168
      Top = 59
      Width = 76
      Height = 13
      Caption = 'Part Description'
      FocusControl = edtPartDescription
    end
    object Label6: TLabel
      Left = 6
      Top = 59
      Width = 25
      Height = 13
      Caption = 'Job#'
      FocusControl = edtJobNumPart
    end
    object Label9: TLabel
      Left = 850
      Top = 32
      Width = 40
      Height = 13
      Caption = 'Location'
    end
    object Label12: TLabel
      Left = 112
      Top = 32
      Width = 22
      Height = 13
      Caption = 'PO#'
    end
    object edtBrand: TcxDBTextEdit
      Left = 250
      Top = 29
      DataBinding.DataField = 'Brand'
      DataBinding.DataSource = dsItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 175
    end
    object edtModelNumber: TcxDBTextEdit
      Left = 474
      Top = 29
      DataBinding.DataField = 'ModelNumber'
      DataBinding.DataSource = dsItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 255
    end
    object edtPartDescription: TcxDBTextEdit
      Left = 250
      Top = 56
      DataBinding.DataField = 'PartDescription'
      DataBinding.DataSource = dsItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 743
    end
    object edtJobNumPart: TcxDBTextEdit
      Left = 38
      Top = 56
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 97
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 799
      Top = 29
      DataBinding.DataField = 'OrderQuantity'
      DataBinding.DataSource = dsItem
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 37
    end
    object edtID: TcxDBCurrencyEdit
      Left = 38
      Top = 29
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 64
    end
    object edtPONum: TcxDBCurrencyEdit
      Left = 140
      Top = 29
      DataBinding.DataField = 'PO_Num'
      DataBinding.DataSource = dsItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 61
    end
    object edtLocation: TcxTextEdit
      Left = 896
      Top = 29
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      TextHint = 'Scan or Enter Location'
      OnKeyDown = edtLocationKeyDown
      Width = 97
    end
  end
  object pnlOKCancel: TPanel
    Left = 0
    Top = 93
    Width = 1007
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      1007
      41)
    object btnOK: TButton
      Left = 23
      Top = 7
      Width = 90
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 899
      Top = 7
      Width = 90
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object qryItem: TFDQuery
    Connection = dmApplianceScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'D.ID'
      #9',D.Brand'
      #9',D.OrderQuantity'
      #9',D.ModelNumber'
      #9',D.PartDescription'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',D.ScanInBy'
      #9',D.ScanInDate'
      #9',D.LocationIn'
      #9',D.ScanOutBy'
      #9',D.ScanOutDate '
      #9',D.LocationOut'
      #9',H.PO_Num '
      'FROM _MTO_PurchaseOrders_Items D'
      #9'INNER JOIN _MTO_PurchaseOrders H ON H.PO_Num = D.PO_Num'
      #9'INNER JOIN PCJobData JD ON JD.ID = H.JobID'
      'WHERE D.ID = :ID')
    Left = 280
    Top = 34
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 66
      end>
  end
  object dsItem: TDataSource
    DataSet = qryItem
    Left = 312
    Top = 34
  end
  object updScanOut: TFDCommand
    Connection = dmApplianceScan.conMPCS
    CommandText.Strings = (
      'UPDATE _MTO_PurchaseOrders_Items '
      
        #9'SET ScanOutBy = :UserID, ScanOutDate = GETDATE(), LocationOut =' +
        ' :Location'
      'WHERE ID = :ID')
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOCATION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 392
    Top = 80
  end
end
