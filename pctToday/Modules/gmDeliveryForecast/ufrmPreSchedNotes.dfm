object frmPreSchedNotes: TfrmPreSchedNotes
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Delivery Status Notes'
  ClientHeight = 333
  ClientWidth = 582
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
  object pnlComments: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 582
    Height = 292
    Align = alClient
    Buttons = []
    Caption = 'Delivery Status Notes for Job#'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitTop = 46
    object edtComments: TcxDBMemo
      Left = 1
      Top = 24
      Align = alClient
      DataBinding.DataField = 'PreSched_Notes'
      DataBinding.DataSource = dsComments
      TabOrder = 0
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
      Images = dmDeliveryForecast.imgList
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
  object datComments: TADODataSet
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    AfterOpen = datCommentsAfterOpen
    OnNewRecord = datCommentsNewRecord
    CommandText = 
      'SELECT ID, JobNum, Part, PreSched_Notes'#13#10'FROM PCJobData'#13#10'WHERE I' +
      'D = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 304
    Top = 175
  end
  object dsComments: TDataSource
    DataSet = datComments
    Left = 304
    Top = 223
  end
  object alDB: TActionList
    Images = dmDeliveryForecast.imgList
    OnUpdate = alDBUpdate
    Left = 232
    Top = 88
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
