object frmPickFromListsDEF: TfrmPickFromListsDEF
  Left = 2104
  Top = 53
  Caption = 'Pick From List'
  ClientHeight = 259
  ClientWidth = 615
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
    Width = 615
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = dmPickFromLists.ButtonImageList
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
  object pnlPickFromLists: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 615
    Height = 218
    Align = alClient
    Buttons = []
    Caption = 'Pick from List'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 39
      Top = 32
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Description'
      FocusControl = edtDescription
    end
    object Label2: TLabel
      Left = 44
      Top = 59
      Width = 48
      Height = 13
      Alignment = taRightJustify
      Caption = 'Exe Name'
      FocusControl = edtExeName
    end
    object Label3: TLabel
      Left = 58
      Top = 86
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'UsedIn'
    end
    object edtDescription: TcxDBTextEdit
      Left = 98
      Top = 29
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPickFromList
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 391
    end
    object edtExeName: TcxDBTextEdit
      Left = 98
      Top = 56
      DataBinding.DataField = 'ExeName'
      DataBinding.DataSource = dsPickFromList
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 391
    end
    object cxDBCheckBox1: TcxDBCheckBox
      Left = 515
      Top = 32
      Caption = 'Active'
      DataBinding.DataField = 'Active'
      DataBinding.DataSource = dsPickFromList
      Style.TransparentBorder = False
      TabOrder = 2
    end
    object mUsedIn: TcxDBMemo
      Left = 98
      Top = 83
      DataBinding.DataField = 'UsedIn'
      DataBinding.DataSource = dsPickFromList
      TabOrder = 3
      Height = 113
      Width = 391
    end
  end
  object alDB: TActionList
    Images = dmPickFromLists.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 104
    Top = 160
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datPickFromList: TADODataSet
    Connection = dmPickFromLists.conMPCS
    CursorType = ctStatic
    BeforePost = datPickFromListBeforePost
    AfterPost = datPickFromListAfterPost
    CommandText = 'SELECT *'#13#10'FROM pctToday.dbo.PickFromLists'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 304
    Top = 144
  end
  object dsPickFromList: TDataSource
    DataSet = datPickFromList
    Left = 376
    Top = 168
  end
end
