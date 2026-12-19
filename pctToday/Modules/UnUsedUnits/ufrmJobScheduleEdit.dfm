object frmJobScheduleEdit: TfrmJobScheduleEdit
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Job Schedule Edit'
  ClientHeight = 262
  ClientWidth = 503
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
  object pnlProject: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 503
    Height = 221
    Align = alClient
    Buttons = []
    Caption = 'Job Schedule'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitLeft = 24
    ExplicitTop = 73
    ExplicitWidth = 995
    ExplicitHeight = 594
    object GroupBox1: TGroupBox
      Left = 5
      Top = 24
      Width = 484
      Height = 55
      Caption = 'Material Delivery Schedule from Cabinet Delivery'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object Label7: TLabel
        Left = 19
        Top = 24
        Width = 65
        Height = 13
        Alignment = taRightJustify
        Caption = 'Delivery Date'
        FocusControl = edtMaterialDeliveryDate
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 198
        Top = 24
        Width = 31
        Height = 13
        Alignment = taRightJustify
        Caption = 'Adjust'
        FocusControl = edtMaterialDeliveryAdj
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 298
        Top = 24
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'Actual Date'
        FocusControl = edtMaterialDeliveryActual
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtMaterialDeliveryDate: TcxDBDateEdit
        Left = 90
        Top = 20
        DataBinding.DataField = 'MaterialDeliveryDate'
        DataBinding.DataSource = dsProductJobSchedule
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 88
      end
      object edtMaterialDeliveryActual: TcxDBDateEdit
        Left = 360
        Top = 20
        DataBinding.DataField = 'MaterialDeliveryActual'
        DataBinding.DataSource = dsProductJobSchedule
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 88
      end
      object edtMaterialDeliveryAdj: TcxDBCurrencyEdit
        Left = 235
        Top = 20
        DataBinding.DataField = 'MaterialDeliveryAdj'
        DataBinding.DataSource = dsProductJobSchedule
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 45
      end
    end
    object GroupBox2: TGroupBox
      Left = 6
      Top = 150
      Width = 483
      Height = 55
      Caption = 'Install Complete after Schedule Install Start'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      object Label13: TLabel
        Left = 12
        Top = 23
        Width = 71
        Height = 13
        Alignment = taRightJustify
        Caption = 'Complete Date'
        FocusControl = edtInstallCompleteDate
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label15: TLabel
        Left = 297
        Top = 23
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'Actual Date'
        FocusControl = edtInstallCompleteActual
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 197
        Top = 23
        Width = 31
        Height = 13
        Alignment = taRightJustify
        Caption = 'Adjust'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtInstallCompleteDate: TcxDBDateEdit
        Left = 89
        Top = 20
        DataBinding.DataField = 'InstallCompleteDate'
        DataBinding.DataSource = dsProductJobSchedule
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 88
      end
      object edtInstallCompleteActual: TcxDBDateEdit
        Left = 359
        Top = 20
        DataBinding.DataField = 'InstallCompleteActual'
        DataBinding.DataSource = dsProductJobSchedule
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 88
      end
      object edtInstallCompleteAdj: TcxDBCurrencyEdit
        Left = 234
        Top = 20
        DataBinding.DataField = 'InstallCompleteAdj'
        DataBinding.DataSource = dsProductJobSchedule
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 45
      end
    end
    object GroupBox3: TGroupBox
      Left = 5
      Top = 86
      Width = 484
      Height = 55
      Caption = 'Install Start after Schedule Material Delivery'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      object Label10: TLabel
        Left = 34
        Top = 23
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Start Date'
        FocusControl = edtInstallStartDate
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 198
        Top = 23
        Width = 31
        Height = 13
        Alignment = taRightJustify
        Caption = 'Adjust'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 298
        Top = 23
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'Actual Date'
        FocusControl = edtInstallStartActual
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object edtInstallStartDate: TcxDBDateEdit
        Left = 90
        Top = 20
        DataBinding.DataField = 'InstallStartDate'
        DataBinding.DataSource = dsProductJobSchedule
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 88
      end
      object edtInstallStartActual: TcxDBDateEdit
        Left = 360
        Top = 20
        DataBinding.DataField = 'InstallStartActual'
        DataBinding.DataSource = dsProductJobSchedule
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        Width = 88
      end
      object edtInstallStartAdj: TcxDBCurrencyEdit
        Left = 235
        Top = 20
        DataBinding.DataField = 'InstallStartAdj'
        DataBinding.DataSource = dsProductJobSchedule
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 45
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 503
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 787
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOperations.ButtonImageList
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
    end
  end
  object alDB: TActionList
    Images = dmOperations.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 368
    Top = 8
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
  object datProductJobSchedule: TFDQuery
    AfterPost = datProductJobScheduleAfterPost
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductJobSchedule'
      'WHERE JobID = :JobID'
      #9'AND ProjectID = :ProjectID '
      #9'AND ProductLineID = :ProductLineID')
    Left = 296
    Top = 96
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 403591
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 7
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 5
      end>
  end
  object dsProductJobSchedule: TDataSource
    DataSet = datProductJobSchedule
    Left = 304
    Top = 160
  end
end
