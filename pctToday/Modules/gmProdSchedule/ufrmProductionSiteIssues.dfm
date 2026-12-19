object frmProductionSiteIssues: TfrmProductionSiteIssues
  Left = 0
  Top = 0
  Caption = 'Production Site Concerns'
  ClientHeight = 612
  ClientWidth = 1346
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1346
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      1346
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 288
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProductionSiteIssues.imgList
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
      object btnPrint: TToolButton
        Left = 94
        Top = 0
        ImageIndex = 3
        OnClick = btnPrintClick
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnEmail: TToolButton
        Left = 141
        Top = 0
        Hint = 'Launch Email'
        Caption = 'Email'
        ImageIndex = 18
        OnClick = btnEmailClick
      end
      object ToolButton3: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 41
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 188
        Top = 0
        Action = acNew
        ImageIndex = 16
      end
      object ToolButton4: TToolButton
        Left = 227
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 36
        Style = tbsSeparator
      end
      object btnSavePDF: TToolButton
        Left = 235
        Top = 0
        Hint = 'Save to Job Folder'
        Caption = 'Save to Job Folder'
        ImageIndex = 13
        ParentShowHint = False
        ShowHint = False
        OnClick = btnSavePDFClick
      end
    end
    object btnFolderLink: TcxButton
      Left = 312
      Top = 8
      Width = 169
      Height = 25
      Caption = 'Open Field Measure Folder'
      TabOrder = 1
      OnClick = btnFolderLinkClick
    end
    object btnCommon: TcxButton
      Left = 1173
      Top = 8
      Width = 153
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'View All Concerns'
      TabOrder = 2
      OnClick = btnCommonClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1346
    Height = 145
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 59
      Top = 24
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 91
    end
    object edJobnum: TcxDBTextEdit
      Left = 97
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 77
    end
    object lblPart: TcxLabel
      Left = 225
      Top = 24
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 250
    end
    object edPart: TcxDBTextEdit
      Left = 256
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 46
    end
    object cxLabel2: TcxLabel
      Left = 30
      Top = 53
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 91
    end
    object edContractor: TcxDBTextEdit
      Left = 97
      Top = 52
      TabStop = False
      DataBinding.DataField = 'Contractor'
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
      TabOrder = 5
      Width = 205
    end
    object cxLabel3: TcxLabel
      Left = 15
      Top = 82
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 91
    end
    object cxLabel4: TcxLabel
      Left = 34
      Top = 111
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 91
    end
    object edJobName: TcxDBTextEdit
      Left = 97
      Top = 110
      TabStop = False
      DataBinding.DataField = 'Job_Name'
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
      TabOrder = 8
      Width = 205
    end
    object cxLabel5: TcxLabel
      Left = 377
      Top = 24
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 404
    end
    object edtProjectPlanName: TcxDBTextEdit
      Left = 410
      Top = 23
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 110
    end
    object cxLabel6: TcxLabel
      Left = 352
      Top = 53
      Caption = 'Elevation'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 404
    end
    object edElevation: TcxDBTextEdit
      Left = 410
      Top = 52
      DataBinding.DataField = 'e'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 110
    end
    object cxLabel7: TcxLabel
      Left = 340
      Top = 82
      Caption = 'Arc. Layout'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      AnchorX = 404
    end
    object edtArchitecturalLayout: TcxDBTextEdit
      Left = 410
      Top = 81
      DataBinding.DataField = 'ArchitecturalLayout'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 110
    end
    object cxLabel8: TcxLabel
      Left = 338
      Top = 111
      Caption = 'Garage Loc.'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 404
    end
    object edtGarageLocation: TcxDBTextEdit
      Left = 410
      Top = 110
      DataBinding.DataField = 'GarageLocation'
      DataBinding.DataSource = dsPlanInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 110
    end
    object cxLabel10: TcxLabel
      Left = 574
      Top = 25
      Caption = 'Final Field Measure'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 679
    end
    object dbFinalMeasure: TcxDBDateEdit
      Left = 685
      Top = 24
      DataBinding.DataField = 'Final_Field_Measure'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 100
    end
    object edtProjectName: TcxDBTextEdit
      Left = 97
      Top = 81
      TabStop = False
      DataBinding.DataField = 'ProjectName'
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
      TabOrder = 19
      Width = 205
    end
    object cxLabel11: TcxLabel
      Left = 550
      Top = 53
      Caption = 'Site Concerns Sent Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 679
    end
    object edtSiteIssuesSent: TcxDBDateEdit
      Left = 685
      Top = 52
      DataBinding.DataField = 'Site_Issues_Sent'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 21
      OnExit = edtSiteIssuesSentExit
      Width = 100
    end
    object cxLabel12: TcxLabel
      Left = 793
      Top = 53
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      AnchorX = 810
    end
    object edtSiteIssuesSentBy: TcxDBTextEdit
      Left = 816
      Top = 52
      DataBinding.DataField = 'Site_Issues_Sent_By'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 87
    end
    object cbNoSiteIssues: TcxDBCheckBox
      Left = 568
      Top = 82
      Caption = 'No Site Concerns'
      DataBinding.DataField = 'NoSiteIssues'
      DataBinding.DataSource = dsProductionInfo
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 24
      OnClick = cbNoSiteIssuesClick
    end
    object edtNoSiteIssuesDate: TcxDBDateEdit
      Left = 685
      Top = 81
      DataBinding.DataField = 'NoSiteIssuesDate'
      DataBinding.DataSource = dsProductionInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 25
      Width = 100
    end
    object cxLabel13: TcxLabel
      Left = 794
      Top = 82
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 26
      AnchorX = 811
    end
    object edtNoSiteIssuesBy: TcxDBTextEdit
      Left = 817
      Top = 81
      DataBinding.DataField = 'NoSiteIssuesBy'
      DataBinding.DataSource = dsProductionInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 27
      Width = 87
    end
    object cxLabel14: TcxLabel
      Left = 548
      Top = 111
      Caption = 'Site Concerns Approved'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 28
      AnchorX = 679
    end
    object edtSiteConcernsApprovedDate: TcxDBDateEdit
      Left = 685
      Top = 110
      DataBinding.DataField = 'SiteConcernsApprovedDate'
      DataBinding.DataSource = dsProductionInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 29
      Width = 100
    end
    object cxLabel15: TcxLabel
      Left = 794
      Top = 111
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 30
      AnchorX = 811
    end
    object edtSiteConcernsApprovedBy: TcxDBTextEdit
      Left = 817
      Top = 110
      DataBinding.DataField = 'SiteConcernsApprovedBy'
      DataBinding.DataSource = dsProductionInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 31
      Width = 87
    end
    object mConcernsList: TcxDBMemo
      Left = 920
      Top = 45
      DataBinding.DataField = 'ConcernsList'
      DataBinding.DataSource = dsConcernsList
      Properties.ReadOnly = True
      Properties.ScrollBars = ssBoth
      Style.Color = clBtnFace
      TabOrder = 32
      Height = 91
      Width = 305
    end
    object cxLabel9: TcxLabel
      Left = 920
      Top = 24
      Caption = 'No Site Concerns Req.'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 33
      AnchorX = 1041
    end
  end
  object pnlSiteIssues: TJvCaptionPanel
    Left = 0
    Top = 186
    Width = 1346
    Height = 426
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Site Concerns'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdIssues: TcxGrid
      Left = 1
      Top = 24
      Width = 1338
      Height = 395
      Align = alClient
      TabOrder = 0
      object tvIssues: TcxGridDBTableView
        PopupMenu = pmDelete
        OnDblClick = tvIssuesDblClick
        OnEditing = tvIssuesEditing
        DataController.DataSource = dsSiteIssue
        DataController.KeyFieldNames = 'ID'
        NewItemRow.InfoText = 'Click here to add a new Site Issue'
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmProductionSiteIssues.styOdd
        object tvIssuesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvIssuesJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvIssuesPlanRoomID: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'RoomNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvIssuesRoomName: TcxGridDBColumn
          Caption = 'Room Name'
          DataBinding.FieldName = 'RoomName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 112
        end
        object tvIssuesConcernCategory: TcxGridDBColumn
          Caption = 'Concern Category'
          DataBinding.FieldName = 'ConcernCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvIssuesConcernType: TcxGridDBColumn
          Caption = 'Concern Type'
          DataBinding.FieldName = 'ConcernType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvIssuesDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 450
        end
        object tvIssuesSolution: TcxGridDBColumn
          DataBinding.FieldName = 'Solution'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 450
        end
        object tvIssuesLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuesLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.AssignedValues.DisplayFormat = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvIssuesNoConcernsID: TcxGridDBColumn
          Caption = 'No Concerns ID'
          DataBinding.FieldName = 'NoConcernsID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvIssues: TcxGridLevel
        GridView = tvIssues
      end
    end
  end
  object alDB: TActionList
    Images = dmProductionSiteIssues.imgList
    OnUpdate = alDBUpdate
    Left = 520
    Top = 2
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'acNew'
      Hint = 'New Site Issue'
      ImageIndex = 35
      OnExecute = acNewExecute
    end
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 600
    Top = 278
  end
  object dsPlanInfo: TDataSource
    DataSet = qryPlanInfo
    Left = 428
    Top = 336
  end
  object dsSiteIssue: TDataSource
    DataSet = qrySiteIssue
    Left = 320
    Top = 257
  end
  object frxSiteReport: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45923.636309467600000000
    ReportOptions.LastChange = 45972.651409120370000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 64
    Top = 409
    Datasets = <
      item
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
      end
      item
        DataSet = frxDBSiteIssue
        DataSetName = 'frxDBSiteIssue'
      end
      item
        DataSet = frxDBPlanInfo
        DataSetName = 'frxDBPlanInfo'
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
      LeftMargin = 9.906000000000000000
      RightMargin = 9.906000000000000000
      TopMargin = 9.906000000000000000
      BottomMargin = 9.906000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop]
        Height = 215.800003050000000000
        Top = 19.200000000000000000
        Width = 981.120633640000000000
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Width = 257.915093590000000000
          Height = 91.313419770000000000
          Frame.Typ = []
          Picture.Data = {
            0954506E67496D61676589504E470D0A1A0A0000000D494844520000010E0000
            00590806000000CF4DCA5E00000006624B474400FF00FF00FFA0BDA79300001C
            F04944415478DAED5D099814C5D9AEEA995916170F044F76A77B6607C1E01925
            DE114D3C82E2413C12154DBC8D51A324D1A82891F883241E31C6A8F1C02B1A3C
            42C4C46812C5FB249E88C81C3DB3808278846BAFE9AEFFAD995932D3DB5775CF
            EE3E68BDCF03DB535D555DF555D55BD7575F512221212121083AD009909090D8
            F020894342424218923824242484218943424242189238242424842189434242
            4218923824242484218943424242189238242424842189434242421892382424
            2484218943424242189238242424842189434242421892382424248421894342
            4242189238242424842189434242421892382424248421894342424218923824
            24248421894342424218034E1C49551D4F99D2ECD73FA3E64A24FA6316892CC8
            66B3FFF51B4E55D56DA24C992090B40E46E8328575E7D26D6D9920F952983224
            AC7C4C932ECC2EC9BE1B24ACA6698DD4A4FB4514B6AFC9E80885985B31421A51
            ECABF037AF30FA525161FFD275FD0BBF713637370F6E5462357264C4C8640A85
            F922694B24123B2B06DB9F51BA134F17A174100A770561EC1353211F2A86F194
            A8DC539A760831E9A6EB6547CD35D97CFEEF41653F8E90E8124DDB178F0770F9
            11CAB6A48C0DA684A793AC40FD581865C5C717B5B52D0BFA8DB21CC81ED56E66
            84BC92CBE5DE118D0B75EE045A55E7D0563E45FE1F099A36370C3871B4C6B57F
            2015870408DA0DD13C4B29BD29ADEB8F115E7F5D303291F8A669B267032633CF
            18F993D210BD3E9D4E7FE22B5FAAC62B7D32AC7CF0DDE9D9827EA9489891AABA
            BD49E954488437F0C11EDEBBD010E61A0AB90C95759157DCDB35378F3022D125
            B58924B7660AFAD93E92465B35ED4CF8BF00CFDBFBF09F6194DCD4552CDEBA64
            C992762FCF90F902FCF95A95533693D75B4564B73E8F4A740AEAE571F839D4C3
            3BF883BC01829E992EE41E211EF5D08A645CBB985232C3E2BCC2A0646710FAC7
            227121FF3AFEA8EB854DC8DBE9BCBE8B68FEFD6043268E6A3CDDCDCC630A85C2
            E74E1E4212470FBEA08C9E8C0A32D7335F03401CA9546A13B3DBB88E12F603FC
            8C087E0A444CAFCAE473D3F16C38790A4A1CF1787C688CD2D9F8C6B703886119
            EAC8E48CAE3FE8E6292C718CC308A34D55AF441A2FC2CF8D44134919790DFF9D
            9DCEE7DFF41BC68138B84C9F844CC7E3C9F41B97248E6078B3D328EEE3D433D5
            8938384C90C7F1208F875DF3D5CFC43152D3F6301941C324F1909F7C02BDDD44
            F4761D762F8310072734D65D7C068F5F0F95324A6EDC6CD8B09FCE9F3FBFDBEE
            7518E2C094612BC5648FE271EF90F2EB443ACF02C9DDEDC7B323719052D95F82
            B2BFC6EF87BFEAC481A11EFD8FBD6FC67B01DE180739BCBF2993CF9F67F7C69E
            38181A80B2DC261E2E9711F8B79543B2D79168647426936973CC576FE2E095DD
            D1BF33D8CDC8D3B56E3E52AABA2B84F61CE4E6B4A6C2C9F45586FC626AB70E12
            1E8EDFFB38E68F915920821FDABD0A421C493571134641E7DABCCA609C3F0FC2
            D62965516692AD21F93DF0DBA1B2B3348B4476775ADB0A4A1CC96472536A982F
            E2718C839702F2F83455F0B7B4F605B93106BF747FFC8ED92514B23E3D9BCFDF
            E9F96D17E2403445FCB73FCAFF25AF782AF9D7C95798383A51D88D4EFE77DB6D
            B7D8172B57EE8B5E7F062AD9372CAFBBA3848D5A94CFE7ACE1EC8983FE0C43F3
            DF387D6B544BCBB6DD3472062AF5E5F01BAD79C9C82D682CE738E6AB3771BC8F
            7C3955CCC0A834E4574999E8AC5808394D5D57EC7C7CD9B265EBAA5F8C1933A6
            A17DEDDA13918F29A804096B40C8F69CACAEDFE2F03DDFC451E9C99792DAA953
            07CAFC6CF4CAF7119B69516A44AA99C48A67A0F59D8F9F9B559CDB4D85EE95CB
            E5DE76917910E288201C5F231BDF4B0684BC1551E8058B73B9E7EC026A9AB619
            2AC58548E74F49EFA94D1761E6819942E145B78FBB134729116D9D6671178CA4
            3FF3C887240E37E2E8015FDD1F1489F05E76774B967E0E32F8B5D57F10E2E841
            69B59AD0FB2D82FB0C85B22571580FE82FE240C57B1215EF608B3343659E112F
            E857CC23A4E81ABEDCDBF29E716295B38191C02DD97CEEC756FFA2C4D11A4F9C
            8179FF6D35B2A3E4AAB4AE5FE999B772DA66E1F1288C584E4FE7F377B8F90F42
            1C294DE30DFFBA5E2FD031B414F4F3BCE457FA6E4BEB0E44319EC2E33696574B
            317D1EE9B6B0EB491C5C5E843E92CEE78EF14C87240E6FE2288555D50391857F
            57BBA1A79C8B9EF208ABDF30C451FE96F632FEEC59ED861E7017A71EB03F88C3
            2EFF15219C9F29E47E27105504E5F03794C34168300F190A99AAEBFA07761E85
            89435567723957BB8104F60609BCEC336D7C27E6488C4EE678CB438C3876DA6A
            ABA6B58D83B378DCB2363BF46690E6B9440018598DC2C8EA753C6E5C93784A2E
            02495EEF14CE0F7194D2E43002B4E45F279238BC519EB67CCAD9BC7A18FC26C2
            F75A840B4B1CA9B8361D857749AD2B1B8FF9E713B6F9EA1FE2781E79D8B72647
            84DC85CA72AA685CA3478C18D6D9D030C24B7F409438ECD6372A8BCBB3EB298B
            B23CC48823A5AA1781242CEB47EC3D1A8BED9E4EA73B85BFAF693F802CEEB238
            2FA7B1A8EA149F2D71607A82826CA975226B23848D5D9CCF2F74C9BF4E2471F8
            4B3F84C58963FD62A993B0C212070AF84A14F0D46A37C69409D942F671DB7CF5
            3171B4B6B6B690A29127B565B83A56EC4E7CB074E9A7F5FA8E1501461C972189
            BFB2F86F232C323ED39679AF9E6913250E34F4D79096B1D56E20B563BD76CC5C
            C0EBE37B9634F051C7A118753C6917C08E3878BDA2D4FC3DB1EE9031B2383A78
            D06E8B162D5AED907F9D48E2F0462A1EFF1AA3CA826A37CC579FCA16F45EDBBB
            7598AAFC057F8EAA76C354650FF4D0AF39F8EF5BE2D0B4B3F83CBCC6D163C1B6
            1E08401C7B43CE760B845D8CB0D994D2471AD736FD6BC1270BD68496890071A4
            52A92D5877912B5829551959D992CF6F33CFC7BA86731AD4C9C86F4D9DC268E1
            FA6C5EBFC8CEBFFD88C3DC57894422A8AF4F138B3E0E1AEC9D2083D31CF2AF13
            491C3EC26ADA6C94CAB1D56E208E2B411C5759FD86218ED6787C37741BAF5876
            56DA0D4A3677D277E84D1C2CCD8CC8782208336AB6D97D0315F41EA467524DDE
            093B3C9BCFFF4DF41B2208B01D8B5E3881B93FDBCD255A3E8C7F095E9F618C3E
            132F645F9917A0F10A11474BE208A6B0BF5A9C1F85FFEF86914F2291D8493159
            EDBA1725AF6774FD1B76FE9D8883EFC6A08CA721F0E5BD04CAE8248C8AEEB3C9
            BF4E247138A3B4DA5E3467F02D3DCB2B53216C07BB796050E2482512073393F1
            79EBB616C9CD466538DE315F755200735A484C69DA5320C983AADD3A8DE2303F
            DB766110448FA3D298B8EC37F38ABF824F50311F364CFA40AE2DF702F1A9C62D
            421C76BB3D90F614D4875F917050908E2E523D52C0D40CF2B155CC73238E7125
            4DD6C43C38EC531B8AAD31156577EB1181AF3A7118F8EDB6ED361405C1B71F37
            EDFD8ADD9BC9E74FB60BE4A039FA0ABE65BF1888AE8F113AD64119A98B9891DD
            DCE6E87D4D1CE88DDEC5DB1DAA9C44D6860223A8CA79E93097C9FE8CC751625F
            646F603AF3B3B4AECFF3F229441C6A620AE2AE1D9996754B6E0D2B23A4832B15
            56EFD47455CAA61701BA114729AED6D6165A34DE42C0CD6B43D2F93416D9A77A
            D1F5AB4E1C01C1D206A5639D4E7AD651E5DC738BAD94AF3E270E8DF736DB5539
            FD1795D36F8F1E18610EB9954ED646A33F618C61BE4F870B7C966B134FC768E0
            32374F62C4D17B1AC0283935ABEB77919040DC6D88BBFAC4B7897434101B9D1F
            2FE228F951D5895C97C31A163DDB0DE9827E6155FE752289432817AFA3448E70
            3B4D5827E2588DDA353953C8FDD1335F7D4C1CA870CFA2C27DB3C66F2CDA1864
            1B5104214FC796C0B7D1FFFBD9670730834D4406B9CECD367EC24116974116FF
            E7F45E70C4F16324BC56D785918B918F992145C47756F89A544395DB72A4636B
            3BCF7E88A3945E4DBB15E93BD3129C21ECD1E8C4FE5AC9BF4E2471F800238BD1
            FDDF685076BBD322650F4210074377F736BE3507DFB92D9FCF7FE42B5F16E280
            A03F20B1E81E7EC2560344B096D8F454A8487F469A8EAB7633153ADACFD1F830
            A8077158A169DA68859003A8897A50D682753205D0C50C6587EC92EC62BB9742
            8BA3F1C4B1988CD6EA9250721BA62A6785910FA6642AA664BAC5F91DA463673B
            FF7E8983DB568930C28F16EC6489E27394FBAE28F7FC579C38589130C5556B8F
            F2E3EDD47CD74D19C60A07E278068556B39D0A96E00B9E5ACDF7147A483A977B
            4A285F7DBD1DAB2630CC66D36A1CC5354685D117C4518D9236E7E0C113501097
            59D6707A3E362D93CF5F612F13FFC451D1F4B468C7B234E21E1926FD98569C8A
            6945CD1A1D23ECBE6C3E3FC9D6BF4FE2E048C5E3631855B8766A2DB152F23C08
            EF804A9DFBAA1247DF2CF2F9DD5549C693DF0629FDD312BCD0B8AE698C88AE41
            5F1347F9446CED29628C8C5ECDE6F53D83C6E9077D4D1C3DE087F03AD6AEBDD7
            3AAAE22AF628335B9B1EC20A60AA8A910B4DD5648529FB650BD91782A63BA96A
            AFA051D58C2C1925276475FD015BFF02C451F2AF69E750466EB6BAF3F33FE8F4
            4E219238EA0B91ED5854406E97E1E85A57F66BF4463FF79DAFBE5739A7905DDE
            AA9AECA6065F0FF4177170544ED65AD7AD1CE5188038303AA3B507F928790CBD
            F79141D2EB30AAEDA6B1E80827CB71A2C441CA7A3173E1E9B05A677E049F72D3
            0DEB47239238EA0021E2686D6D6145632184D3F43F575654281DBB58D7DFF295
            AFFE38AB124F9C4728BBB1D6952DA9ECF12F17890B73FE49849AC79946E45237
            1BA7418803F3F3AD1542BE875EF706E13CAA1A3707503534A7F35166BB3BF815
            228E643219A786F921B1DA7709B02DCBCFFA7447A36F5976533C0FCC05208ED2
            71FE0823BC1EAAC4059238EA00510530BB7D7E6E1A2E5DD0F7223ECCB9F50771
            9486F36BD62CB00EB779E38A9AC523FC1AD1C5F46C5F4CCFF81ACEE072DED8FD
            06A557E880D56F20CDD1B8F644A98C29B99146A33FF7BBF383E9D85E6878B546
            6C2879088DFA383BFF418ED5236DB7708B5D16E70ECAE8717E4C4472941B329B
            6B3D70588AA7181D995E9A5EE21436087194C395CA6C1E7131112989A30E1025
            8E542A35887517B97258B5AE84AFE3CDA57CF5933D8E94A68DE3E773486F4B54
            4B1961E767F3F9475D822B98339FC5F50148EDF6A1E3903DC05915EBD90DC885
            41EE79BE85E848C07C94825E951F0CABDD4560F4AC4C21779BFDB7C489A33C52
            88BD412C0BE215EB5B331AD70DB9C66D6D2B198F7F8B52852F48F732BE8C72F9
            49B6A0FFD6EDFB4189A312B6D7C1CB6A48E2A80382A89C83D50F07AB5B7B9D55
            51D3D8DEAB37B7218EE5D6C34F7EC0187DC56BB1CE69C1AC92C7F98CB287237C
            07A9585CD2A128EB0651BAB54994C3113BEF69ED1A56A69B9963ED8C3F8B1047
            B239B9238D98BC5136D87C6319E5365223F4090315DC308CAE06A3A189C48A29
            C6D8B7906E3EBCB75A18FF84C6A2298C585639C83C90E9C0CA42336FA836DBC0
            6C2525F43193B0A799A914F0CCAD976DA528E68EA0BDA36CACD095A54EC89FD0
            684FF4FA7618E22065F576BE907FA0431A24718445E0B32AAA3A1795EA708BF3
            8348E3F75DF3D5CFC68A411E97A0215E4D6A4E7B06FAE24ACAD8B874A1B0C0EE
            AD087154740FF8A9E243C3CAA12C0A360923A8FB9D3C8431565CD94DE37A1D5E
            D721F8C1839D46F1543F573A84248E929945162DF2F58E61D6779238EA80C0C4
            D1D2D2CA94083F93529326AF93A803713D42E9722B42F9A9C980959FA589193D
            DAED0C8EE85465DCFFAE1CB898D81BF6F503037298EC35EC0F7B3D423299DC8E
            1A269FDA059D5276F175B14C59BBD5D7C1BCB0C4518A43550FE377E3104B7B96
            C45107843A56AFAA57F193931667BDA9A37D8777962F5F6B1F66602E646A6E6E
            DE7C50247221D2CB0DFD6EE23358376AF94D83D7355DE1A5AB12743BB6649793
            1A9713CABEDBCBF0B31B28791795F4BCB4AE7B6AFDD6E942A6486B3C7122D2C9
            95CC7C86654534DC7BF0DF34BB056537D483384AF1A889DF53C27E542BBA2F31
            71704D3B85D2F50B9098D317D1982F0F13A7ED779A932369D4FC69B59B69D287
            7385DC3FBDC28ED962CC90CEC16B2FC324C0CAE80F3A6DCFA6D4C47D18958CF0
            8ADB0BA80CF77919E9B5CD6F32B92932389E966F73E37360EB55085C8DFD4310
            D39C28316FFFB050C8FA89B77C478A51A3B9C988F9B2DFAB064B8B91B1D804BE
            8E81C6B62B295BB9AAD8E92CE92270EB568BD0989E65A63957A401B5AA095EBE
            EBCF8430CA566675DDD39EA70394919A36D66414F2630790B215797EE295AF83
            AC80DB0A42E9426AD2B951A3EBEF41ADAEF16B2B59ADA168F0AB3153F4FACB6D
            B7DD76A3C1B1419751CAD6EFB29826F9C86B941614034E1C12FD037E3235168B
            C515C318C2CCE8AA0EB363A9F5CA040909BF90C4212121210C491C121212C290
            C4212121210C491C121212C290C4212121218C01278ED3AEBC651A12314424CC
            C6ABD65DBA66E3C6F31955B61609577750B6BC481A6F88B2CEE9C2611979EDF6
            ABCE7E40389C05A3468DDAB8D8D1B1231EB7A28AB296148B19D1AD3C2BF8F6F3
            EAC1AB63854281AB761B2261F9199FAEAEAE8DECDE45A351D3E9A67927F0DDA0
            A6A6A6A8D32544A5F48E19D3B07AF5EA2691F47283416B10AF477A22C964D277
            DD748AABB4352E08C4C5F3E2A944C64FF8468BC568AC7DE315F5B89BC62F069C
            384E9FFA879510CF309130B14EB67977237D11E1B61709D707F840E950F6341B
            CD2FC483B27B6EFFE58F4E09FAE1564D3B14F9E7F641F8894C8B46264BE3BF59
            06A5D77A9954B4A272B8AF0D8F5B20FE0B3205FD4691F0EEE766CA89C3BFC594
            92599B0E1BF69BF9F3E777BBE633AECD422D1D97C9EB9A639A2B660045EE7C4D
            AAEABDA8FC7BBA59FC4A69DAFE8C91797EF3DED4D13EC4AA10583902FFB9DF38
            7A10252CB9289FCFD9CAA4B5754BDA6DFC821B0822B5D6D43F429E9E20CCBCCE
            E9C840BD2089231CFA9D38CA238CCE59789C48097BDC04413045792197CBAD40
            A36F303BCCED48849D8D7767C0CF6216518E46EFF5A1DFF8AB6C717E8A347E84
            86B5A348FA7A8883127A06CAA7A60736A9194385DB9E9FFDE1D74E803CFED9AC
            EBE3E7B95CBE24421C25A9BA58DBAA49A7007194AC6B11F2BE579C195DE75747
            D68C784AF71B7FFAE9C45E9E19DB815B59E7279399425EB1BE6E6A6F7FDC4E2B
            B972470D575ADC04F2BD1B727ED124F423AA98C319A3FBA1DC8F45E44319A553
            4228BF7942124738F42B71F061FBA068F459E47B3463CA094EF7D672F00A464D
            360705DC10E96ED8E5C3651FAEF4F38D8AF5F45D91BE23513D9EC6DF03D1B89E
            F19BC61EE23015BAB58B31A1484AD56E43633C1535F0876870B39CE213248E02
            9FF69A1165579065C1359D62C471809F7B5D44D063A2B262F7E3219FC114C86D
            01E307DA8CC8DE99259974AF3473CDDEAEE24C4CA34F236674D77ADFCFDB0349
            1CE1D0AFC4814A73272ACD49A8C807F93ABBD1DC9A620AD34030FFF2137FE518
            FC3B3DD6BE5BD5C41BA8805927C339B671F8238E9E213C3FB23E279DCF1DE398
            0701E2E046A59969F2D3B37AE39021FB2C58B0A0CB319D1B2071B4C6E3FB10AA
            BCE067543552D376F16BAD2E0824718443BF11476588FA268A6C86D7C5444191
            54133761A87B2E1AFD2E68F46F97AF49346F8E9AA6EADB9A984FE2E0A81C04CC
            83140E74F423421CCCDC0143F43864F43710EC0D4E173D97F3BAE1110764FB7D
            C8F64F0625DBEBBAFE819F307D05491CE1D06FC451B9906752A7516CEE8BFB61
            2B6B274B513117A60B7AC94A77E9AA82C6C14B514DAE05594DF3138F00714440
            1CAB90A77BDD4ED68A12075F144CC5B5EBD12B5F807013315A9A639BCE0D9038
            7A4E7833C24E72B34BD21F90C4110EFD471CAAB61495F8BD6C41AFC3759936F1
            C71367625A722B2AE569A89477F6B8974721E6912DF93CBFFDD8F30679BFC491
            52D57319A1BF5328D90B43EA579DD3254E1C7C41F2F3959F3E8FCABD1D7AE7AF
            DB1D75DF1089631CB76D12D7DE873C36C7B4EC04D1BB7EEA09491CE1D02FC4D1
            B3A587063903A3815FF4454652AAC62F368E634433A2DA72552A1EFF1AA3CA02
            349EA37AAE1A74430F71B08832AA582CF6BA12201289B428A6790CAADE256894
            534084D7B8C51784384A6E65034CFF419E160E1D3E6C3FEBB6AF087130A64C28
            92A2EBF1FE868606C3C9A4A1AD9C822D8E96CC432811F331E46B74C9560963B3
            F816ACC8E564F580248E70E817E2A858A65A44099B9CCEE7AFAB7726D65B13A7
            E4460CED2FB0BE6F55132F10C6D6604AE16902D0871E07470788E852AF8BBB4B
            DF0E481CA5B09A763CEAC8837684DB077A1C8B90C6D17E651E943838C6F19187
            A69D444D720EA664FCAA086E2EB280E6FC90A9907B30D27B4724BE201870E238
            73CAAD7B90889849B9CF170C7D79E898CFF95D9C1B8984EB03AC23ED24D30FC4
            C1EFFFC8A3B8AEF0BBD620825655BD07719FA41036C6AEE7E277AEA061DE8D51
            C4682F9D90F57A1C681026A1358A4F5431A3E8215B2B365C0F45ED9B09A2BA84
            B8684886218EAAF027233D47565F772036E220531542DDF53814B60A44F8A45F
            9987218E6A94ACC19B7402E23A0272E5D3D828F2F5409192C96E97B087C58013
            C7E957FE811BD8155239F78B226DBC3862765E4829EB13D574C6E8C7914E7A73
            5F1347459B731D2AC65DD97CEEF47AE6816B2192A25140E37815D386FDEDFC54
            8C0E2F419AEF4243FB995B7C7ED7382AC695A77B5D7E149638F802EFBAC6C16F
            70DD87A869ECD2B33BB421AE71784155D56D228C9E87F44EC6CF4C5347FB5827
            D3966131F0C41160AAE21798466C8646CDB5F27C0F2105D19FBB2AAFA1120FCF
            E6F5D0764CAB8169CA4520A46B31E4FD45D434673BF933A9320D8DEFDB34168D
            BB5DA824B0ABC29599F81AC4709042B393A7B0C4514A53593F852FC0BE8678BE
            85BFC6979138AAE22E5DEB81B45FE2B58614149238C2A1DF88030DFC5234F0AB
            5162DF410FFD8F7A89A855D5161311A3CA8C9E9229E4EE717A2DA2C701E2B819
            C4710E4602239CF444EA411C9578CE473CBF0509FC122430F5CB4C1CA5F855ED
            4D4AD84AE4EFA07AC7CD2189231CFA8D38E2F1F8D01855B228B1B6F6AEAE3D7D
            DA0BA5957FB637A6F5545E10D21D2084073D23A3E6BDFC001D2AE37E4E7EC414
            C04A6B2B930C4A124ED6C1EB451CA47C15E55F10D704C6944308354EF9321307
            3A847FA31C86F4E8E4D41B9238C2A15F55CED1287F88CA7027BF9EB1A9BDFD04
            AFF92BBFD60115F310A5D87098DD591534A43984B2C368319670BBDFB4076848
            53D190AE24CCDC3D5328CC7748A32FE2E047F73B365ACBB51F9B400AC389C371
            F83A12470FF9BE494A77E4D0F7C0A7EA86441C28CF03F841364C3FAE72F35759
            D72960FAF93846A7814F60BB41124738F4FBE9D8AA3B5EDE471CE7A1E23FDDCB
            0F5FF0EC3666A2744F71BA97259148A88AC93290FDE399827E949F6FF3C5B728
            A1797C7716BE7BA69D1F3FC451D2526DEFFC23D2777C6567E562C7FCD691384A
            F96E49ECA7288C1FDA8B54464F1B0C7160FA711D1AEC858CB0FB9458ECA2743A
            DD4B4FA6741A77E5CA3BF8484E51E8FE8B73B9E7EA99EE1E48E2088701B1C7D1
            AA69DF238CFD1AC5D75CB2BDC1E80B44212BA8491A30824855B6E5D6A0742F44
            A3BCDB360E559D563AD64DC9A122DB8818023FCA08399844941176866BD62B80
            31F21CA5ACD7213334944DD0138EC2E3A648DFECC6A6A6496E87D1EA4D1CA534
            AEBFACD91F71F0BC28947EE2152F89454E745B38AE4D43A0A90A45DAAF40DAF9
            1636BF4DF061847F9D12FA3153200193EC4C3919831FF1760AF276B5CF788521
            89231C06CC900FB77AD5B1762DB7F3F01DC88FDBCCE056A6DA51C997524AE776
            33E37EBB4BA37B503ACF41C866186D9C465C6E8DB702157E5FAA98E783B86E40
            C57CA957BC89C4C18C31D72D6310DC5293288F785DA6CD51BE64C9DC09DF3AD9
            312F9AB627F2721189442667329936AF38C79555B77F0716EB46BCE73BE6B539
            B9A31235AFF55D28D1E804BFC4C12FBA26945E6318745AAE2DF7BCEF6F90D2F6
            B81635C95915433EF1AA575C3BF60593D1E97E2E1A0B8301278ED3AEB8650255
            C8A0BE88BB997C3CA740B638502111BF57210AC124C6AAD50BB6F8F766633E11
            5E80424B5D71C7D473D3A2E12424AAC1D76D1A28D58A94B677757515FAEB92AD
            01270E0909890D0F923824242484218943424242189238242424842189434242
            4218923824242484218943424242189238242424842189434242421892382424
            248421894342424218923824242484F1FF5F0EB859415575D60000000049454E
            44AE426082}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 19.200000760000000000
          Top = 95.999996950000000000
          Width = 48.000000000000000000
          Height = 19.199996950000000000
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
            'Job # :')
          ParentFont = False
        end
        object frxDBJobInfoJobNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 67.000000000000000000
          Top = 96.000000000000000000
          Width = 76.800000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobNum'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."JobNum"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 296.200000000000000000
          Top = 96.000000000000000000
          Width = 67.199996190000000000
          Height = 19.199996950000000000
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
            'Plan :')
          ParentFont = False
        end
        object frxDBPlanInfoPlan: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 363.400000000000000000
          Top = 96.000000000000000000
          Width = 86.400000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Plan'
          DataSet = frxDBPlanInfo
          DataSetName = 'frxDBPlanInfo'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBPlanInfo."Plan"]')
        end
        object Date: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 652.800000000000000000
          Top = 96.000000000000000000
          Width = 76.800000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 604.800000000000000000
          Top = 96.000000000000000000
          Width = 47.999996190000000000
          Height = 19.199996950000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Lot_Num'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."Lot_Num"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 9.600000000000000000
          Top = 117.200000000000000000
          Width = 57.600000000000000000
          Height = 19.199996950000000000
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
            'Builder :')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 66.999999240000000000
          Top = 117.200000000000000000
          Width = 182.400000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Contractor"]')
          ParentFont = False
        end
        object frxDBJobInfoElevation: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 363.400000000000000000
          Top = 117.200000000000000000
          Width = 192.000000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Elevation'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Elevation"]')
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 286.600000000000000000
          Top = 117.200000000000000000
          Width = 76.799996190000000000
          Height = 19.199996950000000000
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
            'Elevation :')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 9.600000000000000000
          Top = 139.000000000000000000
          Width = 57.600000000000000000
          Height = 19.199996950000000000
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
            'Project :')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 66.999999240000000000
          Top = 139.000003050000000000
          Width = 182.400000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ProjectName"]')
          ParentFont = False
        end
        object frxDBJobInfoElevation1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 362.800000000000000000
          Top = 138.400000000000000000
          Width = 192.000000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ArchitecturalLayout"]')
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 267.200000000000000000
          Top = 139.000003050000000000
          Width = 95.999996190000000000
          Height = 19.199996950000000000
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
            'Arch Layout :')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 158.399996950000000000
          Width = 981.120000000000000000
          Height = 38.399996950000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Fill.BackColor = clActiveCaption
          HAlign = haCenter
          Memo.UTF8W = (
            'Site Concerns')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Top = 196.600003050000000000
          Width = 76.800000000000000000
          Height = 19.199996950000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Room #')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 76.800000000000000000
          Top = 196.600003050000000000
          Width = 96.000000000000000000
          Height = 19.199996950000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Room Name')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 172.800000000000000000
          Top = 196.600003050000000000
          Width = 115.200000000000000000
          Height = 19.199996950000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Concerns Category')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 394.000000000000000000
          Top = 196.600003050000000000
          Width = 278.400000000000000000
          Height = 19.199996950000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Description')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 672.000000000000000000
          Top = 196.600003050000000000
          Width = 307.200000000000000000
          Height = 19.199996950000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Solution')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 288.400000000000000000
          Top = 196.600003050000000000
          Width = 105.600000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Concerns Type')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 604.800000000000000000
          Top = 117.200000000000000000
          Width = 47.999996190000000000
          Height = 19.199996950000000000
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
            'Lot # :')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 652.800000000000000000
          Top = 117.200000000000000000
          Width = 192.000000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Lot_Num"]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftBottom]
        Height = 19.200000000000000000
        Top = 297.600000000000000000
        Width = 981.120633640000000000
        DataSet = frxDBSiteIssue
        DataSetName = 'frxDBSiteIssue'
        RowCount = 0
        Stretched = True
        object frxDBSiteIssueRoomName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 76.800000000000000000
          Width = 96.000000000000000000
          Height = 19.200000000000000000
          StretchMode = smMaxHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'RoomName'
          DataSet = frxDBSiteIssue
          DataSetName = 'frxDBSiteIssue'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBSiteIssue."RoomName"]')
          ParentFont = False
        end
        object frxDBSiteIssueIssueTypeID: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 288.000000000000000000
          Width = 105.600000000000000000
          Height = 19.200000000000000000
          StretchMode = smMaxHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBSiteIssue
          DataSetName = 'frxDBSiteIssue'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBSiteIssue."ConcernType"]')
          ParentFont = False
        end
        object frxDBSiteIssueDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 393.600000000000000000
          Width = 278.400000000000000000
          Height = 19.200000000000000000
          StretchMode = smMaxHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Description'
          DataSet = frxDBSiteIssue
          DataSetName = 'frxDBSiteIssue'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Memo.UTF8W = (
            '[frxDBSiteIssue."Description"]')
          ParentFont = False
        end
        object frxDBSiteIssuePlanRoomID: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Width = 76.800000000000000000
          Height = 19.200000000000000000
          StretchMode = smMaxHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBSiteIssue
          DataSetName = 'frxDBSiteIssue'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBSiteIssue."RoomNumber"]')
          ParentFont = False
        end
        object frxDBSiteIssueSolution: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 672.000000000000000000
          Width = 309.120000000000000000
          Height = 19.200000000000000000
          StretchMode = smMaxHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Solution'
          DataSet = frxDBSiteIssue
          DataSetName = 'frxDBSiteIssue'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Memo.UTF8W = (
            '[frxDBSiteIssue."Solution"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 172.800000000000000000
          Width = 115.200000000000000000
          Height = 19.200000000000000000
          StretchMode = smMaxHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBSiteIssue
          DataSetName = 'frxDBSiteIssue'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBSiteIssue."ConcernCategory"]')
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
        Height = 21.200012210000000000
        Top = 374.400000000000000000
        Width = 981.120633640000000000
        object Page2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 844.200000000000000000
          Top = 2.000000000000000000
          Width = 38.400000000000000000
          Height = 19.200000000000000000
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
        object TotalPages: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 902.400000000000000000
          Top = 2.000000000000000000
          Width = 38.400000000000000000
          Height = 19.200000000000000000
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
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 883.200000000000000000
          Top = 2.000000000000000000
          Width = 19.200000000000000000
          Height = 19.200012210000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            ' of ')
          ParentFont = False
        end
      end
    end
  end
  object frxDBJobInfo: TfrxDBDataset
    UserName = 'frxDBJobInfo'
    CloseDataSource = False
    DataSource = dsJobInfo
    BCDToCurrency = False
    DataSetOptions = []
    Left = 144
    Top = 409
  end
  object frxDBSiteIssue: TfrxDBDataset
    UserName = 'frxDBSiteIssue'
    CloseDataSource = False
    DataSource = dsSiteIssue
    BCDToCurrency = False
    DataSetOptions = []
    Left = 144
    Top = 465
  end
  object frxDBPlanInfo: TfrxDBDataset
    UserName = 'frxDBPlanInfo'
    CloseDataSource = False
    DataSource = dsPlanInfo
    BCDToCurrency = False
    DataSetOptions = []
    Left = 144
    Top = 521
  end
  object frxPDFExport1: TfrxPDFExport
    ShowDialog = False
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = True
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
    Left = 64
    Top = 465
  end
  object dsProductionInfo: TDataSource
    DataSet = datProductionInfo
    Left = 800
    Top = 311
  end
  object qrySiteIssue: TFDQuery
    Connection = dmProductionSiteIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SI.*'
      #9',PR.RoomNumber'
      #9',PRJ.Description AS RoomName'
      #9',IC.Description AS ConcernCategory'
      #9',IT.Description AS ConcernType'
      #9',PR.ProjectRoomID'
      'FROM ProductionSiteIssues SI'
      #9'LEFT OUTER JOIN PlanRooms PR ON PR.ID = SI.PlanRoomID'
      #9'LEFT OUTER JOIN SiteIssueTypes IT ON IT.ID = SI.IssueTypeID'
      #9'LEFT OUTER JOIN SiteIssueCategories IC ON IC.ID = SI.CategoryID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.ProjectRooms PRJ ON PRJ.ID =' +
        ' PR.ProjectRoomID'
      'WHERE SI.JobID = :JobID')
    Left = 288
    Top = 257
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryPlanInfo: TFDQuery
    Connection = dmProductionSiteIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TOP 1 * '
      'FROM ProjectPlans '
      'WHERE ID = :PlanID'
      'ORDER BY ID DESC')
    Left = 392
    Top = 337
    ParamData = <
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datJobInfo: TFDQuery
    Connection = dmProductionSiteIssues.conMPCS
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',PP.ProjectName'
      #9',JD.Job_Name'
      #9',JD.Elevation'
      #9',JD.Final_Field_Measure'
      #9',JD.FinalMeasureReviewed'
      #9',JD.Site_Issues_Sent'
      #9',JD.Site_Issues_Sent_By'
      #9',JD.Committed_Delivery_Date'
      #9',JD.ProjectID'
      #9',SH.ContractAddendumID'
      #9',PD.PlanID'
      #9',PD.ArchitecturalLayout'
      #9',JD.JobFolderLink'
      #9',JD.Lot_Num'
      #9',P.[Plan]'
      'FROM dbo.PCJobData JD'
      #9'INNER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = JD.' +
        'ProjectID AND SH.PCOID = PD.PCOID'
      #9'LEFT OUTER JOIN ProjectPlans P ON P.ID = PD.PlanID'
      'WHERE JD.ID = :JobID')
    Left = 560
    Top = 281
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datProductionInfo: TFDQuery
    AfterOpen = datProductionInfoAfterOpen
    AfterPost = datProductionInfoAfterPost
    OnNewRecord = datProductionInfoNewRecord
    Connection = dmProductionSiteIssues.conMPCS
    SQL.Strings = (
      'SELECT PD.JobID'
      #9',PD.PlanID'
      #9',PD.ArchitecturalLayout'
      #9',PD.NoSiteIssues'
      #9',PD.NoSiteIssuesDate'
      #9',PD.NoSiteIssuesBy'
      #9',PD.SiteConcernsApprovedDate'
      #9',PD.SiteConcernsApprovedBy'
      'FROM PCProductionData PD'
      
        #9'LEFT OUTER JOIN (SELECT ID, ProjectID FROM PCJobData) JD ON JD.' +
        'ID = PD.JobID '
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = JD.' +
        'ProjectID AND SH.PCOID = PD.PCOID'
      'WHERE JobID = :JobID')
    Left = 768
    Top = 313
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object pmDelete: TPopupMenu
    Left = 600
    Top = 466
    object Delete1: TMenuItem
      Caption = 'Delete'
      OnClick = Delete1Click
    end
  end
  object updDeleteIssue: TFDCommand
    Connection = dmProductionSiteIssues.conMPCS
    CommandText.Strings = (
      'DELETE FROM ProductionSiteIssues WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 752
    Top = 418
  end
  object qryConcernsList: TFDQuery
    Connection = dmProductionSiteIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @LIST VARCHAR(8000)'
      ''
      'SELECT @LIST = '#39#39
      'SELECT @LIST = '
      '        CASE @LIST'
      '                WHEN '#39#39' THEN ISNULL(C.Description, '#39#39')'
      '        ELSE @LIST + CHAR(10) + ISNULL(C.Description, '#39#39')'
      '        END'
      'FROM ProjectNoConcernTypes NC'
      #9'INNER JOIN NoConcerns C ON C.ID = NC.NoConcernID'
      'WHERE NC.ProjectID = :ProjectID'
      '   '
      'SELECT @LIST AS ConcernsList')
    Left = 1008
    Top = 362
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsConcernsList: TDataSource
    DataSet = qryConcernsList
    Left = 1008
    Top = 418
  end
end
