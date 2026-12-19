object frmSelectFolder: TfrmSelectFolder
  Left = 134
  Top = 263
  Width = 415
  Height = 395
  Caption = 'HRPixPrint'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object memDriveStatus: TMemo
    Left = 0
    Top = 0
    Width = 407
    Height = 33
    Align = alTop
    Color = clInfoBk
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    Lines.Strings = (
      
        '       Select a folder that contains the pictures you wish to pr' +
        'int.'
      '')
    ParentFont = False
    TabOrder = 0
  end
  object StShellNavigator1: TStShellNavigator
    Left = 0
    Top = 33
    Width = 407
    Height = 35
    Buttons = [nbBack, nbMoveUp, nbNewFolder, nbList, nbDetails, nbView]
    ListView = StShellListView1
    LeftOffset = 10
    Style = nsWinXP
    Align = alTop
    BevelOuter = bvNone
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
  end
  object StShellListView1: TStShellListView
    Left = 0
    Top = 68
    Width = 407
    Height = 240
    CompressedColor = clBlue
    Filtered = False
    OpenDialogMode = True
    Optimization = otEnumerate
    Options = [loAllowRename, loAllowDrag, loAllowDrop, loShellMenu]
    RootFolder = 'C:\'
    SpecialRootFolder = sfNone
    ViewStyle = vsList
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    MultiSelect = True
    ReadOnly = False
    ParentFont = False
    TabOrder = 2
  end
  object pnlPictureControl: TPanel
    Left = 0
    Top = 308
    Width = 407
    Height = 60
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object btnCancel: TBitBtn
      Left = 325
      Top = 33
      Width = 75
      Height = 23
      Caption = '&Close'
      TabOrder = 0
      OnClick = btnCancelClick
      Kind = bkCancel
    end
    object btnProcess: TBitBtn
      Left = 325
      Top = 5
      Width = 75
      Height = 23
      Caption = '&Process'
      TabOrder = 1
      OnClick = btnProcessClick
      Kind = bkOK
    end
    object ckbxRecurseFolders: TCheckBox
      Left = 17
      Top = 32
      Width = 118
      Height = 17
      Hint = 'Include files in sub-folders'
      Caption = '&Recurse Folders'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
    end
    object ckbxBatchMode: TCheckBox
      Left = 17
      Top = 10
      Width = 118
      Height = 17
      Hint = 'Include files in sub-folders'
      Caption = '&Batch Mode'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
    end
  end
  object JvSystemPopup1: TJvSystemPopup
    Popup = mnuSystem
    Position = ppForm
    Left = 166
    Top = 195
  end
  object mnuSystem: TJvPopupMenu
    Style = msXP
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 166
    Top = 147
    object mitmAbout: TMenuItem
      Caption = '&About'
      Default = True
      OnClick = mitmAboutClick
    end
  end
end
