object frmFileViewer: TfrmFileViewer
  Left = 168
  Top = 140
  BorderStyle = bsDialog
  Caption = 'Application Modifications'
  ClientHeight = 479
  ClientWidth = 673
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Courier New'
  Font.Style = []
  FormStyle = fsStayOnTop
  Menu = MainMenu1
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 14
  object pnlButtons: TPanel
    Left = 0
    Top = 438
    Width = 673
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    DesignSize = (
      673
      41)
    object btnClose: TButton
      Left = 297
      Top = 8
      Width = 75
      Height = 25
      Hint = 'Close viewer'
      Anchors = []
      Cancel = True
      Caption = '&Close'
      Default = True
      ModalResult = 2
      TabOrder = 0
      WordWrap = True
      OnClick = btnCloseClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 673
    Height = 438
    Align = alClient
    TabOrder = 1
    DesignSize = (
      673
      438)
    object mContent: TMemo
      Left = 4
      Top = 4
      Width = 664
      Height = 429
      Anchors = [akLeft, akTop, akRight, akBottom]
      Color = clInfoBk
      ScrollBars = ssBoth
      TabOrder = 0
      WordWrap = False
    end
  end
  object MainMenu1: TMainMenu
    Left = 72
    Top = 68
    object File1: TMenuItem
      Caption = '&File'
      object Open1: TMenuItem
        Caption = '&Open'
        OnClick = Open1Click
      end
      object Print1: TMenuItem
        Caption = '&Print'
        OnClick = Print1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Exit1: TMenuItem
        Caption = '&Exit'
        OnClick = Exit1Click
      end
    end
  end
  object JvOpenDialog1: TJvOpenDialog
    Height = 448
    Width = 563
    Left = 154
    Top = 66
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Invalid Address Report'
    Version = 0
    Left = 110
    Top = 132
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TcxMemoReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Invalid Address Report')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 43081.530048784720000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
