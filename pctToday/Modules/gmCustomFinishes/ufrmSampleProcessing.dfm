object frmSampleProcessing: TfrmSampleProcessing
  Left = 0
  Top = 0
  Caption = 'Finish Sample Processing'
  ClientHeight = 307
  ClientWidth = 543
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 543
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmCustomFinishes.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 8
      Top = 0
      Action = acSave
      ImageIndex = 11
    end
    object ToolButton3: TToolButton
      Left = 47
      Top = 0
      Action = acCancel
      ImageIndex = 12
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 543
    Height = 268
    Align = alClient
    Buttons = []
    Caption = 'Sample Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 0
    object rgPrelimSample: TDBRadioGroup
      Left = 7
      Top = 24
      Width = 122
      Height = 72
      Caption = 'Request Prelim Sample'
      Columns = 2
      DataField = 'Prelim_Sample_Needed_NEW'
      DataSource = dsFinish
      Items.Strings = (
        'Yes'
        'No')
      TabOrder = 0
      Values.Strings = (
        'True'
        'False')
      OnChange = rgPrelimSampleChange
    end
    object gbPrelimSampleInfo: TGroupBox
      Left = 134
      Top = 24
      Width = 379
      Height = 72
      Caption = 'Prelim Sample'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 1
      object Label28: TLabel
        Left = 22
        Top = 17
        Width = 52
        Height = 13
        Caption = 'Requested'
      end
      object Label13: TLabel
        Left = 189
        Top = 44
        Width = 75
        Height = 13
        Caption = 'Admin Approval'
      end
      object Label11: TLabel
        Left = 245
        Top = 17
        Width = 19
        Height = 13
        Caption = 'ETA'
      end
      object Label38: TLabel
        Left = 23
        Top = 37
        Width = 52
        Height = 26
        Alignment = taRightJustify
        Caption = 'Mfg Spray Out'
        WordWrap = True
      end
      object dbPrelimRequested: TcxDBDateEdit
        Left = 81
        Top = 14
        DataBinding.DataField = 'PrelimSampleRequested_NEW'
        DataBinding.DataSource = dsFinish
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 0
        Width = 100
      end
      object dbPrelimApproved: TcxDBDateEdit
        Left = 270
        Top = 41
        DataBinding.DataField = 'SprayOut_Approved'
        DataBinding.DataSource = dsFinish
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 1
        Width = 100
      end
      object dbETA: TcxDBDateEdit
        Left = 270
        Top = 14
        DataBinding.DataField = 'Prelim_ETA_NEW'
        DataBinding.DataSource = dsFinish
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 2
        Width = 100
      end
      object dbMfgSprayOutBoard: TcxDBDateEdit
        Left = 81
        Top = 41
        DataBinding.DataField = 'SprayOut_Date'
        DataBinding.DataSource = dsFinish
        Enabled = False
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 3
        Width = 100
      end
    end
    object rgDoorSample: TDBRadioGroup
      Left = 7
      Top = 97
      Width = 122
      Height = 62
      Caption = 'Request Door Sample'
      Columns = 2
      DataField = 'Door_Sample_Needed_NEW'
      DataSource = dsFinish
      Items.Strings = (
        'Yes'
        'No')
      TabOrder = 2
      Values.Strings = (
        'True'
        'False')
      OnChange = rgDoorSampleChange
    end
    object gbDoorSampleInfo: TGroupBox
      Left = 134
      Top = 97
      Width = 379
      Height = 131
      Caption = 'Door Sample'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 3
      Visible = False
      object Label12: TLabel
        Left = 189
        Top = 103
        Width = 75
        Height = 13
        Caption = 'Admin Approval'
      end
      object Label16: TLabel
        Left = 20
        Top = 76
        Width = 44
        Height = 13
        Caption = 'Received'
      end
      object Label30: TLabel
        Left = 24
        Top = 49
        Width = 40
        Height = 13
        Caption = 'Ordered'
      end
      object Label32: TLabel
        Left = 206
        Top = 76
        Width = 58
        Height = 13
        Caption = 'Sent To Mfg'
      end
      object Label33: TLabel
        Left = 246
        Top = 49
        Width = 19
        Height = 13
        Caption = 'ETA'
      end
      object Label37: TLabel
        Left = 14
        Top = 97
        Width = 52
        Height = 26
        Alignment = taRightJustify
        Caption = 'Mfg Spray Out'
        WordWrap = True
      end
      object dbDoorApproved: TcxDBDateEdit
        Left = 270
        Top = 100
        DataBinding.DataField = 'DoorSpray_Approved'
        DataBinding.DataSource = dsFinish
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 0
        Width = 100
      end
      object dbDoorReceived: TcxDBDateEdit
        Left = 71
        Top = 73
        DataBinding.DataField = 'DoorReceived_NEW'
        DataBinding.DataSource = dsFinish
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 1
        Width = 100
      end
      object dbDoorOrdered: TcxDBDateEdit
        Left = 71
        Top = 46
        DataBinding.DataField = 'DoorOrdered_NEW'
        DataBinding.DataSource = dsFinish
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 2
        Width = 100
      end
      object cxLabel1: TcxLabel
        Left = 136
        Top = 19
        Caption = 'Part'
        TabOrder = 3
      end
      object edSampleJobNum: TcxDBTextEdit
        Left = 71
        Top = 18
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsSampleJob
        Enabled = False
        TabOrder = 4
        Width = 60
      end
      object cxLabel2: TcxLabel
        Left = 34
        Top = 19
        Caption = 'Job #'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 5
        Transparent = True
      end
      object cbSamplePart: TcxDBComboBox
        Left = 163
        Top = 18
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsSampleJob
        Enabled = False
        TabOrder = 6
        Width = 52
      end
      object dbDoorETA: TcxDBDateEdit
        Left = 270
        Top = 46
        DataBinding.DataField = 'Door_ETA_NEW'
        DataBinding.DataSource = dsFinish
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 7
        Width = 100
      end
      object dbSentToMfg: TcxDBDateEdit
        Left = 270
        Top = 73
        DataBinding.DataField = 'Door_Sent_Mfg_NEW'
        DataBinding.DataSource = dsFinish
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 8
        Width = 100
      end
      object dbMfgSprayOutDoor: TcxDBDateEdit
        Left = 71
        Top = 100
        DataBinding.DataField = 'DoorSpray_Date'
        DataBinding.DataSource = dsFinish
        Enabled = False
        Properties.DateButtons = [btnClear, btnToday]
        TabOrder = 9
        Width = 100
      end
    end
    object BitBtn1: TBitBtn
      Left = 7
      Top = 167
      Width = 123
      Height = 25
      Caption = 'Create Sample Job'
      TabOrder = 4
      Visible = False
      OnClick = BitBtn1Click
    end
  end
  object dsFinish: TDataSource
    DataSet = qryFinish
    Left = 32
    Top = 245
  end
  object qryFinish: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM CC_Main')
    Left = 100
    Top = 245
  end
  object qrySampleJob: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT ID, Jobnum, Part'
      'FROM pcJobData')
    Left = 332
    Top = 5
  end
  object dsSampleJob: TDataSource
    DataSet = qrySampleJob
    Left = 264
    Top = 5
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 396
    Top = 4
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
  end
end
