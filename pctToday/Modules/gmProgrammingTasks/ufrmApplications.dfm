object frmApplications: TfrmApplications
  Left = 0
  Top = 0
  Caption = 'Applications'
  ClientHeight = 96
  ClientWidth = 496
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
  object pnlMain: TPanel
    Left = 0
    Top = 25
    Width = 496
    Height = 71
    Align = alClient
    TabOrder = 0
    ExplicitLeft = -4
    ExplicitTop = 185
    ExplicitWidth = 506
    ExplicitHeight = 112
    object Label2: TLabel
      Left = 58
      Top = 12
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Exe Name:'
      FocusControl = edtApplicationName
    end
    object Label3: TLabel
      Left = 24
      Top = 39
      Width = 86
      Height = 13
      Alignment = taRightJustify
      Caption = 'Application Name:'
    end
    object edtApplicationName: TcxDBTextEdit
      Left = 116
      Top = 9
      DataBinding.DataField = 'Application_Name'
      DataBinding.DataSource = dsApplication
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 149
    end
    object edtApplication: TcxDBTextEdit
      Left = 116
      Top = 36
      DataBinding.DataField = 'Application'
      DataBinding.DataSource = dsApplication
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 341
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 496
    Height = 25
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
    ExplicitWidth = 510
  end
  object dsApplication: TDataSource
    DataSet = datApplication
    Left = 304
    Top = 32
  end
  object datApplication: TFDQuery
    CachedUpdates = True
    Connection = dmProgrammingTasks.conITAssests
    SQL.Strings = (
      'SELECT Application_Name, Application FROM Applications ')
    Left = 272
    Top = 32
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end
          item
            Caption = '-'
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Caption = '-'
          end
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Caption = '-'
          end
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 2
          end>
        ActionBar = ActionToolBar1
      end>
    OnUpdate = ActionManager1Update
    Left = 376
    Top = 32
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 1
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 2
      OnExecute = acCancelExecute
    end
  end
end
