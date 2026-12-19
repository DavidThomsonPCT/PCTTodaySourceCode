object frmDoorOrderDaysOut: TfrmDoorOrderDaysOut
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Door Orders Days Out'
  ClientHeight = 86
  ClientWidth = 252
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
    Width = 252
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 347
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 250
      Height = 39
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCalendar.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitWidth = 633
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
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 252
    Height = 45
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 32
    ExplicitTop = 64
    ExplicitWidth = 441
    ExplicitHeight = 73
    object Label1: TLabel
      Left = 24
      Top = 16
      Width = 136
      Height = 13
      Caption = 'No. of Days for Door Orders'
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 166
      Top = 13
      DataBinding.DataField = 'Value'
      DataBinding.DataSource = dsDaysOut
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 0
      Width = 44
    end
  end
  object datDaysOut: TADODataSet
    Connection = dmCalendar.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT Value '#13#10'FROM SystemValues '#13#10'WHERE Name = '#39'CalDoorDaysOut'#39
    Parameters = <>
    Left = 88
    Top = 8
  end
  object dsDaysOut: TDataSource
    DataSet = datDaysOut
    Left = 120
    Top = 8
  end
  object alDB: TActionList
    Images = dmCalendar.imgList
    OnUpdate = alDBUpdate
    Left = 160
    Top = 8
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
end
