object frmNoBidReasonsDEF: TfrmNoBidReasonsDEF
  Left = 0
  Top = 0
  Caption = 'No Bid Reason'
  ClientHeight = 160
  ClientWidth = 628
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 628
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 96
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmNoBidReasons.imgList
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
    end
  end
  object pnlNoBidReason: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 628
    Height = 119
    Align = alClient
    Buttons = []
    Caption = 'No Bid Reasons for ProductLine'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 1
    object Label1: TLabel
      Left = 8
      Top = 70
      Width = 69
      Height = 13
      Caption = 'No Bid Reason'
    end
    object Label2: TLabel
      Left = 448
      Top = 70
      Width = 30
      Height = 13
      Caption = 'Active'
    end
    object Label3: TLabel
      Left = 18
      Top = 43
      Width = 59
      Height = 13
      Caption = 'Product Line'
    end
    object edtNoBidReason: TcxDBTextEdit
      Left = 83
      Top = 67
      DataBinding.DataField = 'NoFloorBidReason'
      DataBinding.DataSource = dsNoBidReasons
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 300
    end
    object edtActive: TcxDBImageComboBox
      Left = 484
      Top = 66
      DataBinding.DataField = 'Active'
      DataBinding.DataSource = dsNoBidReasons
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          ImageIndex = 0
        end
        item
          Description = 'Yes'
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end>
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 69
    end
    object cbProductLine: TcxComboBox
      Left = 83
      Top = 40
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Appliance'
        'Solid Surface'
        'Flooring'
        'Design Service'
        'Window Covering')
      Properties.OnCloseUp = cbProductLinePropertiesCloseUp
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Text = 'Select Product Line'
      OnExit = cbProductLinePropertiesCloseUp
      Width = 134
    end
  end
  object alDB: TActionList
    Images = dmNoBidReasons.imgList
    OnUpdate = alDBUpdate
    Left = 104
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 12
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datNoBidReasons: TADODataSet
    Connection = dmNoBidReasons.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM NoFloorBidReasons'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 3
      end>
    Left = 248
    Top = 8
  end
  object dsNoBidReasons: TDataSource
    DataSet = datNoBidReasons
    Left = 280
    Top = 8
  end
  object qryProductLines: TADODataSet
    Connection = dmNoBidReasons.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM PCTProductType'#13#10'WHERE ProductTypeID > 1'#13#10'ORDER B' +
      'Y ProductTypeID'
    Parameters = <>
    Left = 400
    Top = 65
  end
  object dsProductLines: TDataSource
    DataSet = qryProductLines
    Left = 432
    Top = 65
  end
end
