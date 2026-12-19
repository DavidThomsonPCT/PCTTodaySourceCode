inherited frmGetAllCoffeeCupEmails: TfrmGetAllCoffeeCupEmails
  Left = 2104
  Top = 53
  Caption = 'Title'
  ClientHeight = 607
  ClientWidth = 900
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 918
  ExplicitHeight = 648
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 588
    Width = 900
    ExplicitTop = 588
    ExplicitWidth = 900
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 346
    Top = 108
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 383
    Top = 108
  end
  inherited tmrCheckUpdate: TTimer
    Left = 310
    Top = 108
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 419
    Top = 108
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 456
    Top = 108
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45590.559822488420000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object pmPeriod: TPopupMenu
    Left = 608
    Top = 82
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
    end
  end
end
