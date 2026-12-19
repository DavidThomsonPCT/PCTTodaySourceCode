object frmEdit: TfrmEdit
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Finishing WO Part Scan'
  ClientHeight = 352
  ClientWidth = 573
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
  object Panel2: TPanel
    Left = 0
    Top = 223
    Width = 573
    Height = 129
    Align = alClient
    TabOrder = 0
    object Label2: TLabel
      Left = 54
      Top = 8
      Width = 79
      Height = 13
      Caption = 'Finish Complete:'
    end
    object Label3: TLabel
      Left = 71
      Top = 35
      Width = 62
      Height = 13
      Caption = 'Finish Notes:'
    end
    object edtFinishDate: TcxDBDateEdit
      Left = 139
      Top = 5
      DataBinding.DataField = 'FinishDate'
      DataBinding.DataSource = dsWOItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 163
    end
    object mFinishNotes: TcxDBMemo
      Left = 139
      Top = 32
      DataBinding.DataField = 'FinishNotes'
      DataBinding.DataSource = dsWOItem
      TabOrder = 1
      Height = 57
      Width = 299
    end
    object btnSave: TcxButton
      Left = 139
      Top = 95
      Width = 75
      Height = 25
      Caption = 'Save'
      TabOrder = 2
      OnClick = btnSaveClick
    end
    object brtnCancel: TcxButton
      Left = 363
      Top = 95
      Width = 75
      Height = 25
      Caption = 'Cancel'
      TabOrder = 3
      OnClick = brtnCancelClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 573
    Height = 223
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = '                   Send To Final'
    CaptionColor = 5296274
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -33
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    CaptionHeight = 45
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label4: TLabel
      Left = 308
      Top = 47
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object Label5: TLabel
      Left = 453
      Top = 47
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Part'
    end
    object Label6: TLabel
      Left = 11
      Top = 74
      Width = 119
      Height = 13
      Alignment = taRightJustify
      Caption = 'Committed Delivery Date'
    end
    object Label7: TLabel
      Left = 85
      Top = 129
      Width = 45
      Height = 13
      Alignment = taRightJustify
      Caption = 'Category'
    end
    object Label8: TLabel
      Left = 105
      Top = 156
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'Parts'
    end
    object lbShippedQty: TLabel
      Left = 325
      Top = 129
      Width = 22
      Height = 13
      Alignment = taCenter
      Caption = 'Qty:'
    end
    object Label1: TLabel
      Left = 87
      Top = 48
      Width = 43
      Height = 13
      Caption = 'Barcode:'
    end
    object Label9: TLabel
      Left = 38
      Top = 101
      Width = 92
      Height = 13
      Alignment = taRightJustify
      Caption = 'Mfg Complete Date'
    end
    object edtJobNum: TcxDBCurrencyEdit
      Left = 342
      Top = 44
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 77
    end
    object edtCommittedDeliveryDate: TcxDBDateEdit
      Left = 136
      Top = 71
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 113
    end
    object edtCategory: TcxDBTextEdit
      Left = 136
      Top = 125
      DataBinding.DataField = 'Category'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 182
    end
    object cxDBMemo1: TcxDBMemo
      Left = 136
      Top = 152
      DataBinding.DataField = 'Parts'
      DataBinding.DataSource = dsJobInfo
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Color = clBtnFace
      TabOrder = 4
      Height = 59
      Width = 299
    end
    object edtQuantity: TcxDBCurrencyEdit
      Left = 353
      Top = 125
      DataBinding.DataField = 'Quantity'
      DataBinding.DataSource = dsWOItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 82
    end
    object edtID: TcxDBCurrencyEdit
      Left = 136
      Top = 44
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsWOItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 140
    end
    object edtMfgDate: TcxDBDateEdit
      Left = 136
      Top = 98
      DataBinding.DataField = 'MfgDate'
      DataBinding.DataSource = dsWOItem
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 113
    end
    object edtPart: TcxDBTextEdit
      Left = 478
      Top = 44
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 45
    end
  end
  object datWOItem: TFDQuery
    BeforePost = datWOItemBeforePost
    Connection = dmFinishingWOScan.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'WI.ID '
      #9',WI.Parts'
      #9',WI.Quantity'
      #9',WI.FinishDate'
      #9',WI.FinishNotes'
      #9',WI.MfgDate'
      'FROM workorder_instructions WI'
      'WHERE WI.ID = :BarCode')
    Left = 272
    Top = 264
    ParamData = <
      item
        Name = 'BARCODE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 102926
      end>
  end
  object dsWOItem: TDataSource
    DataSet = datWOItem
    Left = 304
    Top = 264
  end
  object qryJobInfo: TFDQuery
    AfterOpen = qryJobInfoAfterOpen
    Connection = dmFinishingWOScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Committed_Delivery_Date'
      #9',WI.Parts'
      #9',WI.Category'
      
        #9',CASE WHEN CAST(JD.Committed_Delivery_Date AS DATE) > CAST(GETD' +
        'ATE() AS DATE) THEN '#39'Final'#39' ELSE '#39'WO'#39' END AS Banner'
      'FROM dbo.workorder_instructions WI '
      #9'INNER JOIN dbo.workorder WO ON WO.wonum = WI.wonum'
      #9'INNER JOIN dbo.PCJobData JD ON JD.ID = WO.woJobID'
      'WHERE WI.ID = :Barcode'
      '')
    Left = 224
    Top = 168
    ParamData = <
      item
        Name = 'BARCODE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 256
    Top = 168
  end
end
