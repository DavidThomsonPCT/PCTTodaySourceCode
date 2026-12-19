object frmBidReasonClosed: TfrmBidReasonClosed
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Bid Reason Closed'
  ClientHeight = 189
  ClientWidth = 528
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
  object pnlClosed: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 528
    Height = 148
    Align = alClient
    Buttons = []
    Caption = 'Close Bid Reason'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitLeft = 32
    ExplicitTop = 46
    ExplicitWidth = 553
    ExplicitHeight = 217
    object Label1: TLabel
      Left = 13
      Top = 32
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Closed Date'
    end
    object Label2: TLabel
      Left = 280
      Top = 32
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Closed By'
    end
    object Label3: TLabel
      Left = 26
      Top = 59
      Width = 45
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comment'
    end
    object edtClosedDate: TcxDBDateEdit
      Left = 78
      Top = 29
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsClosed
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtClosedDatePropertiesChange
      TabOrder = 0
      Width = 121
    end
    object edtClosedBy: TcxDBTextEdit
      Left = 333
      Top = 29
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsClosed
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object mClosedComments: TcxDBMemo
      Left = 77
      Top = 56
      DataBinding.DataField = 'ClosedComments'
      DataBinding.DataSource = dsClosed
      TabOrder = 2
      Height = 73
      Width = 377
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 528
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 615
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
      Images = dmClosedBidReasons.ButtonImageList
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
  object datClosed: TADODataSet
    Connection = dmClosedBidReasons.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',ClosedBy'#13#10#9',ClosedDate'#13#10#9',ClosedComments'#13#10'FROM B' +
      'idCloseDetail'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 272
    Top = 112
  end
  object dsClosed: TDataSource
    DataSet = datClosed
    Left = 304
    Top = 112
  end
  object alDB: TActionList
    Images = dmClosedBidReasons.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 344
    Top = 112
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 7
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 8
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
end
