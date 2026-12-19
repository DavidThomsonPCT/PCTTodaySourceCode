object frmProductsMarginComments: TfrmProductsMarginComments
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'PDS Margin Comments'
  ClientHeight = 332
  ClientWidth = 578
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
    Width = 578
    Height = 291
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
    ExplicitWidth = 582
    ExplicitHeight = 292
    object edtComments: TcxDBMemo
      Left = 1
      Top = 24
      Align = alClient
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsComments
      TabOrder = 0
      Height = 260
      Width = 570
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 578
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
      Images = dmProductsOrderedPLReport.imgList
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
  object datWindowComments: TADODataSet
    Connection = dmProductsOrderedPLReport.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datWindowCommentsNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM WindowMarginComments'#13#10'WHERE  WindowID = :Product' +
      'ID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 216
    Top = 255
  end
  object dsComments: TDataSource
    DataSet = datWindowComments
    Left = 24
    Top = 119
  end
  object alDB: TActionList
    Images = dmProductsOrderedPLReport.imgList
    OnUpdate = alDBUpdate
    Left = 232
    Top = 88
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
  object datTileComments: TADODataSet
    Connection = dmProductsOrderedPLReport.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datTileCommentsNewRecord
    CommandText = 'SELECT * '#13#10'FROM TileMarginComments'#13#10'WHERE  TileID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 136
    Top = 127
  end
  object datWoodComments: TADODataSet
    Connection = dmProductsOrderedPLReport.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datWoodCommentsNewRecord
    CommandText = 'SELECT * '#13#10'FROM WoodMarginComments'#13#10'WHERE  WoodID = :ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 136
    Top = 175
  end
  object datCarpetComments: TADODataSet
    Connection = dmProductsOrderedPLReport.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datCarpetCommentsNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM CarpetMarginComments'#13#10'WHERE  CarpetID = :Product' +
      'ID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 136
    Top = 231
  end
  object datDesignComments: TADODataSet
    Connection = dmProductsOrderedPLReport.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datDesignCommentsNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM DesignMarginComments'#13#10'WHERE  DesignID = :Product' +
      'ID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 216
    Top = 199
  end
  object datCounterTopComments: TADODataSet
    Connection = dmProductsOrderedPLReport.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datCounterTopCommentsNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM CounterTopMarginComments'#13#10'WHERE  CounterTopID = ' +
      ':ProductID'
    Parameters = <
      item
        Name = 'ProductID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 296
    Top = 143
  end
end
