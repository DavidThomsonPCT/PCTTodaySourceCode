object frmApplianceProviderDEF: TfrmApplianceProviderDEF
  Left = 0
  Top = 0
  Caption = 'Appliance Provider'
  ClientHeight = 164
  ClientWidth = 468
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
    Width = 468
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
    Width = 468
    Height = 123
    Align = alClient
    Buttons = []
    Caption = 'Appliance Provider'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 1
    object Label1: TLabel
      Left = 20
      Top = 41
      Width = 89
      Height = 13
      Caption = 'Appliance Provider'
    end
    object Label3: TLabel
      Left = 20
      Top = 68
      Width = 89
      Height = 13
      Caption = 'Appliance WebSite'
    end
    object edtName: TcxDBTextEdit
      Left = 115
      Top = 38
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsApplianceProvider
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 300
    end
    object edtWebSite: TcxDBHyperLinkEdit
      Left = 115
      Top = 64
      DataBinding.DataField = 'WebSite'
      DataBinding.DataSource = dsApplianceProvider
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 1
      Width = 300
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
  object datApplianceProvider: TADODataSet
    Connection = dmNoBidReasons.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM Appliance_Provider'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 3
      end>
    Left = 224
    Top = 16
  end
  object dsApplianceProvider: TDataSource
    DataSet = datApplianceProvider
    Left = 320
    Top = 16
  end
end
