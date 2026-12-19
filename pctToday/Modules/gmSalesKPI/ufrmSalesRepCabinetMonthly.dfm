object frmSalesRepCabinetMonthly: TfrmSalesRepCabinetMonthly
  Left = 0
  Top = 0
  Caption = 'Cabinet Performance (Monthly)'
  ClientHeight = 656
  ClientWidth = 1127
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 0
    Width = 1127
    Height = 656
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = tsDetailedPerformance
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 656
    ClientRectRight = 1127
    ClientRectTop = 26
    object tsDetailedPerformance: TcxTabSheet
      Caption = 'Detailed Performance'
      Color = clBtnShadow
      ImageIndex = 0
      ParentColor = False
      object Bevel1: TBevel
        Left = 0
        Top = 281
        Width = 1127
        Height = 11
      end
      object Bevel2: TBevel
        Left = 0
        Top = 469
        Width = 1127
        Height = 11
      end
      object Bevel3: TBevel
        Left = 0
        Top = 369
        Width = 1127
        Height = 11
      end
      object Panel1: TPanel
        Left = 0
        Top = 41
        Width = 185
        Height = 41
        Alignment = taLeftJustify
        Caption = '  Areas'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        object cxLabel1: TcxLabel
          Left = 128
          Top = 0
          Caption = 'Date'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object cxLabel2: TcxLabel
          Left = 128
          Top = 16
          Caption = 'Range'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 1
        end
      end
      object Panel2: TPanel
        Left = 185
        Top = 41
        Width = 154
        Height = 41
        Caption = '<year> Goal'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 1
      end
      object Panel3: TPanel
        Left = 0
        Top = 82
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Bids'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 2
        object cxLabel5: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel3: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel4: TPanel
        Left = 185
        Top = 82
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 3
        object lbBidGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbBidGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel5: TPanel
        Left = 0
        Top = 132
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Sales'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 4
        object cxLabel4: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel6: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel6: TPanel
        Left = 185
        Top = 132
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 5
        object lbSoldGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbSoldGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel7: TPanel
        Left = 0
        Top = 182
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Finalize'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 6
        object cxLabel9: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel10: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel8: TPanel
        Left = 185
        Top = 182
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 7
        object lbFinalizedGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbFinalizedGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel9: TPanel
        Left = 0
        Top = 232
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Shipped'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 8
        object cxLabel13: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel14: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel10: TPanel
        Left = 185
        Top = 232
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 9
        object lbShippedGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbShippedGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel12: TPanel
        Left = 339
        Top = 41
        Width = 394
        Height = 41
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 10
        object cxLabel12: TcxLabel
          Left = 43
          Top = 12
          AutoSize = False
          Caption = 'Actual'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 77
        end
        object cxLabel15: TcxLabel
          Left = 193
          Top = 12
          AutoSize = False
          Caption = 'Difference'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 227
        end
        object cxLabel16: TcxLabel
          Left = 327
          Top = 0
          AutoSize = False
          Caption = '% of Goal'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          Properties.WordWrap = True
          TabOrder = 2
          Height = 31
          Width = 50
          AnchorX = 352
        end
      end
      object Panel13: TPanel
        Left = 339
        Top = 82
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 11
        object lbBidActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbBidYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel14: TPanel
        Left = 492
        Top = 82
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 12
        object lbBidDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbBidDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel15: TPanel
        Left = 647
        Top = 82
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 13
        object lbBidPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbBidPercGoalYTD: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel16: TPanel
        Left = 339
        Top = 132
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 14
        object lbSoldActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbSoldYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel17: TPanel
        Left = 339
        Top = 182
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 15
        object lbFinalizedActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbFinalizedYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel18: TPanel
        Left = 339
        Top = 232
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 16
        object lbShippedActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbShippedYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel19: TPanel
        Left = 492
        Top = 132
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 17
        object lbSoldDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbSoldDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel20: TPanel
        Left = 492
        Top = 182
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 18
        object lbFinalizedDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbFinalizedDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel21: TPanel
        Left = 492
        Top = 232
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 19
        object lbShippedDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbShippedDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel22: TPanel
        Left = 647
        Top = 132
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 20
        object lbSoldPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbSoldPercGoalYTD: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel23: TPanel
        Left = 647
        Top = 182
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 21
        object lbFinalizedPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbFinalizedPercGoalYTD: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel24: TPanel
        Left = 647
        Top = 232
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 22
        object lbShippedPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbShippedPercGoalYTD: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel11: TPanel
        Left = 0
        Top = 0
        Width = 1127
        Height = 41
        Align = alTop
        Color = 14732472
        ParentBackground = False
        TabOrder = 23
        object lbRepName: TcxLabel
          Left = 19
          Top = 5
          Caption = 'Sales Rep Name'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object cxLabel7: TcxLabel
          Left = 320
          Top = 8
          Caption = 'Work Days'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 1
        end
        object lbWorkDays: TcxLabel
          Left = 420
          Top = 8
          Caption = '0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 2
        end
        object cxLabel8: TcxLabel
          Left = 507
          Top = 8
          Caption = 'Current Days'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 3
        end
        object lbCurrentDays: TcxLabel
          Left = 615
          Top = 8
          Caption = '0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 4
        end
        object cxLabel11: TcxLabel
          Left = 820
          Top = 8
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 5
        end
        object lbReportDate: TcxLabel
          Left = 909
          Top = 8
          Caption = 'mm/dd/yy'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 6
        end
        object lbWorkCurrent: TcxLabel
          Left = 677
          Top = 8
          Caption = '00%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 7
        end
      end
      object Panel25: TPanel
        Left = 733
        Top = 41
        Width = 394
        Height = 41
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 24
        object lbLastYear: TcxLabel
          Left = 43
          Top = 12
          AutoSize = False
          Caption = '2025'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 77
        end
        object cxLabel18: TcxLabel
          Left = 193
          Top = 12
          AutoSize = False
          Caption = 'Difference'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 227
        end
        object cxLabel19: TcxLabel
          Left = 345
          Top = 12
          AutoSize = False
          Caption = '%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Height = 19
          Width = 14
          AnchorX = 352
        end
      end
      object Panel26: TPanel
        Left = 733
        Top = 82
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 25
        object lbBidActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbBidYTDLY: TcxLabel
          Left = 21
          Top = 25
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel27: TPanel
        Left = 733
        Top = 132
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 26
        object lbSoldActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbSoldYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel28: TPanel
        Left = 733
        Top = 182
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 27
        object lbFinalizedActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbFinalizedYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel29: TPanel
        Left = 733
        Top = 232
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 28
        object lbShippedActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbShippedYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel30: TPanel
        Left = 886
        Top = 182
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 29
        object lbFinalizedDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbFinalizedDiffYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel31: TPanel
        Left = 886
        Top = 232
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 30
        object lbShippedDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbShippedDiffYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel32: TPanel
        Left = 886
        Top = 132
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 31
        object lbSoldDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbSoldDiffYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel33: TPanel
        Left = 886
        Top = 82
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 32
        object lbBidDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbBidDiffYTDLY: TcxLabel
          Left = 21
          Top = 25
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel34: TPanel
        Left = 1041
        Top = 82
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 33
        object lbBidPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbBidPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel35: TPanel
        Left = 1041
        Top = 132
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 34
        object lbSoldPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbSoldPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel36: TPanel
        Left = 1041
        Top = 182
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 35
        object lbFinalizedPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbFinalizedPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel37: TPanel
        Left = 1041
        Top = 232
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 36
        object lbShippedPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbShippedPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel38: TPanel
        Left = 0
        Top = 290
        Width = 185
        Height = 24
        Alignment = taLeftJustify
        Caption = '  Active Bids'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 37
        object cxLabel20: TcxLabel
          Left = 88
          Top = 3
          AutoSize = False
          Caption = 'Start of <year>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 20
          Width = 91
          AnchorX = 134
        end
      end
      object Panel39: TPanel
        Left = 0
        Top = 314
        Width = 185
        Height = 24
        Alignment = taLeftJustify
        Caption = '  Active Sales'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 38
        object cxLabel17: TcxLabel
          Left = 88
          Top = 3
          AutoSize = False
          Caption = 'Start of <year>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 20
          Width = 91
          AnchorX = 134
        end
      end
      object Panel40: TPanel
        Left = 0
        Top = 338
        Width = 185
        Height = 24
        Alignment = taLeftJustify
        Caption = '  Ready Ship'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 39
        object cxLabel21: TcxLabel
          Left = 88
          Top = 3
          AutoSize = False
          Caption = 'Start of <year>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 20
          Width = 91
          AnchorX = 134
        end
      end
      object Panel41: TPanel
        Left = 185
        Top = 290
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 40
        object lbActiveBidsGoal: TcxLabel
          Left = 21
          Top = 2
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel42: TPanel
        Left = 185
        Top = 314
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 41
        object lbActiveSalesGoal: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel43: TPanel
        Left = 185
        Top = 338
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 42
        object lbReadyShipGoal: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel44: TPanel
        Left = 339
        Top = 290
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 43
        object lbActiveBidsActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel45: TPanel
        Left = 339
        Top = 314
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 44
        object lbActiveSalesActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel46: TPanel
        Left = 339
        Top = 338
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 45
        object lbReadyShipActual: TcxLabel
          Left = 21
          Top = 2
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel47: TPanel
        Left = 492
        Top = 290
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 46
        object lbActiveBidsDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel48: TPanel
        Left = 492
        Top = 314
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 47
        object lbActiveSalesDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel49: TPanel
        Left = 492
        Top = 338
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 48
        object lbReadyShipDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel50: TPanel
        Left = 647
        Top = 290
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 49
        object lbActiveBidsPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel51: TPanel
        Left = 647
        Top = 314
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 50
        object lbActiveSalesPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel52: TPanel
        Left = 647
        Top = 338
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 51
        object lbReadyShipPercGoal: TcxLabel
          Left = 11
          Top = 4
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel53: TPanel
        Left = 733
        Top = 290
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 52
        object lbActiveBidsActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel54: TPanel
        Left = 733
        Top = 314
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 53
        object lbActiveSalesActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel55: TPanel
        Left = 733
        Top = 338
        Width = 154
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 54
        object lbReadyShipActualLY: TcxLabel
          Left = 21
          Top = 2
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel56: TPanel
        Left = 886
        Top = 338
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 55
        object lbReadyShipDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel57: TPanel
        Left = 886
        Top = 314
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 56
        object lbActiveSalesDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel58: TPanel
        Left = 886
        Top = 290
        Width = 156
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 57
        object lbActiveBidsDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel59: TPanel
        Left = 1041
        Top = 290
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 58
        object lbActiveBidsPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel60: TPanel
        Left = 1041
        Top = 314
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 59
        object lbActiveSalesPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel61: TPanel
        Left = 1041
        Top = 338
        Width = 86
        Height = 24
        Color = clWhite
        ParentBackground = False
        TabOrder = 60
        object lbReadyShipPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel62: TPanel
        Left = 0
        Top = 370
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Close Ratio'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 61
        object cxLabel22: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel23: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel63: TPanel
        Left = 0
        Top = 420
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Lost Bids'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 62
        object cxLabel24: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel25: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel64: TPanel
        Left = 185
        Top = 370
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 63
        object lbCloseRatioGoal: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbCloseRatioGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel65: TPanel
        Left = 339
        Top = 420
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 64
        object lbLostBids: TcxLabel
          Left = 21
          Top = 1
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbLostBidsYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel66: TPanel
        Left = 185
        Top = 420
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 65
        object lbLostBidsGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbLostBidsGoalMonthYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel67: TPanel
        Left = 339
        Top = 370
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 66
        object lbCloseRatioPerc: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbCloseRatioPercYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel68: TPanel
        Left = 492
        Top = 370
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 67
        object lbCloseRatioDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbCloseRatioYTDDiff: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel69: TPanel
        Left = 492
        Top = 420
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 68
        object lbLostBidsDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbLostBidsYTDDiff: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel71: TPanel
        Left = 647
        Top = 420
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 69
        object lbLostBidsPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbLostBidsPercGoalYTD: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel72: TPanel
        Left = 733
        Top = 370
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 70
        object lbCloseRatioPercLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbCloseRatioPercYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel73: TPanel
        Left = 886
        Top = 370
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 71
        object lbCloseRatioDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbCloseRatioYTDDiffLY: TcxLabel
          Left = 21
          Top = 28
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel74: TPanel
        Left = 1041
        Top = 370
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 72
        object lbCloseRatioPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbCloseRatioPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel75: TPanel
        Left = 733
        Top = 420
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 73
        object lbLostBidsLY: TcxLabel
          Left = 21
          Top = 1
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbLostBidsYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel76: TPanel
        Left = 886
        Top = 420
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 74
        object lbLostBidsDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbLostBidsYTDDiffLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel77: TPanel
        Left = 1041
        Top = 420
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 75
        object lbLostBidsPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = 'N/A'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbLostBidsPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 26
          AutoSize = False
          Caption = 'N/A'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel78: TPanel
        Left = 0
        Top = 480
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Margin'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 76
        object cxLabel26: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel27: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel79: TPanel
        Left = 0
        Top = 530
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Rework %'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 77
        object cxLabel28: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel29: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel80: TPanel
        Left = 0
        Top = 580
        Width = 185
        Height = 50
        Alignment = taLeftJustify
        Caption = '  Rework Cost'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 78
        object cxLabel30: TcxLabel
          Left = 112
          Top = 3
          AutoSize = False
          Caption = '<month>'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 67
          AnchorX = 146
        end
        object cxLabel31: TcxLabel
          Left = 112
          Top = 24
          AutoSize = False
          Caption = 'YTD'
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 67
          AnchorX = 146
        end
      end
      object Panel81: TPanel
        Left = 185
        Top = 480
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 79
        object lbMarginGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbMarginGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel82: TPanel
        Left = 339
        Top = 480
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 80
        object lbMarginActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbMarginYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel83: TPanel
        Left = 492
        Top = 480
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 81
        object lbMarginDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbMarginDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel84: TPanel
        Left = 647
        Top = 480
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 82
        object lbMarginPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbMarginPercGoalYTD: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel85: TPanel
        Left = 733
        Top = 480
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 83
        object lbMarginActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbMarginYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel86: TPanel
        Left = 886
        Top = 480
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 84
        object lbMarginDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbMarginDiffYTDLY: TcxLabel
          Left = 21
          Top = 28
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel87: TPanel
        Left = 1041
        Top = 480
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 85
        object lbMarginPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbMarginPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel88: TPanel
        Left = 185
        Top = 530
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 86
        object lbReworkPGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkPGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel89: TPanel
        Left = 339
        Top = 530
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 87
        object lbReworkPActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkPYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel90: TPanel
        Left = 492
        Top = 530
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 88
        object lbReworkPDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkPDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel91: TPanel
        Left = 647
        Top = 530
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 89
        object lbReworkPPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbReworkPPercGoalYTD: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel92: TPanel
        Left = 733
        Top = 530
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 90
        object lbReworkPActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkPYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel93: TPanel
        Left = 886
        Top = 530
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 91
        object lbReworkPDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkPDiffYTDLY: TcxLabel
          Left = 21
          Top = 28
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel94: TPanel
        Left = 1041
        Top = 530
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 92
        object lbReworkPPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbReworkPPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel95: TPanel
        Left = 185
        Top = 580
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 93
        object lbReworkCGoalMonth: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkCGoalYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel96: TPanel
        Left = 339
        Top = 580
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 94
        object lbReworkCActual: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkCYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel97: TPanel
        Left = 492
        Top = 580
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 95
        object lbReworkCDiff: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkCDiffYTD: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel98: TPanel
        Left = 647
        Top = 580
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 96
        object lbReworkCPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = 'N/A'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbReworkCPercGoalYTD: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = 'N/A'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel99: TPanel
        Left = 733
        Top = 580
        Width = 154
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 97
        object lbReworkCActualLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkCYTDLY: TcxLabel
          Left = 21
          Top = 26
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel100: TPanel
        Left = 886
        Top = 580
        Width = 156
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 98
        object lbReworkCDiffLY: TcxLabel
          Left = 21
          Top = 3
          AutoSize = False
          Caption = '$0'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 110
          AnchorX = 76
        end
        object lbReworkCDiffYTDLY: TcxLabel
          Left = 21
          Top = 28
          AutoSize = False
          Caption = '$0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 110
          AnchorX = 76
        end
      end
      object Panel101: TPanel
        Left = 1041
        Top = 580
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 99
        object lbReworkCPercGoalLY: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = 'N/A'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbReworkCPercGoalYTDLY: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = 'N/A'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
      object Panel70: TPanel
        Left = 647
        Top = 370
        Width = 86
        Height = 50
        Color = clWhite
        ParentBackground = False
        TabOrder = 100
        object lbCloseRatioPercGoal: TcxLabel
          Left = 11
          Top = 3
          AutoSize = False
          Caption = '0%'
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Height = 19
          Width = 65
          AnchorX = 44
        end
        object lbCloseRatioPercGoalYTD: TcxLabel
          Left = 11
          Top = 25
          AutoSize = False
          Caption = '0%'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Height = 19
          Width = 65
          AnchorX = 44
        end
      end
    end
    object tsSummaryPerformance: TcxTabSheet
      Caption = 'Summary Performance'
      ImageIndex = 1
      object Panel102: TPanel
        Left = 0
        Top = 0
        Width = 1127
        Height = 41
        Align = alTop
        Color = clWhite
        ParentBackground = False
        TabOrder = 0
        object lbRepName2: TcxLabel
          Left = 19
          Top = 5
          Caption = 'Sales Rep Name'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 0
        end
        object lbGoal: TcxLabel
          Left = 999
          Top = 13
          Caption = '3.0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 1
        end
        object cxLabel32: TcxLabel
          Left = 971
          Top = 13
          Caption = 'Goal'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 1000
        end
        object lbMonthly: TcxLabel
          Left = 427
          Top = 5
          Caption = 'Monthly Goals vs Actual'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 3
        end
        object lbCumulative: TcxLabel
          Left = 426
          Top = 5
          Caption = 'YTD Goals vs Actual'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          TabOrder = 4
          Visible = False
        end
        object btnMonthlyCumulative: TcxButton
          Left = 800
          Top = 8
          Width = 107
          Height = 25
          Caption = 'Show Cumulative'
          TabOrder = 5
          OnClick = btnMonthlyCumulativeClick
        end
      end
      object cxPageControl2: TcxPageControl
        Left = 0
        Top = 41
        Width = 1127
        Height = 589
        Align = alClient
        TabOrder = 1
        Properties.ActivePage = tsMonthly
        Properties.CustomButtons.Buttons = <>
        ClientRectBottom = 589
        ClientRectRight = 1127
        ClientRectTop = 26
        object tsMonthly: TcxTabSheet
          Caption = 'Monthly'
          ImageIndex = 0
          object grdTab2: TcxGrid
            Left = 0
            Top = 0
            Width = 1127
            Height = 563
            Align = alClient
            TabOrder = 0
            object btvTab2: TcxGridDBBandedTableView
              OnEditing = btvTab2Editing
              DataController.DataSource = dsTab2
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.KeyFieldNames = 'EndOfMonth'
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
              OptionsBehavior.CellHints = True
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.HideSelection = True
              OptionsView.GroupByBox = False
              Styles.Header = dmSalesKPI.styBold
              Styles.BandHeader = dmSalesKPI.styBandHeader
              Bands = <
                item
                  Width = 89
                end
                item
                  Caption = 'Bids'
                  Width = 300
                end
                item
                  Caption = 'Sales'
                  Width = 300
                end
                item
                  Caption = 'Finalized'
                  Width = 350
                end>
              object btvTab2EndOfMonth: TcxGridDBBandedColumn
                Caption = 'Date'
                DataBinding.FieldName = 'EndOfMonth'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                HeaderAlignmentHorz = taCenter
                Position.BandIndex = 0
                Position.ColIndex = 0
                Position.RowIndex = 0
              end
              object btvTab2BidAmount: TcxGridDBBandedColumn
                Caption = 'Actual'
                DataBinding.FieldName = 'BidAmount'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 100
                Position.BandIndex = 1
                Position.ColIndex = 1
                Position.RowIndex = 0
              end
              object btvTab2BidGoal: TcxGridDBBandedColumn
                Caption = 'Goal'
                DataBinding.FieldName = 'BidGoal'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 100
                Position.BandIndex = 1
                Position.ColIndex = 0
                Position.RowIndex = 0
              end
              object btvTab2BidPerc: TcxGridDBBandedColumn
                Caption = '%'
                DataBinding.FieldName = 'BidPerc'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = ',0%;(,0%)'
                HeaderAlignmentHorz = taCenter
                Styles.OnGetContentStyle = btvTab2BidPercStylesGetContentStyle
                Width = 75
                OnCustomDrawHeader = btvTab2BidPercCustomDrawHeader
                Position.BandIndex = 1
                Position.ColIndex = 2
                Position.RowIndex = 0
              end
              object btvTab2SoldAmount: TcxGridDBBandedColumn
                Caption = 'Actual'
                DataBinding.FieldName = 'SoldAmount'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 100
                Position.BandIndex = 2
                Position.ColIndex = 1
                Position.RowIndex = 0
              end
              object btvTab2SoldGoal: TcxGridDBBandedColumn
                Caption = 'Goal'
                DataBinding.FieldName = 'SoldGoal'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 100
                Position.BandIndex = 2
                Position.ColIndex = 0
                Position.RowIndex = 0
              end
              object btvTab2SoldPerc: TcxGridDBBandedColumn
                Caption = '%'
                DataBinding.FieldName = 'SoldPerc'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = ',0%;(,0%)'
                HeaderAlignmentHorz = taCenter
                Styles.OnGetContentStyle = btvTab2BidPercStylesGetContentStyle
                Width = 75
                Position.BandIndex = 2
                Position.ColIndex = 2
                Position.RowIndex = 0
              end
              object btvTab2FinalizedAmount: TcxGridDBBandedColumn
                Caption = 'Actual'
                DataBinding.FieldName = 'FinalizedAmount'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 74
                Position.BandIndex = 3
                Position.ColIndex = 1
                Position.RowIndex = 0
              end
              object btvTab2FinalizedGoal: TcxGridDBBandedColumn
                Caption = 'Goal'
                DataBinding.FieldName = 'FinalizedGoal'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 74
                Position.BandIndex = 3
                Position.ColIndex = 0
                Position.RowIndex = 0
              end
              object btvTab2FinalizedMargin: TcxGridDBBandedColumn
                Caption = 'Margin'
                DataBinding.FieldName = 'FinalizedMargin'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = ',0.00;(,0.00)'
                HeaderAlignmentHorz = taCenter
                Styles.OnGetContentStyle = btvTab2FinalizedMarginStylesGetContentStyle
                Width = 64
                Position.BandIndex = 3
                Position.ColIndex = 4
                Position.RowIndex = 0
              end
              object btvTab2Column1: TcxGridDBBandedColumn
                Options.Editing = False
                Options.Filtering = False
                Options.Sorting = False
                Options.VertSizing = False
                Width = 20
                Position.BandIndex = 3
                Position.ColIndex = 3
                Position.RowIndex = 0
                IsCaptionAssigned = True
              end
              object btvTab2FinalizedPerc: TcxGridDBBandedColumn
                Caption = '%'
                DataBinding.FieldName = 'FinalPerc'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = ',0%;(,0%)'
                HeaderAlignmentHorz = taCenter
                Styles.OnGetContentStyle = btvTab2BidPercStylesGetContentStyle
                Width = 67
                Position.BandIndex = 3
                Position.ColIndex = 2
                Position.RowIndex = 0
              end
            end
            object lvTab2: TcxGridLevel
              Caption = 'Tab 2'
              GridView = btvTab2
            end
          end
        end
        object tsCumulative: TcxTabSheet
          Caption = 'Cumulative'
          ImageIndex = 1
          object grdCumulative: TcxGrid
            Left = 0
            Top = 0
            Width = 1127
            Height = 563
            Align = alClient
            TabOrder = 0
            object tvCumulative: TcxGridDBBandedTableView
              OnEditing = btvTab2Editing
              DataController.DataSource = dsTab2
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.KeyFieldNames = 'EndOfMonth'
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
              OptionsBehavior.CellHints = True
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.HideSelection = True
              OptionsView.GroupByBox = False
              Styles.Header = dmSalesKPI.styBold
              Styles.BandHeader = dmSalesKPI.styBandHeader
              Bands = <
                item
                  Width = 89
                end
                item
                  Caption = 'Bids'
                  Width = 300
                end
                item
                  Caption = 'Sales'
                  Width = 300
                end
                item
                  Caption = 'Finalized'
                  Width = 350
                end>
              object cxGridDBBandedColumn1: TcxGridDBBandedColumn
                Caption = 'Date'
                DataBinding.FieldName = 'EndOfMonth'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                HeaderAlignmentHorz = taCenter
                Position.BandIndex = 0
                Position.ColIndex = 0
                Position.RowIndex = 0
              end
              object cxGridDBBandedBidAmountCumulativeTotal: TcxGridDBBandedColumn
                Caption = 'Actual'
                DataBinding.FieldName = 'BidAmountCumulativeTotal'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 100
                Position.BandIndex = 1
                Position.ColIndex = 1
                Position.RowIndex = 0
              end
              object cxGridDBBandedBidGoalCumulativeTotal: TcxGridDBBandedColumn
                Caption = 'Goal'
                DataBinding.FieldName = 'BidGoalCumulativeTotal'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 100
                Position.BandIndex = 1
                Position.ColIndex = 0
                Position.RowIndex = 0
              end
              object cxGridDBBandedBidCumulPerc: TcxGridDBBandedColumn
                Caption = '%'
                DataBinding.FieldName = 'BidCumulPerc'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = ',0%;(,0%)'
                HeaderAlignmentHorz = taCenter
                Styles.OnGetContentStyle = btvTab2BidPercStylesGetContentStyle
                Width = 75
                OnCustomDrawHeader = btvTab2BidPercCustomDrawHeader
                Position.BandIndex = 1
                Position.ColIndex = 2
                Position.RowIndex = 0
              end
              object cxGridDBBandedSoldAmountCumulativeTotal: TcxGridDBBandedColumn
                Caption = 'Actual'
                DataBinding.FieldName = 'SoldAmountCumulativeTotal'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 100
                Position.BandIndex = 2
                Position.ColIndex = 1
                Position.RowIndex = 0
              end
              object cxGridDBBandedSoldGoalCumulativeTotal: TcxGridDBBandedColumn
                Caption = 'Goal'
                DataBinding.FieldName = 'SoldGoalCumulativeTotal'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 100
                Position.BandIndex = 2
                Position.ColIndex = 0
                Position.RowIndex = 0
              end
              object cxGridDBBandedSoldCumulPerc: TcxGridDBBandedColumn
                Caption = '%'
                DataBinding.FieldName = 'SoldCumulPerc'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = ',0%;(,0%)'
                HeaderAlignmentHorz = taCenter
                Styles.OnGetContentStyle = btvTab2BidPercStylesGetContentStyle
                Width = 75
                Position.BandIndex = 2
                Position.ColIndex = 2
                Position.RowIndex = 0
              end
              object cxGridDBBandedFinalizedAmountCumulativeTotal: TcxGridDBBandedColumn
                Caption = 'Actual'
                DataBinding.FieldName = 'FinalizedAmountCumulativeTotal'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 74
                Position.BandIndex = 3
                Position.ColIndex = 1
                Position.RowIndex = 0
              end
              object cxGridDBBandedFinalizedGoalCumulativeTotal: TcxGridDBBandedColumn
                Caption = 'Goal'
                DataBinding.FieldName = 'FinalizedGoalCumulativeTotal'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                HeaderAlignmentHorz = taCenter
                Width = 74
                Position.BandIndex = 3
                Position.ColIndex = 0
                Position.RowIndex = 0
              end
              object cxGridDBBandedColumn10: TcxGridDBBandedColumn
                Caption = 'Margin'
                DataBinding.FieldName = 'FinalizedMargin'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = ',0.00;(,0.00)'
                HeaderAlignmentHorz = taCenter
                Styles.OnGetContentStyle = btvTab2FinalizedMarginStylesGetContentStyle
                Width = 64
                Position.BandIndex = 3
                Position.ColIndex = 4
                Position.RowIndex = 0
              end
              object cxGridDBBandedColumn11: TcxGridDBBandedColumn
                Options.Editing = False
                Options.Filtering = False
                Options.Sorting = False
                Options.VertSizing = False
                Width = 20
                Position.BandIndex = 3
                Position.ColIndex = 3
                Position.RowIndex = 0
                IsCaptionAssigned = True
              end
              object cxGridDBBandedFinalCumulPerc: TcxGridDBBandedColumn
                Caption = '%'
                DataBinding.FieldName = 'FinalCumulPerc'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = ',0%;(,0%)'
                HeaderAlignmentHorz = taCenter
                Styles.OnGetContentStyle = btvTab2BidPercStylesGetContentStyle
                Width = 67
                Position.BandIndex = 3
                Position.ColIndex = 2
                Position.RowIndex = 0
              end
            end
            object lvCumulative: TcxGridLevel
              Caption = 'Cumulative'
              GridView = tvCumulative
            end
          end
        end
      end
    end
  end
  object qryGoals: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(25) = :SalesRep'
      ''
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      ''
      'SET @YEAR = YEAR(@DATE)'
      'SET @MONTH = MONTH(@DATE)'
      ''
      '-- Calculate start and end dates'
      'DECLARE @STARTDATE DATE = DATEFROMPARTS(@YEAR, @MONTH, 1);'
      'DECLARE @ENDDATE   DATE = EOMONTH(@STARTDATE);'
      'DECLARE @WORKDAYS INT'
      'DECLARE @CURRENTDAY INT '
      
        'DECLARE @TABLE TABLE (TheMonth INT, WorkDays INT, CurrentDays IN' +
        'T, SalesRep VARCHAR(10), Bid MONEY, Sold MONEY, Finalized MONEY,' +
        ' Shipped MONEY)'
      'DECLARE @MONTHS INT = 1'
      ''
      'WHILE @MONTHS <= @MONTH'
      'BEGIN'
      #9'SET @STARTDATE = DATEFROMPARTS(@YEAR, @MONTHS, 1);'
      #9'SET @ENDDATE   = EOMONTH(@STARTDATE);'
      ''
      #9'SELECT @WORKDAYS = COUNT(CalendarDays)'
      
        #9#9',@CURRENTDAY = CASE WHEN @MONTHS = @MONTH THEN SUM(CASE WHEN C' +
        'alendarDays <= @DATE THEN 1 END) ELSE @WORKDAYS END'
      #9'FROM Calendar'#9
      
        #9'WHERE CalendarDays BETWEEN @STARTDATE AND @ENDDATE AND PCTOffic' +
        'eSchedule = '#39'Workday'#39
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT @MONTHS AS Month'
      #9#9',@WORKDAYS AS DaysInMonth'
      #9#9',@CURRENTDAY AS CurrentDays'
      #9#9',SalesRep'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Bid '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Bid '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Bid '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Bid '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Bid '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Bid '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Bid '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Bid '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Bid '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Bid '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Bid '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Bid '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthBid'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Sold '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Sold '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Sold '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Sold '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Sold '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Sold '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Sold '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Sold '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Sold '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Sold '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Sold '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Sold '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthSold'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Finalized '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Finalized '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Finalized '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Finalized '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Finalized '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Finalized '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Finalized '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Finalized '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Finalized '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Finalized '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Finalized '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Finalized '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthFinalized'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Shipped '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Shipped '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Shipped '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Shipped '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Shipped '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Shipped '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Shipped '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Shipped '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Shipped '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Shipped '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Shipped '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Shipped '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthShipped'
      #9'FROM SalesRepsMonthlyKPI'
      
        #9'WHERE SalesRep = @SALESREP AND Year = @YEAR AND ProductLineID =' +
        ' 1'
      ''
      #9'SET @MONTHS = @MONTHS + 1'
      'END'
      ''
      '--SELECT * FROM @TABLE'
      ''
      'SELECT '#39'YTD'#39' AS Period'
      #9',NULL AS WorkDays'
      #9',NULL AS CurrentDays'
      #9',SUM(Bid) AS Bid '
      #9',SUM(Sold) AS Sold'
      #9',SUM(Finalized) AS Finalized'
      #9',SUM(Shipped) AS Shipped'
      'FROM @TABLE'
      'UNION '
      'SELECT '#39'Month'#39
      #9',WorkDays'
      #9',CurrentDays'
      #9',Bid'
      #9',Sold'
      #9',Finalized'
      #9',Shipped'
      'FROM @TABLE'
      'WHERE TheMonth = @MONTH'
      '')
    Left = 296
    Top = 184
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46131d
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = 'SG'
      end>
  end
  object qryActual: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(25) = :SalesRep'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@DATE) AS VARCHAR(2))+'#39'/01/'#39'+CAST(YE' +
        'AR(@DATE) AS CHAR(4))'
      'SET @ENDDATE = @DATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@DATE) AS CHAR(4))'
      ''
      'SELECT '#39'Bid'#39' AS Area , SUM(CTL.bidamount) AS YTD'
      
        #9',SUM(CASE WHEN CAST(CTL.bidsubmitted AS DATE) BETWEEN CAST(@STA' +
        'RTDATE AS DATE) AND CAST(@ENDDATE AS DATE) THEN CTL.bidamount EN' +
        'D) AS Amount'
      'FROM customteamlog CTL'
      #9'INNER JOIN PCJobData JD ON JD.ID = CTL.jobnum'
      
        'WHERE CAST(CTL.bidsubmitted AS DATE) BETWEEN CAST(@STARTYEAR AS ' +
        'DATE) AND CAST(@ENDDATE AS DATE)'
      #9'AND (COALESCE(JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')'
      #9'AND (JD.JobNum <> 888)'
      #9'AND (JD.Qualifying_Close_Date IS NULL)'
      #9'AND (JD.Sales_Initial = @SALESREP)'
      ''
      ''
      'UNION ALL '
      'SELECT '#39'Sold'#39' ,SUM(R.Sales_Amount) AS SoldAmountYTD'
      
        #9',SUM(CASE WHEN CAST(R.ReportDate AS DATE) BETWEEN CAST(@STARTDA' +
        'TE AS DATE) AND CAST(@ENDDATE AS DATE) THEN R.Sales_Amount END) ' +
        'AS SoldAmount'
      'FROM'
      #9'(SELECT '
      #9#9' JD.Sales_Amount'
      #9#9' ,JD.Approved_Sales AS ReportDate'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9'WHERE CAST(JD.Approved_Sales AS DATE) BETWEEN CAST(@STARTYEAR A' +
        'S DATE) AND CAST(@ENDDATE AS DATE) '
      #9#9'AND CAST(JD.Qualifying_Close_Date AS DATE) IS NULL'
      #9#9'AND JD.Sales_Initial = @SALESREP'
      ''
      #9'UNION ALL '
      ''
      #9'SELECT '
      #9#9'- JD.Sales_Amount'
      #9#9',CTL.Lost_Sales_Date'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9'WHERE CAST(CTL.Lost_Sales_Date AS DATE) BETWEEN CAST(@STARTYEAR' +
        ' AS DATE) AND CAST(@ENDDATE AS DATE) '
      #9#9'AND CAST(JD.Qualifying_Close_Date AS DATE) IS NULL'
      #9#9'AND JD.Sales_Initial = @SALESREP'
      #9') R'
      ''
      'UNION ALL '
      ''
      
        'SELECT '#39'Finalized'#39' AS Area , SUM(JD.Finalized_Sales_Amount) AS Y' +
        'TD'
      
        #9',SUM(CASE WHEN CAST(JD.Finalized_Sales AS DATE) BETWEEN CAST(@S' +
        'TARTDATE AS DATE) AND CAST(@ENDDATE AS DATE) THEN JD.Finalized_S' +
        'ales_Amount END) AS Amount'
      'FROM dbo.PCJobData AS JD'
      'WHERE JD.Sales_Initial = @SALESREP'
      #9'AND (JD.JobNum <> 888)'
      
        #9'AND CAST(JD.Finalized_Sales AS DATE) BETWEEN CAST(@STARTYEAR AS' +
        ' DATE) AND CAST(@ENDDATE AS DATE) '
      ''
      'UNION ALL'
      ''
      'SELECT '#39'Shipped'#39' AS Area , SUM(JD.Finalized_Sales_Amount) AS YTD'
      
        #9',SUM(CASE WHEN CAST(JD.Shipped AS DATE) BETWEEN CAST(@STARTDATE' +
        ' AS DATE) AND CAST(@ENDDATE AS DATE) THEN JD.Finalized_Sales_Amo' +
        'unt END) AS Amount'
      'FROM dbo.PCJobData AS JD'
      'WHERE JD.Sales_Initial = @SALESREP'
      #9'AND (JD.JobNum <> 888)'
      
        #9'AND CAST(JD.Shipped AS DATE) BETWEEN CAST(@STARTYEAR AS DATE) A' +
        'ND CAST(@ENDDATE AS DATE) ')
    Left = 296
    Top = 240
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGoalsLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(25) = :SalesRep'
      ''
      'DECLARE @YEAR INT  '
      'DECLARE @MONTH INT '
      ''
      'SET @YEAR = YEAR(@DATE)'
      'SET @MONTH = MONTH(@DATE)'
      ''
      '-- Calculate start and end dates'
      'DECLARE @STARTDATE DATE = DATEFROMPARTS(@YEAR, @MONTH, 1);'
      'DECLARE @ENDDATE   DATE = EOMONTH(@STARTDATE);'
      'DECLARE @WORKDAYS INT'
      'DECLARE @CURRENTDAY INT '
      
        'DECLARE @TABLE TABLE (TheMonth INT, WorkDays INT, CurrentDays IN' +
        'T, SalesRep VARCHAR(10), Bid MONEY, Sold MONEY, Finalized MONEY,' +
        ' Shipped MONEY)'
      'DECLARE @MONTHS INT = 1'
      ''
      'WHILE @MONTHS <= @MONTH'
      'BEGIN'
      #9'SET @STARTDATE = DATEFROMPARTS(@YEAR, @MONTHS, 1);'
      #9'SET @ENDDATE   = EOMONTH(@STARTDATE);'
      ''
      #9'SELECT @WORKDAYS = COUNT(CalendarDays)'
      
        #9#9',@CURRENTDAY = CASE WHEN @MONTHS = @MONTH THEN SUM(CASE WHEN C' +
        'alendarDays <= @DATE THEN 1 END) ELSE @WORKDAYS END'
      #9'FROM Calendar'#9
      
        #9'WHERE CalendarDays BETWEEN @STARTDATE AND @ENDDATE AND PCTOffic' +
        'eSchedule = '#39'Workday'#39
      ''
      #9'INSERT INTO @TABLE '
      #9'SELECT @MONTHS AS Month'
      #9#9',@WORKDAYS AS DaysInMonth'
      #9#9',@CURRENTDAY AS CurrentDays'
      #9#9',SalesRep'
      #9#9',(CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Bid '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Bid '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Bid '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Bid '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Bid '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Bid '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Bid '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Bid '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Bid '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Bid '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Bid '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Bid '
      #9#9'END * @CURRENTDAY) / @WORKDAYS AS MonthBid'
      #9#9',CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Sold '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Sold '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Sold '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Sold '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Sold '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Sold '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Sold '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Sold '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Sold '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Sold '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Sold '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Sold '
      #9#9'END AS MonthSold'
      #9#9',CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Finalized '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Finalized '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Finalized '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Finalized '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Finalized '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Finalized '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Finalized '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Finalized '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Finalized '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Finalized '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Finalized '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Finalized '
      #9#9'END AS MonthFinalized'
      #9#9',CASE '
      #9#9#9'WHEN @MONTHS = 1 THEN M1Shipped '
      #9#9#9'WHEN @MONTHS = 2 THEN M2Shipped '
      #9#9#9'WHEN @MONTHS = 3 THEN M3Shipped '
      #9#9#9'WHEN @MONTHS = 4 THEN M4Shipped '
      #9#9#9'WHEN @MONTHS = 5 THEN M5Shipped '
      #9#9#9'WHEN @MONTHS = 6 THEN M6Shipped '
      #9#9#9'WHEN @MONTHS = 7 THEN M7Shipped '
      #9#9#9'WHEN @MONTHS = 8 THEN M8Shipped '
      #9#9#9'WHEN @MONTHS = 9 THEN M9Shipped '
      #9#9#9'WHEN @MONTHS = 10 THEN M10Shipped '
      #9#9#9'WHEN @MONTHS = 11 THEN M11Shipped '
      #9#9#9'WHEN @MONTHS = 12 THEN M12Shipped '
      #9#9'END AS MonthShipped'
      #9'FROM SalesRepsMonthlyKPI'
      
        #9'WHERE SalesRep = @SALESREP AND Year = @YEAR AND ProductLineID =' +
        ' 1'
      ''
      #9'SET @MONTHS = @MONTHS + 1'
      'END'
      ''
      '--SELECT * FROM @TABLE'
      ''
      'SELECT '#39'YTD'#39' AS Period'
      #9',NULL AS WorkDays'
      #9',NULL AS CurrentDays'
      #9',SUM(Bid) AS Bid '
      #9',SUM(Sold) AS Sold'
      #9',SUM(Finalized) AS Finalized'
      #9',SUM(Shipped) AS Shipped'
      'FROM @TABLE'
      'UNION '
      'SELECT '#39'Month'#39
      #9',WorkDays'
      #9',CurrentDays'
      #9',Bid'
      #9',Sold'
      #9',Finalized'
      #9',Shipped'
      'FROM @TABLE'
      'WHERE TheMonth = @MONTH'
      '')
    Left = 400
    Top = 184
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46131d
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = 'SG'
      end>
  end
  object qryActualLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(25) = :SalesRep'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@DATE) AS VARCHAR(2))+'#39'/01/'#39'+CAST(YE' +
        'AR(@DATE) AS CHAR(4))'
      'SET @ENDDATE = @DATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@DATE) AS CHAR(4))'
      ''
      'SELECT '#39'Bid'#39' AS Area , SUM(CTL.bidamount) AS YTD'
      
        #9',SUM(CASE WHEN CTL.bidsubmitted BETWEEN @STARTDATE AND @ENDDATE' +
        ' THEN CTL.bidamount END) AS Amount'
      'FROM customteamlog CTL'
      #9'INNER JOIN PCJobData JD ON JD.ID = CTL.jobnum'
      'WHERE CTL.bidsubmitted BETWEEN @STARTYEAR AND @ENDDATE'
      #9'AND (COALESCE(JD.Sales_Initial, N'#39#39') NOT LIKE '#39'IT'#39')'
      #9'AND (JD.JobNum <> 888)'
      #9'AND (JD.Qualifying_Close_Date IS NULL)'
      #9'AND (JD.Sales_Initial = @SALESREP)'
      ''
      'UNION ALL '
      'SELECT '#39'Sold'#39' ,SUM(R.Sales_Amount) AS SoldAmountYTD'
      
        #9',SUM(CASE WHEN R.ReportDate BETWEEN @STARTDATE AND @ENDDATE THE' +
        'N R.Sales_Amount END) AS SoldAmount'
      'FROM'
      #9'(SELECT '
      #9#9' JD.Sales_Amount'
      #9#9' ,JD.Approved_Sales AS ReportDate'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9'WHERE CONVERT(VARCHAR(10),JD.Approved_Sales,120) BETWEEN CONVER' +
        'T(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,1' +
        '20) '
      #9#9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NULL'
      #9#9'AND JD.Sales_Initial = @SALESREP'
      ''
      #9'UNION ALL '
      ''
      #9'SELECT '
      #9#9'- JD.Sales_Amount'
      #9#9',CTL.Lost_Sales_Date'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9'WHERE CONVERT(VARCHAR(10),CTL.Lost_Sales_Date,120) BETWEEN CONV' +
        'ERT(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE' +
        ',120) '
      #9#9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NULL'
      #9#9'AND JD.Sales_Initial = @SALESREP'
      #9') R'
      ''
      'UNION ALL '
      ''
      
        'SELECT '#39'Finalized'#39' AS Area , SUM(JD.Finalized_Sales_Amount) AS Y' +
        'TD'
      
        #9',SUM(CASE WHEN JD.Finalized_Sales BETWEEN @STARTDATE AND @ENDDA' +
        'TE THEN JD.Finalized_Sales_Amount END) AS Amount'
      'FROM dbo.PCJobData AS JD'
      'WHERE JD.Sales_Initial = @SALESREP'
      #9'AND (JD.JobNum <> 888)'
      
        #9'AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) BETWEEN CONVERT' +
        '(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,12' +
        '0) '
      ''
      'UNION ALL'
      ''
      'SELECT '#39'Shipped'#39' AS Area , SUM(JD.Finalized_Sales_Amount) AS YTD'
      
        #9',SUM(CASE WHEN JD.Shipped BETWEEN @STARTDATE AND @ENDDATE THEN ' +
        'JD.Finalized_Sales_Amount END) AS Amount'
      'FROM dbo.PCJobData AS JD'
      'WHERE JD.Sales_Initial = @SALESREP'
      #9'AND (JD.JobNum <> 888)'
      
        #9'AND CONVERT(VARCHAR(10),JD.Shipped,120) BETWEEN CONVERT(VARCHAR' +
        '(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,120) ')
    Left = 400
    Top = 240
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryActive: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(20) = :SalesRep'
      ''
      'DECLARE @TOMORROW DATETIME'
      ''
      'SET @TOMORROW = DATEADD(dd, 1, @REPORTDATE)'
      ''
      'SELECT'
      #9#39'ActiveBids'#39' AS ReportStage'
      #9',SUM(CTL.bidamount) AS ActiveAmount'
      
        #9',(SELECT ActiveBids FROM SalesRepsMonthlyKPI WHERE SalesRep = @' +
        'SALESREP AND ProductLineID = 1 AND [Year] = YEAR(@REPORTDATE)) A' +
        'S ActiveGoal'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_Initial = @SALESREP'
      
        #9'AND (CONVERT(VARCHAR(10),bidsubmitted,120) <= CONVERT(VARCHAR(1' +
        '0),@REPORTDATE,120) AND bidsubmitted IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Approved_Sales,120) > CONVERT(VARCHAR(' +
        '10),@REPORTDATE,120) OR Approved_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARCHAR' +
        '(10),@REPORTDATE,120)  OR Finalized_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),bidresultdate,120) >= CONVERT(VARCHAR(' +
        '10),@TOMORROW,120) OR bidresultdate IS NULL)'
      'UNION ALL'
      ''
      'SELECT'
      #9#39'ActiveSales'#39' AS ReportStage'
      #9',SUM(JD.Sales_Amount) AS ActiveSoldAmount'
      
        #9',(SELECT ActiveSales FROM SalesRepsMonthlyKPI WHERE SalesRep = ' +
        '@SALESREP AND ProductLineID = 1  AND [Year] = YEAR(@REPORTDATE))' +
        ' AS ActiveGoal'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_Initial = @SALESREP   '
      
        '    AND (CONVERT(VARCHAR(10),Approved_Sales,120) <= CONVERT(VARC' +
        'HAR(10),@REPORTDATE,120) AND Approved_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARC' +
        'HAR(10),@REPORTDATE,120) OR Finalized_Sales IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@REPORTDATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@REPORTDATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9#39'ReadyShip'#39' AS ReportStage'
      #9',SUM(Finalized_Sales_Amount) AS ReadyShipAmount'
      
        #9',(SELECT ReadyShip FROM SalesRepsMonthlyKPI WHERE SalesRep = @S' +
        'ALESREP AND ProductLineID = 1  AND [Year] = YEAR(@REPORTDATE)) A' +
        'S ActiveGoal'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_Initial = @SALESREP     '
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) <= CONVERT(VAR' +
        'CHAR(10),@REPORTDATE,120) AND Finalized_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Shipped,120) > CONVERT(VARCHAR(10),' +
        '@REPORTDATE,120) OR Shipped IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@REPORTDATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@REPORTDATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)')
    Left = 296
    Top = 298
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryActiveLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(20) = :SalesRep'
      ''
      'DECLARE @TOMORROW DATETIME'
      ''
      'SET @TOMORROW = DATEADD(dd, 1, @REPORTDATE)'
      ''
      'SELECT'
      #9#39'ActiveBids'#39' AS ReportStage'
      #9',SUM(CTL.bidamount) AS ActiveAmount'
      
        #9',(SELECT ActiveBids FROM SalesRepsMonthlyKPI WHERE SalesRep = @' +
        'SALESREP AND ProductLineID = 1 AND [Year] = YEAR(@REPORTDATE) AN' +
        'D ProductLineID = 1) AS ActiveGoal'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_Initial = @SALESREP'
      
        #9'AND (CONVERT(VARCHAR(10),bidsubmitted,120) <= CONVERT(VARCHAR(1' +
        '0),@REPORTDATE,120) AND bidsubmitted IS NOT NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Approved_Sales,120) > CONVERT(VARCHAR(' +
        '10),@REPORTDATE,120) OR Approved_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARCHAR' +
        '(10),@REPORTDATE,120)  OR Finalized_Sales IS NULL)'
      
        #9'AND (CONVERT(VARCHAR(10),bidresultdate,120) >= CONVERT(VARCHAR(' +
        '10),@TOMORROW,120) OR bidresultdate IS NULL)'
      'UNION ALL'
      ''
      'SELECT'
      #9#39'ActiveSales'#39' AS ReportStage'
      #9',SUM(JD.Sales_Amount) AS ActiveSoldAmount'
      
        #9',(SELECT ActiveSales FROM SalesRepsMonthlyKPI WHERE SalesRep = ' +
        '@SALESREP AND ProductLineID = 1 AND [Year] = YEAR(@REPORTDATE) A' +
        'ND ProductLineID = 1) AS ActiveGoal'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_Initial = @SALESREP   '
      
        '    AND (CONVERT(VARCHAR(10),Approved_Sales,120) <= CONVERT(VARC' +
        'HAR(10),@REPORTDATE,120) AND Approved_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) > CONVERT(VARC' +
        'HAR(10),@REPORTDATE,120) OR Finalized_Sales IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@REPORTDATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@REPORTDATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)'
      ''
      'UNION ALL'
      ''
      'SELECT'
      #9#39'ReadyShip'#39' AS ReportStage'
      #9',SUM(Finalized_Sales_Amount) AS ReadyShipAmount'
      
        #9',(SELECT ReadyShip FROM SalesRepsMonthlyKPI WHERE SalesRep = @S' +
        'ALESREP AND ProductLineID = 1 AND [Year] = YEAR(@REPORTDATE) AND' +
        ' ProductLineID = 1) AS ActiveGoal'
      'FROM PCJobData JD'
      #9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Sales_Initial = @SALESREP     '
      
        '    AND (CONVERT(VARCHAR(10),Finalized_Sales,120) <= CONVERT(VAR' +
        'CHAR(10),@REPORTDATE,120) AND Finalized_Sales IS NOT NULL)'
      
        '    AND (CONVERT(VARCHAR(10),Shipped,120) > CONVERT(VARCHAR(10),' +
        '@REPORTDATE,120) OR Shipped IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),Lost_Sales_Date,120) <= CONVER' +
        'T(VARCHAR(10),@REPORTDATE,120)) OR Lost_Sales_Date IS NULL)'
      
        '    AND ((NOT CONVERT(VARCHAR(10),BidResultDate,120) <= CONVERT(' +
        'VARCHAR(10),@REPORTDATE,120)) OR BidResultDate IS NULL)'
      '    AND (Qualifying_Close_Date IS NULL)')
    Left = 400
    Top = 298
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryLostBids: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(20) = :SalesRep'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT '
      #9' SUM(CTL.bidamount) AS YTD'
      
        #9' ,SUM(CASE WHEN CTL.bidresultdate BETWEEN @STARTDATE AND @ENDDA' +
        'TE THEN CTL.bidamount END) AS Amount'
      
        '   '#9' ,(SELECT CloseRatioGoal FROM SalesRepsMonthlyKPI WHERE [Yea' +
        'r] = YEAR(@REPORTDATE) AND SalesRep = @SALESREP AND ProductLineI' +
        'D = 1) AS CloseRatioGoal'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      'WHERE JD.Sales_Initial = @SALESREP'
      
        #9'AND CONVERT(VARCHAR(10),CTL.bidresultdate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')')
    Left = 296
    Top = 354
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryLostBidsLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(20) = :SalesRep'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT '
      #9' SUM(CTL.bidamount) AS YTD'
      
        #9' ,SUM(CASE WHEN CTL.bidresultdate BETWEEN @STARTDATE AND @ENDDA' +
        'TE THEN CTL.bidamount END) AS Amount'
      
        #9' ,(SELECT CloseRatioGoal FROM SalesRepsMonthlyKPI WHERE [Year] ' +
        '= YEAR(@REPORTDATE) AND SalesRep = @SALESREP AND ProductLineID =' +
        ' 1) AS CloseRatioGoal'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      'WHERE JD.Sales_Initial = @SALESREP'
      
        #9'AND CONVERT(VARCHAR(10),CTL.bidresultdate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')')
    Left = 400
    Top = 362
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryMargin: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(20) = :SalesRep'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      ''
      'SELECT SUM(JC.CabinetCost)/SUM(JC.ComputerCost) AS YTD'
      
        #9' ,SUM(CASE WHEN JD.Finalized_Sales BETWEEN @STARTDATE AND @ENDD' +
        'ATE THEN JC.CabinetCost END) /'
      
        #9#9' SUM(CASE WHEN JD.Finalized_Sales BETWEEN @STARTDATE AND @ENDD' +
        'ATE THEN JC.ComputerCost END) AS Amount'
      
        #9' ,(SELECT MarginGoal FROM SalesRepsMonthlyKPI WHERE [Year] = YE' +
        'AR(@REPORTDATE) AND SalesRep = @SALESREP AND ProductLineID = 1) ' +
        'AS MarginGoal'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      'WHERE JD.Sales_Initial = @SALESREP'
      #9'AND (JD.JobNum <> 888)'
      
        #9'AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) BETWEEN CONVERT' +
        '(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,12' +
        '0) '
      ''
      '')
    Left = 296
    Top = 410
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryMarginLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(20) = :SalesRep'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      ''
      'SELECT SUM(JC.CabinetCost)/SUM(JC.ComputerCost) AS YTD'
      
        #9' ,SUM(CASE WHEN JD.Finalized_Sales BETWEEN @STARTDATE AND @ENDD' +
        'ATE THEN JC.CabinetCost END) /'
      
        #9#9' SUM(CASE WHEN JD.Finalized_Sales BETWEEN @STARTDATE AND @ENDD' +
        'ATE THEN JC.ComputerCost END) AS Amount'
      
        #9' ,(SELECT MarginGoal FROM SalesRepsMonthlyKPI WHERE [Year] = YE' +
        'AR(@REPORTDATE) AND SalesRep = @SALESREP AND ProductLineID = 1) ' +
        'AS MarginGoal'
      'FROM dbo.PCJobData AS JD'
      #9'INNER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      'WHERE JD.Sales_Initial = @SALESREP'
      #9'AND (JD.JobNum <> 888)'
      
        #9'AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) BETWEEN CONVERT' +
        '(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,12' +
        '0) '
      ''
      '')
    Left = 400
    Top = 418
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryReworkP: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(20) = :SalesRep'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT SUM(CE.ErrorCost) AS YTD'
      
        #9' ,SUM(CASE WHEN CE.ErrorEntryCompleteDate BETWEEN @STARTDATE AN' +
        'D @ENDDATE THEN CE.ErrorCost END) AS Amount'
      
        #9' ,(SELECT ReworkGoal FROM SalesRepsMonthlyKPI WHERE [Year] = YE' +
        'AR(@REPORTDATE) AND SalesRep = @SALESREP AND ProductLineID = 1) ' +
        'AS ReworkGoal'
      'FROM dbo.CompanyErrors AS CE'
      #9'INNER JOIN dbo.PCJobData AS JD ON CE.pcJobDataID = JD.ID'
      'WHERE (CE.CloseDate IS NULL)'
      #9'AND (CE.DeleteDate IS NULL)'
      #9'AND JD.Sales_Initial = @SALESREP'
      
        #9'AND CONVERT(VARCHAR(10),CE.ErrorEntryCompleteDate,120) BETWEEN ' +
        'CONVERT(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@END' +
        'DATE,120)'
      #9'AND CE.MainDept = 1 AND CE.SubDept = 1 ')
    Left = 296
    Top = 474
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryReworkPLastYear: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(20) = :SalesRep'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT SUM(CE.ErrorCost) AS YTD'
      
        #9' ,SUM(CASE WHEN CE.ErrorEntryCompleteDate BETWEEN @STARTDATE AN' +
        'D @ENDDATE THEN CE.ErrorCost END) AS Amount'
      
        #9' ,(SELECT ReworkGoal FROM SalesRepsMonthlyKPI WHERE [Year] = YE' +
        'AR(@REPORTDATE) AND SalesRep = @SALESREP AND ProductLineID = 1) ' +
        'AS ReworkGoal'
      'FROM dbo.CompanyErrors AS CE'
      #9'INNER JOIN dbo.PCJobData AS JD ON CE.pcJobDataID = JD.ID'
      'WHERE (CE.CloseDate IS NULL)'
      #9'AND (CE.DeleteDate IS NULL)'
      #9'AND JD.Sales_Initial = @SALESREP'
      
        #9'AND CONVERT(VARCHAR(10),CE.ErrorEntryCompleteDate,120) BETWEEN ' +
        'CONVERT(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@END' +
        'DATE,120)'
      #9'AND CE.MainDept = 1 AND CE.SubDept = 1 '
      '')
    Left = 392
    Top = 474
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryTab2: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      'DECLARE @SALESREP VARCHAR(25) =  :SalesRep'
      ''
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDYEAR DATETIME'
      ''
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      
        'SET @ENDYEAR = @REPORTDATE --'#39'12/31/'#39'+CAST(YEAR(@REPORTDATE) AS ' +
        'CHAR(4))'
      ''
      
        'SELECT CASE WHEN CAST(C.EndOfMonth AS DATE) > CAST(GETDATE() AS ' +
        'DATE) THEN CAST(@REPORTDATE AS DATE) ELSE C.EndOfMonth END AS En' +
        'dOfMonth'
      #9',ISNULL(C.BidAmount,0) AS BidAmount'
      #9',ISNULL(C.BidGoal,0) AS BidGoal'
      
        #9',SUM(C.BidAmount) OVER (ORDER BY C.EndOfMonth ROWS BETWEEN UNBO' +
        'UNDED PRECEDING AND CURRENT ROW) AS BidAmountCumulativeTotal'
      
        #9',SUM(C.BidGoal) OVER (ORDER BY C.EndOfMonth ROWS BETWEEN UNBOUN' +
        'DED PRECEDING AND CURRENT ROW) AS BidGoalCumulativeTotal'
      
        #9',CASE WHEN C.BidGoal = 0 THEN NULL ELSE (C.BidAmount / C.BidGoa' +
        'l) * 100  END AS BidPerc'
      
        ' '#9',CASE WHEN SUM(C.BidGoal) OVER (ORDER BY C.EndOfMonth ROWS BET' +
        'WEEN UNBOUNDED PRECEDING AND CURRENT ROW) = 0 THEN NULL ELSE'
      
        #9#9'(SUM(C.BidAmount) OVER (ORDER BY C.EndOfMonth ROWS BETWEEN UNB' +
        'OUNDED PRECEDING AND CURRENT ROW) / '
      
        #9#9#9'SUM(C.BidGoal) OVER (ORDER BY C.EndOfMonth ROWS BETWEEN UNBOU' +
        'NDED PRECEDING AND CURRENT ROW)) * 100 END AS BidCumulPerc'
      ''
      #9',ISNULL(C.SoldAmount,0) AS SoldAmount'
      #9',ISNULL(C.SoldGoal,0) AS SoldGoal'
      
        #9',SUM(C.SoldAmount) OVER (ORDER BY C.EndOfMonth ROWS BETWEEN UNB' +
        'OUNDED PRECEDING AND CURRENT ROW) AS SoldAmountCumulativeTotal'
      
        #9',SUM(C.SoldGoal) OVER (ORDER BY C.EndOfMonth ROWS BETWEEN UNBOU' +
        'NDED PRECEDING AND CURRENT ROW) AS SoldGoalCumulativeTotal'
      
        #9',CASE WHEN C.SoldGoal = 0 THEN NULL ELSE (C.SoldAmount / C.Sold' +
        'Goal) * 100  END AS SoldPerc'
      
        #9',CASE WHEN SUM(C.SoldGoal) OVER (ORDER BY C.EndOfMonth ROWS BET' +
        'WEEN UNBOUNDED PRECEDING AND CURRENT ROW) = 0 THEN NULL ELSE'
      
        #9#9'(SUM(C.SoldAmount) OVER (ORDER BY C.EndOfMonth ROWS BETWEEN UN' +
        'BOUNDED PRECEDING AND CURRENT ROW) / '
      
        #9#9#9'SUM(C.SoldGoal) OVER (ORDER BY C.EndOfMonth ROWS BETWEEN UNBO' +
        'UNDED PRECEDING AND CURRENT ROW)) * 100 END AS SoldCumulPerc '
      ''
      #9',ISNULL(C.FinalizedAmount,0) AS FinalizedAmount'
      #9',ISNULL(C.FinalizedGoal,0) AS FinalizedGoal'
      
        #9',SUM(C.FinalizedAmount) OVER (ORDER BY C.EndOfMonth ROWS BETWEE' +
        'N UNBOUNDED PRECEDING AND CURRENT ROW) AS FinalizedAmountCumulat' +
        'iveTotal'
      
        #9',SUM(C.FinalizedGoal) OVER (ORDER BY C.EndOfMonth ROWS BETWEEN ' +
        'UNBOUNDED PRECEDING AND CURRENT ROW) AS FinalizedGoalCumulativeT' +
        'otal'
      
        #9',CASE WHEN C.FinalizedGoal = 0 THEN NULL ELSE (C.FinalizedAmoun' +
        't / C.FinalizedGoal) * 100  END AS FinalPerc'
      
        #9',CASE WHEN SUM(C.FinalizedGoal) OVER (ORDER BY C.EndOfMonth ROW' +
        'S BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) = 0 THEN NULL ELS' +
        'E'
      
        #9#9'(SUM(C.FinalizedAmount) OVER (ORDER BY C.EndOfMonth ROWS BETWE' +
        'EN UNBOUNDED PRECEDING AND CURRENT ROW) / '
      
        #9#9#9'SUM(C.FinalizedGoal) OVER (ORDER BY C.EndOfMonth ROWS BETWEEN' +
        ' UNBOUNDED PRECEDING AND CURRENT ROW)) * 100 END AS FinalCumulPe' +
        'rc '
      ''
      #9',C.FinalizedMargin'
      'FROM'
      #9'(SELECT S.EndOfMonth'
      #9#9',SUM(CASE WHEN Area = '#39'Bid'#39' THEN Amount END) AS BidAmount'
      #9#9',SUM(CASE WHEN Area = '#39'Sold'#39' THEN Amount END) AS SoldAmount'
      
        #9#9',SUM(CASE WHEN Area = '#39'Finalized'#39' THEN Amount END) AS Finalize' +
        'dAmount'
      #9#9',(SELECT CASE '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 1 THEN M1Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 2 THEN M2Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 3 THEN M3Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 4 THEN M4Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 5 THEN M5Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 6 THEN M6Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 7 THEN M7Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 8 THEN M8Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 9 THEN M9Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 10 THEN M10Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 11 THEN M11Bid '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 12 THEN M12Bid '
      #9#9' END'
      
        #9#9'  FROM SalesRepsMonthlyKPI WHERE SalesRep = @SALESREP AND [Yea' +
        'r] = YEAR(S.EndOfMonth) AND ProductLineID = 1) AS BidGoal'
      #9#9',(SELECT CASE '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 1 THEN M1Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 2 THEN M2Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 3 THEN M3Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 4 THEN M4Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 5 THEN M5Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 6 THEN M6Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 7 THEN M7Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 8 THEN M8Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 9 THEN M9Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 10 THEN M10Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 11 THEN M11Sold '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 12 THEN M12Sold '
      #9#9' END'
      
        #9#9'  FROM SalesRepsMonthlyKPI WHERE SalesRep = @SALESREP AND [Yea' +
        'r] = YEAR(S.EndOfMonth) AND ProductLineID = 1) AS SoldGoal'
      #9#9',(SELECT CASE '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 1 THEN M1Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 2 THEN M2Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 3 THEN M3Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 4 THEN M4Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 5 THEN M5Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 6 THEN M6Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 7 THEN M7Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 8 THEN M8Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 9 THEN M9Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 10 THEN M10Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 11 THEN M11Finalized '
      #9#9#9'WHEN MONTH(S.EndOfMonth) = 12 THEN M12Finalized '
      #9#9' END'
      
        #9#9'  FROM SalesRepsMonthlyKPI WHERE SalesRep = @SALESREP AND [Yea' +
        'r] = YEAR(S.EndOfMonth) AND ProductLineID = 1) AS FinalizedGoal'
      ''
      
        #9#9',SUM(CASE WHEN Area = '#39'Finalized'#39' THEN Margin END) AS Finalize' +
        'dMargin'
      ''
      #9'FROM'
      
        #9#9'(SELECT '#39'Bid'#39' AS Area, SUM(CTL.bidamount) AS Amount, EOMONTH(C' +
        'TL.bidsubmitted) AS EndOfMonth, SUM(JC.CabinetCost) / SUM(JC.Com' +
        'puterCost) AS Margin'
      #9#9'FROM customteamlog CTL'
      #9#9#9'INNER JOIN PCJobData JD ON JD.ID = CTL.jobnum'
      #9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9#9'WHERE CTL.bidsubmitted BETWEEN @STARTYEAR AND @ENDYEAR'
      #9#9#9'AND (JD.Sales_Initial = @SALESREP)'
      #9#9#9'AND (JD.JobNum <> 888)'
      #9#9#9'AND (JD.Qualifying_Close_Date IS NULL)'
      #9#9'GROUP BY EOMONTH(CTL.bidsubmitted) '
      ''
      #9#9'UNION ALL'
      
        #9#9'SELECT '#39'Finalized'#39' AS Area, SUM(JD.Finalized_Sales_Amount) AS ' +
        'Finalized,EOMONTH(JD.Finalized_Sales) AS EndOfMonth, SUM(JC.Cabi' +
        'netCost) / SUM(JC.ComputerCost) AS Margin '
      #9#9'FROM dbo.PCJobData AS JD'
      #9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9#9'WHERE JD.Sales_Initial = @SALESREP'
      #9#9#9'AND (JD.JobNum <> 888)'
      
        #9#9#9'AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) BETWEEN CONVE' +
        'RT(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDYEAR,' +
        '120) '
      #9#9'GROUP BY EOMONTH(JD.Finalized_Sales) '
      #9#9'UNION ALL'
      
        #9#9'SELECT '#39'Shipped'#39' AS Area,SUM(JD.Finalized_Sales_Amount) AS Shi' +
        'pped, EOMONTH(JD.Shipped) AS EndOfMonth, SUM(JC.CabinetCost) / S' +
        'UM(JC.ComputerCost) AS Margin '
      #9#9'FROM dbo.PCJobData AS JD'
      #9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalID'
      #9#9'WHERE JD.Sales_Initial = @SALESREP'
      #9#9#9'AND (JD.JobNum <> 888)'
      
        #9#9#9'AND CONVERT(VARCHAR(10),JD.Shipped,120) BETWEEN CONVERT(VARCH' +
        'AR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDYEAR,120) '
      #9#9'GROUP BY EOMONTH(JD.Shipped)'
      #9#9'UNION ALL'
      ''
      
        #9#9'SELECT '#39'Sold'#39' AS Area, SUM(R.Sales_Amount) AS Sold, EndOfMonth' +
        ', SUM(CabinetCost) / SUM(ComputerCost) AS Margin '
      #9#9'FROM'
      
        #9#9#9'(SELECT JD.Sales_Amount, EOMONTH(JD.Approved_Sales) AS EndOfM' +
        'onth, JC.CabinetCost, JC.ComputerCost'
      #9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalI' +
        'D'
      
        #9#9#9'WHERE CONVERT(VARCHAR(10),JD.Approved_Sales,120) BETWEEN CONV' +
        'ERT(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDYEAR' +
        ',120) '
      
        #9#9#9#9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NUL' +
        'L'
      #9#9#9#9'AND JD.Sales_Initial = @SALESREP'
      ''
      #9#9#9'UNION ALL '
      ''
      
        #9#9#9'SELECT - JD.Sales_Amount, EOMONTH(CTL.Lost_Sales_Date) AS End' +
        'OfMonth, JC.CabinetCost, JC.ComputerCost'
      #9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.JobCosting AS JC ON JD.ID = JC.ExternalI' +
        'D'
      
        #9#9#9'WHERE CONVERT(VARCHAR(10),CTL.Lost_Sales_Date,120) BETWEEN CO' +
        'NVERT(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDYE' +
        'AR,120) '
      
        #9#9#9#9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NUL' +
        'L'
      #9#9#9#9'AND JD.Sales_Initial = @SALESREP'
      #9#9#9') R'
      #9#9'GROUP BY R.EndOfMonth) S'
      #9'GROUP BY S.EndOfMonth) C'
      'ORDER BY C.EndOfMonth'
      ''
      '')
    Left = 776
    Top = 258
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46234d
      end
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = 'SY'
      end>
  end
  object dsTab2: TDataSource
    DataSet = qryTab2
    Left = 776
    Top = 314
  end
end
