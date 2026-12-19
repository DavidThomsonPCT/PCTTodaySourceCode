object frmLatePOReason: TfrmLatePOReason
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Late PO Reason'
  ClientHeight = 281
  ClientWidth = 631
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 631
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 546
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
      object btnAdmin: TToolButton
        Left = 90
        Top = 0
        Hint = 'Admin'
        Caption = 'Admin'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
      end
    end
  end
  object pnlCancelPO: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 631
    Height = 240
    Align = alClient
    Buttons = []
    Caption = 'Late PO Reason'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 546
    ExplicitHeight = 167
    object Label3: TLabel
      Left = 21
      Top = 52
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments'
    end
    object Label5: TLabel
      Left = 349
      Top = 25
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object Label6: TLabel
      Left = 496
      Top = 25
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
    end
    object Label1: TLabel
      Left = 11
      Top = 25
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Late Reason'
    end
    object edtLatePODate: TcxDBDateEdit
      Left = 378
      Top = 22
      DataBinding.DataField = 'LatePODate'
      DataBinding.DataSource = dsLatePO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 103
    end
    object edtLatePOBy: TcxDBTextEdit
      Left = 514
      Top = 22
      DataBinding.DataField = 'LatePOBy'
      DataBinding.DataSource = dsLatePO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 95
    end
    object mLatePOReason: TcxDBMemo
      Left = 77
      Top = 49
      DataBinding.DataField = 'LatePOReason'
      DataBinding.DataSource = dsLatePO
      Properties.ScrollBars = ssVertical
      TabOrder = 3
      Height = 176
      Width = 532
    end
    object cbLatePOReasonID: TcxDBLookupComboBox
      Left = 77
      Top = 22
      DataBinding.DataField = 'LatePOReasonID'
      DataBinding.DataSource = dsLatePO
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLateReasons
      TabOrder = 0
      Width = 210
    end
  end
  object alDB: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 168
    Top = 8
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
  object dsLatePO: TDataSource
    DataSet = datLatePO
    Left = 208
    Top = 121
  end
  object datLatePO: TdxMemData
    Indexes = <>
    SortOptions = []
    BeforePost = datLatePOBeforePost
    OnNewRecord = datLatePONewRecord
    Left = 152
    Top = 121
    object datLatePOLatePOBy: TStringField
      FieldName = 'LatePOBy'
      Size = 50
    end
    object datLatePOLatePODate: TDateTimeField
      FieldName = 'LatePODate'
    end
    object datLatePOLatePOReason: TStringField
      FieldName = 'LatePOReason'
      Size = 250
    end
    object datLatePOLatePOReasonID: TIntegerField
      FieldName = 'LatePOReasonID'
    end
  end
  object qryLateReasons: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10' FROM _MTO_LateReason'#13#10'ORDER By Description'
    Parameters = <>
    Left = 400
    Top = 145
  end
  object dsLateReasons: TDataSource
    DataSet = qryLateReasons
    Left = 400
    Top = 193
  end
end
