inherited frmAdjustRange: TfrmAdjustRange
  Left = 1234
  Top = 302
  Caption = 'Adjust Range'
  ClientHeight = 201
  ClientWidth = 233
  Color = clBtnFace
  ExplicitLeft = 1234
  ExplicitTop = 302
  ExplicitWidth = 243
  ExplicitHeight = 230
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 47
    Width = 233
    Height = 135
    StartColor = clBtnFace
    EndColor = clBtnFace
    ExplicitTop = 155
    ExplicitWidth = 1040
    ExplicitHeight = 302
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 182
    Width = 233
    ExplicitLeft = 1
    ExplicitTop = 952
    ExplicitWidth = 969
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 233
    Height = 47
    ButtonHeight = 40
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
    TabOrder = 1
    ExplicitWidth = 568
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 48
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object ToolButton1: TToolButton
      Left = 87
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
  end
  object pnlCS: TJvCaptionPanel [3]
    Left = 0
    Top = 47
    Width = 233
    Height = 135
    Align = alClient
    Buttons = []
    Caption = 'Adjust Range'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    OutlookLook = True
    ParentFont = False
    Resizable = False
    TabOrder = 2
    ExplicitLeft = -8
    ExplicitTop = 51
    ExplicitWidth = 994
    ExplicitHeight = 285
    object Label1: TLabel
      Left = 24
      Top = 96
      Width = 69
      Height = 13
      Caption = 'Adjusted By'
    end
    object Label2: TLabel
      Left = 12
      Top = 69
      Width = 81
      Height = 13
      Caption = 'Adjusted Date'
    end
    object cxLabel38: TcxLabel
      Left = 24
      Top = 40
      Caption = 'Adjustment'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxAdjust: TcxTextEdit
      Left = 99
      Top = 39
      Properties.OnEditValueChanged = cxTextEdit1PropertiesEditValueChanged
      TabOrder = 1
      Width = 90
    end
    object cxAdjustBy: TcxTextEdit
      Left = 99
      Top = 93
      Enabled = False
      TabOrder = 2
      Width = 90
    end
    object cxAdjustDate: TcxDateEdit
      Left = 99
      Top = 66
      Enabled = False
      TabOrder = 3
      Width = 90
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 180
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 196
    Top = 24
  end
  inherited tmrCheckUpdate: TTimer
    Left = 148
    Top = 6
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 110
    Top = 6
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
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 42894.627741527780000000
      ShrinkToPageWidth = True
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      BuiltInReportLink = True
      HiddenComponents = {
        546F6F6C426172310D0A546F6F6C427574746F6E320D0A62746E506F73740D0A
        62746E43616E63656C0D0A546F6F6C427574746F6E310D0A4A76477261646965
        6E74310D0A}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
