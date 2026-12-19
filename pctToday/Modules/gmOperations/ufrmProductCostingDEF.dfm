object frmProductCostingDEF: TfrmProductCostingDEF
  Left = 0
  Top = 0
  Caption = 'Product Costing'
  ClientHeight = 595
  ClientWidth = 398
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 398
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 394
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 131
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmOperations.ButtonImageList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 90
        Top = 0
        Caption = 'Admin'
        ImageIndex = 11
        Style = tbsCheck
      end
    end
    object pnlProductLine: TPanel
      Left = 212
      Top = 1
      Width = 185
      Height = 39
      Align = alRight
      Caption = 'Window Covering'
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      ExplicitLeft = 208
    end
  end
  object pnlPOCost: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 398
    Height = 142
    Align = alTop
    Buttons = []
    Caption = 'PO Cost'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 394
    object Label1: TLabel
      Left = 62
      Top = 32
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sub Labor Cost'
      FocusControl = edtPOLaborAmountSub
    end
    object Label2: TLabel
      Left = 72
      Top = 57
      Width = 63
      Height = 13
      Alignment = taRightJustify
      Caption = 'Material Cost'
      FocusControl = edtPOMaterialAmount
    end
    object Label3: TLabel
      Left = 37
      Top = 83
      Width = 98
      Height = 13
      Alignment = taRightJustify
      Caption = 'In House Labor Cost'
      FocusControl = edtPOLaborAmountIn
    end
    object Label4: TLabel
      Left = 69
      Top = 109
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'Total PO Cost'
      FocusControl = edtPOTotalAmount
    end
    object edtPOLaborAmountSub: TcxDBCurrencyEdit
      Left = 141
      Top = 29
      DataBinding.DataField = 'POLaborAmountSub'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object edtPOMaterialAmount: TcxDBCurrencyEdit
      Left = 141
      Top = 53
      DataBinding.DataField = 'POMaterialAmount'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object edtPOLaborAmountIn: TcxDBCurrencyEdit
      Left = 141
      Top = 77
      DataBinding.DataField = 'POLaborAmountIn'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
    object edtPOTotalAmount: TcxDBCurrencyEdit
      Left = 141
      Top = 106
      DataBinding.DataField = 'POTotalAmount'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
  end
  object pnlProductCOst: TJvCaptionPanel
    Left = 0
    Top = 183
    Width = 398
    Height = 239
    Align = alTop
    Buttons = []
    Caption = 'Product Cost'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 394
    object Label5: TLabel
      Left = 69
      Top = 35
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'On-Site Labor'
      FocusControl = edtOnSiteLaborCost
    end
    object Label6: TLabel
      Left = 58
      Top = 64
      Width = 77
      Height = 13
      Alignment = taRightJustify
      Caption = 'On-Site Material'
      FocusControl = edtOnSiteMaterialCost
    end
    object Label7: TLabel
      Left = 81
      Top = 117
      Width = 54
      Height = 13
      Alignment = taRightJustify
      Caption = 'Admin Cost'
      FocusControl = edtAdminCost
    end
    object Label8: TLabel
      Left = 71
      Top = 90
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Delivery Cost'
      FocusControl = edtDeliveryCost
    end
    object Label9: TLabel
      Left = 67
      Top = 143
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'Off-Site Labor'
      FocusControl = edtOffSiteLaborCost
    end
    object Label11: TLabel
      Left = 111
      Top = 203
      Width = 24
      Height = 13
      Alignment = taRightJustify
      Caption = 'Total'
      FocusControl = edtAdminCost
    end
    object Label12: TLabel
      Left = 56
      Top = 170
      Width = 79
      Height = 13
      Alignment = taRightJustify
      Caption = 'Off-Site Material'
      FocusControl = edtOffSiteMaterial
    end
    object edtOnSiteLaborCost: TcxDBCurrencyEdit
      Left = 141
      Top = 32
      DataBinding.DataField = 'OnSiteLaborCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 121
    end
    object edtOnSiteMaterialCost: TcxDBCurrencyEdit
      Left = 141
      Top = 59
      DataBinding.DataField = 'OnSiteMaterialCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 121
    end
    object edtAdminCost: TcxDBCurrencyEdit
      Left = 141
      Top = 113
      DataBinding.DataField = 'AdminCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 121
    end
    object edtDeliveryCost: TcxDBCurrencyEdit
      Left = 141
      Top = 86
      DataBinding.DataField = 'DeliveryCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 121
    end
    object edtOffSiteLaborCost: TcxDBCurrencyEdit
      Left = 141
      Top = 140
      DataBinding.DataField = 'OffSiteLaborCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 121
    end
    object edtTotalCost: TcxDBCurrencyEdit
      Left = 141
      Top = 200
      DataBinding.DataField = 'TotalCost'
      DataBinding.DataSource = dsCosting
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 121
    end
    object edtOffSiteMaterial: TcxDBCurrencyEdit
      Left = 141
      Top = 167
      DataBinding.DataField = 'OffSiteMaterial'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 121
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 422
    Width = 398
    Height = 173
    Align = alClient
    Buttons = []
    Caption = 'Mark Up Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 394
    ExplicitHeight = 172
    object Label10: TLabel
      Left = 60
      Top = 57
      Width = 75
      Height = 13
      Alignment = taRightJustify
      Caption = 'Markup Amount'
    end
    object Label13: TLabel
      Left = 86
      Top = 30
      Width = 49
      Height = 13
      Alignment = taRightJustify
      Caption = 'Total Cost'
      FocusControl = edtAdminCost
    end
    object Label14: TLabel
      Left = 103
      Top = 84
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Margin'
    end
    object Label15: TLabel
      Left = 33
      Top = 128
      Width = 102
      Height = 13
      Alignment = taRightJustify
      Caption = 'Misc. Charge Amount'
    end
    object lbPOIncluded: TLabel
      Left = 272
      Top = 32
      Width = 112
      Height = 13
      Caption = 'Total PO Cost excluded'
    end
    object edtMarkup: TcxDBCurrencyEdit
      Left = 141
      Top = 54
      DataBinding.DataField = 'Markup'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      TabOrder = 0
      Width = 121
    end
    object edtGrandTotalCost: TcxDBCurrencyEdit
      Left = 141
      Top = 27
      DataBinding.DataField = 'GrandTotalCost'
      DataBinding.DataSource = dsCosting
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object edtMargin: TcxDBCurrencyEdit
      Left = 141
      Top = 81
      DataBinding.DataField = 'calcMargin'
      DataBinding.DataSource = dsCosting
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.0%'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
    object edtMiscChargeTotal: TcxDBCurrencyEdit
      Left = 141
      Top = 124
      DataBinding.DataField = 'MiscChargeTotal'
      DataBinding.DataSource = dsCosting
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
  end
  object alDB: TActionList
    Images = dmOperations.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 208
    Top = 80
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'Add Part'
      ImageIndex = 13
    end
  end
  object qryPOInfo: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JobID'
      #9',ProductLineID'
      #9',COUNT(PO_Num) AS POTotalCount'
      #9',SUM(Amount) AS POTotalAmount'
      
        #9',SUM(CASE WHEN ISNULL(InstallPO, 0) = 0 THEN Amount END) AS POM' +
        'aterialAmount'
      
        #9',SUM(CASE WHEN ISNULL(InstallPO, 0) = 0 THEN 1 ELSE 0 END) AS P' +
        'OMaterialCount'
      
        #9',SUM(CASE WHEN ISNULL(InstallPO, 0) = 1 AND ISNULL(VendorID, 0)' +
        ' = 148 THEN Amount END) AS POLaborAmountIn'
      
        #9',SUM(CASE WHEN ISNULL(InstallPO, 0) = 1 AND ISNULL(VendorID, 0)' +
        ' = 148 THEN 1 ELSE 0 END) AS POLaborCountIn'
      
        #9',SUM(CASE WHEN ISNULL(InstallPO, 0) = 1 AND ISNULL(VendorID, 0)' +
        ' <> 148 THEN Amount END) AS POLaborAmountSub'
      
        #9',SUM(CASE WHEN ISNULL(InstallPO, 0) = 1 AND ISNULL(VendorID, 0)' +
        ' <> 148 THEN 1 ELSE 0 END) AS POLaborCountSub'
      'FROM dbo._MTO_PurchaseOrders'
      'WHERE (CancelledDate IS NULL)'
      #9'AND JobID =:JobID'
      #9'AND WOID =:WOID'
      #9'AND ProductLineID = :ProductLineID'
      'GROUP BY JobID, ProductLineID')
    Left = 64
    Top = 152
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 405031
      end
      item
        Name = 'WOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 6
      end>
  end
  object dsPOInfo: TDataSource
    DataSet = qryPOInfo
    Left = 64
    Top = 176
  end
  object datCosting: TFDQuery
    BeforePost = datCostingBeforePost
    OnCalcFields = datCostingCalcFields
    OnNewRecord = datCostingNewRecord
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductCosting'
      'WHERE WOID = :WOID')
    Left = 64
    Top = 344
    ParamData = <
      item
        Name = 'WOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datCostingID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object datCostingWOID: TIntegerField
      FieldName = 'WOID'
      Origin = 'WOID'
    end
    object datCostingOnSiteLaborCost: TCurrencyField
      FieldName = 'OnSiteLaborCost'
      Origin = 'OnSiteLaborCost'
    end
    object datCostingOnSiteMaterialCost: TCurrencyField
      FieldName = 'OnSiteMaterialCost'
      Origin = 'OnSiteMaterialCost'
    end
    object datCostingAdminCost: TCurrencyField
      FieldName = 'AdminCost'
      Origin = 'AdminCost'
    end
    object datCostingDeliveryCost: TCurrencyField
      FieldName = 'DeliveryCost'
      Origin = 'DeliveryCost'
    end
    object datCostingOffSiteLaborCost: TCurrencyField
      FieldName = 'OffSiteLaborCost'
      Origin = 'OffSiteLaborCost'
    end
    object datCostingOffSiteMaterial: TCurrencyField
      FieldName = 'OffSiteMaterial'
      Origin = 'OffSiteMaterial'
    end
    object datCostingMarkup: TCurrencyField
      FieldName = 'Markup'
      Origin = 'Markup'
    end
    object datCostingMargin: TFloatField
      FieldName = 'Margin'
      Origin = 'Margin'
    end
    object datCostingLoginBy: TWideStringField
      FieldName = 'LoginBy'
      Origin = 'LoginBy'
      Size = 50
    end
    object datCostingLoginDate: TSQLTimeStampField
      FieldName = 'LoginDate'
      Origin = 'LoginDate'
    end
    object datCostingTotalCost: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'TotalCost'
      Calculated = True
    end
    object datCostingGrandTotalCost: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'GrandTotalCost'
    end
    object datCostingMiscChargeTotal: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'MiscChargeTotal'
      Calculated = True
    end
    object datCostingcalcMargin: TFloatField
      FieldKind = fkCalculated
      FieldName = 'calcMargin'
      Calculated = True
    end
  end
  object dsCosting: TDataSource
    DataSet = datCosting
    Left = 64
    Top = 392
  end
  object qryWorkorder: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',TypeID'
      'FROM ProductWorkOrders'
      'WHERE ID = :WOID')
    Left = 296
    Top = 89
    ParamData = <
      item
        Name = 'WOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
