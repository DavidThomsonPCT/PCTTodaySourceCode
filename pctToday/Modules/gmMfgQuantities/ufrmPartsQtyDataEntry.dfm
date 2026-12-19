object frmPartsQtyDataEntry: TfrmPartsQtyDataEntry
  Left = 2245
  Top = 36
  Caption = 'Parts Qty Data Entry'
  ClientHeight = 900
  ClientWidth = 1564
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1564
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 368
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Color = clLime
      DrawingStyle = dsGradient
      GradientEndColor = clBtnFace
      GradientStartColor = clBtnFace
      Images = dmPartsQtyDataEntry.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPrintTasks: TPCTPrint
        Left = 8
        Top = 0
        Hint = 'Print Tasks'
        Caption = 'Print Tasks'
        Enabled = False
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object sepPrint: TToolButton
        Left = 47
        Top = 0
        Width = 8
        ImageIndex = 0
        Style = tbsSeparator
        Visible = False
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 55
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        Enabled = False
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 94
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        Enabled = False
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdTasks
      end
      object sepBridge: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'sepBridge'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnBridge: TToolButton
        Left = 141
        Top = 0
        Caption = 'Bridge'
        ImageIndex = 40
        OnClick = btnBridgeClick
      end
      object ToolButton2: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 41
        Style = tbsSeparator
      end
      object btnPartsEstAct: TToolButton
        Left = 188
        Top = 0
        Hint = 'Estimate vs Actual Parts Qty'
        Caption = 'Est vs Act'
        ImageIndex = 36
        OnClick = btnPartsEstActClick
      end
      object ToolButton4: TToolButton
        Left = 227
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 42
        Style = tbsSeparator
      end
      object btnPostTasks: TToolButton
        Left = 235
        Top = 0
        Caption = 'Post Tasks'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPostTasksClick
      end
      object ToolButton5: TToolButton
        Left = 274
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 43
        Style = tbsSeparator
      end
      object btnCheckSum: TToolButton
        Left = 282
        Top = 0
        Caption = 'Check Sum Report'
        ImageIndex = 14
        OnClick = btnCheckSumClick
      end
      object btnPrintCheckList: TToolButton
        Left = 321
        Top = 0
        Caption = 'Print Check List'
        ImageIndex = 42
        OnClick = btnPrintCheckListClick
      end
      object ToolButton6: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 44
        Style = tbsSeparator
      end
    end
    object pnlStage: TPanel
      Left = 1057
      Top = 0
      Width = 209
      Height = 39
      ParentBackground = False
      TabOrder = 1
      DesignSize = (
        209
        39)
      object stStage: TStaticText
        Left = 3
        Top = 11
        Width = 201
        Height = 20
        Alignment = taCenter
        Anchors = [akLeft, akTop, akRight, akBottom]
        AutoSize = False
        Caption = 'Stage: Incomplete Estimate'
        Color = clGray
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 0
      end
    end
    object btnImport: TButton
      Left = 537
      Top = 4
      Width = 143
      Height = 31
      Caption = 'Import Cabinet Vision Qtys'
      TabOrder = 2
      OnClick = btnImportClick
    end
    object cbFinalPost: TcxCheckBox
      Left = 971
      Top = 12
      Caption = 'Final Post'
      ParentBackground = False
      ParentColor = False
      Style.TransparentBorder = False
      TabOrder = 3
    end
    object cbClearEstimate: TcxCheckBox
      Left = 852
      Top = 12
      Caption = 'Clear Estimate'
      ParentBackground = False
      ParentColor = False
      Style.TransparentBorder = False
      TabOrder = 4
    end
    object cbEstimate: TcxCheckBox
      Left = 712
      Top = 12
      Caption = 'Estimate Completed'
      ParentBackground = False
      ParentColor = False
      Properties.NullStyle = nssInactive
      Style.TransparentBorder = False
      TabOrder = 5
    end
    object btnPrint: TButton
      Left = 384
      Top = 5
      Width = 123
      Height = 31
      Caption = 'Print Job Task Sheets'
      TabOrder = 6
      WordWrap = True
      OnClick = btnPrintClick
    end
  end
  object pcQty: TcxPageControl
    Left = 0
    Top = 41
    Width = 1564
    Height = 859
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = tsTasks
    Properties.CustomButtons.Buttons = <>
    OnChange = pcQtyChange
    ClientRectBottom = 859
    ClientRectRight = 1564
    ClientRectTop = 24
    object tsQuantities: TcxTabSheet
      Caption = 'Quantities'
      Color = clBtnFace
      ImageIndex = 0
      ParentColor = False
      object Splitter1: TSplitter
        Left = 473
        Top = 0
        Height = 835
        ExplicitLeft = 608
        ExplicitTop = 200
        ExplicitHeight = 100
      end
      object pnlLeft: TPanel
        Left = 0
        Top = 0
        Width = 473
        Height = 835
        Align = alLeft
        TabOrder = 0
        object pcConstruction: TcxPageControl
          Left = 1
          Top = 163
          Width = 471
          Height = 671
          Align = alClient
          TabOrder = 0
          Properties.ActivePage = tsFrameless
          Properties.CustomButtons.Buttons = <>
          ClientRectBottom = 671
          ClientRectRight = 471
          ClientRectTop = 24
          object tsFrameless: TcxTabSheet
            Caption = 'Frameless'
            ImageIndex = 0
            object pnlFrameless: TJvCaptionPanel
              Left = 0
              Top = 0
              Width = 471
              Height = 647
              Align = alClient
              Buttons = []
              Caption = '(1) Euro/Frameless Quantities: '
              CaptionColor = clYellow
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clBlack
              CaptionFont.Height = -11
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              Locked = True
              OutlookLook = True
              PopupMenu = pmPrintPartsCheckList
              Resizable = False
              TabOrder = 0
              object lblTotalLF_Frameless: TLabel
                Tag = 142
                Left = 84
                Top = 42
                Width = 38
                Height = 13
                Caption = 'Total LF'
                OnDblClick = lblTotalCabsDblClick
              end
              object lblNumOfLoosePanels: TLabel
                Tag = 143
                Left = 36
                Top = 71
                Width = 86
                Height = 13
                Caption = '# of Loose Panels'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label20: TLabel
                Tag = 144
                Left = 17
                Top = 101
                Width = 106
                Height = 13
                Caption = '# of Cabinets - Yellow'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label21: TLabel
                Tag = 145
                Left = 24
                Top = 131
                Width = 99
                Height = 13
                Caption = '# of Cabinets - Gray'
                OnDblClick = lblTotalCabsDblClick
              end
              object lblTotalCabs: TLabel
                Tag = 146
                Left = 30
                Top = 161
                Width = 93
                Height = 13
                Hint = '# of Cabs Yellow + # of Cabs Grey'
                Caption = 'Total # of Cabinets'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label19: TLabel
                Tag = 147
                Left = 23
                Top = 221
                Width = 100
                Height = 13
                Caption = 'Sheet Count - Yellow'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label4: TLabel
                Tag = 148
                Left = 30
                Top = 281
                Width = 93
                Height = 13
                Caption = 'Sheet Count - Gray'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label11: TLabel
                Tag = 150
                Left = 3
                Top = 374
                Width = 120
                Height = 13
                Caption = 'Drawer Boxes - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label10: TLabel
                Tag = 151
                Left = 3
                Top = 401
                Width = 120
                Height = 13
                Caption = 'Dovetail Boxes - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label2: TLabel
                Tag = 152
                Left = 28
                Top = 431
                Width = 94
                Height = 13
                Hint = 'Drawer Boxes + Dovetail Boxes'
                Caption = 'Total Drawer Boxes'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label9: TLabel
                Tag = 154
                Left = 85
                Top = 491
                Width = 37
                Height = 13
                Caption = 'Shelves'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label1: TLabel
                Tag = 156
                Left = 61
                Top = 521
                Width = 61
                Height = 13
                Caption = 'Face Frames'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label25: TLabel
                Tag = 168
                Left = 274
                Top = 41
                Width = 88
                Height = 13
                Hint = 
                  '(Cabs Yellow * 6) + (Door In House * 4) + (Drawer Faces In House' +
                  ' * 4) + (Applied Slabs * 3)'
                Caption = 'Edgeband - Yellow'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label26: TLabel
                Tag = 169
                Left = 281
                Top = 71
                Width = 81
                Height = 13
                Hint = 'Cabs Grey * 6'
                Caption = 'Edgeband - Gray'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label22: TLabel
                Tag = 170
                Left = 302
                Top = 101
                Width = 60
                Height = 13
                Caption = 'TK Platforms'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label34: TLabel
                Tag = 171
                Left = 299
                Top = 131
                Width = 63
                Height = 13
                Caption = 'Applied Slabs'
                OnDblClick = lblTotalCabsDblClick
              end
              object lblWallFillers: TLabel
                Tag = 173
                Left = 312
                Top = 191
                Width = 50
                Height = 13
                Caption = 'Wall Fillers'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label28: TLabel
                Tag = 174
                Left = 285
                Top = 221
                Width = 77
                Height = 13
                Caption = 'Doors - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label27: TLabel
                Tag = 175
                Left = 247
                Top = 251
                Width = 115
                Height = 13
                Caption = 'Drawer Faces - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label30: TLabel
                Tag = 176
                Left = 281
                Top = 281
                Width = 81
                Height = 13
                Caption = 'Doors - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label29: TLabel
                Tag = 177
                Left = 243
                Top = 311
                Width = 119
                Height = 13
                Caption = 'Drawer Faces - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object lblTotalDoors: TLabel
                Tag = 178
                Left = 307
                Top = 341
                Width = 55
                Height = 13
                Hint = 'Doors Buy Out + Doors In House'
                Caption = 'Total Doors'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label24: TLabel
                Tag = 149
                Left = 16
                Top = 341
                Width = 107
                Height = 13
                Hint = 'Shelves / 8'
                Caption = 'Sheet Count - Shelves'
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label3: TLabel
                Tag = 909
                Left = 300
                Top = 401
                Width = 62
                Height = 13
                Caption = 'Nailing Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label5: TLabel
                Tag = 910
                Left = 293
                Top = 431
                Width = 69
                Height = 13
                Caption = 'Sanding Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label6: TLabel
                Tag = 984
                Left = 28
                Top = 310
                Width = 94
                Height = 13
                Caption = 'Cabinet Stock Parts'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label17: TLabel
                Tag = 1143
                Left = 26
                Top = 191
                Width = 96
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sheet Sq Ft - Yellow'
                WordWrap = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label18: TLabel
                Tag = 1145
                Left = 33
                Top = 251
                Width = 89
                Height = 13
                Caption = 'Sheet Sq Ft - Gray'
                OnDblClick = lblTotalCabsDblClick
              end
              object pnlLoggedIn: TPanel
                Left = 1
                Top = 562
                Width = 463
                Height = 78
                Align = alBottom
                BevelOuter = bvNone
                TabOrder = 29
                object Label12: TLabel
                  Left = 39
                  Top = 9
                  Width = 63
                  Height = 13
                  Caption = 'Logged In By'
                end
                object Label13: TLabel
                  Left = 23
                  Top = 33
                  Width = 79
                  Height = 13
                  Caption = 'Last Updated By'
                end
                object Label14: TLabel
                  Left = 238
                  Top = 9
                  Width = 74
                  Height = 13
                  Caption = 'Logged In Date'
                end
                object Label15: TLabel
                  Left = 222
                  Top = 33
                  Width = 90
                  Height = 13
                  Caption = 'Last Updated Date'
                end
                object Bevel1: TBevel
                  Left = 1
                  Top = 1
                  Width = 465
                  Height = 3
                end
                object Label56: TLabel
                  Left = 41
                  Top = 57
                  Width = 61
                  Height = 13
                  Caption = 'Final Post By'
                end
                object Label57: TLabel
                  Left = 240
                  Top = 57
                  Width = 72
                  Height = 13
                  Caption = 'Final Post Date'
                end
                object edLoggedInBy: TcxDBTextEdit
                  Left = 108
                  Top = 6
                  TabStop = False
                  DataBinding.DataField = 'LoggedInBy'
                  DataBinding.DataSource = dsJobInfo
                  Enabled = False
                  Properties.Alignment.Horz = taCenter
                  Properties.ReadOnly = True
                  Style.BorderColor = clBtnShadow
                  Style.BorderStyle = ebsUltraFlat
                  Style.Color = clBtnFace
                  Style.Edges = [bLeft, bTop, bRight, bBottom]
                  Style.TextColor = clBtnShadow
                  Style.TransparentBorder = True
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 2
                  Width = 98
                end
                object edLastUpdatedBy: TcxDBTextEdit
                  Left = 108
                  Top = 30
                  TabStop = False
                  DataBinding.DataField = 'LastUpdatedBy'
                  DataBinding.DataSource = dsJobInfo
                  Enabled = False
                  Properties.Alignment.Horz = taCenter
                  Properties.ReadOnly = True
                  Style.BorderColor = clBtnShadow
                  Style.BorderStyle = ebsUltraFlat
                  Style.Color = clBtnFace
                  Style.Edges = [bLeft, bTop, bRight, bBottom]
                  Style.TextColor = clBtnShadow
                  Style.TransparentBorder = True
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 0
                  Width = 98
                end
                object edLastUpdatedDate: TcxDBTextEdit
                  Left = 318
                  Top = 30
                  TabStop = False
                  DataBinding.DataField = 'LastUpdatedDate'
                  DataBinding.DataSource = dsJobInfo
                  Enabled = False
                  Properties.Alignment.Horz = taCenter
                  Style.BorderColor = clBtnShadow
                  Style.BorderStyle = ebsUltraFlat
                  Style.Color = clBtnFace
                  Style.Edges = [bLeft, bTop, bRight, bBottom]
                  Style.TextColor = clBtnShadow
                  Style.TransparentBorder = True
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 3
                  Width = 130
                end
                object edLoggedInDate: TcxDBTextEdit
                  Left = 318
                  Top = 6
                  TabStop = False
                  DataBinding.DataField = 'LoggedInDate'
                  DataBinding.DataSource = dsJobInfo
                  Enabled = False
                  Properties.Alignment.Horz = taCenter
                  Style.BorderColor = clBtnShadow
                  Style.BorderStyle = ebsUltraFlat
                  Style.Color = clBtnFace
                  Style.Edges = [bLeft, bTop, bRight, bBottom]
                  Style.TextColor = clBtnShadow
                  Style.TransparentBorder = True
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 1
                  Width = 130
                end
                object edFinalPostBy: TcxDBTextEdit
                  Left = 108
                  Top = 54
                  TabStop = False
                  DataBinding.DataField = 'FinalTaskPostBy'
                  DataBinding.DataSource = dsJobInfo
                  Enabled = False
                  Properties.Alignment.Horz = taCenter
                  Properties.ReadOnly = True
                  Style.BorderColor = clBtnShadow
                  Style.BorderStyle = ebsUltraFlat
                  Style.Color = clBtnFace
                  Style.Edges = [bLeft, bTop, bRight, bBottom]
                  Style.TextColor = clBtnShadow
                  Style.TransparentBorder = True
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 4
                  Width = 98
                end
                object edFinalPostDate: TcxDBTextEdit
                  Left = 318
                  Top = 54
                  TabStop = False
                  DataBinding.DataField = 'FinalTaskPostDate'
                  DataBinding.DataSource = dsJobInfo
                  Enabled = False
                  Properties.Alignment.Horz = taCenter
                  Style.BorderColor = clBtnShadow
                  Style.BorderStyle = ebsUltraFlat
                  Style.Color = clBtnFace
                  Style.Edges = [bLeft, bTop, bRight, bBottom]
                  Style.TextColor = clBtnShadow
                  Style.TransparentBorder = True
                  StyleDisabled.TextColor = clWindowText
                  TabOrder = 5
                  Width = 130
                end
              end
              object cbPreFinished_F: TcxDBCheckBox
                Left = 60
                Top = 461
                TabStop = False
                Caption = 'Pre-Finished   '
                DataBinding.DataField = 'PreFinished'
                Properties.Alignment = taRightJustify
                Properties.NullStyle = nssUnchecked
                TabOrder = 9
              end
              object edTotalLF_Frameless: TcxTextEdit
                Tag = 142
                Left = 128
                Top = 38
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 0
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumOfLoosePanels_F: TcxTextEdit
                Tag = 143
                Left = 128
                Top = 68
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 1
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabsYellow_F: TcxTextEdit
                Tag = 144
                Left = 128
                Top = 98
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 2
                OnExit = edNumofCabsYellow_FExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabsGrey_F: TcxTextEdit
                Tag = 145
                Left = 128
                Top = 128
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 3
                OnExit = edNumofCabsYellow_FExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabs_F_Calc: TcxTextEdit
                Tag = 146
                Left = 128
                Top = 158
                TabStop = False
                Enabled = False
                ParentShowHint = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                ShowHint = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 21
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetCount2_FCALC: TcxTextEdit
                Tag = 147
                Left = 128
                Top = 218
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 22
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetCount_FCALC: TcxTextEdit
                Tag = 148
                Left = 128
                Top = 278
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 23
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetCountShelves_F_Calc: TcxTextEdit
                Tag = 149
                Left = 128
                Top = 338
                TabStop = False
                Enabled = False
                ParentShowHint = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                ShowHint = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 24
                OnDblClick = lblTotalCabsDblClick
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNonDovetailDrawers_F: TcxTextEdit
                Tag = 150
                Left = 129
                Top = 371
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 7
                OnExit = edNonDovetailDrawers_FExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDovetailDrawers_F: TcxTextEdit
                Tag = 151
                Left = 128
                Top = 398
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 8
                OnExit = edNonDovetailDrawers_FExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerBoxes_F_Calc: TcxTextEdit
                Tag = 152
                Left = 128
                Top = 428
                TabStop = False
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 25
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edShelves_F: TcxTextEdit
                Tag = 154
                Left = 128
                Top = 488
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 10
                OnExit = edShelves_FExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edFaceFrames_F: TcxTextEdit
                Tag = 156
                Left = 128
                Top = 518
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 11
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edEdgeYellow_F_Calc: TcxTextEdit
                Tag = 168
                Left = 368
                Top = 38
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 26
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edEdgeGrey_F_Calc: TcxTextEdit
                Tag = 169
                Left = 368
                Top = 68
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 27
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edTKPlatforms_F: TcxTextEdit
                Tag = 170
                Left = 368
                Top = 98
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 12
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edAppliedSlabs_F: TcxTextEdit
                Tag = 171
                Left = 368
                Top = 128
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 13
                OnExit = edAppliedSlabs_FExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edWallFillers_F: TcxTextEdit
                Tag = 173
                Left = 368
                Top = 188
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 14
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDoors_F: TcxTextEdit
                Tag = 174
                Left = 368
                Top = 218
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 15
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerFaces_F: TcxTextEdit
                Tag = 175
                Left = 368
                Top = 248
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 16
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDoorsInHouse_F: TcxTextEdit
                Tag = 176
                Left = 368
                Top = 278
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 17
                OnExit = edDoorsInHouse_FExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerFacesInHouse_F: TcxTextEdit
                Tag = 177
                Left = 368
                Top = 308
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 18
                OnExit = edDrawerFacesInHouse_FExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edTotalDoorsFrameless_Calc: TcxTextEdit
                Tag = 178
                Left = 368
                Top = 338
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 28
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNailing_Frameless: TcxTextEdit
                Tag = 909
                Left = 368
                Top = 398
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 19
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSanding_Frameless: TcxTextEdit
                Tag = 910
                Left = 368
                Top = 428
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 20
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edtCabStockPart: TcxTextEdit
                Tag = 984
                Left = 128
                Top = 308
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 6
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetSqFtYellow: TcxTextEdit
                Tag = 1143
                Left = 128
                Top = 188
                Properties.Alignment.Horz = taRightJustify
                Properties.OnValidate = edSheetSqFtYellowPropertiesValidate
                TabOrder = 4
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetSqFootGray: TcxTextEdit
                Tag = 1145
                Left = 128
                Top = 248
                Properties.Alignment.Horz = taRightJustify
                Properties.OnValidate = edSheetSqFootGrayPropertiesValidate
                TabOrder = 5
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
            end
          end
          object tsFramed: TcxTabSheet
            Caption = 'Framed'
            ImageIndex = 1
            object pnlFramed: TJvCaptionPanel
              Left = 0
              Top = 0
              Width = 471
              Height = 647
              Align = alClient
              Buttons = []
              Caption = '(1) Framed Quantities:'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -11
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              Locked = True
              OutlookLook = True
              PopupMenu = pmPrintPartsCheckList
              Resizable = False
              TabOrder = 0
              object Label39: TLabel
                Tag = 114
                Left = 39
                Top = 55
                Width = 87
                Height = 13
                Caption = 'Total Job Footage'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label41: TLabel
                Tag = 123
                Left = 294
                Top = 55
                Width = 61
                Height = 13
                Caption = 'Face Frames'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label42: TLabel
                Tag = 119
                Left = 33
                Top = 302
                Width = 94
                Height = 13
                Hint = 'Drawers Boxes + Dovetail Boxes'
                Caption = 'Total Drawer Boxes'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label47: TLabel
                Tag = 137
                Left = 240
                Top = 137
                Width = 115
                Height = 13
                Caption = 'Drawer Faces - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label48: TLabel
                Tag = 136
                Left = 278
                Top = 96
                Width = 77
                Height = 13
                Caption = 'Doors - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label50: TLabel
                Tag = 121
                Left = 89
                Top = 384
                Width = 37
                Height = 13
                Caption = 'Shelves'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label51: TLabel
                Tag = 118
                Left = 7
                Top = 261
                Width = 120
                Height = 13
                Caption = 'Dovetail Boxes - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label52: TLabel
                Tag = 117
                Left = 8
                Top = 220
                Width = 120
                Height = 13
                Caption = 'Drawer Boxes - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label60: TLabel
                Tag = 115
                Left = 33
                Top = 96
                Width = 93
                Height = 13
                Caption = 'Total # of Cabinets'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label61: TLabel
                Tag = 1142
                Left = 26
                Top = 130
                Width = 96
                Height = 26
                Alignment = taRightJustify
                Caption = 'Sheet Sq Footage - Yellow'
                WordWrap = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label62: TLabel
                Tag = 139
                Left = 236
                Top = 220
                Width = 119
                Height = 13
                Caption = 'Drawer Faces - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label63: TLabel
                Tag = 138
                Left = 274
                Top = 179
                Width = 81
                Height = 13
                Caption = 'Doors - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label67: TLabel
                Tag = 140
                Left = 268
                Top = 257
                Width = 87
                Height = 26
                Hint = 'In House Doors + Drawer Faces'
                Alignment = taRightJustify
                Caption = 'In House Doors && Drawer Faces'
                ParentShowHint = False
                ShowHint = True
                WordWrap = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label54: TLabel
                Tag = 809
                Left = 251
                Top = 299
                Width = 104
                Height = 26
                Hint = '((Doors In House + Drawers In House) * 4) + Shelves'
                Alignment = taRightJustify
                Caption = 'Doors, Drawer Faces && Shelves'
                ParentShowHint = False
                ShowHint = True
                WordWrap = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label8: TLabel
                Tag = 907
                Left = 293
                Top = 344
                Width = 62
                Height = 13
                Caption = 'Nailing Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label16: TLabel
                Tag = 908
                Left = 286
                Top = 386
                Width = 69
                Height = 13
                Caption = 'Sanding Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label7: TLabel
                Tag = 116
                Left = 26
                Top = 179
                Width = 100
                Height = 13
                Caption = 'Sheet Count - Yellow'
                OnDblClick = lblTotalCabsDblClick
              end
              object edTotalJobLF: TcxTextEdit
                Tag = 114
                Left = 132
                Top = 53
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 0
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabs: TcxTextEdit
                Tag = 115
                Left = 132
                Top = 94
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 1
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetCount2CALC: TcxTextEdit
                Tag = 116
                Left = 132
                Top = 176
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
                Width = 75
              end
              object edNonDovetailDrawers: TcxTextEdit
                Tag = 117
                Left = 132
                Top = 218
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 4
                OnExit = edNonDovetailDrawersExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDovetailDrawers: TcxTextEdit
                Tag = 118
                Left = 132
                Top = 259
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 5
                OnExit = edNonDovetailDrawersExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerBoxes_Calc: TcxTextEdit
                Tag = 119
                Left = 132
                Top = 300
                TabStop = False
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 6
                Width = 75
              end
              object cbPreFinished: TcxDBCheckBox
                Left = 65
                Top = 343
                TabStop = False
                Caption = 'Pre-Finished'
                DataBinding.DataField = 'PreFinished'
                Properties.Alignment = taRightJustify
                Properties.NullStyle = nssUnchecked
                TabOrder = 7
                OnKeyDown = edTotalLF_FramelessKeyDown
              end
              object edShelves: TcxTextEdit
                Tag = 121
                Left = 132
                Top = 382
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 8
                OnExit = edShelvesExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edFaceFrames: TcxTextEdit
                Tag = 123
                Left = 361
                Top = 53
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 9
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDoors: TcxTextEdit
                Tag = 136
                Left = 361
                Top = 94
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 10
                OnExit = edCorbelsExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerFaces: TcxTextEdit
                Tag = 137
                Left = 361
                Top = 135
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 11
                OnExit = edCorbelsExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDoorsInHouse: TcxTextEdit
                Tag = 138
                Left = 361
                Top = 176
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 12
                OnExit = edCorbelsExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerFacesInHouse: TcxTextEdit
                Tag = 139
                Left = 361
                Top = 218
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 13
                OnExit = edCorbelsExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edInHouseDoorsDrawers_Calc: TcxTextEdit
                Tag = 140
                Left = 361
                Top = 259
                TabStop = False
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 14
                OnExit = edInHouseDoorsDrawers_CalcExit
                Width = 75
              end
              object edInHouseDoorsDrawersShelves_Calc: TcxTextEdit
                Tag = 809
                Left = 361
                Top = 300
                TabStop = False
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 15
                Width = 75
              end
              object edNailing_Framed: TcxTextEdit
                Tag = 907
                Left = 361
                Top = 341
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 16
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSanding_Framed: TcxTextEdit
                Tag = 908
                Left = 361
                Top = 383
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 17
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetSqFootYellow: TcxTextEdit
                Tag = 1142
                Left = 132
                Top = 134
                Properties.Alignment.Horz = taRightJustify
                Properties.OnValidate = edSheetSqFootYellowPropertiesValidate
                TabOrder = 2
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
            end
          end
          object tsCloset: TcxTabSheet
            Caption = 'Closet'
            ImageIndex = 2
            object pnlCloset: TJvCaptionPanel
              Left = 0
              Top = 0
              Width = 471
              Height = 647
              Align = alClient
              Buttons = []
              Caption = '(1) Closet Quantities'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -11
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              PopupMenu = pmPrintPartsCheckList
              TabOrder = 0
              object cxLabel3: TLabel
                Tag = 202
                Left = 282
                Top = 325
                Width = 72
                Height = 26
                Hint = ' Ares Doors + Ares Drawer Face'
                Alignment = taRightJustify
                Caption = 'Total Ares Doors/Drawers'
                ParentShowHint = False
                ShowHint = True
                Transparent = False
                WordWrap = True
                OnDblClick = lblTotalCabsDblClick
              end
              object cxLabel4: TLabel
                Tag = 205
                Left = 276
                Top = 465
                Width = 75
                Height = 13
                Hint = '(Total Ares * 4) + (Total Shaker * 10)'
                Caption = 'Total Edgeband'
                ParentShowHint = False
                ShowHint = True
                Transparent = False
                OnDblClick = lblTotalCabsDblClick
              end
              object cxLabel5: TLabel
                Tag = 206
                Left = 27
                Top = 202
                Width = 96
                Height = 13
                Hint = 'Box Edgeband * 0.4'
                Caption = 'Total Box Edgeband'
                ParentShowHint = False
                ShowHint = True
                Transparent = False
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetDoorsDrawersSheets: TcxLabel
                Tag = 182
                Left = 11
                Top = 68
                Caption = 'Doors && Drawer SQ FT'
                TabOrder = 25
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetTotalSheet: TcxLabel
                Tag = 183
                Left = 32
                Top = 134
                Hint = '(Box 3/4" / 32) + (Box 1/4" / 32) + (Doors & Drawers / 32)'
                Caption = 'Total Sheet Count'
                ParentShowHint = False
                ShowHint = True
                TabOrder = 26
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetEdgeBandLF: TcxLabel
                Tag = 184
                Left = 33
                Top = 167
                Caption = 'Box Edgeband LF '
                TabOrder = 27
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetSharedPartitions: TcxLabel
                Tag = 186
                Left = 37
                Top = 266
                Caption = 'Shared Partitions'
                TabOrder = 28
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetPartitions: TcxLabel
                Tag = 185
                Left = 74
                Top = 233
                Caption = 'Partitions'
                TabOrder = 29
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetNumOfCabs: TcxLabel
                Tag = 187
                Left = 53
                Top = 331
                Caption = '# of Cabinets'
                TabOrder = 30
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetShoeShelves: TcxLabel
                Tag = 188
                Left = 55
                Top = 364
                Caption = 'Shoe Shelves'
                TabOrder = 31
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetTotalCNC: TcxLabel
                Tag = 189
                Left = 39
                Top = 298
                Hint = 'Partitions + Shared Partitions'
                Caption = 'Total Partitions'
                ParentShowHint = False
                ShowHint = True
                TabOrder = 32
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetDrawerBoxes: TcxLabel
                Tag = 190
                Left = 52
                Top = 397
                Caption = 'Drawer Boxes'
                TabOrder = 33
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetDovetailDrawerBoxes: TcxLabel
                Tag = 191
                Left = 10
                Top = 430
                Caption = 'Dovetail Drawer Boxes'
                TabOrder = 34
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetFixedShelves: TcxLabel
                Tag = 192
                Left = 285
                Top = 36
                Caption = 'Fixed Shelves'
                TabOrder = 35
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetBackPanels: TcxLabel
                Tag = 193
                Left = 295
                Top = 68
                Caption = 'Back Panels'
                TabOrder = 36
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetFillers: TcxLabel
                Tag = 194
                Left = 324
                Top = 101
                Caption = 'Fillers'
                TabOrder = 37
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetPoles: TcxLabel
                Tag = 204
                Left = 293
                Top = 134
                Caption = 'Closet Poles'
                TabOrder = 38
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetDoorsBuyout: TcxLabel
                Tag = 195
                Left = 273
                Top = 167
                Caption = 'Doors (Buy Out)'
                TabOrder = 39
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetDFBuyout: TcxLabel
                Tag = 196
                Left = 235
                Top = 200
                Caption = 'Drawer Faces (Buy Out)'
                TabOrder = 40
                OnDblClick = lblTotalCabsDblClick
              end
              object lblClosetTotalDDBuyout: TcxLabel
                Tag = 201
                Left = 253
                Top = 228
                Hint = 'Doors Buy Out + Drawer Faces Buy Out'
                Caption = 'Total Doors / Drawers (Buy Out)'
                ParentShowHint = False
                ShowHint = True
                Properties.Alignment.Horz = taCenter
                Properties.WordWrap = True
                TabOrder = 41
                OnDblClick = lblTotalCabsDblClick
                Width = 94
                AnchorX = 300
              end
              object lblShakerDoorsInHouse: TcxLabel
                Tag = 199
                Left = 241
                Top = 364
                Caption = 'Glass Doors In House'
                TabOrder = 42
                OnDblClick = lblTotalCabsDblClick
              end
              object lblShakerDFInHouse: TcxLabel
                Tag = 200
                Left = 268
                Top = 389
                Caption = 'Glass Drawer Front In House'
                Properties.Alignment.Horz = taCenter
                Properties.WordWrap = True
                TabOrder = 43
                OnDblClick = lblTotalCabsDblClick
                Width = 76
                AnchorX = 306
              end
              object lblTotalShakerInHouse: TcxLabel
                Tag = 203
                Left = 245
                Top = 430
                Hint = 'Shaker Doors In House + Shaker Drawer In House'
                Caption = 'Total Shaker In House'
                ParentShowHint = False
                ShowHint = True
                TabOrder = 44
                OnDblClick = lblTotalCabsDblClick
              end
              object lblAresDoors: TcxLabel
                Tag = 197
                Left = 298
                Top = 265
                Caption = 'Ares Doors'
                TabOrder = 45
                OnDblClick = lblTotalCabsDblClick
              end
              object lblAresDF: TcxLabel
                Tag = 198
                Left = 265
                Top = 298
                Caption = 'Ares Drawer Face'
                TabOrder = 46
                OnDblClick = lblTotalCabsDblClick
              end
              object edClosetDoorsDrawerSheet: TcxTextEdit
                Tag = 182
                Left = 129
                Top = 67
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 1
                OnExit = edClosetBox3QSheetExit
                Width = 80
              end
              object edClosetTotalSheetCALC: TcxTextEdit
                Tag = 183
                Left = 129
                Top = 133
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
                Width = 80
              end
              object edClosetEdgeBandLF: TcxTextEdit
                Tag = 184
                Left = 129
                Top = 166
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 4
                OnExit = edClosetEdgeBandLFExit
                Width = 80
              end
              object edClosetPartitions: TcxTextEdit
                Tag = 185
                Left = 129
                Top = 232
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 5
                OnExit = edClosetPartitionsExit
                Width = 80
              end
              object edClosetSharedPartitions: TcxTextEdit
                Tag = 186
                Left = 129
                Top = 265
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 6
                OnExit = edClosetPartitionsExit
                Width = 80
              end
              object edClosetNumofCabs: TcxTextEdit
                Tag = 187
                Left = 129
                Top = 330
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 7
                OnExit = edClosetPartitionsExit
                Width = 80
              end
              object edClosetShoeShelves: TcxTextEdit
                Tag = 188
                Left = 129
                Top = 363
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 8
                OnExit = edClosetPartitionsExit
                Width = 80
              end
              object edClosetTotalCNC_Calc: TcxTextEdit
                Tag = 1129
                Left = 129
                Top = 297
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 9
                Width = 80
              end
              object edClosetDrawerBoxes: TcxTextEdit
                Tag = 190
                Left = 129
                Top = 396
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 10
                Width = 80
              end
              object edClosetDovetailDrawers: TcxTextEdit
                Tag = 191
                Left = 129
                Top = 429
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 11
                Width = 80
              end
              object edClosetFixedShelves: TcxTextEdit
                Tag = 192
                Left = 361
                Top = 35
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 12
                Width = 80
              end
              object edClosetBackPanels: TcxTextEdit
                Tag = 193
                Left = 361
                Top = 73
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 13
                Width = 80
              end
              object edClosetFillers: TcxTextEdit
                Tag = 194
                Left = 361
                Top = 100
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 14
                Width = 80
              end
              object edClosetPoles: TcxTextEdit
                Tag = 204
                Left = 361
                Top = 133
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 15
                Width = 80
              end
              object edClosetDoorsBuyOut: TcxTextEdit
                Tag = 195
                Left = 361
                Top = 166
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 16
                OnExit = edClosetDoorsBuyOutExit
                Width = 80
              end
              object edClosetDFBuyOut: TcxTextEdit
                Tag = 196
                Left = 361
                Top = 199
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 17
                OnExit = edClosetDoorsBuyOutExit
                Width = 80
              end
              object edClosetTotalDDBuyOut_Calc: TcxTextEdit
                Tag = 201
                Left = 361
                Top = 232
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 18
                Width = 80
              end
              object edShakerDoorsInHouse: TcxTextEdit
                Tag = 199
                Left = 361
                Top = 363
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 22
                OnExit = edShakerDoorsInHouseExit
                Width = 80
              end
              object edShakerDFInHouse: TcxTextEdit
                Tag = 200
                Left = 361
                Top = 396
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 23
                OnExit = edShakerDoorsInHouseExit
                Width = 80
              end
              object edTotalShakerInHouse_Calc: TcxTextEdit
                Tag = 203
                Left = 361
                Top = 429
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 24
                Width = 80
              end
              object edClosetAresDF: TcxTextEdit
                Tag = 198
                Left = 361
                Top = 297
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 20
                OnExit = edClosetAresDoorsExit
                Width = 80
              end
              object edClosetTotalAres_Calc: TcxTextEdit
                Tag = 202
                Left = 361
                Top = 330
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 21
                Width = 80
              end
              object edClosetAresDoors: TcxTextEdit
                Tag = 197
                Left = 361
                Top = 264
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 19
                OnExit = edClosetAresDoorsExit
                Width = 80
              end
              object edTotalEdgeband_Calc: TcxTextEdit
                Tag = 205
                Left = 361
                Top = 462
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 47
                Width = 80
              end
              object edTotalBoxEdgeBand_Calc: TcxTextEdit
                Tag = 206
                Left = 129
                Top = 199
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 48
                Width = 80
              end
              object cxLabel6: TcxLabel
                Tag = 958
                Left = 81
                Top = 36
                Caption = 'Total LF'
                TabOrder = 49
                OnDblClick = lblTotalCabsDblClick
              end
              object edtTotalLFCloset: TcxTextEdit
                Tag = 958
                Left = 129
                Top = 35
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 0
                Width = 80
              end
              object edSheetSqFoot: TcxTextEdit
                Tag = 1144
                Left = 129
                Top = 100
                Properties.Alignment.Horz = taRightJustify
                Properties.OnValidate = edSheetSqFootPropertiesValidate
                TabOrder = 2
                Width = 80
              end
              object cxLabel7: TcxLabel
                Tag = 1144
                Left = 32
                Top = 101
                Hint = '(Box 3/4" / 32) + (Box 1/4" / 32) + (Doors & Drawers / 32)'
                Caption = 'Sheet Sq Footage'
                ParentShowHint = False
                ShowHint = True
                TabOrder = 50
                OnDblClick = lblTotalCabsDblClick
              end
            end
          end
          object tsDesignProject: TcxTabSheet
            Caption = 'Design Project'
            ImageIndex = 3
          end
          object tsClosetNew: TcxTabSheet
            Caption = 'Closet New'
            ImageIndex = 4
            object pnlClosetNew: TJvCaptionPanel
              Left = 0
              Top = 0
              Width = 471
              Height = 647
              Align = alClient
              Buttons = []
              Caption = '(1) Closet Quantities'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clBlack
              CaptionFont.Height = -11
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              Locked = True
              OutlookLook = True
              PopupMenu = pmPrintPartsCheckList
              Resizable = False
              TabOrder = 0
              object Label23: TLabel
                Tag = 142
                Left = 84
                Top = 42
                Width = 38
                Height = 13
                Caption = 'Total LF'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label32: TLabel
                Tag = 144
                Left = 17
                Top = 71
                Width = 106
                Height = 13
                Caption = '# of Cabinets - Yellow'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label33: TLabel
                Tag = 145
                Left = 24
                Top = 101
                Width = 99
                Height = 13
                Caption = '# of Cabinets - Grey'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label35: TLabel
                Tag = 146
                Left = 30
                Top = 131
                Width = 93
                Height = 13
                Hint = '# of Cabs Yellow + # of Cabs Grey'
                Caption = 'Total # of Cabinets'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label37: TLabel
                Tag = 147
                Left = 23
                Top = 191
                Width = 100
                Height = 13
                Caption = 'Sheet Count - Yellow'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label38: TLabel
                Tag = 148
                Left = 30
                Top = 251
                Width = 93
                Height = 13
                Caption = 'Sheet Count - Grey'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label40: TLabel
                Tag = 150
                Left = 3
                Top = 311
                Width = 120
                Height = 13
                Caption = 'Drawer Boxes - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label43: TLabel
                Tag = 151
                Left = 3
                Top = 341
                Width = 120
                Height = 13
                Caption = 'Dovetail Boxes - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label44: TLabel
                Tag = 152
                Left = 28
                Top = 371
                Width = 94
                Height = 13
                Hint = 'Drawer Boxes + Dovetail Boxes'
                Caption = 'Total Drawer Boxes'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label45: TLabel
                Tag = 154
                Left = 85
                Top = 431
                Width = 37
                Height = 13
                Caption = 'Shelves'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label46: TLabel
                Tag = 156
                Left = 61
                Top = 461
                Width = 61
                Height = 13
                Caption = 'Face Frames'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label49: TLabel
                Tag = 168
                Left = 34
                Top = 490
                Width = 88
                Height = 13
                Hint = 
                  '(Cabs Yellow * 6) + (Door In House * 4) + (Drawer Faces In House' +
                  ' * 4) + (Applied Slabs * 3)'
                Caption = 'Edgeband - Yellow'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label53: TLabel
                Tag = 169
                Left = 41
                Top = 517
                Width = 81
                Height = 13
                Hint = 'Cabs Grey * 6'
                Caption = 'Edgeband - Grey'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label55: TLabel
                Tag = 170
                Left = 302
                Top = 191
                Width = 60
                Height = 13
                Caption = 'TK Platforms'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label58: TLabel
                Tag = 171
                Left = 299
                Top = 221
                Width = 63
                Height = 13
                Caption = 'Applied Slabs'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label59: TLabel
                Tag = 173
                Left = 312
                Top = 251
                Width = 50
                Height = 13
                Caption = 'Wall Fillers'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label64: TLabel
                Tag = 174
                Left = 285
                Top = 284
                Width = 77
                Height = 13
                Caption = 'Doors - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label65: TLabel
                Tag = 175
                Left = 247
                Top = 311
                Width = 115
                Height = 13
                Caption = 'Drawer Faces - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label66: TLabel
                Tag = 176
                Left = 281
                Top = 341
                Width = 81
                Height = 13
                Caption = 'Doors - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label68: TLabel
                Tag = 177
                Left = 243
                Top = 371
                Width = 119
                Height = 13
                Caption = 'Drawer Faces - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label69: TLabel
                Tag = 178
                Left = 307
                Top = 401
                Width = 55
                Height = 13
                Hint = 'Doors Buy Out + Doors In House'
                Caption = 'Total Doors'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label70: TLabel
                Tag = 149
                Left = 16
                Top = 281
                Width = 107
                Height = 13
                Hint = 'Shelves / 8'
                Caption = 'Sheet Count - Shelves'
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label71: TLabel
                Tag = 909
                Left = 300
                Top = 431
                Width = 62
                Height = 13
                Caption = 'Nailing Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label72: TLabel
                Tag = 910
                Left = 293
                Top = 461
                Width = 69
                Height = 13
                Caption = 'Sanding Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label74: TLabel
                Tag = 1143
                Left = 26
                Top = 161
                Width = 96
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sheet Sq Ft - Yellow'
                WordWrap = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label75: TLabel
                Tag = 1145
                Left = 33
                Top = 221
                Width = 89
                Height = 13
                Caption = 'Sheet Sq Ft - Grey'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label31: TLabel
                Tag = 170
                Left = 317
                Top = 41
                Width = 45
                Height = 13
                Caption = 'Partitions'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label73: TLabel
                Tag = 171
                Left = 280
                Top = 71
                Width = 82
                Height = 13
                Caption = 'Shared Partitions'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label82: TLabel
                Tag = 173
                Left = 296
                Top = 101
                Width = 66
                Height = 13
                Caption = 'Fixed Shelves'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label83: TLabel
                Tag = 174
                Left = 306
                Top = 131
                Width = 56
                Height = 13
                Caption = 'Back Panels'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label84: TLabel
                Tag = 175
                Left = 304
                Top = 161
                Width = 58
                Height = 13
                Caption = 'Closet Poles'
                OnDblClick = lblTotalCabsDblClick
              end
              object cbPreFinished_Cn: TcxDBCheckBox
                Left = 60
                Top = 401
                TabStop = False
                Caption = 'Pre-Finished   '
                DataBinding.DataField = 'PreFinished'
                Properties.Alignment = taRightJustify
                Properties.NullStyle = nssUnchecked
                Style.TransparentBorder = False
                TabOrder = 30
              end
              object edTotalLF_ClosetNew: TcxTextEdit
                Tag = 1164
                Left = 128
                Top = 38
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 0
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabsYellow_CN: TcxTextEdit
                Tag = 1166
                Left = 128
                Top = 68
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 1
                OnExit = edNumofCabsYellow_CNExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabsGrey_CN: TcxTextEdit
                Tag = 1167
                Left = 128
                Top = 98
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 2
                OnExit = edNumofCabsYellow_CNExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabs_CN_Calc: TcxTextEdit
                Tag = 1168
                Left = 128
                Top = 128
                TabStop = False
                Enabled = False
                ParentShowHint = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                ShowHint = False
                Style.BorderColor = clWindowFrame
                Style.Color = clBtnFace
                StyleDisabled.TextColor = clWindowText
                TabOrder = 31
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetCount2_CNCALC: TcxTextEdit
                Tag = 1169
                Left = 128
                Top = 188
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetCount_CNCALC: TcxTextEdit
                Tag = 1170
                Left = 128
                Top = 248
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 6
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetCountShelves_CN_Calc: TcxTextEdit
                Tag = 1171
                Left = 129
                Top = 281
                TabStop = False
                Enabled = False
                ParentShowHint = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                ShowHint = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 7
                OnDblClick = lblTotalCabsDblClick
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNonDovetailDrawers_CN: TcxTextEdit
                Tag = 1172
                Left = 128
                Top = 308
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 8
                OnExit = edNonDovetailDrawers_CNExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDovetailDrawers_CN: TcxTextEdit
                Tag = 1173
                Left = 128
                Top = 338
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 9
                OnExit = edNonDovetailDrawers_CNExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerBoxes_CN_Calc: TcxTextEdit
                Tag = 1174
                Left = 128
                Top = 368
                TabStop = False
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 10
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edShelves_CN: TcxTextEdit
                Tag = 1176
                Left = 128
                Top = 428
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 11
                OnExit = edShelves_CNExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edFaceFrames_CN: TcxTextEdit
                Tag = 1177
                Left = 128
                Top = 458
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 12
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edEdgeYellow_CN_Calc: TcxTextEdit
                Tag = 1178
                Left = 128
                Top = 487
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 13
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edEdgeGrey_CN_Calc: TcxTextEdit
                Tag = 1179
                Left = 128
                Top = 514
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 14
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edTKPlatforms_CN: TcxTextEdit
                Tag = 1180
                Left = 368
                Top = 188
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 20
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edAppliedSlabs_CN: TcxTextEdit
                Tag = 1181
                Left = 368
                Top = 218
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 21
                OnExit = edAppliedSlabs_CNExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edWallFillers_CN: TcxTextEdit
                Tag = 1182
                Left = 368
                Top = 248
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 22
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDoors_CN: TcxTextEdit
                Tag = 1183
                Left = 368
                Top = 278
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 23
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerFaces_CN: TcxTextEdit
                Tag = 1184
                Left = 368
                Top = 308
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 24
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDoorsInHouse_CN: TcxTextEdit
                Tag = 1185
                Left = 368
                Top = 338
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 25
                OnExit = edDoorsInHouse_CNExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerFacesInHouse_CN: TcxTextEdit
                Tag = 1186
                Left = 368
                Top = 368
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 26
                OnExit = edDrawerFacesInHouse_CNExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edTotalDoorsFrameless_CalcCN: TcxTextEdit
                Tag = 1187
                Left = 368
                Top = 398
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 27
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNailing_ClosetNew: TcxTextEdit
                Tag = 1188
                Left = 368
                Top = 428
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 28
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSanding_ClosetNew: TcxTextEdit
                Tag = 1189
                Left = 368
                Top = 458
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 29
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetSqFtYellowCN: TcxTextEdit
                Tag = 1192
                Left = 128
                Top = 158
                Properties.Alignment.Horz = taRightJustify
                Properties.OnValidate = edSheetSqFtYellowCNPropertiesValidate
                TabOrder = 3
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetSqFootGrayCN: TcxTextEdit
                Tag = 1193
                Left = 128
                Top = 218
                Properties.Alignment.Horz = taRightJustify
                Properties.OnValidate = edSheetSqFootGrayPropertiesValidate
                TabOrder = 5
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object cxTextEdit1: TcxTextEdit
                Tag = 1341
                Left = 368
                Top = 38
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 15
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object cxTextEdit2: TcxTextEdit
                Tag = 1342
                Left = 368
                Top = 68
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 16
                OnExit = edAppliedSlabs_CNExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object cxTextEdit3: TcxTextEdit
                Tag = 1343
                Left = 368
                Top = 98
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 17
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object cxTextEdit4: TcxTextEdit
                Tag = 1344
                Left = 368
                Top = 128
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 18
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object cxTextEdit5: TcxTextEdit
                Tag = 1345
                Left = 368
                Top = 158
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 19
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
            end
          end
          object tsWorkOrder: TcxTabSheet
            Caption = 'Work Order'
            ImageIndex = 5
            object pnlWorkOrder: TJvCaptionPanel
              Left = 0
              Top = 0
              Width = 471
              Height = 647
              Align = alClient
              Buttons = []
              Caption = '(7) Work Order Quantities: '
              CaptionColor = 8568564
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clBlack
              CaptionFont.Height = -11
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              Locked = True
              OutlookLook = True
              PopupMenu = pmPrintPartsCheckList
              Resizable = False
              TabOrder = 0
              object Label76: TLabel
                Tag = 146
                Left = 29
                Top = 328
                Width = 93
                Height = 13
                Hint = '# of Cabs Yellow + # of Cabs Grey'
                Caption = 'Total # of Cabinets'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label77: TLabel
                Tag = 147
                Left = 22
                Top = 146
                Width = 100
                Height = 13
                Caption = 'Sheet Count - Yellow'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label78: TLabel
                Tag = 152
                Left = 28
                Top = 382
                Width = 94
                Height = 13
                Hint = 'Drawer Boxes + Dovetail Boxes'
                Caption = 'Total Drawer Boxes'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label79: TLabel
                Tag = 149
                Left = 15
                Top = 355
                Width = 107
                Height = 13
                Hint = 'Shelves / 8'
                Caption = 'Sheet Count - Shelves'
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label80: TLabel
                Tag = 168
                Left = 265
                Top = 328
                Width = 88
                Height = 13
                Hint = 
                  '(Cabs Yellow * 6) + (Door In House * 4) + (Drawer Faces In House' +
                  ' * 4) + (Applied Slabs * 3)'
                Caption = 'Edgeband - Yellow'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label81: TLabel
                Tag = 169
                Left = 272
                Top = 355
                Width = 81
                Height = 13
                Hint = 'Cabs Grey * 6'
                Caption = 'Edgeband - Gray'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label86: TLabel
                Tag = 178
                Left = 298
                Top = 382
                Width = 55
                Height = 13
                Hint = 'Doors Buy Out + Doors In House'
                Caption = 'Total Doors'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label85: TLabel
                Tag = 144
                Left = 36
                Top = 56
                Width = 86
                Height = 13
                Alignment = taRightJustify
                Caption = '# of Loose Panels'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label87: TLabel
                Tag = 144
                Left = 16
                Top = 86
                Width = 106
                Height = 13
                Alignment = taRightJustify
                Caption = '# of Cabinets - Yellow'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label88: TLabel
                Tag = 145
                Left = 23
                Top = 116
                Width = 99
                Height = 13
                Alignment = taRightJustify
                Caption = '# of Cabinets - Gray'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label91: TLabel
                Tag = 148
                Left = 29
                Top = 176
                Width = 93
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sheet Count - Gray'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label92: TLabel
                Tag = 150
                Left = 2
                Top = 206
                Width = 120
                Height = 13
                Alignment = taRightJustify
                Caption = 'Drawer Boxes - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label93: TLabel
                Tag = 151
                Left = 2
                Top = 236
                Width = 120
                Height = 13
                Alignment = taRightJustify
                Caption = 'Dovetail Boxes - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label96: TLabel
                Tag = 156
                Left = 61
                Top = 267
                Width = 61
                Height = 13
                Alignment = taRightJustify
                Caption = 'Face Frames'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label99: TLabel
                Tag = 170
                Left = 293
                Top = 56
                Width = 60
                Height = 13
                Alignment = taRightJustify
                Caption = 'TK Platforms'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label89: TLabel
                Tag = 171
                Left = 290
                Top = 86
                Width = 63
                Height = 13
                Caption = 'Applied Slabs'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label101: TLabel
                Tag = 1422
                Left = 303
                Top = 116
                Width = 50
                Height = 13
                Alignment = taRightJustify
                Caption = 'Wall Fillers'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label102: TLabel
                Tag = 174
                Left = 276
                Top = 146
                Width = 77
                Height = 13
                Alignment = taRightJustify
                Caption = 'Doors - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label103: TLabel
                Tag = 175
                Left = 238
                Top = 177
                Width = 115
                Height = 13
                Alignment = taRightJustify
                Caption = 'Drawer Faces - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label104: TLabel
                Tag = 1501
                Left = 272
                Top = 207
                Width = 81
                Height = 13
                Alignment = taRightJustify
                Caption = 'Doors - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label105: TLabel
                Tag = 177
                Left = 234
                Top = 237
                Width = 119
                Height = 13
                Alignment = taRightJustify
                Caption = 'Drawer Faces - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label108: TLabel
                Tag = 909
                Left = 291
                Top = 267
                Width = 62
                Height = 13
                Alignment = taRightJustify
                Caption = 'Nailing Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label109: TLabel
                Tag = 910
                Left = 284
                Top = 298
                Width = 69
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sanding Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label90: TLabel
                Tag = 154
                Left = 85
                Top = 298
                Width = 37
                Height = 13
                Caption = 'Shelves'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label94: TLabel
                Tag = 144
                Left = 96
                Top = 29
                Width = 26
                Height = 13
                Alignment = taRightJustify
                Caption = 'WO#'
                OnDblClick = lblTotalCabsDblClick
              end
              object edNumofCabs_WO_Calc: TcxTextEdit
                Tag = 1477
                Left = 128
                Top = 325
                TabStop = False
                Enabled = False
                ParentShowHint = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                ShowHint = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 70
              end
              object edSheetCount2_WOCALC: TcxTextEdit
                Tag = 1478
                Left = 128
                Top = 143
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 9
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edDrawerBoxes_WO_Calc: TcxTextEdit
                Tag = 1483
                Left = 128
                Top = 379
                TabStop = False
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edSheetCountShelves_WO_Calc: TcxTextEdit
                Tag = 1480
                Left = 128
                Top = 352
                TabStop = False
                Enabled = False
                ParentShowHint = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                ShowHint = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                OnDblClick = lblTotalCabsDblClick
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edEdgeYellow_WO_Calc: TcxTextEdit
                Tag = 1499
                Left = 359
                Top = 325
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edEdgeGrey_WO_Calc: TcxTextEdit
                Tag = 1500
                Left = 359
                Top = 352
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edTotalDoorsWO_Calc: TcxTextEdit
                Tag = 1509
                Left = 359
                Top = 379
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 5
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edNumOfLoosePanels_WO: TcxTextEdit
                Tag = 1474
                Left = 128
                Top = 53
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 6
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edNumofCabsYellow_WO: TcxTextEdit
                Tag = 1475
                Left = 128
                Top = 83
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 7
                OnExit = edNumofCabsYellow_WOExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edNumofCabsGrey_WO: TcxTextEdit
                Tag = 1476
                Left = 128
                Top = 113
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 8
                OnExit = edNumofCabsYellow_WOExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edSheetCount_WOCALC: TcxTextEdit
                Tag = 1479
                Left = 128
                Top = 173
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 10
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edNonDovetailDrawers_WO: TcxTextEdit
                Tag = 1481
                Left = 128
                Top = 203
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 11
                OnExit = edNonDovetailDrawers_WOExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edDovetailDrawers_WO: TcxTextEdit
                Tag = 1482
                Left = 128
                Top = 233
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 12
                OnExit = edNonDovetailDrawers_WOExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edFaceFrames_WO: TcxTextEdit
                Tag = 1487
                Left = 128
                Top = 264
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 13
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edTKPlatforms_WO: TcxTextEdit
                Tag = 1501
                Left = 359
                Top = 53
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 14
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edAppliedSlabs_WO: TcxTextEdit
                Tag = 1502
                Left = 359
                Top = 83
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 15
                OnExit = edAppliedSlabs_WOExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edWallFillers_WO: TcxTextEdit
                Tag = 1504
                Left = 359
                Top = 113
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 16
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edDoors_WO: TcxTextEdit
                Tag = 1505
                Left = 359
                Top = 144
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 17
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edDrawerFaces_WO: TcxTextEdit
                Tag = 1506
                Left = 359
                Top = 174
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 18
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edDoorsInHouse_WO: TcxTextEdit
                Tag = 1507
                Left = 359
                Top = 204
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 19
                OnExit = edDoorsInHouse_WOExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edDrawerFacesInHouse_WO: TcxTextEdit
                Tag = 1508
                Left = 359
                Top = 235
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 20
                OnExit = edDrawerFacesInHouse_WOExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edNailing_WO: TcxTextEdit
                Tag = 1622
                Left = 359
                Top = 265
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 21
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edSanding_WO: TcxTextEdit
                Tag = 1623
                Left = 359
                Top = 295
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 22
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edShelves_WO: TcxTextEdit
                Tag = 1485
                Left = 128
                Top = 295
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 23
                OnExit = edShelves_WOExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 70
              end
              object edtWONumber: TcxDBCurrencyEdit
                Left = 128
                Top = 26
                DataBinding.DataField = 'WONumber'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                TabOrder = 24
                Width = 70
              end
            end
          end
          object tsFramedFrameless: TcxTabSheet
            Caption = 'Framed / Frameless'
            ImageIndex = 6
            object pnlFramedQtys: TJvCaptionPanel
              Left = 0
              Top = 255
              Width = 471
              Height = 128
              Align = alTop
              AutoDrag = False
              Buttons = []
              Caption = 'Framed Qtys'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clDefault
              CaptionFont.Height = -13
              CaptionFont.Name = 'Segoe UI'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 0
              object Label95: TLabel
                Tag = 1862
                Left = 42
                Top = 25
                Width = 87
                Height = 13
                Caption = 'Total Job Footage'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = False
                OnDblClick = lblTotalCabsDblClick
              end
              object Label97: TLabel
                Tag = 1863
                Left = 36
                Top = 51
                Width = 93
                Height = 13
                Caption = 'Total # of Cabinets'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label100: TLabel
                Tag = 1866
                Left = 68
                Top = 101
                Width = 61
                Height = 13
                Caption = 'Face Frames'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label106: TLabel
                Tag = 1879
                Left = 247
                Top = 20
                Width = 87
                Height = 26
                Hint = 'In House Doors + Drawer Faces'
                Alignment = taRightJustify
                Caption = 'In House Doors && Drawer Faces'
                ParentShowHint = False
                ShowHint = True
                WordWrap = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label107: TLabel
                Tag = 1893
                Left = 256
                Top = 58
                Width = 78
                Height = 26
                Hint = '((Doors In House + Drawers In House) * 4) + Shelves'
                Alignment = taRightJustify
                Caption = 'Doors, Drawer Faces && Shelves'
                ParentShowHint = False
                ShowHint = True
                WordWrap = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label110: TLabel
                Tag = 1991
                Left = 272
                Top = 101
                Width = 62
                Height = 13
                Caption = 'Nailing Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label98: TLabel
                Tag = 1864
                Left = 92
                Top = 76
                Width = 37
                Height = 13
                Caption = 'Shelves'
                OnDblClick = lblTotalCabsDblClick
              end
              object edTotalJobLF_FramedFrameless: TcxTextEdit
                Tag = 1862
                Left = 135
                Top = 23
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 0
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabsFramed_FramedFrameless: TcxTextEdit
                Tag = 1863
                Left = 135
                Top = 48
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 1
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edShelvesFramed_FramedFrameless: TcxTextEdit
                Tag = 1864
                Left = 135
                Top = 73
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 2
                OnExit = edShelvesFramed_FramedFramelessExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edFaceFrames_Framed_FramedFrameless: TcxTextEdit
                Tag = 1866
                Left = 135
                Top = 98
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 3
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edInHouseDoorsDrawers_FramedFrameless_Calc: TcxTextEdit
                Tag = 1879
                Left = 340
                Top = 23
                TabStop = False
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 75
              end
              object edInHouseDoorsDrawersShelves_FrameFrameless_Calc: TcxTextEdit
                Tag = 1893
                Left = 340
                Top = 61
                TabStop = False
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 5
                Width = 75
              end
              object edNailing_Framed_FramedFrameless: TcxTextEdit
                Tag = 1991
                Left = 340
                Top = 98
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 6
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
            end
            object pnlFramelessQtys: TJvCaptionPanel
              Left = 0
              Top = 0
              Width = 471
              Height = 255
              Align = alTop
              AutoDrag = False
              Buttons = []
              Caption = 'Frameless Qtys'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clDefault
              CaptionFont.Height = -13
              CaptionFont.Name = 'Segoe UI'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 1
              object Label111: TLabel
                Tag = 1880
                Left = 91
                Top = 26
                Width = 38
                Height = 13
                Caption = 'Total LF'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label112: TLabel
                Tag = 1884
                Left = 37
                Top = 51
                Width = 93
                Height = 13
                Hint = '# of Cabs Yellow + # of Cabs Grey'
                Caption = 'Total # of Cabinets'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label113: TLabel
                Tag = 1886
                Left = 37
                Top = 76
                Width = 93
                Height = 13
                Caption = 'Sheet Count - Gray'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label114: TLabel
                Tag = 2043
                Left = 40
                Top = 101
                Width = 89
                Height = 13
                Caption = 'Sheet Sq Ft - Gray'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label115: TLabel
                Tag = 1894
                Left = 48
                Top = 126
                Width = 81
                Height = 13
                Hint = 'Cabs Grey * 6'
                Caption = 'Edgeband - Gray'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label116: TLabel
                Tag = 1895
                Left = 69
                Top = 151
                Width = 60
                Height = 13
                Caption = 'TK Platforms'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label117: TLabel
                Tag = 1883
                Left = 31
                Top = 176
                Width = 99
                Height = 13
                Caption = '# of Cabinets - Gray'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label118: TLabel
                Tag = 1882
                Left = 24
                Top = 201
                Width = 106
                Height = 13
                Caption = '# of Cabinets - Yellow'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label119: TLabel
                Tag = 1881
                Left = 43
                Top = 226
                Width = 86
                Height = 13
                Caption = '# of Loose Panels'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label120: TLabel
                Tag = 1896
                Left = 271
                Top = 26
                Width = 63
                Height = 13
                Caption = 'Applied Slabs'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label121: TLabel
                Tag = 1897
                Left = 284
                Top = 51
                Width = 50
                Height = 13
                Caption = 'Wall Fillers'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label122: TLabel
                Tag = 1991
                Left = 272
                Top = 76
                Width = 62
                Height = 13
                Caption = 'Nailing Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label123: TLabel
                Tag = 1892
                Left = 273
                Top = 101
                Width = 61
                Height = 13
                Caption = 'Face Frames'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label124: TLabel
                Tag = 1891
                Left = 297
                Top = 126
                Width = 37
                Height = 13
                Caption = 'Shelves'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label125: TLabel
                Tag = 1887
                Left = 227
                Top = 151
                Width = 107
                Height = 13
                Hint = 'Shelves / 8'
                Caption = 'Sheet Count - Shelves'
                ParentShowHint = False
                ShowHint = True
                Transparent = True
              end
              object Label138: TLabel
                Tag = 2004
                Left = 240
                Top = 176
                Width = 94
                Height = 13
                Caption = 'Cabinet Stock Parts'
                OnDblClick = lblTotalCabsDblClick
              end
              object edTotalLF_FramedFrameless: TcxTextEdit
                Tag = 1880
                Left = 135
                Top = 23
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 0
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabsFrameless_FramedFrameless_Calc: TcxTextEdit
                Tag = 1884
                Left = 135
                Top = 48
                TabStop = False
                Enabled = False
                ParentShowHint = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                ShowHint = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetCountGray_FramedFrameless_Calc: TcxTextEdit
                Tag = 1886
                Left = 135
                Top = 73
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetSqFootGray_FramedFrameless: TcxTextEdit
                Tag = 2044
                Left = 135
                Top = 98
                Properties.Alignment.Horz = taRightJustify
                Properties.OnValidate = edSheetSqFootGray_FramedFramelessPropertiesValidate
                TabOrder = 3
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edEdgeGrey_FramedFrameless_Calc: TcxTextEdit
                Tag = 1894
                Left = 135
                Top = 123
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edTKPlatforms_FramedFrameless: TcxTextEdit
                Tag = 1895
                Left = 135
                Top = 148
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 5
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabsGrey_FramedFrameless: TcxTextEdit
                Tag = 1883
                Left = 135
                Top = 173
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 6
                OnExit = edNumofCabsGrey_FramedFramelessExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumofCabsYellow_FramedFrameless: TcxTextEdit
                Tag = 1882
                Left = 135
                Top = 198
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 7
                OnExit = edNumofCabsYellow_FramedFramelessExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNumOfLoosePanels_FramedFrameless: TcxTextEdit
                Tag = 1881
                Left = 135
                Top = 223
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 8
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edAppliedSlabs_FramedFramless: TcxTextEdit
                Tag = 1896
                Left = 340
                Top = 23
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 9
                OnExit = edAppliedSlabs_FramedFramlessExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edWallFillers_FramedFrameless: TcxTextEdit
                Tag = 1897
                Left = 340
                Top = 48
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 10
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edNailing_Frameless_FramedFrameless: TcxTextEdit
                Tag = 1991
                Left = 340
                Top = 73
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 11
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edFaceFrames_Frameless_FramedFrameless: TcxTextEdit
                Tag = 1892
                Left = 340
                Top = 98
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 12
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edShelvesFrameless_FramedFrameless: TcxTextEdit
                Tag = 1891
                Left = 340
                Top = 123
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 13
                OnExit = edShelvesFrameless_FramedFramelessExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetCountShelves_FramedFrameless_Calc: TcxTextEdit
                Tag = 1887
                Left = 340
                Top = 148
                TabStop = False
                Enabled = False
                ParentShowHint = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                ShowHint = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 14
                OnDblClick = lblTotalCabsDblClick
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edtCabStockPart_FramedFrameless: TcxTextEdit
                Tag = 2004
                Left = 340
                Top = 173
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 15
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
            end
            object pnlShared: TJvCaptionPanel
              Left = 0
              Top = 383
              Width = 471
              Height = 264
              Align = alClient
              AutoDrag = False
              Buttons = []
              Caption = 'Shared Qtys'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clDefault
              CaptionFont.Height = -13
              CaptionFont.Name = 'Segoe UI'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 2
              object Label126: TLabel
                Tag = 1885
                Left = 30
                Top = 25
                Width = 100
                Height = 13
                Caption = 'Sheet Count - Yellow'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label127: TLabel
                Tag = 2042
                Left = 33
                Top = 52
                Width = 96
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sheet Sq Ft - Yellow'
                WordWrap = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label128: TLabel
                Tag = 1893
                Left = 41
                Top = 79
                Width = 88
                Height = 13
                Hint = 
                  '(Cabs Yellow * 6) + (Door In House * 4) + (Drawer Faces In House' +
                  ' * 4) + (Applied Slabs * 3)'
                Caption = 'Edgeband - Yellow'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label129: TLabel
                Tag = 1992
                Left = 60
                Top = 106
                Width = 69
                Height = 13
                Caption = 'Sanding Hours'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label130: TLabel
                Tag = 1888
                Left = 216
                Top = 24
                Width = 120
                Height = 13
                Caption = 'Drawer Boxes - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label131: TLabel
                Tag = 1889
                Left = 216
                Top = 46
                Width = 120
                Height = 13
                Caption = 'Dovetail Boxes - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label132: TLabel
                Tag = 1899
                Left = 221
                Top = 68
                Width = 115
                Height = 13
                Caption = 'Drawer Faces - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label133: TLabel
                Tag = 1901
                Left = 217
                Top = 91
                Width = 119
                Height = 13
                Caption = 'Drawer Faces - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label134: TLabel
                Tag = 1890
                Left = 243
                Top = 113
                Width = 94
                Height = 13
                Hint = 'Drawer Boxes + Dovetail Boxes'
                Caption = 'Total Drawer Boxes'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object Label135: TLabel
                Tag = 1898
                Left = 260
                Top = 136
                Width = 77
                Height = 13
                Caption = 'Doors - Buy Out'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label136: TLabel
                Tag = 1900
                Left = 256
                Top = 158
                Width = 81
                Height = 13
                Caption = 'Doors - In House'
                OnDblClick = lblTotalCabsDblClick
              end
              object Label137: TLabel
                Tag = 1902
                Left = 282
                Top = 181
                Width = 55
                Height = 13
                Hint = 'Doors Buy Out + Doors In House'
                Caption = 'Total Doors'
                ParentShowHint = False
                ShowHint = True
                OnDblClick = lblTotalCabsDblClick
              end
              object edSheetCountYellow_FramedFrameless_CALC: TcxTextEdit
                Tag = 1885
                Left = 136
                Top = 21
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSheetSqFtYellow_FramedFrameless: TcxTextEdit
                Tag = 2043
                Left = 135
                Top = 49
                Properties.Alignment.Horz = taRightJustify
                Properties.OnValidate = edSheetSqFtYellow_FramedFramelessPropertiesValidate
                TabOrder = 1
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edEdgeYellow_FramedFrameless_Calc: TcxTextEdit
                Tag = 1893
                Left = 136
                Top = 76
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edSanding_FrmaedFrameless: TcxTextEdit
                Tag = 1992
                Left = 136
                Top = 103
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 3
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object cbPreFinished_FramedFrameless: TcxDBCheckBox
                Left = 60
                Top = 132
                TabStop = False
                Caption = 'Pre-Finished   '
                DataBinding.DataField = 'PreFinished'
                Properties.Alignment = taRightJustify
                Properties.NullStyle = nssUnchecked
                Style.TransparentBorder = False
                TabOrder = 4
              end
              object edNonDovetailDrawers_FramedFrameless: TcxTextEdit
                Tag = 1888
                Left = 342
                Top = 21
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 5
                OnExit = edNonDovetailDrawers_FramedFramelessExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDovetailDrawers_FramedFrameless: TcxTextEdit
                Tag = 1889
                Left = 342
                Top = 43
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 6
                OnExit = edDovetailDrawers_FramedFramelessExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerFaces_FramedFrameless: TcxTextEdit
                Tag = 1899
                Left = 342
                Top = 65
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 7
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerFacesInHouse_FramedFrameless: TcxTextEdit
                Tag = 1901
                Left = 342
                Top = 87
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 8
                OnExit = edDrawerFacesInHouse_FramedFramelessExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDrawerBoxes_FramedFrameless_Calc: TcxTextEdit
                Tag = 1890
                Left = 342
                Top = 109
                TabStop = False
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 9
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDoors_FramedFrameless: TcxTextEdit
                Tag = 1898
                Left = 342
                Top = 132
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 10
                OnExit = edDoors_FramedFramelessExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edDoorsInHouse_FramedFrameless: TcxTextEdit
                Tag = 1900
                Left = 342
                Top = 155
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 11
                OnExit = edDoors_FramedFramelessExit
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
              object edTotalDoors_FramedFrameless_Calc: TcxTextEdit
                Tag = 1902
                Left = 342
                Top = 178
                Enabled = False
                Properties.Alignment.Horz = taRightJustify
                Properties.ReadOnly = False
                Style.BorderColor = clWindowFrame
                Style.Color = clWindow
                StyleDisabled.TextColor = clWindowText
                TabOrder = 12
                OnKeyDown = edTotalLF_FramelessKeyDown
                Width = 75
              end
            end
          end
        end
        object pnlJobInfo: TJvCaptionPanel
          Left = 1
          Top = 1
          Width = 471
          Height = 162
          Align = alTop
          Buttons = []
          Caption = 'Job Information:'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -11
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          Locked = True
          OutlookLook = True
          TabOrder = 1
          object lblFinalDate: TLabel
            Left = 289
            Top = 27
            Width = 67
            Height = 13
            Caption = 'Finalized Date'
          end
          object lblFinalAmount: TLabel
            Left = 275
            Top = 51
            Width = 81
            Height = 13
            Caption = 'Finalized Amount'
          end
          object lblFinalLF: TLabel
            Left = 301
            Top = 76
            Width = 55
            Height = 13
            Caption = 'Finalized LF'
          end
          object Label36: TLabel
            Left = 285
            Top = 100
            Width = 71
            Height = 13
            Caption = 'Mfg Start Date'
          end
          object lblJobnum: TcxLabel
            Left = 51
            Top = 25
            Caption = 'Job #'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 0
            Transparent = True
          end
          object lblSalesRep: TcxLabel
            Left = 214
            Top = 25
            Caption = 'Rep'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 1
            Transparent = True
          end
          object edSalesRep: TcxDBTextEdit
            Left = 239
            Top = 24
            TabStop = False
            DataBinding.DataField = 'Sales_Initial'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            Width = 25
          end
          object lblContractor: TcxLabel
            Left = 27
            Top = 49
            Caption = 'Contractor'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 3
            Transparent = True
          end
          object edContractor: TcxDBTextEdit
            Left = 85
            Top = 48
            TabStop = False
            DataBinding.DataField = 'Contractor'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 4
            Width = 179
          end
          object lblJobName: TcxLabel
            Left = 32
            Top = 74
            Caption = 'Job Name'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 5
            Transparent = True
          end
          object edJobName: TcxDBTextEdit
            Left = 85
            Top = 73
            TabStop = False
            DataBinding.DataField = 'Job_Name'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 6
            Width = 179
          end
          object edFinalizedAmount: TcxDBCurrencyEdit
            Left = 359
            Top = 48
            TabStop = False
            DataBinding.DataField = 'Finalized_Sales_Amount'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '$,0;($,0)'
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 7
            Width = 84
          end
          object lblJobLocation: TcxLabel
            Left = 16
            Top = 101
            Caption = 'Job  Location'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 8
            Transparent = True
          end
          object edJobLocation: TcxDBTextEdit
            Left = 85
            Top = 97
            TabStop = False
            DataBinding.DataField = 'Job_Location'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 9
            Width = 179
          end
          object edFinalizedLF: TcxDBTextEdit
            Left = 359
            Top = 73
            TabStop = False
            DataBinding.DataField = 'LF_Size_Final'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 10
            Width = 84
          end
          object cxLabel1: TcxLabel
            Left = 1
            Top = 123
            Caption = 'Construct. Type'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 11
            Transparent = True
          end
          object edConstructionType: TcxDBTextEdit
            Left = 85
            Top = 122
            TabStop = False
            DataBinding.DataField = 'Construction_Type'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 12
            Width = 179
          end
          object lblClosedbyMfg: TcxLabel
            Left = 284
            Top = 123
            Caption = 'Closed by Mfg'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 13
            Transparent = True
          end
          object cxLabel2: TcxLabel
            Left = 137
            Top = 25
            Caption = 'Part'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 14
            Transparent = True
          end
          object edFinalizedDate: TcxDBTextEdit
            Left = 359
            Top = 24
            TabStop = False
            DataBinding.DataField = 'Finalized_Sales'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 15
            Width = 84
          end
          object edMfgStartDate: TcxDBTextEdit
            Left = 359
            Top = 97
            TabStop = False
            DataBinding.DataField = 'Mfg_Start'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 16
            Width = 84
          end
          object edClosedByMfg: TcxDBTextEdit
            Left = 359
            Top = 122
            TabStop = False
            DataBinding.DataField = 'Closed_by_Mfg'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 17
            Width = 84
          end
          object edJobNum: TcxDBTextEdit
            Left = 85
            Top = 24
            DataBinding.DataField = 'JobNum'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 18
            Width = 42
          end
          object edPart: TcxDBTextEdit
            Left = 162
            Top = 24
            DataBinding.DataField = 'Part'
            DataBinding.DataSource = dsJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 19
            Width = 41
          end
        end
      end
      object pnlRight: TPanel
        Left = 476
        Top = 0
        Width = 1113
        Height = 835
        Align = alClient
        TabOrder = 1
        ExplicitWidth = 1088
        object Splitter2: TSplitter
          Left = 1
          Top = 201
          Width = 1111
          Height = 3
          Cursor = crVSplit
          Align = alTop
          ExplicitWidth = 602
        end
        object Splitter4: TSplitter
          Left = 1
          Top = 541
          Width = 1111
          Height = 3
          Cursor = crVSplit
          Align = alBottom
          ExplicitTop = 204
          ExplicitWidth = 309
        end
        object pnlFinishes: TPanel
          Left = 1
          Top = 1
          Width = 1111
          Height = 200
          Align = alTop
          TabOrder = 0
          ExplicitWidth = 1086
          object pnlSection2: TJvCaptionPanel
            Left = 1
            Top = 1
            Width = 1109
            Height = 198
            Align = alClient
            Buttons = []
            Caption = '(2) Finish Quantities'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            ParentShowHint = False
            PopupMenu = pmPrintPartsCheckList
            Resizable = False
            ShowHint = True
            TabOrder = 0
            ExplicitWidth = 1084
            object grdJobFinishes: TcxGrid
              Left = 1
              Top = 24
              Width = 1101
              Height = 167
              Align = alClient
              TabOrder = 0
              LookAndFeel.ScrollbarMode = sbmClassic
              ExplicitWidth = 1076
              object tvJobFinishes: TcxGridDBTableView
                OnMouseDown = tvJobFinishesMouseDown
                OnEditing = tvJobFinishesEditing
                DataController.DataSource = dsJobFinishes
                DataController.KeyFieldNames = 'FinishesID'
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesAppliedSlabs
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesCabsYellow
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesDoors
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesDrawerFaces
                  end
                  item
                    Format = ',0.0'
                    Kind = skSum
                    Column = tvJobFinishesMiscCarts
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesMoldings
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesPullOuts
                  end
                  item
                    Format = ',0'
                    Kind = skCount
                    Column = tvJobFinishesWoodType
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesCabs
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesCustomJobFootage
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesLoosePanels
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesDBColumn112AppliedSlabs
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvJobFinishesDBColumn34AppliedSlabs
                  end>
                NewItemRow.InfoText = 'Click here to add Finishes'
                NewItemRow.Visible = True
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsView.ColumnAutoWidth = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
                Styles.Header = dmPartsQtyDataEntry.styBold
                object tvJobFinishesJobID: TcxGridDBColumn
                  Caption = 'Job ID'
                  DataBinding.FieldName = 'JobID'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                end
                object tvJobFinishesFinishesID: TcxGridDBColumn
                  Caption = 'Finishes ID'
                  DataBinding.FieldName = 'FinishesID'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                end
                object tvJobFinishesWoodType: TcxGridDBColumn
                  Caption = 'Wood Type'
                  DataBinding.FieldName = 'WoodType'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taLeftJustify
                  HeaderAlignmentHorz = taCenter
                  Width = 90
                end
                object tvJobFinishesFinishType: TcxGridDBColumn
                  Caption = 'Finish Type'
                  DataBinding.FieldName = 'FinishType'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taLeftJustify
                  HeaderAlignmentHorz = taCenter
                  Width = 90
                end
                object tvJobFinishesFinishColor: TcxGridDBColumn
                  Caption = 'Finish Color'
                  DataBinding.FieldName = 'FinishColor'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taLeftJustify
                  HeaderAlignmentHorz = taCenter
                  Width = 90
                end
                object tvJobFinishesCustomJobFootage: TcxGridDBColumn
                  Caption = 'Cab LF'
                  DataBinding.FieldName = 'CustomJobFootage'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesCabs: TcxGridDBColumn
                  Caption = '# of Cabs'
                  DataBinding.FieldName = 'Cabs'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesLoosePanels: TcxGridDBColumn
                  Caption = 'Loose Panels'
                  DataBinding.FieldName = 'LoosePanels'
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesCabsYellow: TcxGridDBColumn
                  Caption = '# of Cabs Yellow'
                  DataBinding.FieldName = 'CabsYellow'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesDBColumn112AppliedSlabs: TcxGridDBColumn
                  Caption = '1 1/2 Applied Slabs'
                  DataBinding.FieldName = 'AppliedSlabs2'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesDBColumn34AppliedSlabs: TcxGridDBColumn
                  Caption = '3/4 Applied Slabs > 60'
                  DataBinding.FieldName = 'AppliedSlabs3'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesMoldings: TcxGridDBColumn
                  DataBinding.FieldName = 'Moldings'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesDoors: TcxGridDBColumn
                  DataBinding.FieldName = 'Doors'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesDrawerFaces: TcxGridDBColumn
                  Caption = 'Drawer Faces'
                  DataBinding.FieldName = 'DrawerFaces'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesPullOuts: TcxGridDBColumn
                  Caption = 'Pullouts Front & BPN, FFB'
                  DataBinding.FieldName = 'Pullouts&BPNFFB'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesAppliedSlabs: TcxGridDBColumn
                  Caption = '3/4 Applied Slabs <=  60'
                  DataBinding.FieldName = 'AppliedSlabs1'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvJobFinishesMiscCarts: TcxGridDBColumn
                  Caption = 'Misc Carts'
                  DataBinding.FieldName = 'MiscCarts'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
              end
              object lvJobFinishes: TcxGridLevel
                GridView = tvJobFinishes
              end
            end
          end
        end
        object pnlSection3and4: TPanel
          Left = 1
          Top = 204
          Width = 1111
          Height = 337
          Align = alClient
          TabOrder = 1
          ExplicitWidth = 1086
          object Splitter3: TSplitter
            Left = 521
            Top = 1
            Height = 335
            ExplicitLeft = 624
            ExplicitTop = 88
            ExplicitHeight = 100
          end
          object pnlPanels: TJvCaptionPanel
            Left = 524
            Top = 1
            Width = 586
            Height = 335
            Align = alClient
            Buttons = []
            Caption = '(4) Panels'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            ParentShowHint = False
            PopupMenu = pmPrintPartsCheckList
            Resizable = False
            ShowHint = True
            TabOrder = 0
            ExplicitWidth = 561
            DesignSize = (
              555
              329)
            object btnPostP: TSpeedButton
              Left = 359
              Top = 2
              Width = 20
              Height = 20
              Hint = 'Post Wood options'
              Anchors = [akTop, akRight]
              Glyph.Data = {
                0E070000424D0E0700000000000036040000280000001B0000001A0000000100
                080000000000D8020000C40E0000C40E00000001000000010000006B00000073
                0000007B000000840000008C000029B5520029BD520031BD5A0031C65A0031C6
                630031CE630039CE630039CE6B0039D66B0042D66B0042D6730042DE73004ADE
                73004AD67B0042DE7B004ADE7B0052DE7B004AE77B0052E77B00FF00FF004AE7
                840052E784005AE784005AEF84005AEF8C006BE78C0063EF8C006BEF940073EF
                940073EF9C007BEF9C007BF79C0084EFA50084F7A5008CF7A5008CF7AD0094F7
                AD0094FFAD0094FFB5009CFFB500ADFFC6000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000181818181818
                1818181818181818181818181818181818181818180018181818181818181818
                0202010101010118181818181818181818001818181818181818181802120807
                070501181818181818181818180018181818181818181818021E0D0B0A080118
                181818181818181818001818181818181818181802200F0D0B08011818181818
                181818181800181818181818181818180221100D0C0901181818181818181818
                1800181818181818181818180222110D0D090118181818181818181818001818
                18181818181818180223140D0D09011818181818181818181800181818181818
                181818180226170F0D0901181818181818181818180018181818181818181818
                02201A0F0D0B0118181818181818181818001804030303030303030302161410
                0D0B01010101010101010000180018042B1B101110101010101313100F0D0C0B
                0B0B0B0909090500180018042B231B1A1A1A1A171617161010100E0D0D0D0D0D
                0C0A0600180018042C2827272626262626241F171614171B1B151414100D0701
                180018042D2C2C2C2C2C2C2C2C29241A16131924262523222120140118001804
                0404040404040403032C241A1410020202020202010101011800181818181818
                18181818032C261A160E02181818181818181818180018181818181818181818
                032C261A160E02181818181818181818180018181818181818181818042C261C
                170F02181818181818181818180018181818181818181818042C261D160E0318
                1818181818181818180018181818181818181818042C261D160E031818181818
                18181818180018181818181818181818042C271F1A0F03181818181818181818
                180018181818181818181818042C282623150318181818181818181818001818
                1818181818181818042D2C2B2B2A031818181818181818181800181818181818
                1818181804040403030303181818181818181818180018181818181818181818
                181818181818181818181818181818181800}
              OnClick = btnPostPClick
              ExplicitLeft = 309
            end
            object grdPPartsQty: TcxGrid
              Left = 1
              Top = 24
              Width = 553
              Height = 304
              Align = alClient
              TabOrder = 0
              LookAndFeel.ScrollbarMode = sbmClassic
              RootLevelOptions.DetailTabsPosition = dtpTop
              object tvPPartsQty: TcxGridDBTableView
                DataController.DataSource = dsPPartsQty
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                  end>
                NewItemRow.InfoText = 'Click here to add Special Hardware'
                NewItemRow.Visible = True
                OptionsBehavior.FocusCellOnTab = True
                OptionsBehavior.FocusFirstCellOnNewRecord = True
                OptionsBehavior.GoToNextCellOnEnter = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.Deleting = False
                OptionsView.CellAutoHeight = True
                OptionsView.ColumnAutoWidth = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
                Styles.Header = dmPartsQtyDataEntry.styBold
                OnColumnHeaderClick = tvSHPartsQtyColumnHeaderClick
                object tvPPartsQtyPartsQtyID: TcxGridDBColumn
                  DataBinding.FieldName = 'PartsQtyID'
                  Visible = False
                end
                object tvPPartsQtyJobID: TcxGridDBColumn
                  DataBinding.FieldName = 'JobID'
                  Visible = False
                end
                object tvPPartsQtyPartID: TcxGridDBColumn
                  Caption = 'Part'
                  DataBinding.FieldName = 'PartID'
                  Width = 143
                end
                object tvPPartsQtyTotalPartQty: TcxGridDBColumn
                  Caption = 'Qty'
                  DataBinding.FieldName = 'TotalPartQty'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = ',0;(,0)'
                  HeaderAlignmentHorz = taCenter
                  Width = 49
                end
                object tvPPartsQtyComments: TcxGridDBColumn
                  Caption = 'Description'
                  DataBinding.FieldName = 'Comments'
                  PropertiesClassName = 'TcxMemoProperties'
                  Width = 244
                end
              end
              object lvPPartsQty: TcxGridLevel
                Caption = 'Parts'
                GridView = tvPPartsQty
              end
            end
          end
          object pnlCustom: TJvCaptionPanel
            Left = 1
            Top = 1
            Width = 520
            Height = 335
            Align = alLeft
            Buttons = []
            Caption = '(3) Wood Options'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            ParentShowHint = False
            PopupMenu = pmPrintPartsCheckList
            Resizable = False
            ShowHint = True
            TabOrder = 1
            DesignSize = (
              514
              329)
            object btnPostCI: TSpeedButton
              Left = 327
              Top = 2
              Width = 20
              Height = 20
              Hint = 'Post Wood options'
              Anchors = [akTop, akRight]
              Glyph.Data = {
                0E070000424D0E0700000000000036040000280000001B0000001A0000000100
                080000000000D8020000C40E0000C40E00000001000000010000006B00000073
                0000007B000000840000008C000029B5520029BD520031BD5A0031C65A0031C6
                630031CE630039CE630039CE6B0039D66B0042D66B0042D6730042DE73004ADE
                73004AD67B0042DE7B004ADE7B0052DE7B004AE77B0052E77B00FF00FF004AE7
                840052E784005AE784005AEF84005AEF8C006BE78C0063EF8C006BEF940073EF
                940073EF9C007BEF9C007BF79C0084EFA50084F7A5008CF7A5008CF7AD0094F7
                AD0094FFAD0094FFB5009CFFB500ADFFC6000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000181818181818
                1818181818181818181818181818181818181818180018181818181818181818
                0202010101010118181818181818181818001818181818181818181802120807
                070501181818181818181818180018181818181818181818021E0D0B0A080118
                181818181818181818001818181818181818181802200F0D0B08011818181818
                181818181800181818181818181818180221100D0C0901181818181818181818
                1800181818181818181818180222110D0D090118181818181818181818001818
                18181818181818180223140D0D09011818181818181818181800181818181818
                181818180226170F0D0901181818181818181818180018181818181818181818
                02201A0F0D0B0118181818181818181818001804030303030303030302161410
                0D0B01010101010101010000180018042B1B101110101010101313100F0D0C0B
                0B0B0B0909090500180018042B231B1A1A1A1A171617161010100E0D0D0D0D0D
                0C0A0600180018042C2827272626262626241F171614171B1B151414100D0701
                180018042D2C2C2C2C2C2C2C2C29241A16131924262523222120140118001804
                0404040404040403032C241A1410020202020202010101011800181818181818
                18181818032C261A160E02181818181818181818180018181818181818181818
                032C261A160E02181818181818181818180018181818181818181818042C261C
                170F02181818181818181818180018181818181818181818042C261D160E0318
                1818181818181818180018181818181818181818042C261D160E031818181818
                18181818180018181818181818181818042C271F1A0F03181818181818181818
                180018181818181818181818042C282623150318181818181818181818001818
                1818181818181818042D2C2B2B2A031818181818181818181800181818181818
                1818181804040403030303181818181818181818180018181818181818181818
                181818181818181818181818181818181800}
              OnClick = btnPostCIClick
            end
            object grdCIPartsQty: TcxGrid
              Left = 1
              Top = 51
              Width = 512
              Height = 277
              Align = alClient
              TabOrder = 0
              LookAndFeel.ScrollbarMode = sbmClassic
              object tvCIPartsQty: TcxGridDBTableView
                OnEditing = tvCIPartsQtyEditing
                DataController.DataSource = dsCIPartsQty
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    Column = tvCIPartsQtyPartID
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvCIPartsQtyTotalPartQty
                  end>
                NewItemRow.InfoText = 'Click here to add Wood Options'
                NewItemRow.Visible = True
                OptionsBehavior.FocusCellOnTab = True
                OptionsBehavior.FocusFirstCellOnNewRecord = True
                OptionsBehavior.GoToNextCellOnEnter = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.Deleting = False
                OptionsView.CellAutoHeight = True
                OptionsView.ColumnAutoWidth = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
                Styles.Header = dmPartsQtyDataEntry.styBold
                OnColumnHeaderClick = tvSHPartsQtyColumnHeaderClick
                object tvCIPartsQtyPartsQtyID: TcxGridDBColumn
                  DataBinding.FieldName = 'PartsQtyID'
                  Visible = False
                  Width = 71
                end
                object tvCIPartsQtyJobID: TcxGridDBColumn
                  DataBinding.FieldName = 'JobID'
                  Visible = False
                  Width = 74
                end
                object tvCIPartsQtyPartID: TcxGridDBColumn
                  Caption = 'Part'
                  DataBinding.FieldName = 'PartID'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.KeyFieldNames = 'PartID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'Part'
                    end>
                  Properties.ListSource = dsCIParts
                  Width = 154
                end
                object tvCIPartsQtyTotalPartQty: TcxGridDBColumn
                  Caption = 'Qty'
                  DataBinding.FieldName = 'TotalPartQty'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.AssignedValues.EditFormat = True
                  Properties.DisplayFormat = ',0;(,0)'
                  HeaderAlignmentHorz = taCenter
                  Width = 50
                end
                object tvCIPartsQtyComments: TcxGridDBColumn
                  Caption = 'Description'
                  DataBinding.FieldName = 'Comments'
                  PropertiesClassName = 'TcxMemoProperties'
                  Width = 229
                end
              end
              object lvCIPartsQty: TcxGridLevel
                Caption = 'Parts'
                GridView = tvCIPartsQty
              end
            end
            object pcWoodOptions: TcxPageControl
              Left = 1
              Top = 24
              Width = 512
              Height = 27
              Align = alTop
              TabOrder = 1
              Properties.ActivePage = tsWOAll
              Properties.CustomButtons.Buttons = <>
              OnClick = pcWoodOptionsClick
              ClientRectBottom = 27
              ClientRectRight = 512
              ClientRectTop = 24
              object tsWOAll: TcxTabSheet
                Caption = 'Parts'
                ImageIndex = 0
              end
            end
          end
        end
        object pnlSections4and5: TPanel
          Left = 1
          Top = 544
          Width = 1086
          Height = 290
          Align = alBottom
          TabOrder = 2
          object Splitter5: TSplitter
            Left = 521
            Top = 1
            Height = 288
            ExplicitLeft = 688
            ExplicitTop = 88
            ExplicitHeight = 100
          end
          object pnlMiscTaskHours: TJvCaptionPanel
            Left = 524
            Top = 1
            Width = 586
            Height = 288
            Align = alClient
            Buttons = []
            Caption = '(6) Misc Task Hours'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            ParentShowHint = False
            PopupMenu = pmPrintPartsCheckList
            Resizable = False
            ShowHint = True
            TabOrder = 0
            ExplicitWidth = 561
            DesignSize = (
              555
              282)
            object btnPostMT: TSpeedButton
              Left = 359
              Top = 2
              Width = 20
              Height = 20
              Hint = 'Post Misc Tasks'
              Anchors = [akTop, akRight]
              Glyph.Data = {
                0E070000424D0E0700000000000036040000280000001B0000001A0000000100
                080000000000D8020000C40E0000C40E00000001000000010000006B00000073
                0000007B000000840000008C000029B5520029BD520031BD5A0031C65A0031C6
                630031CE630039CE630039CE6B0039D66B0042D66B0042D6730042DE73004ADE
                73004AD67B0042DE7B004ADE7B0052DE7B004AE77B0052E77B00FF00FF004AE7
                840052E784005AE784005AEF84005AEF8C006BE78C0063EF8C006BEF940073EF
                940073EF9C007BEF9C007BF79C0084EFA50084F7A5008CF7A5008CF7AD0094F7
                AD0094FFAD0094FFB5009CFFB500ADFFC6000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000181818181818
                1818181818181818181818181818181818181818180018181818181818181818
                0202010101010118181818181818181818001818181818181818181802120807
                070501181818181818181818180018181818181818181818021E0D0B0A080118
                181818181818181818001818181818181818181802200F0D0B08011818181818
                181818181800181818181818181818180221100D0C0901181818181818181818
                1800181818181818181818180222110D0D090118181818181818181818001818
                18181818181818180223140D0D09011818181818181818181800181818181818
                181818180226170F0D0901181818181818181818180018181818181818181818
                02201A0F0D0B0118181818181818181818001804030303030303030302161410
                0D0B01010101010101010000180018042B1B101110101010101313100F0D0C0B
                0B0B0B0909090500180018042B231B1A1A1A1A171617161010100E0D0D0D0D0D
                0C0A0600180018042C2827272626262626241F171614171B1B151414100D0701
                180018042D2C2C2C2C2C2C2C2C29241A16131924262523222120140118001804
                0404040404040403032C241A1410020202020202010101011800181818181818
                18181818032C261A160E02181818181818181818180018181818181818181818
                032C261A160E02181818181818181818180018181818181818181818042C261C
                170F02181818181818181818180018181818181818181818042C261D160E0318
                1818181818181818180018181818181818181818042C261D160E031818181818
                18181818180018181818181818181818042C271F1A0F03181818181818181818
                180018181818181818181818042C282623150318181818181818181818001818
                1818181818181818042D2C2B2B2A031818181818181818181800181818181818
                1818181804040403030303181818181818181818180018181818181818181818
                181818181818181818181818181818181800}
              OnClick = btnPostMTClick
              ExplicitLeft = 309
            end
            object grdMTPartsQty: TcxGrid
              Left = 1
              Top = 24
              Width = 553
              Height = 257
              Align = alClient
              TabOrder = 0
              LookAndFeel.ScrollbarMode = sbmClassic
              RootLevelOptions.DetailTabsPosition = dtpTop
              object tvMTPartsQty: TcxGridDBTableView
                DataController.DataSource = dsMTPartsQty
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                  end>
                NewItemRow.InfoText = 'Click here to add Special Hardware'
                NewItemRow.Visible = True
                OptionsBehavior.FocusCellOnTab = True
                OptionsBehavior.FocusFirstCellOnNewRecord = True
                OptionsBehavior.GoToNextCellOnEnter = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.Deleting = False
                OptionsView.CellAutoHeight = True
                OptionsView.ColumnAutoWidth = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
                Styles.Header = dmPartsQtyDataEntry.styBold
                OnColumnHeaderClick = tvSHPartsQtyColumnHeaderClick
                object tvMTPartsQtyPartsQtyID: TcxGridDBColumn
                  DataBinding.FieldName = 'PartsQtyID'
                  Visible = False
                end
                object tvMTPartsQtyJobID: TcxGridDBColumn
                  DataBinding.FieldName = 'JobID'
                  Visible = False
                end
                object tvMTPartsQtyPartID: TcxGridDBColumn
                  Caption = 'Part'
                  DataBinding.FieldName = 'PartID'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.KeyFieldNames = 'PartID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'Part'
                    end>
                  Properties.ListSource = dsMTParts
                  Width = 147
                end
                object tvMTPartsQtyTotalPartQty: TcxGridDBColumn
                  Caption = 'Qty'
                  DataBinding.FieldName = 'TotalPartQty'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.00;(,0.00)'
                  HeaderAlignmentHorz = taCenter
                  Width = 48
                end
                object tvMTPartsQtyComments: TcxGridDBColumn
                  Caption = 'Description'
                  DataBinding.FieldName = 'Comments'
                  PropertiesClassName = 'TcxMemoProperties'
                  Width = 241
                end
              end
              object lvMTPartsQty: TcxGridLevel
                Caption = 'Parts'
                GridView = tvMTPartsQty
              end
            end
          end
          object pnlSpecialHardware: TJvCaptionPanel
            Left = 1
            Top = 1
            Width = 520
            Height = 288
            Align = alLeft
            Buttons = []
            Caption = '(5) Special Hardware'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            ParentShowHint = False
            PopupMenu = pmPrintPartsCheckList
            Resizable = False
            ShowHint = True
            TabOrder = 1
            DesignSize = (
              514
              282)
            object btnPostSH: TSpeedButton
              Left = 327
              Top = 2
              Width = 20
              Height = 20
              Hint = 'Post Special Hardware'
              Anchors = [akTop, akRight]
              Glyph.Data = {
                0E070000424D0E0700000000000036040000280000001B0000001A0000000100
                080000000000D8020000C40E0000C40E00000001000000010000006B00000073
                0000007B000000840000008C000029B5520029BD520031BD5A0031C65A0031C6
                630031CE630039CE630039CE6B0039D66B0042D66B0042D6730042DE73004ADE
                73004AD67B0042DE7B004ADE7B0052DE7B004AE77B0052E77B00FF00FF004AE7
                840052E784005AE784005AEF84005AEF8C006BE78C0063EF8C006BEF940073EF
                940073EF9C007BEF9C007BF79C0084EFA50084F7A5008CF7A5008CF7AD0094F7
                AD0094FFAD0094FFB5009CFFB500ADFFC6000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000181818181818
                1818181818181818181818181818181818181818180018181818181818181818
                0202010101010118181818181818181818001818181818181818181802120807
                070501181818181818181818180018181818181818181818021E0D0B0A080118
                181818181818181818001818181818181818181802200F0D0B08011818181818
                181818181800181818181818181818180221100D0C0901181818181818181818
                1800181818181818181818180222110D0D090118181818181818181818001818
                18181818181818180223140D0D09011818181818181818181800181818181818
                181818180226170F0D0901181818181818181818180018181818181818181818
                02201A0F0D0B0118181818181818181818001804030303030303030302161410
                0D0B01010101010101010000180018042B1B101110101010101313100F0D0C0B
                0B0B0B0909090500180018042B231B1A1A1A1A171617161010100E0D0D0D0D0D
                0C0A0600180018042C2827272626262626241F171614171B1B151414100D0701
                180018042D2C2C2C2C2C2C2C2C29241A16131924262523222120140118001804
                0404040404040403032C241A1410020202020202010101011800181818181818
                18181818032C261A160E02181818181818181818180018181818181818181818
                032C261A160E02181818181818181818180018181818181818181818042C261C
                170F02181818181818181818180018181818181818181818042C261D160E0318
                1818181818181818180018181818181818181818042C261D160E031818181818
                18181818180018181818181818181818042C271F1A0F03181818181818181818
                180018181818181818181818042C282623150318181818181818181818001818
                1818181818181818042D2C2B2B2A031818181818181818181800181818181818
                1818181804040403030303181818181818181818180018181818181818181818
                181818181818181818181818181818181800}
              OnClick = btnPostSHClick
            end
            object grdSHPartsQty: TcxGrid
              Left = 1
              Top = 24
              Width = 512
              Height = 257
              Align = alClient
              TabOrder = 0
              LookAndFeel.ScrollbarMode = sbmClassic
              RootLevelOptions.DetailTabsPosition = dtpTop
              object tvSHPartsQty: TcxGridDBTableView
                OnEditing = tvSHPartsQtyEditing
                DataController.DataSource = dsSHPartsQty
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    Column = tvSHPartsQtyPartID
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvSHPartsQtyTotalPartQty
                  end>
                NewItemRow.InfoText = 'Click here to add Special Hardware'
                NewItemRow.Visible = True
                OptionsBehavior.FocusCellOnTab = True
                OptionsBehavior.FocusFirstCellOnNewRecord = True
                OptionsBehavior.GoToNextCellOnEnter = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.Deleting = False
                OptionsView.CellAutoHeight = True
                OptionsView.ColumnAutoWidth = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
                Styles.Header = dmPartsQtyDataEntry.styBold
                OnColumnHeaderClick = tvSHPartsQtyColumnHeaderClick
                object tvSHPartsQtyPartsQtyID: TcxGridDBColumn
                  DataBinding.FieldName = 'PartsQtyID'
                  Visible = False
                  Width = 71
                end
                object tvSHPartsQtyJobID: TcxGridDBColumn
                  DataBinding.FieldName = 'JobID'
                  Visible = False
                  Width = 74
                end
                object tvSHPartsQtyPartID: TcxGridDBColumn
                  Caption = 'Part'
                  DataBinding.FieldName = 'PartID'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.KeyFieldNames = 'PartID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'Part'
                    end>
                  Properties.ListSource = dsSHParts
                  Width = 171
                end
                object tvSHPartsQtyTotalPartQty: TcxGridDBColumn
                  Caption = 'Qty'
                  DataBinding.FieldName = 'TotalPartQty'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.AssignedValues.EditFormat = True
                  Properties.DisplayFormat = ',0;(,0)'
                  HeaderAlignmentHorz = taCenter
                  Width = 47
                end
                object tvSHPartsQtyComments: TcxGridDBColumn
                  Caption = 'Description'
                  DataBinding.FieldName = 'Comments'
                  PropertiesClassName = 'TcxMemoProperties'
                  Width = 215
                end
              end
              object lvSHPartsQty: TcxGridLevel
                Caption = 'Parts'
                GridView = tvSHPartsQty
              end
            end
          end
        end
      end
    end
    object tsTasks: TcxTabSheet
      Caption = 'Tasks'
      ImageIndex = 1
      object grdTasks: TcxGrid
        Left = 0
        Top = 0
        Width = 1564
        Height = 835
        Align = alClient
        TabOrder = 0
        object tvTasks: TcxGridDBTableView
          OnEditing = tvTasksEditing
          DataController.DataSource = dsTasks
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ManufID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = tvTasksSort_Dept
            end
            item
              Format = ',0.00'
              Kind = skSum
              Position = spFooter
              Column = tvTasksTotalBaselineHours
            end
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = tvTasksDepartment
            end
            item
              Format = ',0;-0'
              Kind = skSum
              Position = spFooter
              Column = tvTasksAdjTask
            end
            item
              Format = ',0'
              Kind = skSum
              Position = spFooter
              Column = tvTasksTotalTaskQty
            end
            item
              Format = ',0'
              Kind = skSum
              Position = spFooter
              Column = tvTasksCompletedTaskQty
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvTasksSort_Dept
            end
            item
              Format = ',0.00'
              Kind = skSum
              Column = tvTasksTotalBaselineHours
            end
            item
              Format = ',0'
              Kind = skCount
              Column = tvTasksDepartment
            end
            item
              Format = ',0;,-0'
              Kind = skSum
              Column = tvTasksAdjTask
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvTasksTotalTaskQty
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvTasksCompletedTaskQty
            end>
          DateTimeHandling.IgnoreTimeForFiltering = True
          Filtering.ColumnFilteredItemsList = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupFooters = gfAlwaysVisible
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
          Styles.Header = dmPartsQtyDataEntry.styBold
          OnCustomDrawColumnHeader = tvTasksCustomDrawColumnHeader
          object tvTasksManufID: TcxGridDBColumn
            Caption = 'Manuf ID'
            DataBinding.FieldName = 'ManufID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTasksJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTasksPartID: TcxGridDBColumn
            DataBinding.FieldName = 'PartID'
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksConstructionType: TcxGridDBColumn
            Caption = 'Construction Type'
            DataBinding.FieldName = 'ConstructionType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvTasksPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            Width = 145
          end
          object tvTasksFinishType: TcxGridDBColumn
            Caption = 'Finish Type'
            DataBinding.FieldName = 'FinishType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksLaborID: TcxGridDBColumn
            Caption = 'Labor ID'
            DataBinding.FieldName = 'LaborID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvTasksDepartment: TcxGridDBColumn
            DataBinding.FieldName = 'Department'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 140
          end
          object tvTasksSort_Dept: TcxGridDBColumn
            Caption = 'Department(Sort)'
            DataBinding.FieldName = 'Sort_Dept'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupIndex = 0
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 141
          end
          object tvTasksComments: TcxGridDBColumn
            Caption = 'Description'
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvTasksWorkCell: TcxGridDBColumn
            Caption = 'Work Cell'
            DataBinding.FieldName = 'WorkCell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 69
          end
          object tvTasksTask_Group: TcxGridDBColumn
            Caption = 'Work Station'
            DataBinding.FieldName = 'Task_Group'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksTask_Type: TcxGridDBColumn
            Caption = 'Task Type'
            DataBinding.FieldName = 'Task_Type'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 137
          end
          object tvTasksTotalTaskQty: TcxGridDBColumn
            Caption = 'Total Qty'
            DataBinding.FieldName = 'TotalTaskQty'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 92
          end
          object tvTasksCompletedTaskQty: TcxGridDBColumn
            Caption = 'Completed Qty'
            DataBinding.FieldName = 'CompletedTaskQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 87
          end
          object tvTasksRemainingTaskQty: TcxGridDBColumn
            Caption = 'Remaining Qty'
            DataBinding.FieldName = 'RemainingTaskQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksPercentComplete: TcxGridDBColumn
            Caption = '% Complete'
            DataBinding.FieldName = 'PercentComplete'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 2
            Properties.DisplayFormat = ',0.00;(,0.00)'
            OnGetDisplayText = tvTasksPercentCompleteGetDisplayText
            HeaderAlignmentHorz = taCenter
            Width = 88
          end
          object tvTasksTotalBaselineMins: TcxGridDBColumn
            Caption = 'Total Baseline Mins'
            DataBinding.FieldName = 'TotalBaselineMins'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0;(,0)'
            OnGetDisplayText = tvTasksTotalBaselineMinsGetDisplayText
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 88
          end
          object tvTasksTaskCompleteDate: TcxGridDBColumn
            Caption = 'Task Complete Date'
            DataBinding.FieldName = 'TaskCompleteDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yyyy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvTasksTotalBaselineHours: TcxGridDBColumn
            Caption = 'Total Baseline Hours'
            DataBinding.FieldName = 'TotalBaselineHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 89
          end
          object tvTasksPartType: TcxGridDBColumn
            DataBinding.FieldName = 'PartType'
            Visible = False
            Width = 100
          end
          object tvTasksWorkStation: TcxGridDBColumn
            DataBinding.FieldName = 'WorkStation'
            Visible = False
            Width = 100
          end
          object tvTasksSchedule: TcxGridDBColumn
            DataBinding.FieldName = 'Schedule'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksStartRange: TcxGridDBColumn
            Caption = 'Task Start'
            DataBinding.FieldName = 'StartRange'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            HeaderAlignmentHorz = taCenter
            Width = 66
          end
          object tvTasksJobSchedule_Adj: TcxGridDBColumn
            Caption = 'Task Schedule'
            DataBinding.FieldName = 'JobSchedule_Adj'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            HeaderAlignmentHorz = taCenter
            Width = 66
          end
          object tvTasksActualCumulativeTaskExclEng: TcxGridDBColumn
            Caption = 'Adjusted Cumulative Total'
            DataBinding.FieldName = 'ActualCumulativeTaskExclEng'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            HeaderAlignmentHorz = taCenter
            Width = 89
          end
          object tvTasksAdjTask: TcxGridDBColumn
            Caption = 'Adj. Task'
            DataBinding.FieldName = 'Adj_Task'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;-,0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 66
          end
        end
        object lvTasks: TcxGridLevel
          Caption = 'Tasks'
          GridView = tvTasks
        end
      end
    end
    object tsChangeLog: TcxTabSheet
      Caption = 'ChangeLog'
      ImageIndex = 2
      object grdChangeLog: TcxGrid
        Left = 0
        Top = 0
        Width = 1589
        Height = 835
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 1564
        object tvChangeLog: TcxGridDBTableView
          OnEditing = tvChangeLogEditing
          DataController.DataSource = dsChangeLog
          Styles.ContentOdd = dmPartsQtyDataEntry.styOdd
          Styles.Header = dmPartsQtyDataEntry.styBold
          object tvChangeLogID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 94
          end
          object tvChangeLogManufID: TcxGridDBColumn
            DataBinding.FieldName = 'ManufID'
            SortIndex = 0
            SortOrder = soAscending
            Width = 83
          end
          object tvChangeLogJobID: TcxGridDBColumn
            Caption = 'Job ID'
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 64
          end
          object tvChangeLogDepartment: TcxGridDBColumn
            DataBinding.FieldName = 'Department'
            Width = 142
          end
          object tvChangeLogLaborID: TcxGridDBColumn
            DataBinding.FieldName = 'LaborID'
            Width = 80
          end
          object tvChangeLogWorkcell: TcxGridDBColumn
            DataBinding.FieldName = 'Workcell'
            Width = 69
          end
          object tvChangeLogTask: TcxGridDBColumn
            DataBinding.FieldName = 'Task'
            Width = 141
          end
          object tvChangeLogDescription: TcxGridDBColumn
            DataBinding.FieldName = 'Description'
            Width = 127
          end
          object tvChangeLogOldValue: TcxGridDBColumn
            Caption = 'Old Value'
            DataBinding.FieldName = 'OldValue'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvChangeLogNewValue: TcxGridDBColumn
            Caption = 'New Value'
            DataBinding.FieldName = 'NewValue'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvChangeLogDifference: TcxGridDBColumn
            DataBinding.FieldName = 'Difference'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvChangeLogLoggedInBy: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'LoggedInBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 99
          end
          object tvChangeLogLoggedInDate: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'LoggedInDate'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 131
          end
          object tvChangeLogStaticLaborRate: TcxGridDBColumn
            DataBinding.FieldName = 'StaticLaborRate'
            Visible = False
            Width = 73
          end
          object tvChangeLogTaskCompleteDate: TcxGridDBColumn
            Caption = 'Task Complete Date'
            DataBinding.FieldName = 'TaskCompleteDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            HeaderAlignmentHorz = taCenter
            Width = 139
          end
          object tvChangeLogProdBaseline: TcxGridDBColumn
            Caption = 'Baseline'
            DataBinding.FieldName = 'ProdBaseline'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object tvChangeLogProdBaselineHrs: TcxGridDBColumn
            Caption = 'Baseline Hrs'
            DataBinding.FieldName = 'ProdBaselineHrs'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            Width = 94
          end
          object tvChangeLogSchedule: TcxGridDBColumn
            DataBinding.FieldName = 'Schedule'
            Width = 90
          end
          object tvChangeLogWorkstation: TcxGridDBColumn
            DataBinding.FieldName = 'Workstation'
            Visible = False
            Width = 111
          end
        end
        object lvChangeLog: TcxGridLevel
          GridView = tvChangeLog
        end
      end
    end
  end
  object qryJobData: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Job_Name'#13#10#9',LongLeadMaterial'#13#10 +
      #9',LongLeadComments'#13#10#9',LF_Size_Final'#13#10#9',Construction_Type'#13#10#9',Cont' +
      'ractor'#13#10#9',Job_Location '#13#10#9',Closed_by_Mfg'#13#10#9',Mfg_Start'#13#10#9',Sales_I' +
      'nitial'#13#10#9',Finalized_Sales'#13#10#9',Finalized_Sales_Amount'#13#10#9',Finish_Ty' +
      'pe'#13#10#9',Wood_Type_Final'#13#10#9',CAST(CASE WHEN Shipped IS NULL THEN 0 E' +
      'LSE 1 END AS BIT) AS HasShipped'#13#10'FROM PCJobData'#13#10'WHERE ID = :Job' +
      'ID '
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3881360000c
      end>
    Left = 128
    Top = 128
  end
  object dsJobData: TDataSource
    DataSet = qryJobData
    Left = 184
    Top = 128
  end
  object qrySHParts: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT SH.ConstructionTypeID'#13#10'      ,SH.ConstructionType'#13#10'      ' +
      ',SH.PartID'#13#10'      ,SH.Part'#13#10'      ,SH.PartTypeID'#13#10'      ,SH.Part' +
      'Type'#13#10'      ,SH.Active'#13#10'      ,SH.DisplaySequence'#13#10'      ,SH.Max' +
      'Value'#13#10'      ,CASE WHEN PT.PartID IS NULL THEN 0 ELSE 1 END AS B' +
      'ridgeTasks'#13#10'      ,SH.Category'#13#10'FROM _vMfgSpecialHardwareParts S' +
      'H'#13#10#9'LEFT OUTER JOIN (SELECT DISTINCT PartID FROM _vMfgPartsTasks' +
      ')  PT ON PT.PartID = SH.PartID'#13#10'WHERE SH.ConstructionTypeID = :C' +
      'onstructionTypeID'#13#10'ORDER BY SH.Part'
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 500
    Top = 684
  end
  object dsSHParts: TDataSource
    DataSet = cdsSHParts
    Left = 596
    Top = 684
  end
  object datSHPartsQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    AfterOpen = datSHPartsQtyAfterOpen
    BeforePost = datSHPartsQtyBeforePost
    AfterPost = datCTPartsQtyAfterPost
    OnNewRecord = datCTPartsQtyNewRecord
    CommandText = 
      'SELECT PQ.PartsQtyID'#13#10#9',PQ.JobID'#13#10#9',PQ.PartID'#13#10#9',PQ.TotalPartQty' +
      #13#10#9',PQ.Comments'#13#10#9',CP.PartTypeID'#13#10#9',CP.Category'#13#10'FROM _MfgPartsQ' +
      'ty AS PQ'#13#10'INNER JOIN _vMfgConstructionParts AS CP ON PQ.PartID =' +
      ' CP.PartID'#13#10'WHERE CP.PartTypeID = 2'#13#10#9'AND (PQ.JobID = :JobID)'#13#10
    IndexFieldNames = 'JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 391815
      end>
    Left = 500
    Top = 720
  end
  object datSHTasksQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'      ,[ChangeLog]'#13#10'      ,[Schedule]'#13#10'      ,[Department]' +
      #13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 500
    Top = 751
  end
  object dspSHTasksQty: TDataSetProvider
    DataSet = datSHTasksQty
    Left = 532
    Top = 751
  end
  object cdsSHTasksQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSHTasksQty'
    BeforePost = cdsCTTasksQtyBeforePost
    OnNewRecord = cdsCTTasksQtyNewRecord
    Left = 564
    Top = 751
  end
  object dsSHPartsQty: TDataSource
    DataSet = datSHPartsQty
    Left = 532
    Top = 720
  end
  object dsSHTasksQty: TDataSource
    DataSet = cdsSHTasksQty
    Left = 596
    Top = 751
  end
  object qrySHTasksQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' TQ.JobID'#13#10#9',TQ.PartID'#13#10#9',TQ.Task_ID AS LaborID'#13#10#9',TQ.' +
      'TotalQty AS TotalTaskQty'#13#10#9',TQ.RemainingQty AS RemainingTaskQty'#13 +
      #10#9',TQ.PercentComplete'#13#10#9',TQ.CompletedQty AS CompletedTaskQty'#13#10#9',' +
      'CP.Part'#13#10#9',CP.PartType'#13#10#9',MT.Sort_Dept'#13#10#9',MT.WorkStation'#13#10#9',MT.T' +
      'ask_Type'#13#10#9',MT.WorkCell'#13#10#9',MT.Task_Group'#13#10#9',MT.Department'#13#10#9',TQ.' +
      'TotalQty / MT.Baseline_UnitsPerHour AS TotalBaselineHours'#13#10'FROM ' +
      '[Manuf_Task_Quantities]  TQ'#13#10#9'INNER JOIN _vMfgSpecialHardwarePar' +
      'ts CP ON CP.PartID = TQ.PartID'#13#10#9'INNER JOIN _vMfgTasks MT ON MT.' +
      'LaborID = TQ.Task_ID'#13#10'WHERE JobID  = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '391098'
      end>
    Left = 640
    Top = 720
  end
  object dsSHPartsTasksQty: TDataSource
    DataSet = qrySHTasksQty
    Left = 672
    Top = 720
  end
  object qryCIParts: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CI.ConstructionTypeID'#13#10'      ,CI.ConstructionType'#13#10'      ' +
      ',CI.PartID'#13#10'      ,CI.Part'#13#10'      ,CI.PartTypeID'#13#10'      ,CI.Part' +
      'Type'#13#10'      ,CI.Active'#13#10'      ,CI.DisplaySequence'#13#10'      ,CI.Max' +
      'Value'#13#10'      ,CASE WHEN PT.PartID IS NULL THEN 0 ELSE 1 END AS B' +
      'ridgeTasks'#13#10'      ,CI.Category'#13#10'FROM _vMfgCustomParts CI'#13#10#9'INNER' +
      ' JOIN (SELECT DISTINCT PartID FROM _vMfgPartsTasks)  PT ON PT.Pa' +
      'rtID = CI.PartID'#13#10'WHERE CI.ConstructionTypeID = :ConstructionTyp' +
      'eID'#13#10'ORDER BY CI.Part'
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 512
    Top = 376
  end
  object dsCIParts: TDataSource
    DataSet = cdsCIParts
    Left = 608
    Top = 376
  end
  object datCIPartsQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    AfterOpen = datCIPartsQtyAfterOpen
    BeforePost = datCIPartsQtyBeforePost
    AfterPost = datCTPartsQtyAfterPost
    OnNewRecord = datCTPartsQtyNewRecord
    CommandText = 
      'SELECT PQ.PartsQtyID'#13#10#9',PQ.JobID'#13#10#9',PQ.PartID'#13#10#9',PQ.TotalPartQty' +
      #13#10#9',PQ.Comments'#13#10#9',CP.PartTypeID'#13#10#9',CP.Category'#13#10'FROM _MfgPartsQ' +
      'ty AS PQ'#13#10#9'INNER JOIN _vMfgConstructionParts AS CP ON PQ.PartID ' +
      '= CP.PartID'#13#10'WHERE CP.PartTypeID = 1 AND PQ.JobID = :JobID'#13#10
    IndexFieldNames = 'JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 391815
      end>
    Left = 512
    Top = 408
  end
  object datCITasksQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'      ,[ChangeLog]'#13#10'      ,[Schedule]'#13#10'      ,[Department]' +
      #13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 512
    Top = 439
  end
  object dspCITasksQty: TDataSetProvider
    DataSet = datCITasksQty
    Left = 544
    Top = 439
  end
  object cdsCITasksQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCITasksQty'
    BeforePost = cdsCTTasksQtyBeforePost
    OnNewRecord = cdsCTTasksQtyNewRecord
    Left = 576
    Top = 439
  end
  object dsCIPartsQty: TDataSource
    DataSet = datCIPartsQty
    Left = 544
    Top = 408
  end
  object dsCITasksQty: TDataSource
    DataSet = cdsCITasksQty
    Left = 608
    Top = 439
  end
  object qryPartsTasks: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' [PartsTasksID]'#13#10#9',[PartID]'#13#10#9',[LaborID]'#13#10#9',[Multiplier' +
      ']'#13#10#9',[ConstructionType]'#13#10#9',[Part]'#13#10#9',[Sort_Dept]'#13#10#9',[Department]' +
      #13#10#9',[WorkCell]'#13#10#9',[Workstation]'#13#10#9',[Task_Type]'#13#10'FROM [mpcs].[dbo' +
      '].[_vMfgPartsTasks]'#13#10'WHERE PartID = :PartID'
    Parameters = <
      item
        Name = 'PartID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 1
      end>
    Left = 244
    Top = 408
  end
  object dsPartsTasks: TDataSource
    DataSet = qryPartsTasks
    Left = 212
    Top = 408
  end
  object qryCITasksQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' TQ.JobID'#13#10#9',TQ.PartID'#13#10#9',TQ.Task_ID AS LaborID'#13#10#9',TQ.' +
      'TotalQty AS TotalTaskQty'#13#10#9',TQ.RemainingQty AS RemainingTaskQty'#13 +
      #10#9',TQ.PercentComplete'#13#10#9',TQ.CompletedQty AS CompletedTaskQty'#13#10#9',' +
      'CP.Part'#13#10#9',CP.PartType'#13#10#9',MT.Sort_Dept'#13#10#9',MT.WorkStation'#13#10#9',MT.T' +
      'ask_Type'#13#10#9',MT.WorkCell'#13#10#9',MT.Task_Group'#13#10#9',MT.Department'#13#10#9',TQ.' +
      'TotalQty / MT.Baseline_UnitsPerHour AS TotalBaselineHours'#13#10'FROM ' +
      '[Manuf_Task_Quantities]  TQ'#13#10#9'INNER JOIN _vMfgCustomParts CP ON ' +
      'CP.PartID = TQ.PartID'#13#10#9'INNER JOIN _vMfgTasks MT ON MT.LaborID =' +
      ' TQ.Task_ID'#13#10'WHERE JobID  = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '391098'
      end>
    Left = 656
    Top = 408
  end
  object dsCIPartsTasksQty: TDataSource
    DataSet = qryCITasksQty
    Left = 688
    Top = 408
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 837
    Top = 296
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdTasks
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
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45642.349162569440000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object datTasks: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    BeforePost = datTasksBeforePost
    CommandText = 
      'SELECT '#13#10#9'TQ.ManufID'#13#10#9',TQ.JobID'#13#10#9',TQ.PartID'#13#10#9',CAST(TQ.Task_ID' +
      ' AS INT) AS LaborID'#13#10#9',TQ.TotalQty AS TotalTaskQty'#13#10#9',TQ.Remaini' +
      'ngQty AS RemainingTaskQty'#13#10#9',TQ.PercentComplete'#13#10#9',TQ.Schedule'#13#10 +
      #9',TQ.Adj_Task'#13#10#9',TQ.CompletedQty AS CompletedTaskQty'#13#10#9',TQ.TaskC' +
      'ompleteDate'#13#10#9',CP.Part'#13#10#9',CP.PartType'#13#10#9',CP.FinishType'#13#10#9',CP.Con' +
      'structionType'#13#10#9',MT.Sort_Dept'#13#10#9',MT.WorkStation'#13#10#9',MT.Task_Type'#13 +
      #10#9',MT.WorkCell'#13#10#9',MT.Task_Group'#13#10#9',MT.Department'#13#10#9',TQ.TotalQty ' +
      '/ MT.Baseline_UnitsPerHour AS TotalBaselineHours'#13#10#9',(TQ.TotalQty' +
      ' / MT.Baseline_UnitsPerHour) * 60 AS TotalBaselineMins'#13#10#9',TQ.Act' +
      'ualCumulativeTaskExclEng'#13#10#9',MT.StartRange'#13#10#9',(SELECT JobSchedule' +
      ' FROM PCJObData WHERE ID = TQ.JoBID) - MT.StartRange - ISNULL(TQ' +
      '.Adj_Task, 0) AS JobSchedule_Adj'#13#10#9',CAST(PQ.Comments AS VARCHAR(' +
      '500)) AS Comments'#13#10'FROM [Manuf_Task_Quantities]  TQ'#13#10#9'LEFT OUTER' +
      ' JOIN _vMfgConstructionParts CP ON CP.PartID = TQ.PartID'#13#10#9'INNER' +
      ' JOIN _vMfgTasks MT ON MT.LaborID = TQ.Task_ID'#13#10#9'LEFT OUTER JOIN' +
      ' _MfgPartsQty PQ ON PQ.PartsQtyID = TQ.PartsQtyID'#13#10'WHERE TQ.JobI' +
      'D  = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '389227'
      end>
    Left = 288
    Top = 144
  end
  object dsTasks: TDataSource
    DataSet = datTasks
    Left = 328
    Top = 144
  end
  object datCTPartsQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    AfterOpen = datCTPartsQtyAfterOpen
    AfterPost = datCTPartsQtyAfterPost
    OnNewRecord = datCTPartsQtyNewRecord
    CommandText = 
      'SELECT PQ.PartsQtyID '#13#10',CP.Part'#13#10#9',PQ.JobID'#13#10#9',PQ.PartID'#13#10#9',PQ.T' +
      'otalPartQty'#13#10'FROM _MfgPartsQty AS PQ'#13#10#9'INNER JOIN _vMfgConstruct' +
      'ionParts AS CP ON PQ.PartID = CP.PartID'#13#10'WHERE CP.ConstructionTy' +
      'peID = :ConstructionTypeID'#13#10#9'AND CP.PartTypeID = :PartTypeID'#13#10#9'A' +
      'ND (PQ.JobID = :JobID)'#13#10
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'PartTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 648
    Top = 592
  end
  object dsCTPartsQty: TDataSource
    DataSet = datCTPartsQty
    Left = 652
    Top = 652
  end
  object datCTTasksQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'      ,[ChangeLog]'#13#10'      ,[Schedule]'#13#10'      ,[Department]' +
      #13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 484
    Top = 562
  end
  object dspCTTasksQty: TDataSetProvider
    DataSet = datCTTasksQty
    Left = 552
    Top = 558
  end
  object cdsCTTasksQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCTTasksQty'
    BeforePost = cdsCTTasksQtyBeforePost
    OnNewRecord = cdsCTTasksQtyNewRecord
    Left = 552
    Top = 590
  end
  object dsCTTasksQty: TDataSource
    DataSet = cdsCTTasksQty
    Left = 552
    Top = 622
  end
  object datJobInfo: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    OnNewRecord = datJobInfoNewRecord
    CommandText = 'SELECT * '#13#10'FROM _MfgJobInfo '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 388136
      end>
    Left = 152
    Top = 176
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 184
    Top = 176
  end
  object dspSHParts: TDataSetProvider
    DataSet = qrySHParts
    Left = 532
    Top = 684
  end
  object cdsSHParts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSHParts'
    Left = 564
    Top = 684
  end
  object dspCIParts: TDataSetProvider
    DataSet = qryCIParts
    Left = 544
    Top = 376
  end
  object cdsCIParts: TClientDataSet
    Aggregates = <>
    FilterOptions = [foCaseInsensitive]
    Params = <>
    ProviderName = 'dspCIParts'
    Left = 576
    Top = 376
  end
  object qryCTParts: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'ConstructionTypeID'#13#10#9',ConstructionType'#13#10#9',PartID'#13#10#9',Par' +
      't'#13#10#9',PartTypeID'#13#10#9',PartType'#13#10#9',DisplaySequence'#13#10#9',Active'#13#10#9',Calc' +
      'ulated'#13#10#9',MaxValue'#13#10#9',Category'#13#10'FROM _vMfgConstructionParts'#13#10'WHE' +
      'RE ConstructionTypeID = :ConstructionTypeID'
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 584
    Top = 524
  end
  object dspCTParts: TDataSetProvider
    DataSet = qryCTParts
    Left = 592
    Top = 556
  end
  object cdsCTParts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCTParts'
    Left = 584
    Top = 588
  end
  object datFPartsQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    AfterOpen = datFPartsQtyAfterOpen
    CommandText = 
      'SELECT PQ.PartsQtyID'#13#10#9',PQ.JobID'#13#10#9',PQ.PartID'#13#10#9',PQ.TotalPartQty' +
      #13#10#9',PQ.FinishesID'#13#10#9',CP.Part'#13#10#9',CP.IsPaintCan'#13#10'FROM _MfgPartsQty' +
      ' AS PQ '#13#10#9'INNER JOIN _vMfgConstructionParts AS CP ON PQ.PartID =' +
      ' CP.PartID'#13#10'WHERE  PQ.JobID = :JobID AND CP.PartTypeID = 8'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 537
    Top = 97
  end
  object dspFPartsQty: TDataSetProvider
    DataSet = datFPartsQty
    Left = 593
    Top = 97
  end
  object cdsFPartsQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFPartsQty'
    AfterPost = datCTPartsQtyAfterPost
    OnNewRecord = datCTPartsQtyNewRecord
    Left = 649
    Top = 97
  end
  object dsFPartsQty: TDataSource
    DataSet = cdsFPartsQty
    Left = 705
    Top = 97
  end
  object datFTasksQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'      ,[ChangeLog]'#13#10'      ,[Schedule]'#13#10'      ,[Department]' +
      #13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 580
    Top = 181
  end
  object dsFTasksQty: TDataSource
    DataSet = cdsFTasksQty
    Left = 680
    Top = 181
  end
  object cdsJobFinishes: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'JobID'
        DataType = ftInteger
      end
      item
        Name = 'FinishesID'
        DataType = ftInteger
      end
      item
        Name = 'WoodType'
        DataType = ftWideString
        Size = 150
      end
      item
        Name = 'FinishType'
        DataType = ftWideString
        Size = 150
      end
      item
        Name = 'FinishColor'
        DataType = ftWideString
        Size = 150
      end
      item
        Name = 'Cabs'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'CabsYellow'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'AppliedSlabs1'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'CustomJobFootage'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'Doors'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'DrawerFaces'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'LoosePanels'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'MiscCarts'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'Moldings'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'Pullouts&BPNFFB'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'AppliedSlabs2'
        Attributes = [faReadonly]
        DataType = ftFloat
      end
      item
        Name = 'AppliedSlabs3'
        Attributes = [faReadonly]
        DataType = ftFloat
      end>
    IndexDefs = <>
    Params = <>
    ProviderName = 'dspJobFinishes'
    StoreDefs = True
    AfterOpen = cdsJobFinishesAfterOpen
    Left = 1008
    Top = 172
  end
  object dsJobFinishes: TDataSource
    DataSet = cdsJobFinishes
    Left = 1040
    Top = 172
  end
  object qryJobFinishes: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10'           PQ.JobID'#13#10'          ,PQ.FinishesID'#13#10'        ' +
      '  ,F.WoodType'#13#10'          ,F.FinishType'#13#10'          ,F.FinishColor' +
      #13#10'          ,SUM(CASE WHEN P.Description = '#39'# of Cabs'#39' THEN PQ.T' +
      'otalPartQty END) AS Cabs'#13#10'          ,SUM(CASE WHEN P.Description' +
      ' = '#39'# of Cabs Yellow'#39' THEN PQ.TotalPartQty END) AS CabsYellow'#13#10' ' +
      '         ,SUM(CASE WHEN P.Description = '#39'3/4 Applied Slabs <= 60' +
      #39' THEN PQ.TotalPartQty END) AS [AppliedSlabs1]'#13#10'          ,SUM(C' +
      'ASE WHEN P.Description = '#39'Custom Job Footage'#39' THEN PQ.TotalPartQ' +
      'ty END) AS CustomJobFootage'#13#10'          ,SUM(CASE WHEN P.Descript' +
      'ion = '#39'Doors'#39' THEN PQ.TotalPartQty END) AS Doors'#13#10'          ,SUM' +
      '(CASE WHEN P.Description = '#39'Drawer Faces'#39' THEN PQ.TotalPartQty E' +
      'ND) AS DrawerFaces'#13#10'          ,SUM(CASE WHEN P.Description = '#39'Lo' +
      'ose Panels'#39' THEN PQ.TotalPartQty END) AS LoosePanels'#13#10'          ' +
      ',SUM(CASE WHEN P.Description = '#39'Misc Carts'#39' THEN PQ.TotalPartQty' +
      ' END) AS MiscCarts'#13#10'          ,SUM(CASE WHEN P.Description = '#39'Mo' +
      'ldings'#39' THEN PQ.TotalPartQty END) AS Moldings'#13#10'          ,SUM(CA' +
      'SE WHEN P.Description = '#39'Pullouts Front & BPN, FFB'#39' THEN PQ.Tota' +
      'lPartQty END) AS [Pullouts&BPNFFB]'#13#10'          ,SUM(CASE WHEN P.D' +
      'escription = '#39'1 1/2 Applied Slabs'#39' THEN PQ.TotalPartQty END) AS ' +
      '[AppliedSlabs2]'#13#10'          ,SUM(CASE WHEN P.Description = '#39'3/4 A' +
      'pplied Slabs > 60'#39' THEN PQ.TotalPartQty END) AS [AppliedSlabs3]'#13 +
      #10'FROM _MfgPartsQty PQ'#13#10'          INNER JOIN _vMfgFinishes F ON F' +
      '.FinishesID = PQ.FinishesID'#13#10'          INNER JOIN _MfgPart P ON ' +
      'P.PartID = PQ.PartID'#13#10'WHERE PQ.JobID = :JobID'#13#10'GROUP BY'#13#10'       ' +
      '   PQ.JobID'#13#10'          ,PQ.FinishesID'#13#10'          ,F.WoodType'#13#10'  ' +
      '        ,F.FinishType'#13#10'          ,F.FinishColor'#13#10#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 944
    Top = 172
  end
  object dspJobFinishes: TDataSetProvider
    DataSet = qryJobFinishes
    Left = 976
    Top = 172
  end
  object memFinishes: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 1008
    Top = 204
  end
  object dsmemFinishes: TDataSource
    DataSet = memFinishes
    Left = 1040
    Top = 204
  end
  object qryFParts: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' ConstructionTypeID'#13#10#9',ConstructionType'#13#10#9',PartID'#13#10#9',Pa' +
      'rt'#13#10#9',PartTypeID'#13#10#9',PartType'#13#10#9',DisplaySequence'#13#10#9',Active'#13#10#9',Cal' +
      'culated'#13#10#9',MaxValue'#13#10'FROM _vMfgFinishParts'#13#10'WHERE ConstructionTy' +
      'peID = :ConstructionTypeID'
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 780
    Top = 168
  end
  object dspFParts: TDataSetProvider
    DataSet = qryFParts
    Left = 812
    Top = 168
  end
  object cdsFParts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFParts'
    Left = 844
    Top = 168
  end
  object qryFinishes: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    Filtered = True
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM _vMfgFinishes'
    Parameters = <>
    Left = 588
    Top = 216
  end
  object dspFinishes: TDataSetProvider
    DataSet = qryFinishes
    Left = 624
    Top = 215
  end
  object cdsFinishes: TClientDataSet
    Aggregates = <>
    Filtered = True
    Params = <>
    ProviderName = 'dspFinishes'
    Left = 656
    Top = 215
  end
  object dsFinishes: TDataSource
    DataSet = cdsFinishes
    Left = 688
    Top = 216
  end
  object dspFTasksQty: TDataSetProvider
    DataSet = datFTasksQty
    Left = 616
    Top = 181
  end
  object cdsFTasksQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFTasksQty'
    BeforePost = cdsCTTasksQtyBeforePost
    OnNewRecord = cdsCTTasksQtyNewRecord
    Left = 648
    Top = 181
  end
  object memTasks: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 826
    Top = 232
  end
  object qryMTParts: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT MT.ConstructionTypeID'#13#10'      ,MT.ConstructionType'#13#10'      ' +
      ',MT.PartID'#13#10'      ,MT.Part'#13#10'      ,MT.PartTypeID'#13#10'      ,MT.Part' +
      'Type'#13#10'      ,MT.Active'#13#10'      ,MT.DisplaySequence'#13#10'      ,MT.Max' +
      'Value'#13#10'      ,CASE WHEN PT.PartID IS NULL THEN 0 ELSE 1 END AS B' +
      'ridgeTasks'#13#10'      ,MT.Category'#13#10'FROM _vMfgMiscTasksParts MT'#13#10#9'LE' +
      'FT OUTER JOIN (SELECT DISTINCT PartID FROM _vMfgPartsTasks) PT O' +
      'N PT.PartID = MT.PartID'#13#10'WHERE MT.ConstructionTypeID = :Construc' +
      'tionTypeID'#13#10'ORDER BY MT.Part'
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 964
    Top = 684
  end
  object dspMTParts: TDataSetProvider
    DataSet = qryMTParts
    Left = 996
    Top = 684
  end
  object cdsMTParts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMTParts'
    Left = 1028
    Top = 684
  end
  object dsMTParts: TDataSource
    DataSet = cdsMTParts
    Left = 1060
    Top = 684
  end
  object datMTPartsQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    AfterOpen = datMTPartsQtyAfterOpen
    BeforePost = datMTPartsQtyBeforePost
    AfterPost = datCTPartsQtyAfterPost
    OnNewRecord = datMTPartsQtyNewRecord
    CommandText = 
      'SELECT PQ.PartsQtyID'#13#10#9',PQ.JobID'#13#10#9',PQ.PartID'#13#10#9',PQ.TotalPartQty' +
      #13#10#9',PQ.Comments'#13#10#9',CP.PartTypeID'#13#10#9',CP.Category'#13#10'FROM _MfgPartsQ' +
      'ty AS PQ'#13#10'INNER JOIN _vMfgConstructionParts AS CP ON PQ.PartID =' +
      ' CP.PartID'#13#10'WHERE CP.PartTypeID = 9'#13#10#9'AND (PQ.JobID = :JobID)'#13#10
    IndexFieldNames = 'JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 391815
      end>
    Left = 972
    Top = 720
  end
  object dsMTPartsQty: TDataSource
    DataSet = datMTPartsQty
    Left = 1004
    Top = 720
  end
  object datMTTasksQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'      ,[ChangeLog]'#13#10'      ,[Schedule]'#13#10'      ,[Department]' +
      #13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 980
    Top = 751
  end
  object dspMTTasksQty: TDataSetProvider
    DataSet = datMTTasksQty
    Left = 1012
    Top = 751
  end
  object cdsMTTasksQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMTTasksQty'
    BeforePost = cdsCTTasksQtyBeforePost
    OnNewRecord = cdsCTTasksQtyNewRecord
    Left = 1044
    Top = 751
  end
  object dsMTTasksQty: TDataSource
    DataSet = cdsMTTasksQty
    Left = 1076
    Top = 751
  end
  object qryMTTasksQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' TQ.JobID'#13#10#9',TQ.PartID'#13#10#9',TQ.Task_ID AS LaborID'#13#10#9',TQ.' +
      'TotalQty AS TotalTaskQty'#13#10#9',TQ.RemainingQty AS RemainingTaskQty'#13 +
      #10#9',TQ.PercentComplete'#13#10#9',TQ.CompletedQty AS CompletedTaskQty'#13#10#9',' +
      'CP.Part'#13#10#9',CP.PartType'#13#10#9',MT.Sort_Dept'#13#10#9',MT.WorkStation'#13#10#9',MT.T' +
      'ask_Type'#13#10#9',MT.WorkCell'#13#10#9',MT.Task_Group'#13#10#9',MT.Department'#13#10#9',TQ.' +
      'TotalQty / MT.Baseline_UnitsPerHour AS TotalBaselineHours'#13#10'FROM ' +
      '[Manuf_Task_Quantities]  TQ'#13#10#9'INNER JOIN _vMfgMiscTasksParts CP ' +
      'ON CP.PartID = TQ.PartID'#13#10#9'INNER JOIN _vMfgTasks MT ON MT.LaborI' +
      'D = TQ.Task_ID'#13#10'WHERE JobID  = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '391098'
      end>
    Left = 1072
    Top = 720
  end
  object dsMTPartsTasksQty: TDataSource
    DataSet = qryMTTasksQty
    Left = 1104
    Top = 720
  end
  object qryPParts: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    BeforePost = qryPPartsBeforePost
    CommandText = 
      'SELECT P.ConstructionTypeID'#13#10'      ,P.ConstructionType'#13#10'      ,P' +
      '.PartID'#13#10'      ,P.Part'#13#10'      ,P.PartTypeID'#13#10'      ,P.PartType'#13#10 +
      '      ,P.Active'#13#10'      ,P.DisplaySequence'#13#10'      ,P.MaxValue'#13#10'  ' +
      '    ,P.Category'#13#10'FROM _vMfgPanelParts P'#13#10#9'LEFT OUTER JOIN (SELEC' +
      'T DISTINCT PartID FROM _vMfgPartsTasks) PT ON PT.PartID = P.Part' +
      'ID'#13#10'WHERE P.ConstructionTypeID = :ConstructionTypeID'#13#10'ORDER BY P' +
      '.Part'
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 960
    Top = 376
  end
  object dspPParts: TDataSetProvider
    DataSet = qryPParts
    Left = 992
    Top = 376
  end
  object cdsPParts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPParts'
    Left = 1024
    Top = 376
  end
  object dsPParts: TDataSource
    DataSet = cdsPParts
    Left = 1056
    Top = 376
  end
  object qryPTasksQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' TQ.JobID'#13#10#9',TQ.PartID'#13#10#9',TQ.Task_ID AS LaborID'#13#10#9',TQ.' +
      'TotalQty AS TotalTaskQty'#13#10#9',TQ.RemainingQty AS RemainingTaskQty'#13 +
      #10#9',TQ.PercentComplete'#13#10#9',TQ.CompletedQty AS CompletedTaskQty'#13#10#9',' +
      'CP.Part'#13#10#9',CP.PartType'#13#10#9',MT.Sort_Dept'#13#10#9',MT.WorkStation'#13#10#9',MT.T' +
      'ask_Type'#13#10#9',MT.WorkCell'#13#10#9',MT.Task_Group'#13#10#9',MT.Department'#13#10#9',TQ.' +
      'TotalQty / MT.Baseline_UnitsPerHour AS TotalBaselineHours'#13#10'FROM ' +
      '[Manuf_Task_Quantities]  TQ'#13#10#9'INNER JOIN _vMfgPanelParts CP ON C' +
      'P.PartID = TQ.PartID'#13#10#9'INNER JOIN _vMfgTasks MT ON MT.LaborID = ' +
      'TQ.Task_ID'#13#10'WHERE JobID  = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '391098'
      end>
    Left = 1080
    Top = 408
  end
  object dsPPartsTasksQty: TDataSource
    DataSet = qryPTasksQty
    Left = 1112
    Top = 408
  end
  object datPPartsQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    AfterOpen = datPPartsQtyAfterOpen
    AfterPost = datCTPartsQtyAfterPost
    OnNewRecord = datCTPartsQtyNewRecord
    CommandText = 
      'SELECT PQ.PartsQtyID'#13#10#9',PQ.JobID'#13#10#9',PQ.PartID'#13#10#9',PQ.TotalPartQty' +
      #13#10#9',PQ.Comments'#13#10#9',CP.PartTypeID'#13#10#9',CP.Category'#13#10'FROM _MfgPartsQ' +
      'ty AS PQ'#13#10'INNER JOIN _vMfgConstructionParts AS CP ON PQ.PartID =' +
      ' CP.PartID'#13#10'WHERE CP.PartTypeID = 10'#13#10#9'AND PQ.JobID = :JobID'#13#10
    IndexFieldNames = 'JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 391815
      end>
    Left = 968
    Top = 408
  end
  object dsPPartsQty: TDataSource
    DataSet = datPPartsQty
    Left = 1000
    Top = 408
  end
  object datPTasksQty: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'      ,[ChangeLog]'#13#10'      ,[Schedule]'#13#10'      ,[Department]' +
      #13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 976
    Top = 439
  end
  object dspPTasksQty: TDataSetProvider
    DataSet = datPTasksQty
    Left = 1008
    Top = 439
  end
  object cdsPTasksQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPTasksQty'
    BeforePost = cdsCTTasksQtyBeforePost
    OnNewRecord = cdsCTTasksQtyNewRecord
    Left = 1040
    Top = 439
  end
  object dsPTasksQty: TDataSource
    DataSet = cdsPTasksQty
    Left = 1072
    Top = 439
  end
  object spClearSaveEstimated: TADOStoredProc
    Connection = dmPartsQtyDataEntry.conMPCS
    ProcedureName = 'spClearSaveEstimated;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@JOBID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@CLEAR'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = Null
      end>
    Prepared = True
    Left = 1156
    Top = 8
  end
  object qryPPartsValid: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    BeforePost = qryPPartsBeforePost
    CommandText = 
      'SELECT P.ConstructionTypeID'#13#10'      ,P.ConstructionType'#13#10'      ,P' +
      '.PartID'#13#10'      ,P.Part'#13#10'      ,P.PartTypeID'#13#10'      ,P.PartType'#13#10 +
      '      ,P.Active'#13#10'      ,P.DisplaySequence'#13#10'      ,P.MaxValue'#13#10'FR' +
      'OM _vMfgPanelParts P'#13#10#9'INNER JOIN (SELECT DISTINCT PartID FROM _' +
      'vMfgPartsTasks) PT ON PT.PartID = P.PartID'#13#10'WHERE P.Construction' +
      'TypeID = :ConstructionTypeID AND P.Active = 1'#13#10'ORDER BY P.Part'
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 984
    Top = 472
  end
  object dsPPartsValid: TDataSource
    DataSet = qryPPartsValid
    Left = 1016
    Top = 472
  end
  object qryHasCompleteTasks: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE'#9'@JOBID INT = :JobID '#13#10'DECLARE @HASCOMPLETED BIT = 0'#13#10#9'SE' +
      'LECT '#13#10#9#9'@HASCOMPLETED = CASE WHEN SUM(ISNULL(CompletedQty,0)) =' +
      ' 0 THEN 0 ELSE 1 END '#13#10#9'FROM Manuf_Task_Quantities MTQ'#13#10#9'WHERE M' +
      'TQ.JobID = @JOBID'#13#10#9#9'AND MTQ.PartsQtyID NOT IN'#13#10#9#9'(SELECT PQ.Par' +
      'tsQtyID '#13#10#9#9' FROM _MfgPartsQty PQ'#13#10#9#9#9'INNER JOIN _vMfgEngineerin' +
      'gParts EP ON EP.PartID = PQ.PartID'#9'--(Exclude Engineering) '#13#10#9#9#9 +
      'INNER JOIN _vMfgTasksQty TQ ON TQ.PartsQtyID = PQ.PartsQtyID'#13#10#9#9 +
      ' WHERE PQ.JobID = @JOBID)'#13#10#9'GROUP BY JobID'#13#10#13#10'SELECT @HASCOMPLET' +
      'ED As HasCompletedTasks'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 1080
    Top = 8
  end
  object datChangeLog: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9' ID'#13#10#9',JobID'#13#10#9',Department'#13#10#9',Workcell'#13#10#9',Task'#13#10#9',Descr' +
      'iption'#13#10#9',OldValue'#13#10#9',NewValue'#13#10#9',Difference'#13#10#9',LoggedInBy'#13#10#9',Lo' +
      'ggedInDate'#13#10#9',StaticLaborRate'#13#10#9',TaskCompleteDate'#13#10#9',ProdBaselin' +
      'e'#13#10#9',ProdBaselineHrs'#13#10#9',LaborID'#13#10#9',ManufID'#13#10#9',Schedule'#13#10#9',Workst' +
      'ation'#13#10'FROM ChangeLog_MfgQuantities'#13#10'WHERE JobID = :JobID'#13#10#9'AND ' +
      'LaborID = :LaborID'
    DataSource = dsTasks
    IndexFieldNames = 'JobID;LaborID'
    MasterFields = 'JobID;LaborID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '392980'
      end
      item
        Name = 'LaborID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '197'
      end>
    Left = 288
    Top = 184
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 328
    Top = 184
  end
  object pmPrintPartsCheckList: TPopupMenu
    Left = 224
    Top = 456
    object PrintPartsCheckList1: TMenuItem
      Caption = 'Print Parts Check List'
      OnClick = PrintPartsCheckList1Click
    end
  end
  object ADOCommand1: TADOCommand
    Connection = dmPartsQtyDataEntry.conMPCS
    Parameters = <>
    Left = 534
    Top = 492
  end
  object cxEditRepository1: TcxEditRepository
    Left = 1229
    Top = 406
    PixelsPerInch = 96
    object cxEditRepository1LookupComboBoxItem1: TcxEditRepositoryLookupComboBoxItem
      Properties.KeyFieldNames = 'PartID'
      Properties.ListColumns = <
        item
          FieldName = 'Part'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPParts
      Properties.OnCloseUp = cxEditRepository1LookupComboBoxItem1PropertiesCloseUp
    end
  end
  object frxRptPartsCheckList: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45366.349776701400000000
    ReportOptions.LastChange = 45366.595853310190000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 1184
    Top = 561
    Datasets = <
      item
        DataSet = frxDBPartsCheckList
        DataSetName = 'PartsCheckList'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 279.400000000000000000
      PaperHeight = 215.900000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 45.574830000000000000
        Top = 158.740260000000000000
        Width = 980.410082000000000000
        Condition = 'PartsCheckList."Sort_Dept"'
        KeepTogether = True
        ReprintOnNewPage = True
        StartNewPage = True
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Top = 3.779530000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Department')
          ParentFont = False
        end
        object PartsCheckListDepartment: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 98.267780000000000000
          Top = 3.779530000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBPartsCheckList
          DataSetName = 'PartsCheckList'
          Frame.Typ = []
          Memo.UTF8W = (
            '[PartsCheckList."Sort_Dept"]')
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Top = 26.677180000000000000
          Width = 978.898270000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 68.031540000000000000
          Top = 26.677180000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Part')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 309.921460000000000000
          Top = 26.677180000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Task')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 722.669760000000000000
          Top = 26.677180000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qty')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 771.244590000000000000
          Top = 26.677180000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Completed By')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 873.291900000000000000
          Top = 26.456710000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Date')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 931.205320000000000000
          Top = 26.456710000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Time')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 228.551330000000000000
          Top = 26.677180000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 721.890230000000000000
          Top = 26.677180000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 873.071430000000000000
          Top = 26.677180000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line5: TfrxLineView
          AllowVectorExport = True
          Left = 929.764380000000000000
          Top = 26.677180000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 771.024120000000000000
          Top = 26.456710000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 491.338900000000000000
          Top = 26.456710000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 525.354670000000000000
          Top = 26.456710000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Description')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 226.771800000000000000
        Width = 980.410082000000000000
        DataSet = frxDBPartsCheckList
        DataSetName = 'PartsCheckList'
        RowCount = 0
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Width = 978.898270000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
        end
        object PartsCheckListPartName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 3.559060000000000000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PartName'
          DataSet = frxDBPartsCheckList
          DataSetName = 'PartsCheckList'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PartsCheckList."PartName"]')
          ParentFont = False
        end
        object PartsCheckListTask_Type: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 230.551330000000000000
          Top = 3.559060000000000000
          Width = 249.448980000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Task_Type'
          DataSet = frxDBPartsCheckList
          DataSetName = 'PartsCheckList'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[PartsCheckList."Task_Type"]')
          ParentFont = False
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 228.551330000000000000
          Top = 1.000000000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 721.890230000000000000
          Top = 1.000000000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 771.024120000000000000
          Top = -0.220470000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line9: TfrxLineView
          AllowVectorExport = True
          Left = 873.071430000000000000
          Top = 1.000000000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 929.764380000000000000
          Top = 1.000000000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object PartsCheckListTotalTaskQty: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 722.669760000000000000
          Top = 3.559060000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBPartsCheckList
          DataSetName = 'PartsCheckList'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[PartsCheckList."TotalTaskQty"]')
          ParentFont = False
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Left = 491.338900000000000000
          Height = 18.897650000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object PartsCheckListComments: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 495.118430000000000000
          Top = 3.559060000000000000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Comments'
          DataSet = frxDBPartsCheckList
          DataSetName = 'PartsCheckList'
          Frame.Typ = []
          Memo.UTF8W = (
            '[PartsCheckList."Comments"]')
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 980.410082000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 15.118120000000000000
          Top = -3.779530000000000000
          Width = 600.945270000000000000
          Height = 26.456710000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Parts Check List')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.236240000000000000
        Top = 64.252010000000000000
        Width = 980.410082000000000000
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = 3.779530000000000000
          Width = 978.898270000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
        end
        object Memo10: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 53.692950000000000000
          Top = 3.779530000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobNumPart'
          DataSet = frxDBPartsCheckList
          DataSetName = 'PartsCheckList'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[PartsCheckList."JobNumPart"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 3.779530000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object PartsCheckListJob_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 170.078850000000000000
          Top = 3.779530000000000000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Job_Name'
          DataSet = frxDBPartsCheckList
          DataSetName = 'PartsCheckList'
          Frame.Typ = []
          Memo.UTF8W = (
            '[PartsCheckList."Job_Name"]')
        end
        object PartsCheckListJob_Location: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 445.205010000000000000
          Top = 3.779530000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Job_Location'
          DataSet = frxDBPartsCheckList
          DataSetName = 'PartsCheckList'
          Frame.Typ = []
          Memo.UTF8W = (
            '[PartsCheckList."Job_Location"]')
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 128.504020000000000000
          Top = 3.779530000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Name')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 403.409710000000000000
          Top = 3.779530000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Loc.')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 306.141930000000000000
        Width = 980.410082000000000000
        object TotalPages: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 941.102970000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[TotalPages#]')
          ParentFont = False
        end
        object Page: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 899.528140000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Page#]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 695.433520000000000000
          Width = 11.338590000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '/')
          ParentFont = False
        end
        object Date: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
        object Time: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 68.031540000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBPartsCheckList: TfrxDBDataset
    UserName = 'PartsCheckList'
    CloseDataSource = False
    DataSet = qryPartsCheckList
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1192
    Top = 617
    FieldDefs = <
      item
        FieldName = 'JobID'
        FieldAlias = 'JobID'
      end
      item
        FieldName = 'PartID'
        FieldAlias = 'PartID'
      end
      item
        FieldName = 'LaborID'
        FieldAlias = 'LaborID'
      end
      item
        FieldName = 'TotalTaskQty'
        FieldAlias = 'TotalTaskQty'
      end
      item
        FieldName = 'RemainingTaskQty'
        FieldAlias = 'RemainingTaskQty'
      end
      item
        FieldName = 'PercentComplete'
        FieldAlias = 'PercentComplete'
      end
      item
        FieldName = 'Schedule'
        FieldAlias = 'Schedule'
      end
      item
        FieldName = 'Adj_Task'
        FieldAlias = 'Adj_Task'
      end
      item
        FieldName = 'CompletedTaskQty'
        FieldAlias = 'CompletedTaskQty'
      end
      item
        FieldName = 'PartName'
        FieldAlias = 'PartName'
      end
      item
        FieldName = 'PartType'
        FieldAlias = 'PartType'
      end
      item
        FieldName = 'FinishType'
        FieldAlias = 'FinishType'
      end
      item
        FieldName = 'Sort_Dept'
        FieldAlias = 'Sort_Dept'
      end
      item
        FieldName = 'WorkStation'
        FieldAlias = 'WorkStation'
      end
      item
        FieldName = 'Task_Type'
        FieldAlias = 'Task_Type'
      end
      item
        FieldName = 'WorkCell'
        FieldAlias = 'WorkCell'
      end
      item
        FieldName = 'Task_Group'
        FieldAlias = 'Task_Group'
      end
      item
        FieldName = 'Department'
        FieldAlias = 'Department'
      end
      item
        FieldName = 'TotalBaselineHours'
        FieldAlias = 'TotalBaselineHours'
      end
      item
        FieldName = 'TotalBaselineMins'
        FieldAlias = 'TotalBaselineMins'
      end
      item
        FieldName = 'ActualCumulativeTaskExclEng'
        FieldAlias = 'ActualCumulativeTaskExclEng'
      end
      item
        FieldName = 'StartRange'
        FieldAlias = 'StartRange'
      end
      item
        FieldName = 'JobSchedule_Adj'
        FieldAlias = 'JobSchedule_Adj'
      end
      item
        FieldName = 'JobNum'
        FieldAlias = 'JobNum'
      end
      item
        FieldName = 'Part'
        FieldAlias = 'Part'
      end
      item
        FieldName = 'Job_Name'
        FieldAlias = 'Job_Name'
      end
      item
        FieldName = 'Job_Location'
        FieldAlias = 'Job_Location'
      end
      item
        FieldName = 'JobNumPart'
        FieldAlias = 'JobNumPart'
      end
      item
        FieldName = 'Comments'
        FieldAlias = 'Comments'
      end>
  end
  object qryPartsCheckList: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' TQ.JobID'#13#10#9',TQ.PartID'#13#10#9',CAST(TQ.Task_ID AS INT) AS L' +
      'aborID'#13#10#9',FORMAT(TQ.TotalQty,'#39'0.#'#39') AS TotalTaskQty'#13#10#9',TQ.Remain' +
      'ingQty AS RemainingTaskQty'#13#10#9',TQ.PercentComplete'#13#10#9',TQ.Schedule'#13 +
      #10#9',TQ.Adj_Task'#13#10#9',TQ.CompletedQty AS CompletedTaskQty'#13#10#9',CP.Part' +
      ' AS PartName'#13#10#9',CP.PartType'#13#10#9',CP.FinishType'#13#10#9',MT.Sort_Dept'#13#10#9',' +
      'MT.WorkStation'#13#10#9',MT.Task_Type'#13#10#9',MT.WorkCell'#13#10#9',MT.Task_Group'#13#10 +
      #9',MT.Department'#13#10#9',TQ.TotalQty / MT.Baseline_UnitsPerHour AS Tot' +
      'alBaselineHours'#13#10#9',(TQ.TotalQty / MT.Baseline_UnitsPerHour) * 60' +
      ' AS TotalBaselineMins'#13#10#9',TQ.ActualCumulativeTaskExclEng'#13#10#9',MT.St' +
      'artRange'#13#10#9',(SELECT JobSchedule FROM PCJObData WHERE ID = TQ.JoB' +
      'ID) - MT.StartRange - ISNULL(TQ.Adj_Task, 0) AS JobSchedule_Adj'#13 +
      #10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',CAS' +
      'E WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE' +
      ' CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9 +
      ',PQ.Comments'#13#10'FROM [Manuf_Task_Quantities]  TQ'#13#10#9'LEFT OUTER JOIN' +
      ' _vMfgConstructionParts CP ON CP.PartID = TQ.PartID'#13#10#9'INNER JOIN' +
      ' _vMfgTasks MT ON MT.LaborID = TQ.Task_ID'#13#10#9'INNER JOIN (SELECT I' +
      'D, JobNum, Part, Job_Name, Job_Location FROM PCJobData) JD ON JD' +
      '.ID = TQ.JobID'#13#10#9'LEFT OUTER JOIN _MfgPartsQty PQ ON PQ.JobID = T' +
      'Q.JobID AND PQ.PartID = TQ.PartID'#13#10'WHERE TQ.JobID  = :JobID'#13#10'ORD' +
      'ER BY Sort_Dept'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = 6
        Value = 411251
      end>
    Left = 1288
    Top = 561
  end
  object dsPartsCheckList: TDataSource
    DataSet = qryPartsCheckList
    Left = 1296
    Top = 617
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    PDFColorSpace = csDeviceRGB
    Left = 1224
    Top = 513
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdTasks
    PopupMenus = <>
    Left = 1296
    Top = 729
  end
  object qryHasCabVision: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(JobID) AS ImportAvailable'#13#10'FROM SchedulingData'#13#10'WHE' +
      'RE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 225
    Top = 284
  end
  object qryCabinetVision: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT JobNumber AS Jobnum'#13#10#9',JobPart AS Part'#13#10#9',[FillerCount] A' +
      'S [NumberofLoosePanels]'#13#10#9',[YellowCabs] AS [NumberofCabinetsYell' +
      'ow]'#13#10#9',[GreyCabs] AS [NumberofCabinetsGray]'#13#10#9',[WFillerCount] + ' +
      '[LFillerCount] AS [NumberofWallFillers]'#13#10#9',[WFFinCleats]'#13#10#9',[Yel' +
      'lowSqFt] AS [SheetSqFtYellow]'#13#10#9',[YellowShtCount] AS [SheetCount' +
      'Yellow]'#13#10#9',[GreySqFt] AS [SheetSqFtGrey]'#13#10#9',[GreyShtCount] AS [S' +
      'heetCountGrey]'#13#10#9',[ShelvesSheetsNeeded] AS [SheetCountShelves]'#13#10 +
      #9',[GreyAdjShelves] AS [Shelves]'#13#10#9',[BuyoutDrawers] AS [DovetailB' +
      'oxesBuyOut]'#13#10#9',[InHouseDrawers] AS [DrawerBoxesInHouse]'#13#10#9',[Face' +
      'FrameCount] AS [FaceFrames]'#13#10#9',[NailingTime] AS [NailingHours]'#13#10 +
      #9',[SandingTime] AS [SandingHours]'#13#10#9',[PreCutSubtops] AS [CutSubT' +
      'ops] -- Misc Task Hours'#13#10#9',[EBYellowCount] AS [EdgebandYellow]'#13#10 +
      #9',[EBGreyCount] AS [EdgebandGrey]'#13#10#9',[TKCount] AS [TKPlatforms]'#13 +
      #10#9',[BuyoutDoors] AS [DoorsBuyOut]'#13#10#9',[BuyoutDFandFF] AS [DrawerF' +
      'acesBuyOut]'#13#10#9',[InHouseDoors] AS [DoorsInHouse]'#13#10#9',[InHouseDFs] ' +
      'AS [DrawerFacesInHouse]'#13#10#13#10#9',[SlabEnd34Total] + [SlabEnd112Total' +
      '] AS [AppliedSlabs]'#13#10#13#10#9',[DoorEnd34Total]'#13#10#9',[SlabEnd34_LT60]'#13#10#9 +
      ',[DoorEnd34_LT60]'#13#10#9',[SlabEnd34_GTE60]'#13#10#9',[DoorEnd34_GTE60]'#13#10#9',[' +
      'SlabEnd112Total]'#13#10#9',[DoorEnd112Total]'#13#10#9',[RemovableDecks]'#13#10#9',[Wo' +
      'rkSurfaces]'#13#10#9',[PCTTrashPullouts]'#13#10#9',[PCTSpiceRacks]'#13#10#9',[EBAfter' +
      'Nailing] AS [EdgebandAfterNailing] -- Wood Option Part'#13#10'FROM Sch' +
      'edulingData'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 225
    Top = 316
  end
  object updCabinetVisionParts: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @QTY INT = :Qty'#13#10'DECLARE @P' +
      'ARTID INT = :PartID'#13#10#13#10'DECLARE @FOUND INT'#13#10#13#10'SET @FOUND = (SELEC' +
      'T COUNT(*) FROM _MfgPartsQty WHERE JobID = @JOBID AND PartID = @' +
      'PARTID)'#13#10#13#10'IF @FOUND = 0'#13#10'BEGIN'#13#10#9'INSERT INTO _MfgPartsQty (JobI' +
      'D, PartID, TotalPartQty, Comments)'#13#10#9'VALUES (@JOBID, 1350, @QTY,' +
      ' '#39'From Cabinet Vision'#39')'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'UPDATE _MfgPartsQty ' +
      'SET TotalPartQty = @QTY'#13#10#9#9',Comments = CASE WHEN Comments IS NUL' +
      'L THEN '#39'From Cabinet Vision'#39' ELSE CAST(ISNULL(Comments,'#39#39') AS VA' +
      'RCHAR(MAX))+'#39' From Cabinet Vision'#39' END '#13#10#9'WHERE JobID = @JOBID A' +
      'ND PartID = @PARTID'#13#10'END'
    Connection = dmPartsQtyDataEntry.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Qty'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PartID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 225
    Top = 348
  end
end
