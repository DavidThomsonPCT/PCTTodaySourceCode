object frmWDBidMarkups: TfrmWDBidMarkups
  Left = 0
  Top = 0
  Caption = 'Bid Markups'
  ClientHeight = 196
  ClientWidth = 339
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 339
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = -84
    ExplicitWidth = 712
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmWDProducts.ButtonImageList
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
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 339
    Height = 155
    Align = alClient
    Buttons = []
    Caption = 'Bid Markups'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 347
    ExplicitHeight = 156
    object cxLabel1: TcxLabel
      Left = 91
      Top = 25
      Caption = 'Tax Rate'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 138
    end
    object cxLabel2: TcxLabel
      Left = 92
      Top = 54
      Caption = 'Delivery'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 138
    end
    object cxLabel3: TcxLabel
      Left = 15
      Top = 83
      Caption = 'Material Risk Premium'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 138
    end
    object cxLabel4: TcxLabel
      Left = 58
      Top = 112
      Caption = 'Risk Threshold'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 138
    end
    object edtTax: TcxDBCurrencyEdit
      Left = 144
      Top = 24
      DataBinding.DataField = 'Tax'
      DataBinding.DataSource = dsBidMarkUps
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00%;(,0.00%)'
      TabOrder = 4
      Width = 85
    end
    object edtRiskThreshold: TcxDBCurrencyEdit
      Left = 144
      Top = 111
      DataBinding.DataField = 'RiskThreshold'
      DataBinding.DataSource = dsBidMarkUps
      TabOrder = 5
      Width = 85
    end
    object edtDelivery: TcxDBCurrencyEdit
      Left = 144
      Top = 53
      DataBinding.DataField = 'Delivery'
      DataBinding.DataSource = dsBidMarkUps
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00%;(,0.00%)'
      TabOrder = 6
      Width = 85
    end
    object edtMaterialRiskPremium: TcxDBCurrencyEdit
      Left = 144
      Top = 82
      DataBinding.DataField = 'MaterialRiskPremium'
      DataBinding.DataSource = dsBidMarkUps
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00%;(,0.00%)'
      TabOrder = 7
      Width = 85
    end
  end
  object alDB: TActionList
    Images = dmWDProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 160
    Top = 8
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
  object datBidMarkUps: TFDQuery
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM WDBidMarkUps')
    Left = 32
    Top = 80
  end
  object dsBidMarkUps: TDataSource
    DataSet = datBidMarkUps
    Left = 32
    Top = 112
  end
end
