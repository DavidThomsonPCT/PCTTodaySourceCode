object frmProductErrorCost: TfrmProductErrorCost
  Left = 0
  Top = 0
  Caption = 'Product Cost'
  ClientHeight = 252
  ClientWidth = 398
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 398
    Height = 211
    Align = alClient
    Buttons = []
    Caption = 'Error Cost'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 16
      Top = 28
      Caption = 'Vendor Material Cost'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 130
    end
    object cxLabel2: TcxLabel
      Left = 29
      Top = 57
      Caption = 'Vendor Labor Cost'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 130
    end
    object cxLabel3: TcxLabel
      Left = 26
      Top = 86
      Caption = 'Office/Admin Cost'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 130
    end
    object cxLabel4: TcxLabel
      Left = 57
      Top = 115
      Caption = 'Delivery Cost'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 130
    end
    object cxLabel5: TcxLabel
      Left = 55
      Top = 144
      Caption = 'On Site Labor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 130
    end
    object cxLabel6: TcxLabel
      Left = 68
      Top = 173
      Caption = 'Error Total'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 130
    end
    object edtVendorMaterialCost: TcxDBCurrencyEdit
      Left = 136
      Top = 27
      DataBinding.DataField = 'VendorMaterialCost'
      DataBinding.DataSource = dsRework
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      OnExit = edtVendorMaterialCostExit
      Width = 121
    end
    object edtVendorLaborCost: TcxDBCurrencyEdit
      Left = 136
      Top = 56
      DataBinding.DataField = 'VendorLaborCost'
      DataBinding.DataSource = dsRework
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      OnExit = edtVendorMaterialCostExit
      Width = 121
    end
    object edtOfficeAdminCost: TcxDBCurrencyEdit
      Left = 136
      Top = 85
      DataBinding.DataField = 'OfficeAdminCost'
      DataBinding.DataSource = dsRework
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      OnExit = edtVendorMaterialCostExit
      Width = 121
    end
    object edtDeliveryCost: TcxDBCurrencyEdit
      Left = 136
      Top = 114
      DataBinding.DataField = 'DeliveryCost'
      DataBinding.DataSource = dsRework
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      OnExit = edtVendorMaterialCostExit
      Width = 121
    end
    object edtOnSiteLaborCost: TcxDBCurrencyEdit
      Left = 136
      Top = 143
      DataBinding.DataField = 'OnSiteLaborCost'
      DataBinding.DataSource = dsRework
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      OnExit = edtVendorMaterialCostExit
      Width = 121
    end
    object edtTotalCost: TcxCurrencyEdit
      Left = 136
      Top = 172
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 121
    end
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 398
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 98
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmProductReworks.ButtonImageList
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
      object ToolButton2: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object datRework: TFDQuery
    AfterOpen = datReworkAfterOpen
    BeforePost = datReworkBeforePost
    Connection = dmProductReworks.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProductReworks'
      'WHERE ID = :ReworkID')
    Left = 283
    Top = 88
    ParamData = <
      item
        Name = 'REWORKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
  end
  object dsRework: TDataSource
    DataSet = datRework
    Left = 283
    Top = 144
  end
  object alDB: TActionList
    Images = dmProductReworks.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 112
    Top = 4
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
  end
end
