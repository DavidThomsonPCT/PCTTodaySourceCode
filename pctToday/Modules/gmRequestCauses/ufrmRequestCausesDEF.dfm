object frmRequestCausesDEF: TfrmRequestCausesDEF
  Left = 0
  Top = 0
  Caption = 'Request Causes'
  ClientHeight = 111
  ClientWidth = 467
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 467
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 628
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
      Images = dmRequestCauses.imgList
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
    Width = 467
    Height = 70
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Request Causes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 628
    ExplicitHeight = 119
    object Label1: TLabel
      Left = 8
      Top = 30
      Width = 78
      Height = 13
      Caption = 'Request Causes'
    end
    object edtNoBidReason: TcxDBTextEdit
      Left = 92
      Top = 27
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsRequestCauses
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 300
    end
  end
  object alDB: TActionList
    Images = dmRequestCauses.imgList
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
  object datRequestCauses: TADODataSet
    Connection = dmRequestCauses.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM RequestCauses'#13#10'WHERE ID = :ID'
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
  object dsRequestCauses: TDataSource
    DataSet = datRequestCauses
    Left = 280
    Top = 8
  end
end
