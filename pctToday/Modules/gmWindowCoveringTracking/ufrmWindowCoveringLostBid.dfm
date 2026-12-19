object frmWindowCoveringLostBid: TfrmWindowCoveringLostBid
  Left = 0
  Top = 0
  Caption = 'Lost Bid / Sale'
  ClientHeight = 339
  ClientWidth = 584
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 584
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmWindowCoveringTracking.imgList
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 8
      Top = 0
      Action = acSave
      ImageIndex = 12
    end
  end
  object pnlLostBid: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 584
    Height = 150
    Align = alTop
    Buttons = []
    Caption = 'Lost Bid Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object Label18: TLabel
      Left = 44
      Top = 39
      Width = 60
      Height = 39
      Alignment = taRightJustify
      Caption = 'Lost WindowCovering Bid Date'
      WordWrap = True
    end
    object Label19: TLabel
      Left = 44
      Top = 69
      Width = 60
      Height = 39
      Alignment = taRightJustify
      Caption = 'Lost WindowCovering Bid Reason'
      WordWrap = True
    end
    object Label46: TLabel
      Left = 37
      Top = 104
      Width = 67
      Height = 13
      Caption = 'Lost Bid Detail'
    end
    object Label42: TLabel
      Left = 295
      Top = 45
      Width = 58
      Height = 13
      Caption = 'Awarded To'
    end
    object Label43: TLabel
      Left = 263
      Top = 73
      Width = 90
      Height = 13
      Caption = 'Lost Bid Comments'
    end
    object dbLostBidDate: TcxDBDateEdit
      Left = 111
      Top = 42
      DataBinding.DataField = 'LostBid_Date'
      DataBinding.DataSource = dmWindowCoveringTracking.dsLostBid
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 0
      Width = 130
    end
    object edLostBidReason: TcxDBTextEdit
      Left = 110
      Top = 71
      DataBinding.DataField = 'LostBid_Reason'
      DataBinding.DataSource = dmWindowCoveringTracking.dsLostBid
      TabOrder = 1
      Width = 130
    end
    object edLostBidDetail: TcxDBTextEdit
      Left = 111
      Top = 101
      DataBinding.DataField = 'LostBid_Detail'
      DataBinding.DataSource = dmWindowCoveringTracking.dsLostBid
      TabOrder = 2
      Width = 130
    end
    object edAwardedTo: TcxDBTextEdit
      Left = 361
      Top = 42
      DataBinding.DataField = 'LostBid_AwardedTo'
      DataBinding.DataSource = dmWindowCoveringTracking.dsLostBid
      TabOrder = 3
      Width = 170
    end
    object memLostBidComments: TcxDBMemo
      Left = 361
      Top = 71
      DataBinding.DataField = 'LostBid_Comments'
      DataBinding.DataSource = dmWindowCoveringTracking.dsLostBid
      TabOrder = 4
      Height = 54
      Width = 170
    end
  end
  object pnlLostSale: TJvCaptionPanel
    Left = 0
    Top = 189
    Width = 584
    Height = 150
    Align = alClient
    Buttons = []
    Caption = 'Lost Sale Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 1
    object Label1: TLabel
      Left = 44
      Top = 39
      Width = 60
      Height = 39
      Alignment = taRightJustify
      Caption = 'Lost WindowCovering Sale Date'
      WordWrap = True
    end
    object Label2: TLabel
      Left = 44
      Top = 69
      Width = 60
      Height = 39
      Alignment = taRightJustify
      Caption = 'Lost WindowCovering Sale Reason'
      WordWrap = True
    end
    object Label3: TLabel
      Left = 37
      Top = 104
      Width = 73
      Height = 13
      Caption = 'Lost Sale Detail'
    end
    object Label4: TLabel
      Left = 295
      Top = 45
      Width = 58
      Height = 13
      Caption = 'Awarded To'
    end
    object Label5: TLabel
      Left = 263
      Top = 73
      Width = 96
      Height = 13
      Caption = 'Lost Sale Comments'
    end
    object edtLostSaleDate: TcxDBDateEdit
      Left = 111
      Top = 42
      DataBinding.DataField = 'LostSale_Date'
      DataBinding.DataSource = dmWindowCoveringTracking.dsLostBid
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 0
      Width = 130
    end
    object edtLostSaleReason: TcxDBTextEdit
      Left = 110
      Top = 71
      DataBinding.DataField = 'LostSale_Reason'
      DataBinding.DataSource = dmWindowCoveringTracking.dsLostBid
      TabOrder = 1
      Width = 130
    end
    object edtLostSaleDetail: TcxDBTextEdit
      Left = 111
      Top = 101
      DataBinding.DataField = 'LostSale_Detail'
      DataBinding.DataSource = dmWindowCoveringTracking.dsLostBid
      TabOrder = 2
      Width = 130
    end
    object edtLostSaleAwardedTo: TcxDBTextEdit
      Left = 361
      Top = 42
      DataBinding.DataField = 'LostSale_AwardedTo'
      DataBinding.DataSource = dmWindowCoveringTracking.dsLostBid
      TabOrder = 3
      Width = 170
    end
    object mLostSaleComments: TcxDBMemo
      Left = 361
      Top = 71
      DataBinding.DataField = 'LostSale_Comments'
      DataBinding.DataSource = dmWindowCoveringTracking.dsLostBid
      TabOrder = 4
      Height = 54
      Width = 170
    end
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 164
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
    end
  end
end
