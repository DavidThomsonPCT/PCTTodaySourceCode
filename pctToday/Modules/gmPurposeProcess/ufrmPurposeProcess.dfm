inherited frmPurposeProcess: TfrmPurposeProcess
  Left = 2104
  Top = 53
  Caption = 'Purpose and Process'
  ClientHeight = 541
  ClientWidth = 1025
  Position = poOwnerFormCenter
  ExplicitWidth = 1043
  ExplicitHeight = 582
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter [0]
    Left = 0
    Top = 55
    Width = 1025
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 49
    ExplicitWidth = 359
  end
  object Splitter2: TSplitter [1]
    Left = 0
    Top = 211
    Width = 1025
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 205
    ExplicitWidth = 203
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 522
    Width = 1025
    ExplicitTop = 522
    ExplicitWidth = 1025
  end
  object pnlApplicationInfo: TJvCaptionPanel [3]
    Left = 0
    Top = 0
    Width = 1025
    Height = 55
    Align = alTop
    Buttons = []
    Caption = 'Application Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 805
    DesignSize = (
      1019
      49)
    object Label1: TLabel
      Left = 8
      Top = 26
      Width = 52
      Height = 13
      Caption = 'Application'
    end
    object Label2: TLabel
      Left = 824
      Top = 26
      Width = 24
      Height = 13
      Anchors = [akTop, akRight]
      Caption = 'Form'
      ExplicitLeft = 575
    end
    object edtAppID: TcxDBTextEdit
      Left = 66
      Top = 23
      DataBinding.DataField = 'AppID'
      DataBinding.DataSource = dsPP
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 191
    end
    object edtFormID: TcxDBTextEdit
      Left = 854
      Top = 23
      Anchors = [akTop, akRight]
      DataBinding.DataField = 'FormID'
      DataBinding.DataSource = dsPP
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      ExplicitLeft = 634
      Width = 161
    end
  end
  object pnlPurpose: TJvCaptionPanel [4]
    Left = 0
    Top = 58
    Width = 1025
    Height = 153
    Align = alTop
    Buttons = []
    Caption = 'Purpose'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 805
    DesignSize = (
      1019
      147)
    object rePurpose: TcxDBRichEdit
      Left = 4
      Top = 23
      Anchors = [akLeft, akTop, akRight, akBottom]
      DataBinding.DataField = 'Purpose'
      DataBinding.DataSource = dsPP
      PopupMenu = PopupMenu1
      Properties.AllowObjects = True
      Properties.ReadOnly = True
      TabOrder = 0
      OnDblClick = rePurposeDblClick
      ExplicitWidth = 791
      Height = 120
      Width = 1011
    end
  end
  object pnlProcess: TJvCaptionPanel [5]
    Left = 0
    Top = 214
    Width = 1025
    Height = 308
    Align = alClient
    Buttons = []
    Caption = 'Process'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 805
    ExplicitHeight = 322
    DesignSize = (
      1019
      302)
    object reProcess: TcxDBRichEdit
      Left = 4
      Top = 23
      Anchors = [akLeft, akTop, akRight, akBottom]
      DataBinding.DataField = 'Process'
      DataBinding.DataSource = dsPP
      PopupMenu = PopupMenu1
      Properties.AllowObjects = True
      Properties.ReadOnly = True
      TabOrder = 0
      OnDblClick = reProcessDblClick
      ExplicitWidth = 791
      ExplicitHeight = 289
      Height = 275
      Width = 1011
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 60
    Top = 192
  end
  object datPP: TFDQuery
    Connection = dmPurposeProcess.conITAssets
    SQL.Strings = (
      'SELECT'
      #9' ID'
      #9',AppID'
      #9',FormID'
      #9',Purpose'
      #9',Process'
      #9',CreatedBy'
      #9',CreatedDate'
      #9',ReviewedBy'
      #9',ReviewedDate'
      #9',LinkToDocs'
      'FROM PurposeAndProcess'
      'WHERE AppID = :AppID '
      #9'AND FormID = :FormID')
    Left = 232
    Top = 130
    ParamData = <
      item
        Name = 'APPID'
        DataType = ftString
        ParamType = ptInput
        Value = 'gmHelpdesk.exe'
      end
      item
        Name = 'FORMID'
        DataType = ftString
        ParamType = ptInput
        Value = 'frmHelpdesk'
      end>
  end
  object dsPP: TDataSource
    DataSet = datPP
    Left = 232
    Top = 178
  end
  object ActionList1: TActionList
    Images = dmPurposeProcess.imgList
    OnUpdate = ActionList1Update
    Left = 232
    Top = 262
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 8
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New'
      Hint = 'Add Purpose and Process'
      ImageIndex = 10
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmPurposeProcess.imgList
    Left = 232
    Top = 318
    object Save1: TMenuItem
      Action = acSave
    end
    object Cancel1: TMenuItem
      Action = acCancel
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object New1: TMenuItem
      Action = acNew
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object AllRecords1: TMenuItem
      Caption = 'All Records'
      OnClick = AllRecords1Click
    end
    object Print1: TMenuItem
      Caption = 'Print'
      OnClick = Print1Click
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 528
    Top = 302
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Purpose and Process'
    Version = 0
    Left = 544
    Top = 114
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Purpose and Process')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44630.461474837960000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
