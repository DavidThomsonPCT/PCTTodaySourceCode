inherited frmViewImage: TfrmViewImage
  Left = 225
  Top = 178
  Caption = 'pctImageViewer'
  ClientHeight = 560
  ClientWidth = 886
  ExplicitLeft = 225
  ExplicitTop = 178
  ExplicitWidth = 896
  ExplicitHeight = 590
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Width = 886
    Height = 541
    ExplicitWidth = 886
    ExplicitHeight = 541
  end
  object lblFilePrinting: TLabel [1]
    Left = 16
    Top = 508
    Width = 105
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'Loading Pictures...'
    Color = clBackground
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clInfoBk
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    ParentColor = False
    ParentFont = False
    ExplicitTop = 587
  end
  object btnPrint: TJvArrowButton [2]
    Left = 586
    Top = 506
    Width = 150
    Height = 25
    DropDown = PopPrintBtnMenu
    Caption = 'Select a print option'
    FillFont.Charset = DEFAULT_CHARSET
    FillFont.Color = clWindowText
    FillFont.Height = -11
    FillFont.Name = 'Tahoma'
    FillFont.Style = []
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
      0003377777777777777308888888888888807F33333333333337088888888888
      88807FFFFFFFFFFFFFF7000000000000000077777777777777770F8F8F8F8F8F
      8F807F333333333333F708F8F8F8F8F8F9F07F333333333337370F8F8F8F8F8F
      8F807FFFFFFFFFFFFFF7000000000000000077777777777777773330FFFFFFFF
      03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
      03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
      33333337F3F37F3733333330F08F0F0333333337F7337F7333333330FFFF0033
      33333337FFFF7733333333300000033333333337777773333333}
    NumGlyphs = 2
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 541
    Width = 886
    ExplicitTop = 541
    ExplicitWidth = 886
  end
  object cxImage1: TcxImage [4]
    Left = 243
    Top = 6
    Anchors = [akLeft, akTop, akRight, akBottom]
    Properties.GraphicClassName = 'TJPEGImage'
    Properties.Stretch = True
    TabOrder = 1
    Height = 491
    Width = 626
  end
  object mcmThumbView1: TmcmThumbView [5]
    Left = 8
    Top = 6
    Width = 233
    Height = 491
    Hint = 'Available pictures to view...'
    HorzScrollBar.Smooth = True
    VertScrollBar.ButtonSize = 5
    VertScrollBar.Color = clBtnFace
    VertScrollBar.ParentColor = False
    VertScrollBar.Smooth = True
    VertScrollBar.Size = 15
    VertScrollBar.Style = ssHotTrack
    VertScrollBar.ThumbSize = 100
    Anchors = [akLeft, akTop, akBottom]
    AutoScroll = False
    Color = clCream
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    TabStop = True
    EnableDirMonitor = True
    ExternalDragDrop = True
    ThumbBorder = 8
    ThumbBorderFlat = True
    ThumbBorderStyle = BS_SINGLE
    ThumbSpace = 10
    OnLoadImage = mcmThumbView1LoadImage
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 178
    Top = 12
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 244
    Top = 12
  end
  inherited tmrCheckUpdate: TTimer
    Left = 82
    Top = 12
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 348
    Top = 10
    object dxComponentPrinter1Link1: TcxImageReportLink
      Active = True
      Component = cxImage1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 3335
      PrinterPage.Margins.Left = 2291
      PrinterPage.Margins.Right = 1969
      PrinterPage.Margins.Top = 3480
      PrinterPage.PageFooter.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageFooter.Font.Color = clBlack
      PrinterPage.PageFooter.Font.Height = -16
      PrinterPage.PageFooter.Font.Name = 'Tahoma'
      PrinterPage.PageFooter.Font.Style = []
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'PixPrint'
      ReportDocument.CreationDate = 39689.397579027780000000
      Center = True
      Stretch = True
      BuiltInReportLink = True
    end
  end
  object PopPrintBtnMenu: TPopupMenu
    Left = 550
    Top = 504
    object PrintDisplayedPicture1: TMenuItem
      Caption = 'Print &Displayed Picture'
      OnClick = PrintDisplayedPicture1Click
    end
    object PrintAllPictures1: TMenuItem
      Caption = 'Print &All Pictures'
      OnClick = PrintAllPictures1Click
    end
  end
end
