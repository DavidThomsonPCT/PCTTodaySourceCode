object frmCloseProduct: TfrmCloseProduct
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'Close Product'
  ClientHeight = 207
  ClientWidth = 476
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
    Width = 476
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = dmMeasureSquareProducts.ButtonImageList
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
  object pnlClose: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 476
    Height = 166
    Align = alClient
    Buttons = []
    Caption = 'Close Product'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 148
    object edtClosedDate: TcxDBDateEdit
      Left = 97
      Top = 54
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnChange = edtClosedDatePropertiesChange
      TabOrder = 0
      Width = 121
    end
    object edtClosedBy: TcxDBTextEdit
      Left = 280
      Top = 54
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 105
    end
    object mClosedReason: TcxDBMemo
      Left = 97
      Top = 83
      DataBinding.DataField = 'ClosedReason'
      DataBinding.DataSource = dsProduct
      Properties.ScrollBars = ssVertical
      TabOrder = 2
      Height = 81
      Width = 288
    end
    object cxLabel1: TcxLabel
      Left = 24
      Top = 55
      Caption = 'Closed Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 91
    end
    object cxLabel2: TcxLabel
      Left = 257
      Top = 55
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 274
    end
    object cxLabel3: TcxLabel
      Left = 49
      Top = 84
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 91
    end
    object cxLabel4: TcxLabel
      Left = 45
      Top = 26
      Caption = 'Product'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 91
    end
    object edtDescription: TcxDBTextEdit
      Left = 97
      Top = 25
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 288
    end
  end
  object alDB: TActionList
    Images = dmMeasureSquareProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 240
    Top = 48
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
      Caption = 'New'
      ImageIndex = 2
    end
  end
  object datProduct: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',Description'
      #9',ClosedBy'
      #9',ClosedDate'
      #9',ClosedReason'
      'FROM MeasureSquareProducts'
      'WHERE ID = :ID')
    Left = 240
    Top = 112
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsProduct: TDataSource
    DataSet = datProduct
    Left = 272
    Top = 112
  end
end
