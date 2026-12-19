inherited frmMfgQuantitiesForm: TfrmMfgQuantitiesForm
  Left = 2066
  Top = 32
  Caption = 'Manufacturing Job Quantities Data Entry Form'
  ClientHeight = 898
  ClientWidth = 1219
  ExplicitWidth = 1233
  ExplicitHeight = 938
  TextHeight = 13
  object Label24: TLabel [0]
    Left = 27
    Top = 294
    Width = 108
    Height = 26
    Alignment = taRightJustify
    Caption = 'Doors, Drawer Faces, Pullouts && Corbels'
    WordWrap = True
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 879
    Width = 1219
    ExplicitTop = 878
    ExplicitWidth = 1215
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 1219
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    GradientEndColor = clBtnFace
    GradientStartColor = clBtnFace
    Images = dmMfgQuantities.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 1215
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object btnSuperPost: TToolButton
      Left = 94
      Top = 0
      Hint = 'Stop... HAMMERTIME!'
      Caption = 'btnSuperPost'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnSuperPostClick
    end
    object btnGroupSuperPost: TToolButton
      Left = 133
      Top = 0
      Caption = 'btnGroupSuperPost'
      ImageIndex = 14
    end
    object ToolButton3: TToolButton
      Left = 172
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 15
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 180
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrint2: TPCTPrint
      Left = 219
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint2'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter2
    end
    object ToolButton4: TToolButton
      Left = 258
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 266
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid4
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 305
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid4
    end
    object ToolButton5: TToolButton
      Left = 344
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 39
    Width = 1219
    Height = 23
    Align = alTop
    Color = clActiveBorder
    ParentBackground = False
    ParentColor = False
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Quantities'
      'Tasks/Hours')
    OnChange = cxTabControl1Change
    ExplicitWidth = 1215
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1215
    ClientRectTop = 24
  end
  object pnlQuantities: TJvCaptionPanel [4]
    Left = 0
    Top = 62
    Width = 1219
    Height = 817
    Align = alLeft
    Buttons = []
    Caption = ''
    CaptionColor = clGray
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitHeight = 816
    object JvPanel2: TJvPanel
      Left = 1
      Top = 24
      Width = 479
      Height = 786
      Align = alLeft
      TabOrder = 0
      ExplicitHeight = 785
      object pnlJobInfo: TJvCaptionPanel
        Left = 1
        Top = 1
        Width = 477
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
        TabOrder = 0
        object lblFinalDate: TLabel
          Left = 309
          Top = 27
          Width = 67
          Height = 13
          Caption = 'Finalized Date'
        end
        object lblFinalAmount: TLabel
          Left = 295
          Top = 52
          Width = 81
          Height = 13
          Caption = 'Finalized Amount'
        end
        object lblFinalLF: TLabel
          Left = 321
          Top = 77
          Width = 55
          Height = 13
          Caption = 'Finalized LF'
        end
        object Label17: TLabel
          Left = 305
          Top = 106
          Width = 71
          Height = 13
          Caption = 'Mfg Start Date'
        end
        object lblJobnum: TcxLabel
          Left = 44
          Top = 25
          Caption = 'Job #'
          ParentColor = False
          Style.Color = clBtnFace
          Transparent = True
        end
        object edJobnum: TcxDBTextEdit
          Left = 82
          Top = 24
          DataBinding.DataField = 'JobNum'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.BorderColor = clWindowFrame
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clWindow
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clWindowText
          Style.TransparentBorder = True
          TabOrder = 0
          Width = 45
        end
        object lblPart: TcxLabel
          Left = 133
          Top = 25
          Caption = 'Part'
        end
        object lblSalesRep: TcxLabel
          Left = 192
          Top = 25
          Caption = 'Sales Rep'
          ParentColor = False
          Style.Color = clBtnFace
          Transparent = True
        end
        object edSalesRep: TcxDBTextEdit
          Left = 244
          Top = 24
          TabStop = False
          DataBinding.DataField = 'Sales_Initial'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 4
          Width = 30
        end
        object lblContractor: TcxLabel
          Left = 20
          Top = 51
          Caption = 'Contractor'
          ParentColor = False
          Style.Color = clBtnFace
          Transparent = True
        end
        object edContractor: TcxDBTextEdit
          Left = 82
          Top = 50
          TabStop = False
          DataBinding.DataField = 'Contractor'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 6
          Width = 192
        end
        object lblJobName: TcxLabel
          Left = 25
          Top = 77
          Caption = 'Job Name'
          ParentColor = False
          Style.Color = clBtnFace
          Transparent = True
        end
        object edJobName: TcxDBTextEdit
          Left = 82
          Top = 76
          TabStop = False
          DataBinding.DataField = 'Job_Name'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 8
          Width = 192
        end
        object edFinalizedDate: TcxDBDateEdit
          Left = 382
          Top = 23
          TabStop = False
          DataBinding.DataField = 'Finalized_Sales'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 9
          Width = 80
        end
        object edFinalizedAmount: TcxDBCurrencyEdit
          Left = 382
          Top = 49
          TabStop = False
          DataBinding.DataField = 'Finalized_Sales_Amount'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 10
          Width = 80
        end
        object lblJobLocation: TcxLabel
          Left = 9
          Top = 103
          Caption = 'Job  Location'
          ParentColor = False
          Style.Color = clBtnFace
          Transparent = True
        end
        object edJobLocation: TcxDBTextEdit
          Left = 82
          Top = 102
          TabStop = False
          DataBinding.DataField = 'Job_Location'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 12
          Width = 192
        end
        object edFinalizedLF: TcxDBTextEdit
          Left = 382
          Top = 75
          TabStop = False
          DataBinding.DataField = 'LF_Size_Final'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 13
          Width = 80
        end
        object edPart: TcxDBTextEdit
          Left = 158
          Top = 24
          DataBinding.DataField = 'Part'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.BorderColor = clWindowFrame
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clWindow
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clWindowText
          Style.TransparentBorder = True
          TabOrder = 14
          Width = 30
        end
        object edMfgStartDate: TcxDBDateEdit
          Left = 382
          Top = 102
          TabStop = False
          DataBinding.DataField = 'Mfg_Start'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 15
          Width = 80
        end
        object cxLabel1: TcxLabel
          Left = 284
          Top = 128
          Caption = 'Construction Type'
          ParentColor = False
          Style.Color = clBtnFace
          Transparent = True
        end
        object edConstructionType: TcxDBTextEdit
          Left = 382
          Top = 127
          TabStop = False
          DataBinding.DataField = 'Construction_Type'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 17
          Width = 80
        end
        object edClosedByMfg: TcxDBDateEdit
          Left = 82
          Top = 127
          TabStop = False
          DataBinding.DataField = 'Closed_by_Mfg'
          DataBinding.DataSource = dmMfgQuantities.dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 18
          Width = 192
        end
        object lblClosedbyMfg: TcxLabel
          Left = 4
          Top = 129
          Caption = 'Closed by Mfg'
          ParentColor = False
          Style.Color = clBtnFace
          Transparent = True
        end
      end
      object pnlJobQuantities: TJvCaptionPanel
        Left = 1
        Top = 166
        Width = 477
        Height = 619
        Align = alBottom
        Buttons = []
        Caption = 'Framed Quantities:'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        ExplicitTop = 165
        object Label1: TLabel
          Left = 36
          Top = 26
          Width = 99
          Height = 13
          Caption = 'Custom Job Footage'
        end
        object Label2: TLabel
          Left = 21
          Top = 53
          Width = 114
          Height = 13
          Caption = 'Production Job Footage'
        end
        object Label3: TLabel
          Left = 48
          Top = 80
          Width = 87
          Height = 13
          Caption = 'Total Job Footage'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 310
          Top = 134
          Width = 66
          Height = 13
          Caption = 'Raised Panels'
        end
        object Label5: TLabel
          Left = 74
          Top = 323
          Width = 61
          Height = 13
          Caption = 'Face Frames'
        end
        object Label6: TLabel
          Left = 42
          Top = 215
          Width = 94
          Height = 13
          Caption = 'Total Drawer Boxes'
        end
        object Label7: TLabel
          Left = 92
          Top = 296
          Width = 43
          Height = 13
          Caption = 'Pull-Outs'
        end
        object Label9: TLabel
          Left = 309
          Top = 80
          Width = 67
          Height = 13
          Caption = 'Shaker Panels'
        end
        object Label10: TLabel
          Left = 322
          Top = 107
          Width = 54
          Height = 13
          Caption = '1/4" Panels'
        end
        object Label12: TLabel
          Left = 51
          Top = 350
          Width = 84
          Height = 13
          Caption = 'Beaded Openings'
        end
        object Label13: TLabel
          Left = 261
          Top = 323
          Width = 115
          Height = 13
          Caption = 'Drawer Faces - Buy Out'
        end
        object Label14: TLabel
          Left = 299
          Top = 296
          Width = 77
          Height = 13
          Caption = 'Doors - Buy Out'
        end
        object Label16: TLabel
          Left = 307
          Top = 161
          Width = 69
          Height = 13
          Caption = 'Applied Panels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label19: TLabel
          Left = 98
          Top = 269
          Width = 37
          Height = 13
          Caption = 'Shelves'
        end
        object Label21: TLabel
          Left = 16
          Top = 188
          Width = 120
          Height = 13
          Caption = 'Dovetail Boxes - Buy Out'
        end
        object Label22: TLabel
          Left = 17
          Top = 160
          Width = 120
          Height = 13
          Caption = 'Drawer Boxes - In House'
        end
        object Label23: TLabel
          Left = 176
          Top = 431
          Width = 200
          Height = 13
          Alignment = taRightJustify
          Caption = 'Doors, Drawer Faces, Pull-Outs && Corbels'
          WordWrap = True
        end
        object Label25: TLabel
          Left = 47
          Top = 543
          Width = 63
          Height = 13
          Caption = 'Logged In By'
        end
        object Label26: TLabel
          Left = 31
          Top = 571
          Width = 79
          Height = 13
          Caption = 'Last Updated By'
        end
        object Label27: TLabel
          Left = 277
          Top = 543
          Width = 74
          Height = 13
          Caption = 'Logged In Date'
        end
        object Label28: TLabel
          Left = 261
          Top = 571
          Width = 90
          Height = 13
          Caption = 'Last Updated Date'
        end
        object Label15: TLabel
          Left = 340
          Top = 53
          Width = 36
          Height = 13
          Caption = 'Corbels'
        end
        object Label29: TLabel
          Left = 307
          Top = 26
          Width = 69
          Height = 13
          Caption = 'Fluting/Arches'
        end
        object Label11: TLabel
          Left = 42
          Top = 107
          Width = 93
          Height = 13
          Caption = 'Total # of Cabinets'
        end
        object Label18: TLabel
          Left = 35
          Top = 134
          Width = 100
          Height = 13
          Caption = 'Sheet Count - Yellow'
        end
        object Label8: TLabel
          Left = 257
          Top = 377
          Width = 119
          Height = 13
          Caption = 'Drawer Faces - In House'
        end
        object Label41: TLabel
          Left = 295
          Top = 350
          Width = 81
          Height = 13
          Caption = 'Doors - In House'
        end
        object Label49: TLabel
          Left = 270
          Top = 215
          Width = 106
          Height = 13
          Caption = 'AM Panels (Recessed)'
        end
        object Label64: TLabel
          Left = 290
          Top = 188
          Width = 86
          Height = 13
          Caption = 'Brentwood Panels'
        end
        object Label65: TLabel
          Left = 273
          Top = 269
          Width = 103
          Height = 13
          Caption = 'Panel Applied Molding'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label20: TLabel
          Left = 223
          Top = 404
          Width = 153
          Height = 13
          Alignment = taRightJustify
          Caption = 'In House Doors && Drawer Faces'
          WordWrap = True
        end
        object edCustomJobLF: TcxDBTextEdit
          Left = 141
          Top = 23
          DataBinding.DataField = 'Custom_LF'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 0
          OnExit = edCustomJobLFExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edProductionJobLF: TcxDBTextEdit
          Left = 141
          Top = 50
          DataBinding.DataField = 'Production_LF'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 1
          OnExit = edProductionJobLFExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edTotalJobLF: TcxDBTextEdit
          Left = 141
          Top = 77
          TabStop = False
          DataBinding.DataField = 'Total_LF'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          TabOrder = 2
          Width = 75
        end
        object edRaisedPanels: TcxDBTextEdit
          Left = 382
          Top = 131
          DataBinding.DataField = 'RaisedPanels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 18
          OnExit = edRaisedPanelsExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edFaceFrames: TcxDBTextEdit
          Left = 141
          Top = 320
          DataBinding.DataField = 'FaceFrames'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 11
          OnExit = edFaceFramesExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDrawerBoxes: TcxDBTextEdit
          Left = 141
          Top = 212
          TabStop = False
          DataBinding.DataField = 'DrawerBoxes'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 7
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edPullOutShelves: TcxDBTextEdit
          Left = 141
          Top = 293
          DataBinding.DataField = 'PullOutShelves'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 10
          OnExit = edPullOutShelvesExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edShakerPanels: TcxDBTextEdit
          Left = 382
          Top = 77
          DataBinding.DataField = 'ShakerPanel'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 16
          OnExit = edShakerPanelsExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edQuarterPanels: TcxDBTextEdit
          Left = 382
          Top = 104
          DataBinding.DataField = 'QuarterPanels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 17
          OnExit = edQuarterPanelsExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edFluting: TcxDBTextEdit
          Left = 382
          Top = 23
          DataBinding.DataField = 'Fluting'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 14
          OnExit = edFlutingExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edBeadedOpenings: TcxDBTextEdit
          Left = 141
          Top = 347
          DataBinding.DataField = 'BeadedOpenings'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 12
          OnExit = edBeadedOpeningsExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDrawerFaces: TcxDBTextEdit
          Left = 382
          Top = 320
          DataBinding.DataField = 'DrawerFaces'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 25
          OnExit = edDrawerFacesExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDoors: TcxDBTextEdit
          Left = 382
          Top = 293
          DataBinding.DataField = 'Doors'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 24
          OnExit = edDoorsExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edAppliedPanels: TcxDBTextEdit
          Left = 382
          Top = 158
          TabStop = False
          DataBinding.DataField = 'AppliedPanels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          TabOrder = 19
          Width = 75
        end
        object edShelves: TcxDBTextEdit
          Left = 141
          Top = 266
          DataBinding.DataField = 'Shelves'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 9
          OnExit = edShelvesExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDovetailDrawers: TcxDBTextEdit
          Left = 142
          Top = 185
          DataBinding.DataField = 'DovetailDrawers'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 6
          OnExit = edDovetailDrawersExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edNonDovetailDrawers: TcxDBTextEdit
          Left = 142
          Top = 158
          DataBinding.DataField = 'NonDovetailDrawers'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 5
          OnExit = edNonDovetailDrawersExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDoorandDrawerFaces: TcxDBTextEdit
          Left = 381
          Top = 428
          TabStop = False
          DataBinding.DataField = 'DoorAndDrawerFaces'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          TabOrder = 26
          Width = 75
        end
        object edLoggedInBy: TcxDBTextEdit
          Left = 116
          Top = 541
          TabStop = False
          DataBinding.DataField = 'LoggedInBy'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 30
          Width = 100
        end
        object edLastUpdatedBy: TcxDBTextEdit
          Left = 116
          Top = 568
          TabStop = False
          DataBinding.DataField = 'LastUpdatedBy'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 31
          Width = 100
        end
        object edLoggedInDate: TcxDBDateEdit
          Left = 357
          Top = 540
          TabStop = False
          DataBinding.DataField = 'LoggedInDate'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 32
          Width = 100
        end
        object edLastUpdatedDate: TcxDBDateEdit
          Left = 357
          Top = 568
          TabStop = False
          DataBinding.DataField = 'LastUpdatedDate'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 33
          Width = 100
        end
        object edCorbels: TcxDBTextEdit
          Left = 382
          Top = 50
          DataBinding.DataField = 'Corbels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 15
          OnExit = edCorbelsExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edNumofCabs: TcxDBTextEdit
          Left = 141
          Top = 104
          DataBinding.DataField = 'Num_of_Cabs'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 3
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object cbPreFinished: TcxDBCheckBox
          Left = 74
          Top = 239
          Caption = 'Pre-Finished'
          DataBinding.DataField = 'PreFinished'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          TabOrder = 8
        end
        object edSheetCount2: TcxDBTextEdit
          Left = 141
          Top = 131
          DataBinding.DataField = 'SheetCountYellow'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 4
          OnExit = edSheetCount2Exit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDrawerFacesInHouse: TcxDBTextEdit
          Left = 382
          Top = 374
          DataBinding.DataField = 'DrawerFaces_InHouse'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 28
          OnExit = edDrawerFacesInHouseExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDoorsInHouse: TcxDBTextEdit
          Left = 382
          Top = 347
          DataBinding.DataField = 'Doors_InHouse'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 27
          OnExit = edDoorsInHouseExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edAMPanels: TcxDBTextEdit
          Left = 382
          Top = 212
          DataBinding.DataField = 'AMPanels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 21
          OnExit = edAMPanelsExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edBrentwoodPanels: TcxDBTextEdit
          Left = 382
          Top = 185
          DataBinding.DataField = 'BrentwoodPanels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 20
          OnExit = edBrentwoodPanelsExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edPanelAppliedMolding: TcxDBTextEdit
          Left = 382
          Top = 266
          TabStop = False
          DataBinding.DataField = 'PanelAppliedMolding'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          TabOrder = 23
          Width = 75
        end
        object edInHouseDoorsDrawers: TcxDBTextEdit
          Left = 382
          Top = 401
          TabStop = False
          DataBinding.DataField = 'DoorAndDrawerFaces'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          TabOrder = 29
          Width = 75
        end
        object edToeKickSkirts: TcxDBTextEdit
          Left = 141
          Top = 374
          DataBinding.DataField = 'ToeKickSkirts'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 13
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object lblToeKickSkirts: TcxLabel
          Left = 63
          Top = 375
          Caption = 'Toe Kick Skirts'
        end
        object lblAMPanelesApplied: TcxLabel
          Left = 279
          Top = 241
          Caption = 'AM Panels (Applied)'
        end
        object edAMPanelsApplied: TcxDBTextEdit
          Left = 382
          Top = 239
          DataBinding.DataField = 'AMPanelsApplied'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 22
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
      end
      object pnlFrameless: TJvCaptionPanel
        Left = 1
        Top = 165
        Width = 477
        Height = 619
        Align = alCustom
        Buttons = []
        Caption = 'Frameless Quantities:'
        CaptionColor = clYellow
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clBlack
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 2
        object Label34: TLabel
          Left = 74
          Top = 405
          Width = 61
          Height = 13
          Caption = 'Face Frames'
        end
        object Label35: TLabel
          Left = 41
          Top = 294
          Width = 94
          Height = 13
          Caption = 'Total Drawer Boxes'
        end
        object Label36: TLabel
          Left = 92
          Top = 375
          Width = 43
          Height = 13
          Caption = 'Pull-Outs'
        end
        object Label37: TLabel
          Left = 42
          Top = 187
          Width = 93
          Height = 13
          Caption = 'Sheet Count - Grey'
        end
        object Label38: TLabel
          Left = 69
          Top = 515
          Width = 67
          Height = 13
          Caption = 'Shaker Panels'
        end
        object Label39: TLabel
          Left = 322
          Top = 24
          Width = 54
          Height = 13
          Caption = '1/4" Panels'
        end
        object Label40: TLabel
          Left = 51
          Top = 432
          Width = 84
          Height = 13
          Caption = 'Beaded Openings'
        end
        object Label43: TLabel
          Left = 307
          Top = 78
          Width = 69
          Height = 13
          Caption = 'Applied Panels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label44: TLabel
          Left = 98
          Top = 348
          Width = 37
          Height = 13
          Caption = 'Shelves'
        end
        object Label46: TLabel
          Left = 15
          Top = 267
          Width = 120
          Height = 13
          Caption = 'Dovetail Boxes - Buy Out'
        end
        object Label47: TLabel
          Left = 15
          Top = 241
          Width = 120
          Height = 13
          Caption = 'Drawer Boxes - In House'
        end
        object Label50: TLabel
          Left = 47
          Top = 564
          Width = 63
          Height = 13
          Caption = 'Logged In By'
        end
        object Label51: TLabel
          Left = 31
          Top = 592
          Width = 79
          Height = 13
          Caption = 'Last Updated By'
        end
        object Label52: TLabel
          Left = 277
          Top = 564
          Width = 74
          Height = 13
          Caption = 'Logged In Date'
        end
        object Label53: TLabel
          Left = 261
          Top = 592
          Width = 90
          Height = 13
          Caption = 'Last Updated Date'
        end
        object Label54: TLabel
          Left = 99
          Top = 488
          Width = 36
          Height = 13
          Caption = 'Corbels'
        end
        object Label55: TLabel
          Left = 66
          Top = 461
          Width = 69
          Height = 13
          Caption = 'Fluting/Arches'
        end
        object Label56: TLabel
          Left = 42
          Top = 134
          Width = 93
          Height = 13
          Caption = 'Total # of Cabinets'
        end
        object Label57: TLabel
          Left = 35
          Top = 160
          Width = 100
          Height = 13
          Caption = 'Sheet Count - Yellow'
        end
        object Label58: TLabel
          Left = 29
          Top = 79
          Width = 106
          Height = 13
          Caption = '# of Cabinets - Yellow'
        end
        object Label59: TLabel
          Left = 36
          Top = 106
          Width = 99
          Height = 13
          Caption = '# of Cabinets - Grey'
        end
        object Label60: TLabel
          Left = 316
          Top = 270
          Width = 60
          Height = 13
          Caption = 'TK Platforms'
        end
        object Label33: TLabel
          Left = 310
          Top = 51
          Width = 66
          Height = 13
          Caption = 'Raised Panels'
        end
        object Label61: TLabel
          Left = 28
          Top = 214
          Width = 107
          Height = 13
          Caption = 'Sheet Count - Shelves'
        end
        object Label62: TLabel
          Left = 288
          Top = 216
          Width = 88
          Height = 13
          Caption = 'Edgeband - Yellow'
        end
        object Label63: TLabel
          Left = 295
          Top = 243
          Width = 81
          Height = 13
          Caption = 'Edgeband - Grey'
        end
        object Label66: TLabel
          Left = 261
          Top = 404
          Width = 115
          Height = 13
          Caption = 'Drawer Faces - Buy Out'
        end
        object Label67: TLabel
          Left = 299
          Top = 377
          Width = 77
          Height = 13
          Caption = 'Doors - Buy Out'
        end
        object Label69: TLabel
          Left = 257
          Top = 458
          Width = 119
          Height = 13
          Caption = 'Drawer Faces - In House'
        end
        object Label70: TLabel
          Left = 295
          Top = 431
          Width = 81
          Height = 13
          Caption = 'Doors - In House'
        end
        object Label73: TLabel
          Left = 270
          Top = 162
          Width = 106
          Height = 13
          Caption = 'AM Panels (Recessed)'
        end
        object Label74: TLabel
          Left = 290
          Top = 105
          Width = 86
          Height = 13
          Caption = 'Brentwood Panels'
        end
        object Label75: TLabel
          Left = 273
          Top = 189
          Width = 103
          Height = 13
          Caption = 'Panel Applied Molding'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label42: TLabel
          Left = 313
          Top = 297
          Width = 63
          Height = 13
          Caption = 'Applied Slabs'
        end
        object Label48: TLabel
          Left = 316
          Top = 324
          Width = 60
          Height = 13
          Caption = 'BPNs && FFBs'
        end
        object lblNumOfLoosePanels: TLabel
          Left = 48
          Top = 51
          Width = 86
          Height = 13
          Caption = '# of Loose Panels'
        end
        object lblWallFillers: TLabel
          Left = 325
          Top = 351
          Width = 50
          Height = 13
          Caption = 'Wall Fillers'
        end
        object lblTotalDoors: TLabel
          Left = 321
          Top = 485
          Width = 55
          Height = 13
          Caption = 'Total Doors'
        end
        object lblTotalLF_Frameless: TLabel
          Left = 96
          Top = 24
          Width = 38
          Height = 13
          Caption = 'Total LF'
        end
        object lblMiscHours_F: TLabel
          Left = 266
          Top = 513
          Width = 110
          Height = 13
          Caption = 'Euro Misc Nailing Hours'
        end
        object edFaceFrames_F: TcxDBTextEdit
          Left = 141
          Top = 402
          DataBinding.DataField = 'FramelessFaceFrames'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 13
          OnExit = edFaceFrames_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDrawerBoxes_F: TcxDBTextEdit
          Left = 141
          Top = 291
          TabStop = False
          DataBinding.DataField = 'DrawerBoxes_Frameless'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 9
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edPullOutShelves_F: TcxDBTextEdit
          Left = 141
          Top = 372
          DataBinding.DataField = 'PullOutShelves'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 12
          OnExit = edPullOutShelves_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edSheetCount_F: TcxDBTextEdit
          Left = 141
          Top = 183
          DataBinding.DataField = 'SheetCountGrey'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 6
          OnExit = edSheetCount_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edShakerPanels_F: TcxDBTextEdit
          Left = 142
          Top = 512
          DataBinding.DataField = 'ShakerPanel'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 17
          OnExit = edShakerPanels_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edQuarterPanels_F: TcxDBTextEdit
          Left = 382
          Top = 21
          DataBinding.DataField = 'QuarterPanels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 18
          OnExit = edQuarterPanels_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edFluting_F: TcxDBTextEdit
          Left = 141
          Top = 458
          DataBinding.DataField = 'Fluting'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 15
          OnExit = edFluting_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edBeadedOpenings_F: TcxDBTextEdit
          Left = 141
          Top = 429
          DataBinding.DataField = 'BeadedOpenings'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 14
          OnExit = edBeadedOpenings_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edAppliedPanels_F: TcxDBTextEdit
          Left = 382
          Top = 75
          TabStop = False
          DataBinding.DataField = 'AppliedPanels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          TabOrder = 20
          Width = 75
        end
        object edShelves_F: TcxDBTextEdit
          Left = 141
          Top = 345
          DataBinding.DataField = 'Shelves_Frameless'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 11
          OnExit = edShelves_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDovetailDrawers_F: TcxDBTextEdit
          Left = 141
          Top = 264
          DataBinding.DataField = 'DovetailDrawers'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 8
          OnExit = edDovetailDrawers_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edNonDovetailDrawers_F: TcxDBTextEdit
          Left = 141
          Top = 237
          DataBinding.DataField = 'NonDovetailDrawers'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 7
          OnExit = edDovetailDrawers_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edLoggedInBy_F: TcxDBTextEdit
          Left = 116
          Top = 562
          TabStop = False
          DataBinding.DataField = 'LoggedInBy'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 35
          Width = 100
        end
        object edLastUpdatedBy_F: TcxDBTextEdit
          Left = 116
          Top = 589
          TabStop = False
          DataBinding.DataField = 'LastUpdatedBy'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 37
          Width = 100
        end
        object edLoggedInDate_F: TcxDBDateEdit
          Left = 357
          Top = 561
          TabStop = False
          DataBinding.DataField = 'LoggedInDate'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 40
          Width = 100
        end
        object edLastUpdatedDate_F: TcxDBDateEdit
          Left = 357
          Top = 589
          TabStop = False
          DataBinding.DataField = 'LastUpdatedDate'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Style.BorderColor = clBtnShadow
          Style.BorderStyle = ebsUltraFlat
          Style.Color = clBtnFace
          Style.Edges = [bLeft, bTop, bRight, bBottom]
          Style.TextColor = clBtnShadow
          Style.TransparentBorder = True
          TabOrder = 38
          Width = 100
        end
        object edCorbels_F: TcxDBTextEdit
          Left = 141
          Top = 485
          DataBinding.DataField = 'Corbels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 16
          OnExit = edCorbels_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edNumofCabs_F: TcxDBTextEdit
          Left = 141
          Top = 129
          TabStop = False
          DataBinding.DataField = 'Num_of_Cabs_Frameless'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 4
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object cbPreFinished_F: TcxDBCheckBox
          Left = 72
          Top = 318
          Caption = 'Pre-Finished   '
          DataBinding.DataField = 'PreFinished'
          DataBinding.DataSource = dmMfgQuantities.dsPreFinished
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          TabOrder = 10
        end
        object edSheetCount2_F: TcxDBTextEdit
          Left = 141
          Top = 156
          DataBinding.DataField = 'SheetCountYellow'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 5
          OnExit = edSheetCount2_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edNumofCabsYellow_F: TcxDBTextEdit
          Left = 141
          Top = 76
          DataBinding.DataField = 'Num_of_cabs_yellow'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 2
          OnExit = edNumofCabsYellow_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edNumofCabsGrey_F: TcxDBTextEdit
          Left = 141
          Top = 102
          DataBinding.DataField = 'Num_of_cabs_grey'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 3
          OnExit = edNumofCabsGrey_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edTKPlatforms_F: TcxDBTextEdit
          Left = 382
          Top = 267
          DataBinding.DataField = 'TK_Platforms'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 27
          OnExit = edTKPlatforms_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edRaisedPanels_F: TcxDBTextEdit
          Left = 382
          Top = 48
          DataBinding.DataField = 'RaisedPanels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 19
          OnExit = edRaisedPanels_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edSheetCountShelves_F: TcxDBTextEdit
          Left = 141
          Top = 210
          TabStop = False
          DataBinding.DataField = 'SheetCountShelves'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 36
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edEdgeYellow_F: TcxDBTextEdit
          Left = 382
          Top = 213
          DataBinding.DataField = 'Edgeband_yellow'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 25
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edEdgeGrey_F: TcxDBTextEdit
          Left = 382
          Top = 240
          DataBinding.DataField = 'Edgeband_grey'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 26
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDrawerFaces_F: TcxDBTextEdit
          Left = 382
          Top = 401
          DataBinding.DataField = 'DrawerFaces'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 32
          OnExit = edDrawerFaces_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDoors_F: TcxDBTextEdit
          Left = 382
          Top = 375
          DataBinding.DataField = 'Doors'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 31
          OnExit = edDoors_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDrawerFacesInHouse_F: TcxDBTextEdit
          Left = 382
          Top = 455
          DataBinding.DataField = 'DrawerFaces_InHouse'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 34
          OnExit = edDrawerFacesInHouse_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edDoorsInHouse_F: TcxDBTextEdit
          Left = 382
          Top = 428
          DataBinding.DataField = 'Doors_InHouse'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 33
          OnExit = edDoorsInHouse_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edAMPanels_F: TcxDBTextEdit
          Left = 382
          Top = 159
          DataBinding.DataField = 'AMPanels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 23
          OnExit = edAMPanels_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edBrentwoodPanels_F: TcxDBTextEdit
          Left = 382
          Top = 102
          DataBinding.DataField = 'BrentwoodPanels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 21
          OnExit = edBrentwoodPanels_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edPanelAppliedMolding_F: TcxDBTextEdit
          Left = 382
          Top = 186
          TabStop = False
          DataBinding.DataField = 'PanelAppliedMolding'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          TabOrder = 24
          Width = 75
        end
        object edAppliedSlabs_F: TcxDBTextEdit
          Left = 382
          Top = 294
          DataBinding.DataField = 'AppliedSlabs'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 28
          OnExit = edAppliedSlabs_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edBPN_FFB_F: TcxDBTextEdit
          Left = 382
          Top = 321
          DataBinding.DataField = 'BPN_FFB'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 29
          OnExit = edBPN_FFB_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edAMPanelsApplied_F: TcxDBTextEdit
          Left = 382
          Top = 132
          DataBinding.DataField = 'AMPanelsApplied'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          TabOrder = 22
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object lblAMPanelsApplied: TcxLabel
          Left = 277
          Top = 133
          Caption = 'AM Panels (Applied)'
        end
        object edNumOfLoosePanels_F: TcxDBTextEdit
          Left = 141
          Top = 48
          DataBinding.DataField = 'Num_of_Loose_Panels'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 1
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edWallFillers_F: TcxDBTextEdit
          Left = 381
          Top = 348
          DataBinding.DataField = 'WallFillers'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 30
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edTotalDoorsFrameless: TcxDBTextEdit
          Left = 382
          Top = 482
          DataBinding.DataField = 'Total_Doors_Frameless'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Enabled = False
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 41
          OnExit = edDoors_FExit
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edTotalLF_Frameless: TcxDBTextEdit
          Left = 140
          Top = 21
          DataBinding.DataField = 'TotalLF_Frameless'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          Properties.OnEditValueChanged = edCustomJobLFPropertiesEditValueChanged
          TabOrder = 0
          OnKeyDown = edCustomJobLFKeyDown
          Width = 75
        end
        object edMiscNailingHours_F: TcxDBTextEdit
          Left = 382
          Top = 509
          DataBinding.DataField = 'MiscNailingHours_Frameless'
          DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
          TabOrder = 42
          Width = 75
        end
      end
    end
    object JvPanel1: TJvPanel
      Left = 480
      Top = 24
      Width = 732
      Height = 786
      Align = alClient
      TabOrder = 1
      ExplicitHeight = 785
      object pnlFinishes: TJvCaptionPanel
        Left = 1
        Top = 1
        Width = 730
        Height = 250
        Align = alTop
        Buttons = []
        Caption = 'Finished Quantities:'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        TabOrder = 0
        object cxGrid1: TcxGrid
          Left = 1
          Top = 24
          Width = 714
          Height = 211
          Align = alClient
          TabOrder = 0
          LookAndFeel.ScrollbarMode = sbmClassic
          object gvFinishingQuantities: TcxGridDBTableView
            OnKeyDown = gvFinishingQuantitiesKeyDown
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.First.Visible = True
            Navigator.Buttons.PriorPage.Visible = True
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.Next.Visible = True
            Navigator.Buttons.NextPage.Visible = True
            Navigator.Buttons.Last.Visible = True
            Navigator.Buttons.Insert.Visible = True
            Navigator.Buttons.Append.Visible = False
            Navigator.Buttons.Delete.Visible = True
            Navigator.Buttons.Edit.Visible = True
            Navigator.Buttons.Post.Visible = True
            Navigator.Buttons.Cancel.Visible = True
            Navigator.Buttons.Refresh.Visible = True
            Navigator.Buttons.SaveBookmark.Visible = True
            Navigator.Buttons.GotoBookmark.Visible = True
            Navigator.Buttons.Filter.Visible = True
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCanFocusRecord = gvFinishingQuantitiesCanFocusRecord
            OnEditing = gvFinishingQuantitiesEditing
            OnEditKeyDown = gvFinishingQuantitiesEditKeyDown
            DataController.DataSource = dmMfgQuantities.dsFinishQuantities
            DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0;(,0)'
                Kind = skSum
                Position = spFooter
                Column = gvFinishingQuantitiesCabinets_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Position = spFooter
                Column = gvFinishingQuantitiesGlazed_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Position = spFooter
                Column = gvFinishingQuantitiesDoors_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Position = spFooter
                Column = gvFinishingQuantitiesDrawerFaces_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Position = spFooter
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Position = spFooter
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Position = spFooter
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Position = spFooter
                Column = gvFinishingQuantitiesMoldings_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Position = spFooter
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Position = spFooter
                Column = gvFinishingQuantitiesLooseItems_Towline_TotalQty
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0;(,0)'
                Kind = skSum
                Column = gvFinishingQuantitiesCabinets_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Column = gvFinishingQuantitiesGlazed_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Column = gvFinishingQuantitiesDoors_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Column = gvFinishingQuantitiesDrawerFaces_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Column = gvFinishingQuantitiesMoldings_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Column = gvFinishingQuantitiesPullOuts_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Column = gvFinishingQuantitiesLooseItems_Towline_TotalQty
              end
              item
                Format = ',0;(,0)'
                Kind = skSum
                Column = gvFinishingQuantitiesNum_of_Cabs
              end>
            DataController.Summary.SummaryGroups = <>
            Filtering.ColumnFilteredItemsList = True
            NewItemRow.Visible = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.IncSearch = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsData.Deleting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            OptionsView.Indicator = True
            Styles.Header = dmMfgQuantities.styGrayHeader
            OnColumnHeaderClick = gvFinishingQuantitiesColumnHeaderClick
            object gvFinishingQuantitiesJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              VisibleForCustomization = False
              Width = 50
            end
            object gvFinishingQuantitiesFinishAsOne: TcxGridDBColumn
              Caption = 'Finish w/ Job'
              DataBinding.FieldName = 'FinishAsOne'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.NullStyle = nssUnchecked
              Width = 43
            end
            object gvFinishingQuantitiesWood: TcxGridDBColumn
              Caption = 'Wood Type'
              DataBinding.FieldName = 'Wood'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.DropDownWidth = 200
              Properties.KeyFieldNames = 'Wood_type'
              Properties.ListColumns = <
                item
                  FieldName = 'Wood_type'
                end>
              Properties.ListSource = dmMfgQuantities.dsWoodLookup
              Properties.OnValidate = gvFinishingQuantitiesWoodPropertiesValidate
              HeaderAlignmentHorz = taCenter
              Width = 80
            end
            object gvFinishingQuantitiesFinish_Type: TcxGridDBColumn
              Caption = 'Finish Type'
              DataBinding.FieldName = 'Finish_Type'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.DropDownWidth = 100
              Properties.KeyFieldNames = 'Finish_Type'
              Properties.ListColumns = <
                item
                  FieldName = 'Finish_Type'
                end>
              Properties.ListSource = dmMfgQuantities.dsFinishTypeLookup
              Properties.OnValidate = gvFinishingQuantitiesFinish_TypePropertiesValidate
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object gvFinishingQuantitiesFinish_Color: TcxGridDBColumn
              Caption = 'Finish Color'
              DataBinding.FieldName = 'Finish_Color'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.DropDownListStyle = lsEditList
              Properties.DropDownWidth = 200
              Properties.KeyFieldNames = 'Finish_Color'
              Properties.ListColumns = <
                item
                  FieldName = 'Finish_Color'
                end>
              Properties.ListSource = dmMfgQuantities.dsFinishColorLookup
              HeaderAlignmentHorz = taCenter
              Width = 80
            end
            object gvFinishingQuantitiesCabinets_TotalQty: TcxGridDBColumn
              Caption = 'Cab LF'
              DataBinding.FieldName = 'Cabinets_TotalQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object gvFinishingQuantitiesNum_of_Cabs: TcxGridDBColumn
              Caption = '# of Cabs (Face Frame)'
              DataBinding.FieldName = 'Num_of_Cabs'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 70
            end
            object gvFinishingQuantitiesGlazed_TotalQty: TcxGridDBColumn
              Caption = 'Glazed Cabinet LF'
              DataBinding.FieldName = 'Glazed_TotalQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvFinishingQuantitiesNumOfCabsYellow: TcxGridDBColumn
              Caption = '# of Cabs Yellow'
              DataBinding.FieldName = 'Num_Of_Cabs_Yellow'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvFinishingQuantitiesLoosePanels: TcxGridDBColumn
              Caption = 'Loose Panels'
              DataBinding.FieldName = 'Frameless_LoosePanels'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object gvFinishingQuantitiesDoors_TotalQty: TcxGridDBColumn
              Caption = 'Doors'
              DataBinding.FieldName = 'Doors_TotalQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object gvFinishingQuantitiesDrawerFaces_TotalQty: TcxGridDBColumn
              Caption = 'Drawer Faces'
              DataBinding.FieldName = 'DrawerFaces_TotalQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object gvFinishingQuantitiesPullOuts_TotalQty: TcxGridDBColumn
              Caption = 'Pull Outs'
              DataBinding.FieldName = 'PullOuts_TotalQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object gvFinishingQuantitiesAppliedSlabs: TcxGridDBColumn
              Caption = 'Applied Slab'
              DataBinding.FieldName = 'Frameless_AppliedSlabs'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object gvFinishingQuantitiesMoldings_TotalQty: TcxGridDBColumn
              Caption = 'Moldings'
              DataBinding.FieldName = 'Moldings_TotalQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object gvFinishingQuantitiesLooseItems_Towline_TotalQty: TcxGridDBColumn
              Caption = 'Loose Items'
              DataBinding.FieldName = 'LooseItems_TotalQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object gvFinishingQuantitiesAddCarts: TcxGridDBColumn
              Caption = 'Misc Carts'
              DataBinding.FieldName = 'AddCart'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = gvFinishingQuantities
          end
        end
      end
      object pnlSpecialHardware: TJvCaptionPanel
        Left = 384
        Top = 366
        Width = 347
        Height = 135
        Buttons = []
        Caption = 'Special Hardware'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Enabled = False
        OutlookLook = True
        TabOrder = 1
        Visible = False
        object cxGrid2: TcxGrid
          Left = 1
          Top = 24
          Width = 331
          Height = 96
          Align = alClient
          TabOrder = 0
          object gvSpecialHardware: TcxGridDBTableView
            OnKeyDown = gvSpecialHardwareKeyDown
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.First.Visible = True
            Navigator.Buttons.PriorPage.Visible = True
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.Next.Visible = True
            Navigator.Buttons.NextPage.Visible = True
            Navigator.Buttons.Last.Visible = True
            Navigator.Buttons.Insert.Visible = True
            Navigator.Buttons.Append.Visible = False
            Navigator.Buttons.Delete.Visible = True
            Navigator.Buttons.Edit.Visible = True
            Navigator.Buttons.Post.Visible = True
            Navigator.Buttons.Cancel.Visible = True
            Navigator.Buttons.Refresh.Visible = True
            Navigator.Buttons.SaveBookmark.Visible = True
            Navigator.Buttons.GotoBookmark.Visible = True
            Navigator.Buttons.Filter.Visible = True
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCanFocusRecord = gvSpecialHardwareCanFocusRecord
            OnEditing = gvSpecialHardwareEditing
            OnEditKeyDown = gvFinishingQuantitiesEditKeyDown
            DataController.DataSource = dmMfgQuantities.dsSpecialHardware
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0;(,0)'
                Kind = skCount
                Position = spFooter
                Column = gvSpecialHardwareTotalQty
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0;(,0)'
                Kind = skSum
                Column = gvSpecialHardwareTotalQty
              end>
            DataController.Summary.SummaryGroups = <>
            Filtering.ColumnFilteredItemsList = True
            NewItemRow.Visible = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.IncSearch = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            OptionsView.Indicator = True
            Styles.Header = dmMfgQuantities.styGrayHeader
            OnColumnHeaderClick = gvSpecialHardwareColumnHeaderClick
            object gvSpecialHardwareID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              DataBinding.IsNullValueType = True
              Visible = False
              VisibleForCustomization = False
              Width = 50
            end
            object gvSpecialHardwareJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              DataBinding.IsNullValueType = True
              Visible = False
              VisibleForCustomization = False
              Width = 50
            end
            object gvSpecialHardwareSH_Type: TcxGridDBColumn
              Caption = 'Special Hardware Type'
              DataBinding.FieldName = 'SH_Type'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'Task_Type'
              Properties.ListColumns = <
                item
                  FieldName = 'Task_Type'
                end>
              Properties.ListSource = dmMfgQuantities.dsSHLookup
              HeaderAlignmentHorz = taCenter
              Width = 220
            end
            object gvSpecialHardwareTotalQty: TcxGridDBColumn
              Caption = 'Total Qty'
              DataBinding.FieldName = 'TotalQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvSpecialHardwareComments: TcxGridDBColumn
              Caption = 'Special Hardware Comments'
              DataBinding.FieldName = 'Comments'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxMemoProperties'
              HeaderAlignmentHorz = taCenter
              Width = 411
            end
          end
          object cxGrid2Level1: TcxGridLevel
            GridView = gvSpecialHardware
          end
        end
      end
      object pnlCustom: TJvCaptionPanel
        Left = 6
        Top = 507
        Width = 715
        Height = 184
        Buttons = []
        Caption = 'Custom Items'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Enabled = False
        OutlookLook = True
        TabOrder = 2
        Visible = False
        object cxGrid3: TcxGrid
          Left = 1
          Top = 24
          Width = 699
          Height = 145
          Align = alClient
          TabOrder = 0
          object gvCustomItems: TcxGridDBTableView
            OnKeyDown = gvCustomItemsKeyDown
            Navigator.Buttons.CustomButtons = <>
            Navigator.Buttons.First.Visible = True
            Navigator.Buttons.PriorPage.Visible = True
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.Next.Visible = True
            Navigator.Buttons.NextPage.Visible = True
            Navigator.Buttons.Last.Visible = True
            Navigator.Buttons.Insert.Visible = True
            Navigator.Buttons.Append.Visible = False
            Navigator.Buttons.Delete.Visible = True
            Navigator.Buttons.Edit.Visible = True
            Navigator.Buttons.Post.Visible = True
            Navigator.Buttons.Cancel.Visible = True
            Navigator.Buttons.Refresh.Visible = True
            Navigator.Buttons.SaveBookmark.Visible = True
            Navigator.Buttons.GotoBookmark.Visible = True
            Navigator.Buttons.Filter.Visible = True
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCanFocusRecord = gvSpecialHardwareCanFocusRecord
            OnEditing = gvCustomItemsEditing
            OnEditKeyDown = gvFinishingQuantitiesEditKeyDown
            DataController.DataSource = dmMfgQuantities.dsCustomItems
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0;(,0)'
                Kind = skCount
                Position = spFooter
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0;(,0)'
                Kind = skSum
                Column = gvCustomItemsTotalQty
              end>
            DataController.Summary.SummaryGroups = <>
            Filtering.ColumnFilteredItemsList = True
            NewItemRow.Visible = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.IncSearch = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            OptionsView.Indicator = True
            Styles.Header = dmMfgQuantities.styGrayHeader
            OnColumnHeaderClick = gvSpecialHardwareColumnHeaderClick
            object gvCustomItemsID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              DataBinding.IsNullValueType = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              VisibleForCustomization = False
            end
            object gvCustomItemsDepartment: TcxGridDBColumn
              DataBinding.FieldName = 'Department'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxComboBoxProperties'
              Properties.Alignment.Horz = taCenter
              Properties.Items.Strings = (
                'Custom'
                'Nailing')
              Properties.OnValidate = gvCustomItemsDepartmentPropertiesValidate
              HeaderAlignmentHorz = taCenter
              Width = 109
            end
            object gvCustomItemsCustomItem: TcxGridDBColumn
              Caption = 'Custom Item Type'
              DataBinding.FieldName = 'CustomItem'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'Task_Type'
              Properties.ListColumns = <
                item
                  FieldName = 'Task_Type'
                end>
              Properties.ListSource = dmMfgQuantities.dsCILookup
              HeaderAlignmentHorz = taCenter
              Width = 170
            end
            object gvCustomItemsTotalQty: TcxGridDBColumn
              Caption = 'Total Qty'
              DataBinding.FieldName = 'TotalQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvCustomItemsComments: TcxGridDBColumn
              Caption = 'Custom Items Comments'
              DataBinding.FieldName = 'Comments'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 361
            end
            object gvCustomItemsSend_Nailing: TcxGridDBColumn
              Caption = 'Send to Nailing'
              DataBinding.FieldName = 'Send_Nailing'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.NullStyle = nssUnchecked
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = gvCustomItems
          end
        end
      end
      object pnlCustomPartsTasks: TJvCaptionPanel
        Left = 3
        Top = 500
        Width = 730
        Height = 285
        AutoDrag = False
        Buttons = []
        Caption = 'Wood Options'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 3
        object grdCIPartsQty: TcxGrid
          Left = 1
          Top = 24
          Width = 722
          Height = 254
          Align = alClient
          TabOrder = 0
          LookAndFeel.ScrollbarMode = sbmClassic
          RootLevelOptions.DetailTabsPosition = dtpTop
          object tvCIPartsQty: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnEditing = tvCIPartsQtyEditing
            DataController.DataSource = dsCIPartsQty
            DataController.Summary.DefaultGroupSummaryItems = <>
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
            DataController.Summary.SummaryGroups = <>
            NewItemRow.InfoText = 'Click here to add a Part'
            NewItemRow.Visible = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsView.CellAutoHeight = True
            OptionsView.ColumnAutoWidth = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmManufQuantities.styOddRow
            Styles.Header = frmMfgQuantities.cxStyle2
            OnColumnHeaderClick = tvCIPartsQtyColumnHeaderClick
            object tvCIPartsQtyPartsQtyID: TcxGridDBColumn
              DataBinding.FieldName = 'PartsQtyID'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 71
            end
            object tvCIPartsQtyJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 74
            end
            object tvCIPartsQtyPartID: TcxGridDBColumn
              Caption = 'Part'
              DataBinding.FieldName = 'PartID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.KeyFieldNames = 'PartID'
              Properties.ListColumns = <
                item
                  FieldName = 'Part'
                end>
              Properties.ListSource = dsCustomParts
              Width = 209
            end
            object tvCIPartsQtyTotalPartQty: TcxGridDBColumn
              Caption = 'Qty'
              DataBinding.FieldName = 'TotalPartQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.AssignedValues.EditFormat = True
              Properties.DisplayFormat = ',0;(,0)'
              Properties.OnValidate = tvCIPartsQtyTotalPartQtyPropertiesValidate
              HeaderAlignmentHorz = taCenter
              Width = 72
            end
            object tvCIPartsQtyComments: TcxGridDBColumn
              Caption = 'Description'
              DataBinding.FieldName = 'Comments'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxMemoProperties'
              Width = 429
            end
          end
          object tvCITasks: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsCIPartsTasksQty
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Kind = skCount
                Position = spFooter
                Column = tvCITasksDepartment
              end
              item
                Format = ',0 Hrs'
                Kind = skSum
                Position = spFooter
                Column = tvCITasksTotalBaselineHours
              end
              item
                Format = ',0'
                Kind = skSum
                Position = spFooter
                Column = tvCITasksCompletedTaskQty
              end
              item
                Format = ',0'
                Kind = skSum
                Position = spFooter
                Column = tvCITasksTotalTaskQty
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvCITasksDepartment
              end
              item
                Format = ',0 Hrs'
                Kind = skSum
                Column = tvCITasksTotalBaselineHours
              end
              item
                Format = ',0'
                Kind = skSum
                Column = tvCITasksCompletedTaskQty
              end
              item
                Format = ',0'
                Kind = skCount
                Column = tvCITasksTotalTaskQty
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.ColumnAutoWidth = True
            OptionsView.Footer = True
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmManufQuantities.styOddRow
            Styles.Header = frmMfgQuantities.cxStyle2
            object tvCITasksJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              DataBinding.IsNullValueType = True
              Visible = False
            end
            object tvCITasksPartID: TcxGridDBColumn
              DataBinding.FieldName = 'PartID'
              DataBinding.IsNullValueType = True
              Visible = False
            end
            object tvCITasksLaborID: TcxGridDBColumn
              DataBinding.FieldName = 'LaborID'
              DataBinding.IsNullValueType = True
              Visible = False
            end
            object tvCITasksDepartment: TcxGridDBColumn
              DataBinding.FieldName = 'Department'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCITasksWorkCell: TcxGridDBColumn
              Caption = 'Work Cell'
              DataBinding.FieldName = 'WorkCell'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object tvCITasksTask_Group: TcxGridDBColumn
              DataBinding.FieldName = 'Task_Group'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 100
            end
            object tvCITasksTask_Type: TcxGridDBColumn
              Caption = 'Task'
              DataBinding.FieldName = 'Task_Type'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCITasksTotalTaskQty: TcxGridDBColumn
              Caption = 'Task Qty'
              DataBinding.FieldName = 'TotalTaskQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
            end
            object tvCITasksCompletedTaskQty: TcxGridDBColumn
              Caption = 'Completed Qty'
              DataBinding.FieldName = 'CompletedTaskQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
            end
            object tvCITasksRemainingTaskQty: TcxGridDBColumn
              Caption = 'Remaining Qty'
              DataBinding.FieldName = 'RemainingTaskQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvCITasksPercentComplete: TcxGridDBColumn
              Caption = '% Complete'
              DataBinding.FieldName = 'PercentComplete'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
            end
            object tvCITasksTotalBaselineHours: TcxGridDBColumn
              Caption = 'Total Baseline Hours'
              DataBinding.FieldName = 'TotalBaselineHours'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00;(,0.00)'
              OnGetDisplayText = tvCITasksTotalBaselineHoursGetDisplayText
              HeaderAlignmentHorz = taCenter
            end
            object tvCITasksPart: TcxGridDBColumn
              DataBinding.FieldName = 'Part'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 110
            end
            object tvCITasksPartType: TcxGridDBColumn
              DataBinding.FieldName = 'PartType'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 100
            end
            object tvCITasksSort_Dept: TcxGridDBColumn
              DataBinding.FieldName = 'Sort_Dept'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 95
            end
            object tvCITasksWorkStation: TcxGridDBColumn
              DataBinding.FieldName = 'WorkStation'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 100
            end
          end
          object lvCIPartsQty: TcxGridLevel
            Caption = 'Parts'
            GridView = tvCIPartsQty
          end
          object lvCITasks: TcxGridLevel
            Caption = 'Tasks'
            GridView = tvCITasks
          end
        end
      end
      object pnlSpecialHardwarePartsTasks: TJvCaptionPanel
        Left = 1
        Top = 251
        Width = 730
        Height = 250
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Special Hardware'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 4
        object grdSHPartsQty: TcxGrid
          Left = 1
          Top = 24
          Width = 722
          Height = 219
          Align = alClient
          TabOrder = 0
          LookAndFeel.ScrollbarMode = sbmClassic
          RootLevelOptions.DetailTabsPosition = dtpTop
          object tvSHPartsQty: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnEditing = tvSHPartsQtyEditing
            DataController.DataSource = dsSHPartsQty
            DataController.Summary.DefaultGroupSummaryItems = <>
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
            DataController.Summary.SummaryGroups = <>
            NewItemRow.InfoText = 'Click here to add a Part'
            NewItemRow.Visible = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsView.CellAutoHeight = True
            OptionsView.ColumnAutoWidth = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmMfgQuantities.styOdder
            Styles.Header = frmMfgQuantities.cxStyle2
            OnColumnHeaderClick = tvSHPartsQtyColumnHeaderClick
            object tvSHPartsQtyPartsQtyID: TcxGridDBColumn
              DataBinding.FieldName = 'PartsQtyID'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 71
            end
            object tvSHPartsQtyJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 74
            end
            object tvSHPartsQtyPartID: TcxGridDBColumn
              Caption = 'Part'
              DataBinding.FieldName = 'PartID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.KeyFieldNames = 'PartID'
              Properties.ListColumns = <
                item
                  FieldName = 'Part'
                end>
              Properties.ListSource = dsSpecialHardwareParts
              Width = 209
            end
            object tvSHPartsQtyTotalPartQty: TcxGridDBColumn
              Caption = 'Qty'
              DataBinding.FieldName = 'TotalPartQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.AssignedValues.EditFormat = True
              Properties.DisplayFormat = ',0;(,0)'
              Properties.OnValidate = tvCIPartsQtyTotalPartQtyPropertiesValidate
              HeaderAlignmentHorz = taCenter
              Width = 72
            end
            object tvSHPartsQtyComments: TcxGridDBColumn
              Caption = 'Description'
              DataBinding.FieldName = 'Comments'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxMemoProperties'
              Width = 427
            end
          end
          object tvSHTasks: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsSHPartsTasksQty
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Position = spFooter
                Column = tvSHTasksDepartment
              end
              item
                Format = ',0 Hrs'
                Kind = skSum
                Position = spFooter
                Column = tvSHTasksTotalBaselineHours
              end
              item
                Format = ',0'
                Kind = skSum
                Position = spFooter
                Column = tvSHTasksTotalTaskQty
              end
              item
                Format = ',0'
                Kind = skSum
                Position = spFooter
                Column = tvSHTasksCompletedTaskQty
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvSHTasksDepartment
              end
              item
                Format = ',0 Hrs'
                Kind = skSum
                Column = tvSHTasksTotalBaselineHours
              end
              item
                Format = ',0'
                Kind = skSum
                Column = tvSHTasksTotalTaskQty
              end
              item
                Format = ',0'
                Kind = skSum
                Column = tvSHTasksCompletedTaskQty
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.ColumnAutoWidth = True
            OptionsView.Footer = True
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmManufQuantities.styOddRow
            Styles.Header = frmMfgQuantities.cxStyle2
            object tvSHTasksJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              DataBinding.IsNullValueType = True
              Visible = False
            end
            object tvSHTasksPartID: TcxGridDBColumn
              DataBinding.FieldName = 'PartID'
              DataBinding.IsNullValueType = True
              Visible = False
            end
            object tvSHTasksLaborID: TcxGridDBColumn
              DataBinding.FieldName = 'LaborID'
              DataBinding.IsNullValueType = True
              Visible = False
            end
            object tvSHTasksDepartment: TcxGridDBColumn
              DataBinding.FieldName = 'Department'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvSHTasksWorkCell: TcxGridDBColumn
              Caption = 'Work Cell'
              DataBinding.FieldName = 'WorkCell'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object tvSHTasksTask_Group: TcxGridDBColumn
              DataBinding.FieldName = 'Task_Group'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 100
            end
            object tvSHTasksTask_Type: TcxGridDBColumn
              Caption = 'Task'
              DataBinding.FieldName = 'Task_Type'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvSHTasksTotalTaskQty: TcxGridDBColumn
              Caption = 'Task Qty'
              DataBinding.FieldName = 'TotalTaskQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
            end
            object tvSHTasksCompletedTaskQty: TcxGridDBColumn
              Caption = 'Completed Qty'
              DataBinding.FieldName = 'CompletedTaskQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
            end
            object tvSHTasksRemainingTaskQty: TcxGridDBColumn
              Caption = 'Remaining Qty'
              DataBinding.FieldName = 'RemainingTaskQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvSHTasksPercentComplete: TcxGridDBColumn
              Caption = '% Complete'
              DataBinding.FieldName = 'PercentComplete'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              HeaderAlignmentHorz = taCenter
            end
            object tvSHTasksTotalBaselineHours: TcxGridDBColumn
              Caption = 'Total Baseline Hours'
              DataBinding.FieldName = 'TotalBaselineHours'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00;(,0.00)'
              OnGetDisplayText = tvCITasksTotalBaselineHoursGetDisplayText
              HeaderAlignmentHorz = taCenter
            end
            object tvSHTasksPart: TcxGridDBColumn
              DataBinding.FieldName = 'Part'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 110
            end
            object tvSHTasksPartType: TcxGridDBColumn
              DataBinding.FieldName = 'PartType'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 100
            end
            object tvSHTasksSort_Dept: TcxGridDBColumn
              DataBinding.FieldName = 'Sort_Dept'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 95
            end
            object tvSHTasksWorkStation: TcxGridDBColumn
              DataBinding.FieldName = 'WorkStation'
              DataBinding.IsNullValueType = True
              Visible = False
              Width = 100
            end
          end
          object lvSHPartsQty: TcxGridLevel
            Caption = 'Parts'
            GridView = tvSHPartsQty
          end
          object lvSHTasks: TcxGridLevel
            Caption = 'Tasks'
            GridView = tvSHTasks
          end
        end
      end
    end
    object pnlCloset: TJvCaptionPanel
      Left = 3
      Top = 190
      Width = 476
      Height = 621
      Buttons = []
      Caption = 'Closet Quantities'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      TabOrder = 2
      Visible = False
      object lblClosetBox3QSheet: TcxLabel
        Left = 46
        Top = 47
        Caption = 'Box 3/4" SQ FT'
      end
      object lblClosetBox1QSheet: TcxLabel
        Left = 46
        Top = 81
        Caption = 'Box 1/4" SQ FT'
      end
      object lblClosetDoorsDrawersSheets: TcxLabel
        Left = 13
        Top = 117
        Caption = 'Doors && Drawer SQ FT'
      end
      object lblClosetTotalSheet: TcxLabel
        Left = 38
        Top = 150
        Caption = 'Total Sheet Count'
      end
      object lblClosetEdgeBandLF: TcxLabel
        Left = 41
        Top = 185
        Caption = 'Box Edgeband LF '
      end
      object lblClosetSharedPartitions: TcxLabel
        Left = 41
        Top = 253
        Caption = 'Shared Partitions'
      end
      object lblClosetPartitions: TcxLabel
        Left = 78
        Top = 220
        Caption = 'Partitions'
      end
      object lblClosetNumOfCabs: TcxLabel
        Left = 59
        Top = 291
        Caption = '# of Cabinets'
      end
      object lblClosetShoeShelves: TcxLabel
        Left = 61
        Top = 327
        Caption = 'Shoe Shelves'
      end
      object lblClosetTotalCNC: TcxLabel
        Left = 49
        Top = 364
        Caption = 'Total CNC Count'
      end
      object lblClosetDrawerBoxes: TcxLabel
        Left = 57
        Top = 396
        Caption = 'Drawer Boxes'
      end
      object lblClosetDovetailDrawerBoxes: TcxLabel
        Left = 15
        Top = 430
        Caption = 'Dovetail Drawer Boxes'
      end
      object lblClosetFixedShelves: TcxLabel
        Left = 298
        Top = 47
        Caption = 'Fixed Shelves'
      end
      object lblClosetBackPanels: TcxLabel
        Left = 306
        Top = 81
        Caption = 'Back Panels'
      end
      object lblClosetFillers: TcxLabel
        Left = 335
        Top = 115
        Caption = 'Fillers'
      end
      object lblClosetPoles: TcxLabel
        Left = 304
        Top = 150
        Caption = 'Closet Poles'
      end
      object lblClosetDoorsBuyout: TcxLabel
        Left = 286
        Top = 185
        Caption = 'Doors (Buy Out)'
      end
      object lblClosetDFBuyout: TcxLabel
        Left = 248
        Top = 220
        Caption = 'Drawer Faces (Buy Out)'
      end
      object lblClosetTotalDDBuyout: TcxLabel
        Left = 269
        Top = 250
        Caption = 'Total Doors / Drawers (Buy Out)'
        Properties.Alignment.Horz = taCenter
        Properties.WordWrap = True
        Width = 94
        AnchorX = 316
      end
      object edClosetBox3QSheet: TcxDBTextEdit
        Left = 134
        Top = 47
        DataBinding.DataField = 'Closet_BoxSheet3Q'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetBox3QSheetPropertiesValidate
        TabOrder = 0
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetBox1QSheet: TcxDBTextEdit
        Left = 134
        Top = 80
        DataBinding.DataField = 'Closet_BoxSheet1Q'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetBox3QSheetPropertiesValidate
        TabOrder = 1
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetDoorsDrawerSheet: TcxDBTextEdit
        Left = 135
        Top = 114
        DataBinding.DataField = 'Closet_DoorsDrawerSheet'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetBox3QSheetPropertiesValidate
        TabOrder = 2
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetTotalSheet: TcxDBTextEdit
        Left = 134
        Top = 149
        DataBinding.DataField = 'Closet_TotalSheetCount'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Enabled = False
        TabOrder = 3
        Width = 80
      end
      object edClosetEdgeBandLF: TcxDBTextEdit
        Left = 134
        Top = 184
        DataBinding.DataField = 'Closet_BoxEdgeBand'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        TabOrder = 4
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetPartitions: TcxDBTextEdit
        Left = 134
        Top = 219
        DataBinding.DataField = 'Closet_Partitions'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetPartitionsPropertiesValidate
        TabOrder = 5
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetSharedPartitions: TcxDBTextEdit
        Left = 134
        Top = 254
        DataBinding.DataField = 'Closet_SharedPartitions'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetPartitionsPropertiesValidate
        TabOrder = 6
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetNumofCabs: TcxDBTextEdit
        Left = 134
        Top = 290
        DataBinding.DataField = 'Closet_NumOfCabs'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetPartitionsPropertiesValidate
        TabOrder = 7
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetShoeShelves: TcxDBTextEdit
        Left = 134
        Top = 327
        DataBinding.DataField = 'Closet_ShoeShelves'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetPartitionsPropertiesValidate
        TabOrder = 8
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetTotalCNC: TcxDBTextEdit
        Left = 134
        Top = 363
        DataBinding.DataField = 'Closet_TotalCNC'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Enabled = False
        TabOrder = 9
        Width = 80
      end
      object edClosetDrawerBoxes: TcxDBTextEdit
        Left = 133
        Top = 395
        DataBinding.DataField = 'Closet_DrawerBoxes'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        TabOrder = 10
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetDovetailDrawers: TcxDBTextEdit
        Left = 133
        Top = 429
        DataBinding.DataField = 'Closet_DovetailDrawers'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        TabOrder = 11
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetFixedShelves: TcxDBTextEdit
        Left = 373
        Top = 46
        DataBinding.DataField = 'Closet_FixedShelves'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        TabOrder = 12
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetBackPanels: TcxDBTextEdit
        Left = 373
        Top = 80
        DataBinding.DataField = 'Closet_BackPanels'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        TabOrder = 13
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetFillers: TcxDBTextEdit
        Left = 373
        Top = 114
        DataBinding.DataField = 'Closet_Fillers'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        TabOrder = 14
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetPoles: TcxDBTextEdit
        Left = 373
        Top = 149
        DataBinding.DataField = 'Closet_Poles'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        TabOrder = 15
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetDoorsBuyOut: TcxDBTextEdit
        Left = 373
        Top = 184
        DataBinding.DataField = 'Closet_DoorsBuyOut'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetDoorsBuyOutPropertiesValidate
        TabOrder = 16
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetDFBuyOut: TcxDBTextEdit
        Left = 373
        Top = 219
        DataBinding.DataField = 'Closet_DFBuyOut'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetDoorsBuyOutPropertiesValidate
        TabOrder = 17
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetTotalDDBuyOut: TcxDBTextEdit
        Left = 373
        Top = 254
        DataBinding.DataField = 'Closet_TotalDDBuyout'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Enabled = False
        TabOrder = 18
        Width = 80
      end
      object edClosetLoggedInBy: TcxDBTextEdit
        Left = 123
        Top = 524
        DataBinding.DataField = 'LoggedInBy'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Enabled = False
        TabOrder = 25
        Width = 90
      end
      object lblClosetLoggedInBy: TcxLabel
        Left = 49
        Top = 525
        Caption = 'Logged In By'
      end
      object lblClosetLoggedInDate: TcxLabel
        Left = 247
        Top = 525
        Caption = 'Logged In Date'
      end
      object lblClosetLastUpdateDate: TcxLabel
        Left = 237
        Top = 562
        Caption = 'Last Update Date'
      end
      object edClosetLastUpdateBy: TcxDBTextEdit
        Left = 123
        Top = 560
        DataBinding.DataField = 'LastUpdatedBy'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Enabled = False
        TabOrder = 26
        Width = 90
      end
      object lblClosetLastUpdateBy: TcxLabel
        Left = 39
        Top = 563
        Caption = 'Last Update By'
      end
      object edClosetLoggedInDate: TcxDBDateEdit
        Left = 333
        Top = 524
        DataBinding.DataField = 'LoggedInDate'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Enabled = False
        TabOrder = 27
        Width = 120
      end
      object edClosetLastUpdateDate: TcxDBDateEdit
        Left = 333
        Top = 560
        DataBinding.DataField = 'LastUpdatedDate'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Enabled = False
        TabOrder = 28
        Width = 120
      end
      object edShakerDoorsInHouse: TcxDBTextEdit
        Left = 373
        Top = 396
        DataBinding.DataField = 'Closet_ShakerDoorIH'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edShakerDoorsInHousePropertiesValidate
        TabOrder = 22
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edShakerDFInHouse: TcxDBTextEdit
        Left = 373
        Top = 429
        DataBinding.DataField = 'Closet_ShakerDFIH'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edShakerDoorsInHousePropertiesValidate
        TabOrder = 23
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edTotalShakerInHouse: TcxDBTextEdit
        Left = 373
        Top = 464
        DataBinding.DataField = 'Closet_TotalShakerIH'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Enabled = False
        TabOrder = 24
        Width = 80
      end
      object lblShakerDoorsInHouse: TcxLabel
        Left = 252
        Top = 397
        Caption = 'Shaker Doors In House'
      end
      object lblShakerDFInHouse: TcxLabel
        Left = 286
        Top = 424
        Caption = 'Shaker Drawer Front In House'
        Properties.Alignment.Horz = taCenter
        Properties.WordWrap = True
        Width = 78
        AnchorX = 325
      end
      object lblTotalShakerInHouse: TcxLabel
        Left = 257
        Top = 465
        Caption = 'Total Shaker In House'
      end
      object edClosetAresDF: TcxDBTextEdit
        Left = 373
        Top = 327
        DataBinding.DataField = 'Closet_DrawerAres'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetAresDoorPropertiesValidate
        TabOrder = 20
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
      object edClosetTotalAres: TcxDBTextEdit
        Left = 373
        Top = 363
        DataBinding.DataField = 'Closet_TotalAres'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Enabled = False
        TabOrder = 21
        Width = 80
      end
      object lblAresDoors: TcxLabel
        Left = 309
        Top = 292
        Caption = 'Ares Doors'
      end
      object lblAresDF: TcxLabel
        Left = 276
        Top = 327
        Caption = 'Ares Drawer Face'
      end
      object cxLabel4: TcxLabel
        Left = 285
        Top = 357
        Caption = 'Total Ares Doors/Drawers'
        Properties.Alignment.Horz = taCenter
        Properties.WordWrap = True
        Width = 76
        AnchorX = 323
      end
      object edClosetAresDoors: TcxDBTextEdit
        Left = 373
        Top = 291
        DataBinding.DataField = 'Closet_DoorsAres'
        DataBinding.DataSource = dmMfgQuantities.dsJobQuantities
        Properties.OnValidate = edClosetAresDoorPropertiesValidate
        TabOrder = 19
        OnKeyDown = edCustomJobLFKeyDown
        Width = 80
      end
    end
  end
  object pnlTaskHours: TJvCaptionPanel [5]
    Left = -61
    Top = 356
    Width = 1214
    Height = 878
    Buttons = []
    Caption = ''
    CaptionColor = clGray
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object pnlTaskHours1: TJvPanel
      Left = 1
      Top = 24
      Width = 1206
      Height = 847
      Align = alClient
      TabOrder = 0
      object pnltask: TJvCaptionPanel
        Left = 1
        Top = 1
        Width = 1210
        Height = 845
        Align = alLeft
        Buttons = []
        Caption = 'Task Quantities'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object cxGrid4: TcxGrid
          Left = 1
          Top = 24
          Width = 1202
          Height = 814
          Align = alClient
          TabOrder = 0
          object gvTaskQty: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnEditing = gvTaskQtyEditing
            DataController.DataSource = dmManufQuantities.dsTaskQty
            DataController.KeyFieldNames = 'ManufID'
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0.00;(,0.00)'
                Kind = skSum
                Position = spFooter
                Column = gvTaskQtyTotalBaselineHours
              end
              item
                Kind = skCount
                Position = spFooter
                Column = gvTaskQtyDepartment
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0.00;(,0.00)'
                Kind = skSum
                Column = gvTaskQtyTotalBaselineHours
              end
              item
                Kind = skCount
                Column = gvTaskQtyDepartment
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
            OptionsData.Deleting = False
            OptionsData.Inserting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupFooters = gfAlwaysVisible
            OptionsView.HeaderAutoHeight = True
            OptionsView.Indicator = True
            Styles.Header = dmMfgQuantities.styGrayHeader
            object gvTaskQtyManufID: TcxGridDBColumn
              DataBinding.FieldName = 'ManufID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvTaskQtyManuf_Finish_ID: TcxGridDBColumn
              DataBinding.FieldName = 'Manuf_Finish_ID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvTaskQtyJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvTaskQtyLaborID: TcxGridDBColumn
              Caption = 'Labor ID'
              DataBinding.FieldName = 'LaborID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object gvTaskQtyDepartment: TcxGridDBColumn
              DataBinding.FieldName = 'Department'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              GroupIndex = 0
              HeaderAlignmentHorz = taCenter
              Width = 185
            end
            object gvTaskQtyWorkCell: TcxGridDBColumn
              Caption = 'Work Cell'
              DataBinding.FieldName = 'WorkCell'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 120
            end
            object gvTaskQtyTask_Group: TcxGridDBColumn
              Caption = 'Task Group'
              DataBinding.FieldName = 'Task_Group'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 200
            end
            object gvTaskQtyTask_Type: TcxGridDBColumn
              Caption = 'Task Type'
              DataBinding.FieldName = 'Task_Type'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 200
            end
            object gvTaskQtyTask_Code: TcxGridDBColumn
              Caption = 'Task Code'
              DataBinding.FieldName = 'Task_Code'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 120
            end
            object gvTaskQtyTotalQty: TcxGridDBColumn
              Caption = 'Total Qty'
              DataBinding.FieldName = 'TotalQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvTaskQtyCompletedQty: TcxGridDBColumn
              Caption = 'Completed Qty'
              DataBinding.FieldName = 'CompletedQty'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvTaskQtyPercentComplete: TcxGridDBColumn
              Caption = 'Percent Complete'
              DataBinding.FieldName = 'PercentComplete'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvTaskQtyTotalBaselineMins: TcxGridDBColumn
              Caption = 'Total Baseline Mins'
              DataBinding.FieldName = 'TotalBaselineMins'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0;(,0)'
              OnGetDisplayText = gvTaskQtyTotalBaselineMinsGetDisplayText
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvTaskQtyTotalBaselineHours: TcxGridDBColumn
              Caption = 'Total Baseline Hours'
              DataBinding.FieldName = 'TotalBaselineHours'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0.00;(,0.00)'
              OnGetDisplayText = gvTaskQtyTotalBaselineHoursGetDisplayText
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvTaskQtyBaseline_UnitsPerHour: TcxGridDBColumn
              DataBinding.FieldName = 'Baseline_UnitsPerHour'
              DataBinding.IsNullValueType = True
              Visible = False
            end
            object gvTaskQtyRemainingQty: TcxGridDBColumn
              DataBinding.FieldName = 'RemainingQty'
              DataBinding.IsNullValueType = True
              Visible = False
            end
          end
          object cxGridLevel2: TcxGridLevel
            GridView = gvTaskQty
          end
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 540
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 376
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 582
    Top = 22
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 452
    Top = 6
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid4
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
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45040.462687164350000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dxComponentPrinter2: TdxComponentPrinter
    CurrentLink = dxComponentPrinter2Link1
    Version = 0
    Left = 628
    Top = 22
    PixelsPerInch = 96
    object dxComponentPrinter2Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 42940.537190717590000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsClosetQuantities: TDataSource
    DataSet = qryClosetQuantities
    Left = 776
    Top = 6
  end
  object qryClosetQuantities: TADOQuery
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT    *'
      'FROM Manuf_Job_Quantities')
    Left = 878
    Top = 5
  end
  object qryCustomParts: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CI.ConstructionTypeID'#13#10'      ,CI.ConstructionType'#13#10'      ' +
      ',CI.PartID'#13#10'      ,CI.Part'#13#10'      ,CI.PartTypeID'#13#10'      ,CI.Part' +
      'Type'#13#10'      ,CI.Active'#13#10'      ,CI.DisplaySequence'#13#10'      ,CI.Max' +
      'Value'#13#10'FROM _vMfgCustomParts CI'#13#10#9'INNER JOIN _vMfgPartsTasks  PT' +
      ' ON PT.PartID = CI.PartID'#13#10'WHERE CI.ConstructionTypeID = :Constr' +
      'uctionTypeID'#13#10'ORDER BY CI.Part'
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 528
    Top = 696
  end
  object qryPartsTasks: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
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
    Left = 800
    Top = 736
  end
  object dsCustomParts: TDataSource
    DataSet = cdsCustomParts
    Left = 624
    Top = 696
  end
  object dsPartsTasks: TDataSource
    DataSet = qryPartsTasks
    Left = 832
    Top = 736
  end
  object datCIPartsQty: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT PQ.PartsQtyID'#13#10#9',PQ.JobID'#13#10#9',PQ.PartID'#13#10#9',PQ.TotalPartQty' +
      #13#10#9',PQ.Comments'#13#10#9',CP.PartTypeID'#13#10#9',CP.MaxValue'#13#10'FROM _MfgPartsQ' +
      'ty AS PQ'#13#10'INNER JOIN _vMfgConstructionParts AS CP ON PQ.PartID =' +
      ' CP.PartID'#13#10'WHERE (CP.PartTypeID = 1)'#13#10#9'AND (PQ.JobID = :JobID)'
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
    Left = 552
    Top = 728
    object datCIPartsQtyPartsQtyID: TAutoIncField
      FieldName = 'PartsQtyID'
      ReadOnly = True
    end
    object datCIPartsQtyJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datCIPartsQtyPartID: TIntegerField
      FieldName = 'PartID'
    end
    object datCIPartsQtyTotalPartQty: TFloatField
      FieldName = 'TotalPartQty'
    end
    object datCIPartsQtyComments: TMemoField
      FieldName = 'Comments'
      BlobType = ftMemo
    end
    object datCIPartsQtyPartTypeID: TIntegerField
      FieldName = 'PartTypeID'
      ProviderFlags = []
    end
    object datCIPartsQtyMaxValue: TIntegerField
      FieldName = 'MaxValue'
      ProviderFlags = []
    end
  end
  object datCITasksQty: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE JobID = :JobID'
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
    Left = 560
    Top = 759
  end
  object dspCITasksQty: TDataSetProvider
    DataSet = datCITasksQty
    Left = 592
    Top = 759
  end
  object dspCIPartsQty: TDataSetProvider
    DataSet = datCIPartsQty
    Left = 584
    Top = 728
  end
  object cdsCIPartsQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCIPartsQty'
    BeforePost = cdsCIPartsQtyBeforePost
    OnNewRecord = cdsCIPartsQtyNewRecord
    Left = 616
    Top = 728
  end
  object cdsCITasksQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCITasksQty'
    Left = 624
    Top = 759
  end
  object dsCITasksQty: TDataSource
    DataSet = cdsCITasksQty
    Left = 656
    Top = 759
  end
  object dsCIPartsQty: TDataSource
    DataSet = cdsCIPartsQty
    Left = 648
    Top = 728
  end
  object dsCIPartsTasksQty: TDataSource
    DataSet = qryCITasksQty
    Left = 1104
    Top = 712
  end
  object qryCITasksQty: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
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
    Left = 1072
    Top = 712
  end
  object qryHoursCompleted: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CASE WHEN ISNULL(SUM(MTQ.CompletedQty),0) = 0 THEN 0 ELSE' +
      ' 1 END AS HoursCompleted'#13#10'FROM Manuf_Task_Quantities MTQ'#13#10'WHERE ' +
      'MTQ.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '386102'
      end>
    Left = 800
    Top = 704
  end
  object qrySpecialHardwareParts: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT SH.ConstructionTypeID'#13#10'      ,SH.ConstructionType'#13#10'      ' +
      ',SH.PartID'#13#10'      ,SH.Part'#13#10'      ,SH.PartTypeID'#13#10'      ,SH.Part' +
      'Type'#13#10'      ,SH.Active'#13#10'      ,SH.DisplaySequence'#13#10'      ,SH.Max' +
      'Value'#13#10'FROM _vMfgSpecialHardwareParts SH'#13#10#9'INNER JOIN _vMfgParts' +
      'Tasks  PT ON PT.PartID = SH.PartID'#13#10'WHERE SH.ConstructionTypeID ' +
      '= :ConstructionTypeID'#13#10'ORDER BY SH.Part'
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
    Top = 448
  end
  object dsSpecialHardwareParts: TDataSource
    DataSet = cdsSpecialHardwareParts
    Left = 608
    Top = 448
  end
  object datSHPartsQty: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT PQ.PartsQtyID'#13#10#9',PQ.JobID'#13#10#9',PQ.PartID'#13#10#9',PQ.TotalPartQty' +
      #13#10#9',PQ.Comments'#13#10#9',CP.PartTypeID'#13#10#9',CP.MaxValue'#13#10'FROM _MfgPartsQ' +
      'ty AS PQ'#13#10'INNER JOIN _vMfgConstructionParts AS CP ON PQ.PartID =' +
      ' CP.PartID'#13#10'WHERE (CP.PartTypeID = 2)'#13#10#9'AND (PQ.JobID = :JobID)'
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
    Left = 576
    Top = 480
    object datSHPartsQtyPartsQtyID: TAutoIncField
      FieldName = 'PartsQtyID'
      ReadOnly = True
    end
    object datSHPartsQtyJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datSHPartsQtyPartID: TIntegerField
      FieldName = 'PartID'
    end
    object datSHPartsQtyTotalPartQty: TFloatField
      FieldName = 'TotalPartQty'
    end
    object datSHPartsQtyComments: TMemoField
      FieldName = 'Comments'
      BlobType = ftMemo
    end
    object datSHPartsQtyPartTypeID: TIntegerField
      FieldName = 'PartTypeID'
      ProviderFlags = []
    end
    object datSHPartsQtyMaxValue: TIntegerField
      FieldName = 'MaxValue'
      ProviderFlags = []
    end
  end
  object datSHTasksQty: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT [ManufID]'#13#10'      ,[JobID]'#13#10'      ,[Task_ID]'#13#10'      ,[Tota' +
      'lQty]'#13#10'      ,[Group_Comments]'#13#10'      ,[PartID]'#13#10'      ,[PartsQt' +
      'yID]'#13#10'FROM [Manuf_Task_Quantities] '#13#10'WHERE JobID = :JobID'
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
    Left = 584
    Top = 511
  end
  object dspSHTasksQty: TDataSetProvider
    DataSet = datSHTasksQty
    Left = 616
    Top = 511
  end
  object dspSHPartsQty: TDataSetProvider
    DataSet = datSHPartsQty
    Left = 608
    Top = 480
  end
  object cdsSHPartsQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSHPartsQty'
    BeforePost = cdsSHPartsQtyBeforePost
    OnNewRecord = cdsSHPartsQtyNewRecord
    Left = 640
    Top = 480
  end
  object cdsSHTasksQty: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSHTasksQty'
    Left = 648
    Top = 511
  end
  object dsSHTasksQty: TDataSource
    DataSet = cdsSHTasksQty
    Left = 680
    Top = 511
  end
  object dsSHPartsQty: TDataSource
    DataSet = cdsSHPartsQty
    Left = 672
    Top = 480
  end
  object qrySHTasksQty: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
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
    Left = 888
    Top = 488
  end
  object dsSHPartsTasksQty: TDataSource
    DataSet = qrySHTasksQty
    Left = 920
    Top = 488
  end
  object dspSpecialHardwareParts: TDataSetProvider
    DataSet = qrySpecialHardwareParts
    Left = 544
    Top = 448
  end
  object cdsSpecialHardwareParts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSpecialHardwareParts'
    Left = 576
    Top = 448
  end
  object dspCustomParts: TDataSetProvider
    DataSet = qryCustomParts
    Left = 560
    Top = 696
  end
  object cdsCustomParts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCustomParts'
    Left = 592
    Top = 696
  end
end
