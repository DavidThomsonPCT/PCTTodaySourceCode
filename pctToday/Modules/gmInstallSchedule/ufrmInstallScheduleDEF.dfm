object frmInstallScheduleDEF: TfrmInstallScheduleDEF
  Left = 0
  Top = 0
  Caption = 'Install Schedule DEF'
  ClientHeight = 843
  ClientWidth = 1447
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
    Width = 1447
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 384
      Height = 39
      Align = alLeft
      ButtonHeight = 40
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmInstallSchedule.Images
      TabOrder = 0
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
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 48
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton1: TToolButton
        Left = 87
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnErrors: TToolButton
        Left = 95
        Top = 0
        Hint = 'View Errors'
        Caption = 'btnErrors'
        ImageIndex = 17
        OnClick = btnErrorsClick
      end
      object ToolButton4: TToolButton
        Left = 134
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnEmail: TToolButton
        Left = 142
        Top = 0
        Caption = 'Email'
        Enabled = False
        ImageIndex = 18
      end
      object ToolButton3: TToolButton
        Left = 181
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 19
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 189
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 228
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 267
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton5: TToolButton
        Left = 306
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnGoldenKey: TToolButton
        Left = 314
        Top = 0
        Caption = 'btnGoldenKey'
        Enabled = False
        ImageIndex = 19
        Style = tbsCheck
        OnClick = btnGoldenKeyClick
      end
      object ToolButton6: TToolButton
        Left = 353
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 7
        Style = tbsSeparator
      end
    end
  end
  object pnlJobInfoProductLine: TPanel
    Left = 0
    Top = 41
    Width = 1447
    Height = 243
    Align = alTop
    TabOrder = 1
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 961
      Height = 241
      Align = alClient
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
      TabOrder = 0
      object Label1: TLabel
        Left = 34
        Top = 26
        Width = 28
        Height = 15
        Alignment = taRightJustify
        Caption = 'Job #'
        Transparent = True
      end
      object Label2: TLabel
        Left = 5
        Top = 53
        Width = 57
        Height = 15
        Alignment = taRightJustify
        Caption = 'Contractor'
        Transparent = True
      end
      object Label3: TLabel
        Left = 8
        Top = 80
        Width = 54
        Height = 15
        Alignment = taRightJustify
        Caption = 'Site Ready'
        Transparent = True
      end
      object Label7: TLabel
        Left = 31
        Top = 108
        Width = 31
        Height = 15
        Alignment = taRightJustify
        Caption = 'Driver'
        Transparent = True
      end
      object Label8: TLabel
        Left = 25
        Top = 136
        Width = 37
        Height = 15
        Alignment = taRightJustify
        Caption = 'Region'
        Transparent = True
      end
      object Label9: TLabel
        Left = 3
        Top = 164
        Width = 59
        Height = 15
        Alignment = taRightJustify
        Caption = 'Comments'
        Transparent = True
      end
      object Label10: TLabel
        Left = 150
        Top = 26
        Width = 21
        Height = 15
        Alignment = taRightJustify
        Caption = 'Part'
        Transparent = True
      end
      object Label14: TLabel
        Left = 233
        Top = 26
        Width = 49
        Height = 15
        Alignment = taRightJustify
        Caption = 'Sales Rep'
        Transparent = True
      end
      object Label17: TLabel
        Left = 351
        Top = 26
        Width = 53
        Height = 15
        Alignment = taRightJustify
        Caption = 'Job Name'
        Transparent = True
      end
      object Label19: TLabel
        Left = 337
        Top = 53
        Width = 67
        Height = 15
        Alignment = taRightJustify
        Caption = 'Job Location'
        Transparent = True
      end
      object Label11: TLabel
        Left = 352
        Top = 80
        Width = 49
        Height = 15
        Alignment = taRightJustify
        Caption = 'Mfg Start'
        Transparent = True
      end
      object Label12: TLabel
        Left = 340
        Top = 102
        Width = 64
        Height = 30
        Alignment = taRightJustify
        Caption = 'Committed Delivery'
        Transparent = True
        WordWrap = True
      end
      object Label15: TLabel
        Left = 335
        Top = 136
        Width = 69
        Height = 15
        Caption = 'Delivery Date'
        Transparent = True
      end
      object Label20: TLabel
        Left = 342
        Top = 160
        Width = 59
        Height = 30
        Alignment = taRightJustify
        Caption = 'Delivery Comments'
        Transparent = True
        WordWrap = True
      end
      object Label22: TLabel
        Left = 520
        Top = 136
        Width = 63
        Height = 15
        Alignment = taRightJustify
        Caption = 'LF Size Final'
        Transparent = True
        WordWrap = True
      end
      object Label4: TLabel
        Left = 738
        Top = 29
        Width = 43
        Height = 15
        Alignment = taRightJustify
        Caption = 'Planned'
        Transparent = True
        WordWrap = True
      end
      object Label5: TLabel
        Left = 845
        Top = 31
        Width = 34
        Height = 15
        Alignment = taRightJustify
        Caption = 'Actual'
        Transparent = True
        WordWrap = True
      end
      object Label13: TLabel
        Left = 687
        Top = 53
        Width = 31
        Height = 15
        Alignment = taRightJustify
        Caption = 'Install'
        Transparent = True
        WordWrap = True
      end
      object Label16: TLabel
        Left = 529
        Top = 81
        Width = 190
        Height = 30
        Alignment = taRightJustify
        Caption = 'Install Complete / Install Scorecard'
        Transparent = True
        WordWrap = True
      end
      object Label18: TLabel
        Left = 657
        Top = 108
        Width = 61
        Height = 15
        Alignment = taRightJustify
        Caption = 'Install Crew'
        Transparent = True
      end
      object Label6: TLabel
        Left = 654
        Top = 136
        Width = 64
        Height = 15
        Alignment = taRightJustify
        Caption = 'Assigned To'
        Transparent = True
      end
      object Label21: TLabel
        Left = 659
        Top = 160
        Width = 59
        Height = 30
        Alignment = taRightJustify
        Caption = 'Install Comments'
        Transparent = True
        WordWrap = True
      end
      object edtJobNum: TcxDBTextEdit
        Left = 68
        Top = 23
        TabStop = False
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clBlack
        TabOrder = 0
        Width = 54
      end
      object edtPart: TcxDBTextEdit
        Left = 177
        Top = 23
        TabStop = False
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 1
        Width = 36
      end
      object edtSalesRep: TcxDBTextEdit
        Left = 288
        Top = 23
        TabStop = False
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 2
        Width = 30
      end
      object edtContractor: TcxDBTextEdit
        Left = 68
        Top = 50
        TabStop = False
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 3
        Width = 250
      end
      object edtJobName: TcxDBTextEdit
        Left = 410
        Top = 23
        TabStop = False
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 4
        Width = 225
      end
      object edtJobLocation: TcxDBTextEdit
        Left = 410
        Top = 50
        TabStop = False
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 5
        Width = 225
      end
      object edtSiteReady: TcxDBDateEdit
        Left = 68
        Top = 77
        DataBinding.DataField = 'Site_Ready_Date'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 6
        Width = 100
      end
      object edtDriver: TcxDBTextEdit
        Left = 68
        Top = 105
        DataBinding.DataField = 'Driver'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Style.BorderStyle = ebsSingle
        Style.LookAndFeel.Kind = lfUltraFlat
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.Color = clWindow
        StyleDisabled.LookAndFeel.Kind = lfUltraFlat
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleFocused.LookAndFeel.Kind = lfUltraFlat
        StyleHot.BorderStyle = ebsSingle
        StyleHot.LookAndFeel.Kind = lfUltraFlat
        StyleReadOnly.LookAndFeel.Kind = lfUltraFlat
        TabOrder = 7
        Width = 100
      end
      object edtRegion: TcxDBTextEdit
        Left = 68
        Top = 133
        DataBinding.DataField = 'Region'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 8
        Width = 100
      end
      object mComments: TcxDBMemo
        Left = 68
        Top = 161
        DataBinding.DataField = 'comments'
        DataBinding.DataSource = dsJobInfo
        Properties.ScrollBars = ssVertical
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 9
        Height = 70
        Width = 250
      end
      object edtMfgStart: TcxDBDateEdit
        Left = 410
        Top = 77
        DataBinding.DataField = 'Mfg_Start'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 10
        Width = 95
      end
      object edtCommittedDelivery: TcxDBDateEdit
        Left = 410
        Top = 105
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 11
        Width = 95
      end
      object edtShipped: TcxDBDateEdit
        Left = 410
        Top = 133
        DataBinding.DataField = 'Shipped'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 12
        Width = 95
      end
      object edLFSizeFinal: TcxDBTextEdit
        Left = 589
        Top = 133
        TabStop = False
        DataBinding.DataField = 'LF_Size_Final'
        DataBinding.DataSource = frmInstallSchedule.dsInstall
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.BorderColor = clBtnText
        Style.BorderStyle = ebsSingle
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.BorderColor = clBlack
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBlack
        TabOrder = 13
        Width = 46
      end
      object mDelivery: TcxDBMemo
        Left = 410
        Top = 161
        DataBinding.DataField = 'delivery_comments'
        DataBinding.DataSource = dsJobInfo
        Properties.ScrollBars = ssVertical
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 14
        Height = 70
        Width = 225
      end
      object edtPlannedInstallDate: TcxDBDateEdit
        Left = 724
        Top = 50
        DataBinding.DataField = 'planned_install_date'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 15
        Width = 90
      end
      object edtInstallStartDate: TcxDBDateEdit
        Left = 829
        Top = 50
        DataBinding.DataField = 'InstallStartDate'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 16
        Width = 90
      end
      object edtCommCabInst: TcxDBDateEdit
        Left = 725
        Top = 77
        DataBinding.DataField = 'Committed_CabInstall'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 17
        Width = 90
      end
      object edtInstallScorecardDate: TcxDBDateEdit
        Left = 829
        Top = 77
        DataBinding.DataField = 'InstallScorecardDate'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleDisabled.TextColor = clBtnText
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 18
        Width = 90
      end
      object mInstallComments: TcxDBMemo
        Left = 724
        Top = 161
        DataBinding.DataField = 'InstallComments'
        DataBinding.DataSource = dsJobInfo
        Properties.ScrollBars = ssVertical
        Style.BorderStyle = ebsSingle
        StyleDisabled.BorderColor = clBtnText
        StyleDisabled.BorderStyle = ebsSingle
        StyleFocused.BorderStyle = ebsSingle
        StyleHot.BorderStyle = ebsSingle
        TabOrder = 19
        Height = 70
        Width = 225
      end
      object cbInstallCrew: TcxDBLookupComboBox
        Left = 724
        Top = 105
        DataBinding.DataField = 'InstallCrew'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'EmployeeName'
        Properties.ListColumns = <
          item
            FieldName = 'EmployeeName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsInstallCrews
        TabOrder = 20
        Width = 145
      end
      object cbsvcCompletedBy: TcxDBLookupComboBox
        Left = 724
        Top = 133
        DataBinding.DataField = 'svc_CompletedBy'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'svc_CompletedBy'
        Properties.ListColumns = <
          item
            FieldName = 'svc_CompletedBy'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsAssignedTo
        TabOrder = 21
        Width = 145
      end
    end
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 962
      Top = 1
      Width = 484
      Height = 241
      Align = alRight
      AutoDrag = False
      Buttons = []
      Caption = 'Product Line Summary'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      DesignSize = (
        478
        235)
      object grdPLSummary: TcxGrid
        Left = 2
        Top = 19
        Width = 473
        Height = 216
        Anchors = [akLeft, akTop, akRight, akBottom]
        TabOrder = 0
        object tvPLSummary: TcxGridDBTableView
          DataController.DataSource = dsProductLineSummary
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnHorzSizing = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.HideSelection = True
          OptionsSelection.InvertSelect = False
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          object tvPLSummaryJobID: TcxGridDBColumn
            Caption = 'Job ID'
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryProductLine: TcxGridDBColumn
            Caption = 'Product Line'
            DataBinding.FieldName = 'ProductLine'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvPLSummaryProductLineStylesGetContentStyle
            Width = 115
          end
          object tvPLSummaryJobNum: TcxGridDBColumn
            Caption = 'Job#'
            DataBinding.FieldName = 'JobNumPart'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvPLSummarySortOrder: TcxGridDBColumn
            Caption = 'Sort Order'
            DataBinding.FieldName = 'SortOrder'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvPLSummaryStageDate: TcxGridDBColumn
            Caption = 'Stage Date'
            DataBinding.FieldName = 'StageDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvPLSummaryStage: TcxGridDBColumn
            Caption = 'Current Stage'
            DataBinding.FieldName = 'Stage'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 120
          end
          object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
            Caption = 'Commit Delv.'
            DataBinding.FieldName = 'CommittedDeliveryDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvPLSummaryPlannedInstallDate: TcxGridDBColumn
            Caption = 'Planned Install'
            DataBinding.FieldName = 'PlannedInstallDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object lvPLSummary: TcxGridLevel
          GridView = tvPLSummary
        end
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 284
    Width = 1447
    Height = 85
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Site Inspection'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label23: TLabel
      Left = 17
      Top = 25
      Width = 87
      Height = 15
      Caption = 'Site Inspect Date'
      Transparent = True
    end
    object Label24: TLabel
      Left = 28
      Top = 55
      Width = 76
      Height = 15
      Caption = 'Site Inspect By'
      Transparent = True
    end
    object Label25: TLabel
      Left = 297
      Top = 25
      Width = 94
      Height = 15
      Caption = 'Site Inspect Notes'
      Transparent = True
    end
    object edtSiteInspectDate: TcxDBDateEdit
      Left = 110
      Top = 23
      DataBinding.DataField = 'Site_Inspect_Date'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnText
      StyleDisabled.BorderStyle = ebsSingle
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 0
      Width = 130
    end
    object cbSiteInspectBy: TcxDBLookupComboBox
      Left = 110
      Top = 52
      DataBinding.DataField = 'Site_Inspect_By'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'EmployeeName'
      Properties.ListColumns = <
        item
          FieldName = 'EmployeeName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSiteInspectBy
      TabOrder = 1
      Width = 130
    end
    object mSiteInspectNotes: TcxDBMemo
      Left = 397
      Top = 22
      DataBinding.DataField = 'Site_Inspect_Notes'
      DataBinding.DataSource = dsJobInfo
      Properties.ScrollBars = ssVertical
      Style.BorderStyle = ebsSingle
      StyleDisabled.BorderColor = clBtnText
      StyleDisabled.BorderStyle = ebsSingle
      StyleFocused.BorderStyle = ebsSingle
      StyleHot.BorderStyle = ebsSingle
      TabOrder = 2
      Height = 53
      Width = 334
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 369
    Width = 1447
    Height = 225
    Align = alTop
    TabOrder = 3
    object JvCaptionPanel4: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 961
      Height = 223
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Job Contacts'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 953
        Height = 192
        Align = alClient
        TabOrder = 0
        object tvJobContacts: TcxGridDBTableView
          PopupMenu = pmClearContacts
          OnDblClick = tvJobContactsDblClick
          OnEditing = tvJobContactsEditing
          DataController.DataSource = dsJobContacts
          DataController.KeyFieldNames = 'ID'
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          Styles.ContentOdd = dmcontacts.styOddRow
          object tvJobContactsJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 62
          end
          object tvJobContactsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvJobContactsRoleType: TcxGridDBColumn
            Caption = 'Role'
            DataBinding.FieldName = 'RoleType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 120
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 120
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 225
          end
          object tvJobContactsName: TcxGridDBColumn
            DataBinding.FieldName = 'Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 119
          end
          object tvJobContactsTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 120
          end
          object tvJobContactsSort: TcxGridDBColumn
            DataBinding.FieldName = 'Sort'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 33
          end
        end
        object lvJobContacts: TcxGridLevel
          GridView = tvJobContacts
        end
      end
    end
    object JvCaptionPanel5: TJvCaptionPanel
      Left = 962
      Top = 1
      Width = 484
      Height = 223
      Align = alRight
      AutoDrag = False
      Buttons = []
      Caption = 'Services'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object cbInstallFinishedFloor: TcxDBCheckBox
        Left = 24
        Top = 43
        Caption = 'Final Touch-Up && Adjustment'
        DataBinding.DataField = 'FinalTouchUp'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        Style.TransparentBorder = False
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 0
      end
      object cbTrashPickup: TcxDBCheckBox
        Left = 29
        Top = 85
        Caption = 'Knobs && Pulls (Drill && Install)'
        DataBinding.DataField = 'KnobsPulls'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        Style.TransparentBorder = False
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 1
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 91
        Top = 128
        Caption = 'Return Install Trip'
        DataBinding.DataField = 'ReturnTrip'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        Style.TransparentBorder = False
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 2
      end
      object cxDBCheckBox2: TcxDBCheckBox
        Left = 23
        Top = 171
        Caption = 'Integrated App Panel Measure'
        DataBinding.DataField = 'AppliancePanelMeasure'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        Style.TransparentBorder = False
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 3
      end
      object cxDBCheckBox3: TcxDBCheckBox
        Left = 260
        Top = 43
        Caption = 'App Panels Installed (On-Site)'
        DataBinding.DataField = 'AppliancePanelInstall'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        Style.TransparentBorder = False
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 4
      end
      object cxDBCheckBox4: TcxDBCheckBox
        Left = 275
        Top = 85
        Caption = 'Install on Finished Flooring'
        DataBinding.DataField = 'InstallFinishedFloor'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        Style.TransparentBorder = False
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 5
      end
      object cxDBCheckBox5: TcxDBCheckBox
        Left = 287
        Top = 128
        Caption = 'Trash Pick-Up Requested'
        DataBinding.DataField = 'TrashPickUpRequest'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        Style.TransparentBorder = False
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 6
      end
      object cxDBCheckBox6: TcxDBCheckBox
        Left = 333
        Top = 171
        Caption = 'Farmhouse Sink'
        DataBinding.DataField = 'FarmSink'
        DataBinding.DataSource = dsInstallServices
        ParentBackground = False
        ParentColor = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.BorderColor = clInfoText
        Style.Color = clBtnFace
        Style.TransparentBorder = False
        StyleDisabled.BorderColor = clBackground
        StyleDisabled.Color = clBackground
        StyleDisabled.TextColor = clBackground
        TabOrder = 7
      end
    end
  end
  object JvCaptionPanel6: TJvCaptionPanel
    Left = 0
    Top = 594
    Width = 1447
    Height = 249
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Date Change Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    DesignSize = (
      1441
      243)
    object cbSiteReadyCalc: TcxCheckBox
      Left = 17
      Top = 20
      Caption = 'Calculate From Site Ready'
      Style.TransparentBorder = False
      TabOrder = 0
      Transparent = True
    end
    object grdChangeLog: TcxGrid
      Left = 8
      Top = 40
      Width = 1421
      Height = 201
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 1
      object tvChangeLog: TcxGridDBTableView
        OnKeyDown = tvChangeLogKeyDown
        FilterBox.CustomizeDialog = False
        OnCanFocusRecord = tvChangeLogCanFocusRecord
        OnEditing = tvChangeLogEditing
        OnEditKeyDown = tvChangeLogEditKeyDown
        DataController.DataSource = dsChangeLog
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.Grouping = dtgByDate
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmcontacts.styOddRow
        OnColumnHeaderClick = tvChangeLogColumnHeaderClick
        object tvChangeLogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangeLogJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangeLogLogInDate: TcxGridDBColumn
          Caption = 'Log In Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 85
        end
        object tvChangeLogLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChangeLogDeliveryStatus: TcxGridDBColumn
          Caption = 'Delivery Status'
          DataBinding.FieldName = 'DeliveryStatus'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Best Guess'
            'Confirmed'
            'Re-scheduled'
            'Re-scheduled Confirmed')
          HeaderAlignmentHorz = taCenter
          Width = 160
        end
        object tvChangeLogContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvChangeLogServices: TcxGridDBColumn
          DataBinding.FieldName = 'Services'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Delivery/Install'
            'Delivery Only'
            'Will Call')
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvChangeLogSiteReady: TcxGridDBColumn
          Caption = 'Site Ready'
          DataBinding.FieldName = 'SiteReady'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnGetDayState = tvChangeLogSiteReadyPropertiesGetDayState
          Properties.OnValidate = tvChangeLogSiteReadyPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvChangeLogMfgStart: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'MfgStart'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnGetDayState = tvChangeLogSiteReadyPropertiesGetDayState
          Properties.OnValidate = tvChangeLogMfgStartPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvChangeLogCommittedDelivery: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'CommittedDelivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnGetDayState = tvChangeLogSiteReadyPropertiesGetDayState
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvChangeLogPlannedInstall: TcxGridDBColumn
          Caption = 'Planned Install'
          DataBinding.FieldName = 'PlannedInstall'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnGetDayState = tvChangeLogSiteReadyPropertiesGetDayState
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvChangeLogComment: TcxGridDBColumn
          DataBinding.FieldName = 'Comment'
          HeaderAlignmentHorz = taCenter
          Width = 396
        end
        object tvChangeLogNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
      end
      object lvChangeLog: TcxGridLevel
        GridView = tvChangeLog
      end
    end
  end
  object datJobInfo: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datJobInfoAfterOpen
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',JD.C' +
      'ontractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD.' +
      'Driver'#13#10#9',JD.Region'#13#10#9',JD.Comments'#13#10#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Lo' +
      'cation'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Shipp' +
      'ed'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.Delivery_Comments'#13#10#13#10#9',JD.Planned_I' +
      'nstall_Date'#13#10#9',JD.InstallStartDate'#13#10#9',JD.Committed_CabInstall'#13#10#9 +
      ',JD.InstallScorecardDate'#13#10#9',JD.InstallCrew'#13#10#9',JD.svc_CompletedBy' +
      #13#10#9',JD.InstallComments'#13#10#13#10#9',JD.Site_Inspect_Date'#13#10#9',JD.Site_Insp' +
      'ect_By'#13#10#9',JD.Site_Inspect_Notes'#13#10#13#10#9',JD.Services'#13#10#9',JD.Committed' +
      '_Delivery_Qualifier'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Contractor C' +
      ' ON C.ID = JD.ContractorID'#13#10'WHERE JD.ID  = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4122870000c
      end>
    Left = 209
    Top = 130
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 241
    Top = 130
  end
  object ActionList1: TActionList
    Images = dmInstallSchedule.Images
    OnUpdate = ActionList1Update
    Left = 441
    Top = 10
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object qryInstallCrews: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT FullName AS EmployeeName'#13#10'FROM _dmJobHoursInstallers I'#13#10#9 +
      'INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.BadgeNumb' +
      'er'#13#10'WHERE ISNULL(I.TeamLeader,0) = 1'#13#10'ORDER BY FullName'
    Parameters = <>
    Left = 816
    Top = 321
  end
  object dsInstallCrews: TDataSource
    DataSet = qryInstallCrews
    Left = 816
    Top = 376
  end
  object qryAssignedTo: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT FirstName AS svc_CompletedBy'#13#10'FROM _dmJobHoursInstallers ' +
      'I'#13#10#9'INNER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = I.Badge' +
      'Number'#13#10'WHERE ISNULL(I.InstallSupervisor,0) = 1'#13#10'ORDER BY FullNa' +
      'me'
    Parameters = <>
    Left = 904
    Top = 321
  end
  object dsAssignedTo: TDataSource
    DataSet = qryAssignedTo
    Left = 904
    Top = 376
  end
  object spViewProductLines: TADOStoredProc
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    ProcedureName = 'spViewProductLines;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@JOBID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 400451
      end
      item
        Name = '@HIDEBLANK'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end>
    Left = 1064
    Top = 97
  end
  object dsProductLineSummary: TDataSource
    DataSet = spViewProductLines
    Left = 1064
    Top = 129
  end
  object srProductLines: TcxStyleRepository
    Left = 1096
    Top = 112
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
  end
  object qrySiteInspectBy: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT EmployeeName '#13#10'FROM Install_Employees'#13#10'ORDER BY EmployeeN' +
      'ame'
    Parameters = <>
    Left = 984
    Top = 321
  end
  object dsSiteInspectBy: TDataSource
    DataSet = qrySiteInspectBy
    Left = 984
    Top = 376
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 128
    Top = 452
  end
  object qryJobContacts: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort) AS'#13#10#9 +
      '(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT' +
      ' OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE J' +
      'D.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.F' +
      'irst_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email' +
      #13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS ' +
      'Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON' +
      ' LC.ID = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'CustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9'FROM PCJobData ' +
      'JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Custo' +
      'merService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.I' +
      'D'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',' +
      'LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Designer'#39' AS ' +
      'RoleType'#13#10#9#9',5 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Le' +
      'ads_Contacts LC ON LC.ID = JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSuper'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9'FROM P' +
      'CJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.R' +
      'ole_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD' +
      '.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9 +
      #9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS R' +
      'oleType'#13#10#9#9',8 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Lea' +
      'ds_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHERE JD.ID = @JOBID'#13#10 +
      #9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',L' +
      'C.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9 +
      #9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS Sort'#13#10#9'FROM PCJobDat' +
      'a JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Own' +
      'er'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC' +
      '.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13 +
      #10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13 +
      #10#9#9',4 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Conta' +
      'cts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10 +
      'SELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 398913
      end>
    Left = 128
    Top = 420
  end
  object updJobRole: TADOCommand
    Connection = dmInstallSchedule.dbMPCS
    Parameters = <>
    Left = 176
    Top = 447
  end
  object pmClearContacts: TPopupMenu
    Left = 216
    Top = 449
    object Clear1: TMenuItem
      Caption = 'Clear'
    end
  end
  object dsInstallServices: TDataSource
    DataSet = qryInstallServices
    Left = 1298
    Top = 470
  end
  object qryInstallServices: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM JobServices'#13#10'WHERE JobID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 1249
    Top = 469
  end
  object qryAllowScore: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ISNULL(AllowScore,0) As AllowScore'#13#10'FROM gasBinder.dbo.Us' +
      'ers'#13#10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 561
    Top = 493
  end
  object datChangeLog: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datChangeLogBeforePost
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 'SELECT * '#13#10'FROM ChangeLog_Master'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 30
        Value = '412287'
      end>
    Left = 832
    Top = 709
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 864
    Top = 709
  end
  object qryHighlightDates: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT C.CalendarDays'#13#10#9',CASE '#13#10#9#9'WHEN C.OFFICEWORKDAYS = '#39'Holid' +
      'ay'#39#13#10#9#9#9'OR C.OFFICEWORKDAYS = '#39'Closure'#39#13#10#9#9#9'THEN '#39'Red'#39#13#10#9#9'WHEN E' +
      'vent_Name = '#39'Quarterly'#39#13#10#9#9#9'THEN '#39'Yellow'#39#13#10#9#9'WHEN C.OFFICEWORKDA' +
      'YS = '#39'Workday'#39#13#10#9#9#9'AND WeekDays = '#39'Saturday'#39#13#10#9#9#9'THEN '#39'Purple'#39#13#10 +
      #9#9'END AS ColorThis'#13#10#13#10'FROM Calendar AS C'#13#10'LEFT OUTER JOIN Calend' +
      'ar_Events ON C.CalendarDays = Calendar_Events.CalendarDay'#13#10'WHERE' +
      ' CalendarDays BETWEEN'#13#10'CONVERT( DATE,DATEADD(DD, - (DAY(GETDATE(' +
      ')) + 180), GETDATE())) and CONVERT(DATE,DATEADD(DD, - (DAY(DATEA' +
      'DD(MM, 1, GETDATE()))), DATEADD(MM, 12, GETDATE()))) AND '#13#10'('#13#10#9#9 +
      'C.OfficeWorkdays IN ('#13#10#9#9#9#39'closure'#39#13#10#9#9#9','#39'holiday'#39#13#10#9#9#9')'#13#10#9#9')'#13#10#9 +
      'OR CalendarDays BETWEEN'#13#10'CONVERT( DATE,DATEADD(DD, - (DAY(GETDAT' +
      'E()) + 180), GETDATE())) and CONVERT(DATE,DATEADD(DD, - (DAY(DAT' +
      'EADD(MM, 1, GETDATE()))), DATEADD(MM, 12, GETDATE()))) AND '#13#10#9'(C' +
      'alendar_Events.Event_Name LIKE '#39'quarterly'#39')'#13#10#9'OR CalendarDays BE' +
      'TWEEN'#13#10'CONVERT( DATE,DATEADD(DD, - (DAY(GETDATE()) + 180), GETDA' +
      'TE())) and CONVERT(DATE,DATEADD(DD, - (DAY(DATEADD(MM, 1, GETDAT' +
      'E()))), DATEADD(MM, 12, GETDATE()))) AND '#13#10#9'(C.OfficeWorkdays LI' +
      'KE '#39'Workday'#39')'#13#10#9'AND (C.WeekDays LIKE '#39'Saturday'#39')'#13#10'ORDER BY C.Wee' +
      'kDays'
    Parameters = <>
    Left = 384
    Top = 472
  end
  object cmdUpdDaysStartCommit: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @STARTDATE DATETIME = :MfgS' +
      'tart '#13#10'DECLARE @DELIVERY DATETIME = :CommittedDeliveryDate'#13#10#13#10'DE' +
      'CLARE @COUNT INT'#13#10'SELECT @COUNT = COUNT(ID)'#13#10'FROM Calendar '#13#10'WHE' +
      'RE CalendarDays >= @STARTDATE '#13#10#9'AND CalendarDays < @DELIVERY AN' +
      'D OfficeWorkdays LIKE '#39'Workday'#39#13#10#13#10'UPDATE PCJobData '#13#10#9'SET pd_Da' +
      'ysStartCommit = @COUNT'#13#10'WHERE ID = @JOBID'#13#10
    Connection = dmInstallSchedule.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'MfgStart'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'CommittedDeliveryDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 105
    Top = 521
  end
  object qryLastChangeLog: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1'#13#10#9'JobID'#13#10#9',CASE '#13#10#9#9'WHEN ([Services] = '#39'Delivery On' +
      'ly'#39') OR ([Services] = '#39'Will Call'#39') THEN NULL'#13#10#9' ELSE [Services]'#13 +
      #10#9' END AS [Services]'#13#10#9',SiteReady'#13#10#9',MfgStart'#13#10#9',CASE '#13#10#9#9'WHEN (' +
      '[Services] = '#39'Will Call'#39') THEN NULL'#13#10#9' ELSE CommittedDelivery'#13#10#9 +
      ' END AS CommittedDelivery'#13#10#9',CASE '#13#10#9#9'WHEN ([Services] = '#39'Delive' +
      'ry Only'#39') OR ([Services] = '#39'Will Call'#39') THEN NULL'#13#10#9' ELSE Planne' +
      'dInstall'#13#10#9' END AS PlannedInstall'#13#10'FROM ChangeLog_Master '#13#10'WHERE' +
      ' JobID = :JobID'#13#10'ORDER BY ID DESC'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 30
        Value = Null
      end>
    Left = 265
    Top = 514
  end
  object qryDates: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    LockType = ltReadOnly
    Parameters = <>
    Left = 633
    Top = 466
  end
end
