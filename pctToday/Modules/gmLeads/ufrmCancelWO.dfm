object frmCancelWO: TfrmCancelWO
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Cancel WO'
  ClientHeight = 243
  ClientWidth = 420
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 420
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 192
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmProductLines.imgLstNavButtons
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
    end
  end
  object pnlCancelPO: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 420
    Height = 202
    Align = alClient
    Buttons = []
    Caption = 'Cancel PO'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 243
    object Label3: TLabel
      Left = 9
      Top = 51
      Width = 36
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reason'
    end
    object Label5: TLabel
      Left = 22
      Top = 27
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object Label6: TLabel
      Left = 228
      Top = 27
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
    end
    object edtCancelReason: TcxDBMemo
      Left = 51
      Top = 51
      DataBinding.DataField = 'CancelledReason'
      DataBinding.DataSource = dsWorkOrder
      Properties.ScrollBars = ssBoth
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Height = 126
      Width = 320
    end
    object edtCancelledDate: TcxDBDateEdit
      Left = 51
      Top = 24
      DataBinding.DataField = 'CancelledDate'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtCancelledDatePropertiesCloseUp
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnExit = edtCancelledDatePropertiesCloseUp
      Width = 121
    end
    object edtCancelledBy: TcxDBTextEdit
      Left = 250
      Top = 24
      DataBinding.DataField = 'CancelledBy'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
  end
  object datWorkOrder: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datWorkOrderBeforePost
    CommandText = 'SELECT *'#13#10'FROM ProductWorkOrders'#13#10'WHERE ID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 144
    Top = 136
  end
  object dsWorkOrder: TDataSource
    DataSet = datWorkOrder
    Left = 224
    Top = 136
  end
  object alDB: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 176
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 10
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
end
