object frmPDSMarginComments: TfrmPDSMarginComments
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'PDS Margin Comments'
  ClientHeight = 333
  ClientWidth = 582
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
  object pnlComments: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 582
    Height = 292
    Align = alClient
    Buttons = []
    Caption = 'Margin Comments'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object edtComments: TcxDBMemo
      Left = 1
      Top = 24
      Align = alClient
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsComments
      TabOrder = 0
      ExplicitLeft = -2
      Height = 261
      Width = 574
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 582
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmPDSPLReport.imgList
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
  object dsComments: TDataSource
    DataSet = datWindowComments
    Left = 392
    Top = 95
  end
  object alDB: TActionList
    Images = dmPDSPLReport.imgList
    OnUpdate = alDBUpdate
    Left = 208
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datTileComments: TFDQuery
    OnNewRecord = datTileCommentsNewRecord
    Connection = dmPDSPLReport.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM TileMarginComments'
      'WHERE  TileID = :ProductID')
    Left = 80
    Top = 89
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datWoodComments: TFDQuery
    OnNewRecord = datWoodCommentsNewRecord
    Connection = dmPDSPLReport.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM WoodMarginComments'
      'WHERE  WoodID = :ProductID')
    Left = 80
    Top = 145
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datCarpetComments: TFDQuery
    OnNewRecord = datCarpetCommentsNewRecord
    Connection = dmPDSPLReport.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM CarpetMarginComments'
      'WHERE  CarpetID = :ProductID')
    Left = 80
    Top = 209
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datDesignComments: TFDQuery
    OnNewRecord = datDesignCommentsNewRecord
    Connection = dmPDSPLReport.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM DesignMarginComments'
      'WHERE  DesignID = :ProductID')
    Left = 224
    Top = 89
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datCounterTopComments: TFDQuery
    OnNewRecord = datCounterTopCommentsNewRecord
    Connection = dmPDSPLReport.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM CounterTopMarginComments'
      'WHERE  CounterTopID = :ProductID')
    Left = 224
    Top = 153
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datWindowComments: TFDQuery
    OnNewRecord = datWindowCommentsNewRecord
    Connection = dmPDSPLReport.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM WindowMarginComments'
      'WHERE  WindowID = :ProductID')
    Left = 224
    Top = 209
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
