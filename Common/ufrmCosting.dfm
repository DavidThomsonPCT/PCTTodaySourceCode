inherited frmCosting: TfrmCosting
  Left = 2055
  Top = 238
  Caption = 'Costing Worksheet'
  ClientHeight = 543
  ClientWidth = 288
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 306
  ExplicitHeight = 584
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 524
    Width = 288
    ExplicitTop = 524
    ExplicitWidth = 288
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 288
    Height = 38
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmErrors.imgLstButtonGlyphs
    TabOrder = 1
    object btnCostPost: TToolButton
      Left = 0
      Top = 0
      Action = acSave
    end
    object btnCostCancel: TToolButton
      Left = 39
      Top = 0
      Action = acCancel
    end
    object ToolButton1: TToolButton
      Left = 78
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 11
      Style = tbsSeparator
    end
    object btnUnlockCosting: TToolButton
      Left = 86
      Top = 0
      Hint = 'Unlock Costing Panel...'
      Caption = 'btnUnlockCosting'
      ImageIndex = 23
      ParentShowHint = False
      ShowHint = True
      OnClick = btnUnlockCostingClick
    end
  end
  object pnlMfg: TJvCaptionPanel [2]
    Left = 0
    Top = 169
    Width = 288
    Height = 140
    Align = alTop
    Buttons = []
    Caption = 'Manufacturing'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object lblMfgAdminCost: TcxLabel
      Left = 17
      Top = 26
      Caption = 'Office Labor/Administration'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMfgAdminCost: TcxDBCurrencyEdit
      Left = 158
      Top = 25
      DataBinding.DataField = 'MfgAdmin'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 1
      OnExit = edMfgAdminCostExit
      Width = 97
    end
    object lblMfgMaterialCost: TcxLabel
      Left = 110
      Top = 46
      Caption = 'Material'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMfgMaterialCost: TcxDBCurrencyEdit
      Left = 158
      Top = 45
      DataBinding.DataField = 'MfgMaterials'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 3
      OnExit = edMfgAdminCostExit
      Width = 97
    end
    object lblMfgShopLaborCost: TcxLabel
      Left = 94
      Top = 66
      Caption = 'Shop Labor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMfgLaborCost: TcxDBCurrencyEdit
      Left = 158
      Top = 65
      DataBinding.DataField = 'MfgLabor'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 5
      OnExit = edMfgAdminCostExit
      Width = 97
    end
    object lblMfgFinishCost: TcxLabel
      Left = 121
      Top = 86
      Caption = 'Finish'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMfgFinishCost: TcxDBCurrencyEdit
      Left = 158
      Top = 85
      DataBinding.DataField = 'MfgFinish'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 7
      OnExit = edMfgAdminCostExit
      Width = 97
    end
    object lblMfgSubTotal: TcxLabel
      Left = 8
      Top = 106
      Caption = 'Manufacturing Sub-Total'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.TextStyle = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
    object edMfgSubTotal: TcxDBCurrencyEdit
      Left = 158
      Top = 105
      TabStop = False
      DataBinding.DataField = 'MfgSubTot'
      DataBinding.DataSource = dsErrorCosting
      Properties.Alignment.Horz = taRightJustify
      Style.Color = clBtnFace
      TabOrder = 9
      OnEditing = edSlsSubTotalEditing
      Width = 97
    end
  end
  object pnlSales: TJvCaptionPanel [3]
    Left = 0
    Top = 71
    Width = 288
    Height = 98
    Align = alTop
    Buttons = []
    Caption = 'Sales'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object edSlsAdminCost: TcxDBCurrencyEdit
      Left = 158
      Top = 23
      DataBinding.DataField = 'SlsAdmin'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 0
      OnExit = edSlsAdminCostExit
      Width = 97
    end
    object edSlsMaterialCost: TcxDBCurrencyEdit
      Left = 158
      Top = 44
      DataBinding.DataField = 'SlsMaterials'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 1
      OnExit = edSlsAdminCostExit
      Width = 97
    end
    object edSlsSubTotal: TcxDBCurrencyEdit
      Left = 158
      Top = 65
      TabStop = False
      DataBinding.DataField = 'SlsSubTot'
      DataBinding.DataSource = dsErrorCosting
      Properties.Alignment.Horz = taRightJustify
      Style.Color = clBtnFace
      TabOrder = 2
      OnEditing = edSlsSubTotalEditing
      Width = 97
    end
    object lblSlsAdminCost: TcxLabel
      Left = 17
      Top = 24
      Caption = 'Office Labor/Administration'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Transparent = True
      AnchorX = 152
    end
    object lblSlsMaterialCost: TcxLabel
      Left = 110
      Top = 45
      Caption = 'Material'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblSlsSubTotal: TcxLabel
      Left = 60
      Top = 67
      Caption = 'Sales Sub-Total'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.TextStyle = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
  end
  object pnlOS: TJvCaptionPanel [4]
    Left = 0
    Top = 309
    Width = 288
    Height = 183
    Align = alTop
    Buttons = []
    Caption = 'Outside Services'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object lblOSAdminCost: TcxLabel
      Left = 17
      Top = 26
      Caption = 'Office Labor/Administration'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edOSAdminCost: TcxDBCurrencyEdit
      Left = 158
      Top = 25
      DataBinding.DataField = 'OSAdmin'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 1
      OnExit = edOSAdminCostExit
      Width = 97
    end
    object lblOSMaterialCost: TcxLabel
      Left = 110
      Top = 46
      Caption = 'Material'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edOSMaterialCost: TcxDBCurrencyEdit
      Left = 158
      Top = 45
      DataBinding.DataField = 'OSMaterials'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 3
      OnExit = edOSAdminCostExit
      Width = 97
    end
    object lblOSShopLaborCost: TcxLabel
      Left = 94
      Top = 66
      Caption = 'Shop Labor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edOSLaborCost: TcxDBCurrencyEdit
      Left = 158
      Top = 65
      DataBinding.DataField = 'OSLabor'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 5
      OnExit = edOSAdminCostExit
      Width = 97
    end
    object lblOSFinishCost: TcxLabel
      Left = 121
      Top = 86
      Caption = 'Finish'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edOSFinishCost: TcxDBCurrencyEdit
      Left = 158
      Top = 85
      DataBinding.DataField = 'OSFinish'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 7
      OnExit = edOSAdminCostExit
      Width = 97
    end
    object lblOSDeliveryCost: TcxLabel
      Left = 109
      Top = 106
      Caption = 'Delivery'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edOSDeliveryCost: TcxDBCurrencyEdit
      Left = 158
      Top = 105
      DataBinding.DataField = 'OSDelivery'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 9
      OnExit = edOSAdminCostExit
      Width = 97
    end
    object lblOSInstallCost: TcxLabel
      Left = 119
      Top = 126
      Caption = 'Install'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edOSInstallCost: TcxDBCurrencyEdit
      Left = 158
      Top = 125
      DataBinding.DataField = 'OSInstall'
      DataBinding.DataSource = dsErrorCosting
      TabOrder = 11
      OnExit = edOSAdminCostExit
      Width = 97
    end
    object lblOSSubTotal: TcxLabel
      Left = 18
      Top = 146
      Caption = 'Outside Svcs Sub-Total'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.TextStyle = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
    object edOSSubTotal: TcxDBCurrencyEdit
      Left = 158
      Top = 145
      TabStop = False
      DataBinding.DataField = 'OSSubTot'
      DataBinding.DataSource = dsErrorCosting
      Properties.Alignment.Horz = taRightJustify
      Style.Color = clBtnFace
      TabOrder = 13
      OnEditing = edSlsSubTotalEditing
      Width = 97
    end
  end
  object Panel1: TPanel [5]
    Left = 0
    Top = 38
    Width = 288
    Height = 33
    Align = alTop
    Locked = True
    TabOrder = 5
    object lblOldCost: TLabel
      Left = 82
      Top = 14
      Width = 70
      Height = 13
      Caption = 'Previous Cost:'
    end
    object lblPreviousCost: TLabel
      Left = 173
      Top = 13
      Width = 8
      Height = 14
      Caption = '$'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblDollar: TLabel
      Left = 158
      Top = 13
      Width = 8
      Height = 14
      Caption = '$'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object Panel2: TPanel [6]
    Left = 0
    Top = 492
    Width = 288
    Height = 33
    Align = alTop
    Locked = True
    TabOrder = 6
    object lblErrorTotal: TcxLabel
      Left = 93
      Top = 7
      Caption = 'Error Total'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
    object edErrorTotal: TcxDBCurrencyEdit
      Left = 163
      Top = 6
      TabStop = False
      DataBinding.DataField = 'ErrorTotal'
      DataBinding.DataSource = dsErrorCosting
      Properties.Alignment.Horz = taRightJustify
      Style.Color = clBtnFace
      TabOrder = 1
      OnEditing = edSlsSubTotalEditing
      Width = 97
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 222
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 254
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 190
    Top = 4
  end
  object qryCanEdit: TADODataSet
    Connection = dmErrors.dbErrors
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' ErrorID'#13#10#9',CAST(CASE WHEN ErrorStage LIKE '#39'%Completed' +
      ' errors%'#39' THEN 1 ELSE 0 END AS BIT) AS IsComplete'#13#10'FROM CompanyE' +
      'rrors'#13#10'WHERE ErrorID = :ErrorID'
    Parameters = <
      item
        Name = 'ErrorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 16
    Top = 117
  end
  object datErrorCosting: TADODataSet
    Connection = dmErrors.dbErrors
    AfterOpen = datErrorCostingAfterOpen
    BeforePost = datErrorCostingBeforePost
    AfterPost = datErrorCostingAfterPost
    OnNewRecord = datErrorCostingNewRecord
    CommandText = 'SELECT * '#13#10'FROM ErrorCosting'#13#10'WHERE ErrorID = :ErrorID'#13#10
    Parameters = <
      item
        Name = 'ErrorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 32
    Top = 361
  end
  object dsErrorCosting: TDataSource
    DataSet = datErrorCosting
    Left = 32
    Top = 409
  end
  object ActionList1: TActionList
    Images = dmErrors.imgLstButtonGlyphs
    OnUpdate = ActionList1Update
    Left = 32
    Top = 225
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 10
      OnExecute = acCancelExecute
    end
  end
  object updErrorCost: TADOCommand
    CommandText = 
      'UPDATE CompanyErrors '#13#10#9'SET ErrorCost = :ErrorCost '#13#10'WHERE Error' +
      'ID = :ErrorID'
    Connection = dmErrors.dbErrors
    Parameters = <
      item
        Name = 'ErrorCost'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        NumericScale = 4
        Precision = 19
        Size = 8
        Value = Null
      end
      item
        Name = 'ErrorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 112
    Top = 225
  end
  object qryJobInfo: TADODataSet
    Connection = dmErrors.dbErrors
    LockType = ltReadOnly
    CommandText = 'SELECT ID, JobNum, Part'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 64
    Top = 169
  end
end
