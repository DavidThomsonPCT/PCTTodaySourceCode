inherited frmRemoteControl: TfrmRemoteControl
  Left = 1903
  Top = 355
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'gasBinder Remote Control'
  ClientHeight = 422
  ClientWidth = 536
  OldCreateOrder = True
  ExplicitLeft = 1903
  ExplicitTop = 355
  ExplicitWidth = 546
  ExplicitHeight = 452
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Left = 111
    Width = 425
    Height = 403
    ExplicitLeft = 111
    ExplicitWidth = 425
    ExplicitHeight = 403
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 403
    Width = 536
    ExplicitTop = 403
    ExplicitWidth = 536
  end
  object JvXPContainer1: TJvXPContainer [2]
    Left = 0
    Top = 0
    Width = 111
    Height = 403
    Caption = 'JvXPContainer1'
    Align = alLeft
    object barUtils: TJvXPBar
      Left = 0
      Top = 166
      Width = 111
      Height = 63
      Caption = 'Utilities'
      Items = <
        item
          Caption = '  Preferences'
          Enabled = False
          Name = 'barUtilsItmPreferences'
        end>
      OwnerDraw = False
      ShowItemFrame = False
      RoundedItemFrame = 0
      Align = alTop
    end
    object barApps: TJvXPBar
      Left = 0
      Top = 83
      Width = 111
      Height = 83
      Caption = 'Applications'
      Items = <
        item
          Caption = '  Log Files'
          Enabled = False
          Name = 'barAppsItmLogFiles'
          OnClick = barAppsItemsLogFileClick
        end
        item
          Caption = '  Status'
          Enabled = False
          Name = 'barAppsItmStatus'
          OnClick = barAppsItemsStatusClick
        end>
      OwnerDraw = False
      ShowItemFrame = False
      RoundedItemFrame = 0
      Align = alTop
    end
    object barMessaging: TJvXPBar
      Left = 0
      Top = 0
      Width = 111
      Height = 83
      Caption = 'Messaging'
      Items = <
        item
          Caption = '  Control'
          Name = 'barMsgItmControl'
          OnClick = barMessagingControlClick
        end
        item
          Caption = '  Dialog'
          Enabled = False
          Name = 'barMsgItmDialog'
          OnClick = barMessagingDialogClick
        end>
      OwnerDraw = False
      ShowItemFrame = False
      RoundedItemFrame = 0
      Align = alTop
    end
  end
  object pcMain: TPageControl [3]
    Left = 111
    Top = 0
    Width = 425
    Height = 403
    ActivePage = pgDialogMessage
    Align = alClient
    TabOrder = 2
    object pgHome: TTabSheet
      Caption = '&Home'
      TabVisible = False
      object Label1: TLabel
        Left = 158
        Top = 112
        Width = 83
        Height = 23
        Caption = 'gasBinder'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -19
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 136
        Top = 154
        Width = 129
        Height = 23
        Caption = 'Remote Control'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -19
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
    end
    object pgDialogMessage: TTabSheet
      Caption = 'Dialog Message'
      ImageIndex = 1
      TabVisible = False
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object lblSendTo: TLabel
        Left = 246
        Top = 16
        Width = 58
        Height = 13
        Caption = 'Select User:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object lblMessageText: TLabel
        Left = 9
        Top = 91
        Width = 67
        Height = 13
        Caption = 'Message Text'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object lblAttachments: TLabel
        Left = 7
        Top = 253
        Width = 65
        Height = 13
        Caption = 'Attachments:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object lblDragAndDrop: TLabel
        Left = 7
        Top = 267
        Width = 65
        Height = 13
        Caption = '(drag && drop)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object btnSendMessage: TBitBtn
        Left = 331
        Top = 341
        Width = 75
        Height = 26
        Caption = '&Send'
        Default = True
        TabOrder = 4
        OnClick = btnSendMessageClick
        Glyph.Data = {
          66010000424D6601000000000000760000002800000014000000140000000100
          040000000000F0000000CE0E0000D80E00001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777777700007777777777777777777700007777777777777777777700007777
          777007777777777700007777778B007777777777000077777778B00777777777
          000077777778FB00777777770000777700008FB00000077700007770880000FB
          0088807700007770F78FBBBBB007807700007770F778FB007777807700007770
          F7778FB00777807700007770F7778FBB0077807700007770F77778FBB0078077
          00007770FFFFFF8FBB0F80770000777700000000000007770000777777777777
          7777777700007777777777777777777700007777777777777777777700007777
          77777777777777770000}
      end
      object cbxUserLookup: TDBLookupComboBox
        Left = 246
        Top = 37
        Width = 160
        Height = 21
        Hint = 'Select user to send to...'
        KeyField = 'UserID'
        ListField = 'UserID'
        ListSource = dmGASBinder.dsUsers
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        Visible = False
      end
      object rgSendTo: TRadioGroup
        Left = 9
        Top = 12
        Width = 222
        Height = 69
        Caption = ' Send To '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ItemIndex = 0
        Items.Strings = (
          '&Broadcast to all gasBinder Users'
          'Selected user-defined &List'
          'Single gasBinder &User')
        ParentFont = False
        TabOrder = 0
        OnClick = rgSendToClick
      end
      object lbFileAttachments: TListBox
        Left = 78
        Top = 251
        Width = 328
        Height = 76
        Enabled = False
        ItemHeight = 13
        TabOrder = 2
      end
      object memNote: TMemo
        Left = 7
        Top = 110
        Width = 399
        Height = 225
        Hint = 'Enter a message to the user/s...'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnEnter = memNoteEnter
      end
    end
    object pgApplications: TTabSheet
      Caption = 'Applications'
      ImageIndex = 2
      TabVisible = False
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object lblSelectUser: TLabel
        Left = 6
        Top = 30
        Width = 58
        Height = 13
        Caption = 'Select User:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object lblSelectLogFile: TLabel
        Left = 210
        Top = 30
        Width = 69
        Height = 13
        Caption = 'Select LogFile:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Bevel1: TBevel
        Left = 4
        Top = 70
        Width = 411
        Height = 2
      end
      object lblLogFiles: TLabel
        Left = 164
        Top = 4
        Width = 50
        Height = 16
        Caption = 'Log Files'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object lblStatus: TLabel
        Left = 168
        Top = 82
        Width = 36
        Height = 16
        Caption = 'Status'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object DBLookupComboBox2: TDBLookupComboBox
        Left = 67
        Top = 26
        Width = 112
        Height = 21
        Hint = 'Select user to send to...'
        KeyField = 'UserID'
        ListField = 'UserID'
        ListSource = dmGASBinder.dsUsers
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
      end
      object JvFilenameEdit1: TJvFilenameEdit
        Left = 288
        Top = 26
        Width = 121
        Height = 21
        TabOrder = 1
        Text = 'JvFilenameEdit1'
      end
    end
    object pgUtilities: TTabSheet
      Caption = 'Utilities'
      ImageIndex = 3
      TabVisible = False
    end
    object pgControlMessage: TTabSheet
      Caption = 'Control Message'
      ImageIndex = 4
      TabVisible = False
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object lblFileAttachments: TLabel
        Left = 10
        Top = 150
        Width = 65
        Height = 13
        Caption = 'Attachments:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object lblSendTo1: TLabel
        Left = 245
        Top = 7
        Width = 58
        Height = 13
        Caption = 'Select User:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label3: TLabel
        Left = 10
        Top = 237
        Width = 67
        Height = 13
        Caption = 'Message Text'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object lblFrom: TLabel
        Left = 244
        Top = 48
        Width = 34
        Height = 13
        Caption = 'From:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object lblMachineName: TLabel
        Left = 259
        Top = 64
        Width = 92
        Height = 13
        Caption = 'lblMachineName'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object rgOSCmds: TRadioGroup
        Left = 166
        Top = 83
        Width = 237
        Height = 150
        Hint = 'select execute type...'
        Caption = 'OS Command'#39's'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Items.Strings = (
          'Execute a shell Command'
          'Run an application program '
          'Initiate a virus scan'
          'Lock/Unlock a workstation'
          'Reboot a workstation')
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 6
      end
      object rgAppCmds: TRadioGroup
        Left = 166
        Top = 84
        Width = 237
        Height = 149
        Hint = 'Select command to send...'
        Caption = 'App Commands '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Items.Strings = (
          'Shutdown application'
          'Refresh application grids'
          'Send Message to another user'
          'Grid/Filter/File Transfer'
          'Clipboard contents Tranfer'
          'Close Databases'
          'Open Databases')
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 5
        OnClick = rgAppCmdsClick
      end
      object rgSendCtrlMsg: TRadioGroup
        Left = 10
        Top = 5
        Width = 222
        Height = 69
        Caption = ' Send To '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ItemIndex = 2
        Items.Strings = (
          '&Broadcast to all gasBinder Users'
          'Selected user-defined &List'
          'Single gasBinder &User')
        ParentFont = False
        TabOrder = 0
        OnClick = rgSendToClick
      end
      object cbxUserLookup1: TDBLookupComboBox
        Left = 259
        Top = 23
        Width = 141
        Height = 21
        Hint = 'Select user to send to...'
        KeyField = 'UserID'
        ListField = 'UserID'
        ListSource = dmGASBinder.dsUsers
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
      end
      object lbAttachments: TListBox
        Left = 10
        Top = 166
        Width = 139
        Height = 67
        ItemHeight = 13
        PopupMenu = popMenuFileAttach
        TabOrder = 2
      end
      object btnSendCmd: TBitBtn
        Left = 328
        Top = 341
        Width = 75
        Height = 26
        Caption = '&Send'
        Default = True
        Enabled = False
        TabOrder = 3
        OnClick = btnSendCmdClick
        Glyph.Data = {
          66010000424D6601000000000000760000002800000014000000140000000100
          040000000000F0000000CE0E0000D80E00001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777777700007777777777777777777700007777777777777777777700007777
          777007777777777700007777778B007777777777000077777778B00777777777
          000077777778FB00777777770000777700008FB00000077700007770880000FB
          0088807700007770F78FBBBBB007807700007770F778FB007777807700007770
          F7778FB00777807700007770F7778FBB0077807700007770F77778FBB0078077
          00007770FFFFFF8FBB0F80770000777700000000000007770000777777777777
          7777777700007777777777777777777700007777777777777777777700007777
          77777777777777770000}
      end
      object rgMjrCmd: TRadioGroup
        Left = 10
        Top = 82
        Width = 135
        Height = 60
        Hint = 'Select command type...'
        Caption = 'Major Command'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ItemIndex = 0
        Items.Strings = (
          'Application'
          'Operating System')
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        OnClick = rgMjrCmdClick
      end
      object memCtrlMesg: TMemo
        Left = 3
        Top = 256
        Width = 393
        Height = 73
        Hint = 'Enter a message to the user/s...'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 7
        OnEnter = memCtrlMesgEnter
      end
    end
    object pgPreferences: TTabSheet
      Caption = 'Preferences'
      ImageIndex = 5
      TabVisible = False
    end
  end
  object ImageList1: TImageList
    Left = 36
    Top = 246
  end
  object JvDropTarget1: TJvDropTarget
    Control = lbFileAttachments
    OnDragAccept = JvDropTarget1DragAccept
    Left = 39
    Top = 354
  end
  object popMenuFileAttach: TPopupMenu
    Left = 37
    Top = 300
    object AddFile1: TMenuItem
      Caption = '&Add File'
    end
    object DeleteFile1: TMenuItem
      Caption = '&Delete File'
    end
  end
end
