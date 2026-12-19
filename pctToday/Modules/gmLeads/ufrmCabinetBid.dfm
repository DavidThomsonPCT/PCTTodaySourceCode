object frmCabinetBid: TfrmCabinetBid
  Left = 0
  Top = 0
  Caption = 'Cabinet Bid'
  ClientHeight = 194
  ClientWidth = 426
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
    Width = 426
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 168
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmProductLines.imgLstNavButtons
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 9
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 9
        Top = 0
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 50
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 91
        Top = 0
        Width = 7
        Caption = 'ToolButton2'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object pnlCabinetBid: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 426
    Height = 153
    Align = alClient
    Buttons = []
    Caption = 'Cabinet Bid'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 422
    ExplicitHeight = 152
    object Label45: TLabel
      Left = 48
      Top = 25
      Width = 44
      Height = 15
      Caption = 'Bid Date'
    end
    object Label203: TLabel
      Left = 247
      Top = 25
      Width = 46
      Height = 15
      Caption = 'Login By'
    end
    object Label46: TLabel
      Left = 28
      Top = 54
      Width = 64
      Height = 15
      Caption = 'Bid Amount'
    end
    object LabelProd5: TLabel
      Left = 58
      Top = 83
      Width = 32
      Height = 15
      Caption = 'Bid LF'
    end
    object LabelProd6: TLabel
      Left = 21
      Top = 112
      Width = 69
      Height = 15
      Caption = 'Bid Price / LF'
    end
    object edtBidDate: TcxDBDateEdit
      Tag = 2
      Left = 98
      Top = 22
      DataBinding.DataField = 'bidsubmitted'
      DataBinding.DataSource = dsCabBid
      ParentShowHint = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = False
      Properties.OnCloseUp = edtBidDatePropertiesCloseUp
      ShowHint = True
      Style.Color = clWindow
      TabOrder = 0
      OnExit = edtBidDatePropertiesCloseUp
      Width = 100
    end
    object edtCabBidBy: TcxDBTextEdit
      Left = 299
      Top = 22
      DataBinding.DataField = 'BidBy'
      DataBinding.DataSource = dsCabBid
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 100
    end
    object edtBidAmount: TcxDBCurrencyEdit
      Tag = 2
      Left = 98
      Top = 51
      DataBinding.DataField = 'bidamount'
      DataBinding.DataSource = dsCabBid
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = False
      Properties.OnChange = edtBidAmountPropertiesChange
      Style.Color = clWindow
      TabOrder = 2
      Width = 100
    end
    object edtProdBidLFbid: TcxDBCurrencyEdit
      Tag = 2
      Left = 96
      Top = 80
      DataBinding.DataField = 'LFbid'
      DataBinding.DataSource = dsCabBid
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      Properties.ReadOnly = False
      Properties.OnChange = edtBidAmountPropertiesChange
      Style.Color = clWindow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 100
    end
    object edtProdBidPricePerLF: TcxCurrencyEdit
      Left = 96
      Top = 109
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 100
    end
  end
  object alDB: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 184
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 10
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datCabBid: TADODataSet
    Connection = dmProductLines.conMPCS
    CommandText = 
      'SELECT '#13#10#9'CTL.jobnum'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.bidamount'#13#10#9',CTL' +
      '.LFbid'#13#10#9',CTL.BidBy'#13#10'FROM customteamlog CTL'#13#10'WHERE CTL.jobnum = ' +
      ':JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 224
    Top = 112
  end
  object dsCabBid: TDataSource
    DataSet = datCabBid
    Left = 256
    Top = 112
  end
end
