object frmPointsDEF: TfrmPointsDEF
  Left = 2104
  Top = 53
  Caption = 'Points Data Entry'
  ClientHeight = 260
  ClientWidth = 507
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 507
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmEmployees.pctImages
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlReason: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 507
    Height = 219
    Align = alClient
    Buttons = []
    Caption = 'Points'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Requirement: TLabel
      Left = 16
      Top = 30
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'Points Reason'
    end
    object Label1: TLabel
      Left = 26
      Top = 154
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Points Value'
    end
    object Label2: TLabel
      Left = 8
      Top = 181
      Width = 76
      Height = 13
      Alignment = taRightJustify
      Caption = 'Points Expire in '
    end
    object Label3: TLabel
      Left = 175
      Top = 181
      Width = 35
      Height = 13
      Caption = 'months'
    end
    object edtReason: TcxDBMemo
      Left = 90
      Top = 27
      DataBinding.DataField = 'Reason'
      DataBinding.DataSource = dsPoints
      TabOrder = 0
      Height = 118
      Width = 332
    end
    object edtPointsValue: TcxDBCurrencyEdit
      Left = 90
      Top = 151
      DataBinding.DataField = 'PointValue'
      DataBinding.DataSource = dsPoints
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 1
      Width = 79
    end
    object edtExpireMonths: TcxDBCurrencyEdit
      Left = 90
      Top = 178
      DataBinding.DataField = 'ExpireMonths'
      DataBinding.DataSource = dsPoints
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 2
      Width = 79
    end
  end
  object alDB: TActionList
    Images = dmEmployees.pctImages
    OnUpdate = alDBUpdate
    Left = 304
    Top = 136
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 5
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 6
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 4
      OnExecute = acNewExecute
    end
  end
  object dsPoints: TDataSource
    DataSet = datPoints
    Left = 384
    Top = 160
  end
  object datPoints: TFDQuery
    BeforePost = FDQuery1BeforePost
    Connection = dmEmployees.conHR
    SQL.Strings = (
      'SELECT * '
      'FROM Points'
      'WHERE ID = :ID')
    Left = 384
    Top = 121
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
