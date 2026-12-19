object frmSchedulingDEF: TfrmSchedulingDEF
  Left = 2141
  Top = 17
  Caption = 'Selections Scheduling DEF'
  ClientHeight = 977
  ClientWidth = 1482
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
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1482
    Height = 289
    Align = alTop
    Buttons = []
    Caption = 'Job Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object gbProductLines: TGroupBox
      Left = 1063
      Top = 24
      Width = 406
      Height = 222
      Caption = 'Product Lines Summary'
      TabOrder = 0
      object grdPLSummary: TcxGrid
        Left = 5
        Top = 16
        Width = 396
        Height = 201
        TabOrder = 0
        object tvPLSummary: TcxGridDBTableView
          DataController.DataSource = dsProductLineSummary
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnHorzSizing = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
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
            Width = 100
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
            Caption = 'Stage'
            DataBinding.FieldName = 'StageDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvPLSummaryStage: TcxGridDBColumn
            Caption = 'Current Stage'
            DataBinding.FieldName = 'Stage'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
            Caption = 'Commit.'
            DataBinding.FieldName = 'CommittedDeliveryDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
        end
        object lvPLSummary: TcxGridLevel
          GridView = tvPLSummary
        end
      end
    end
    object gbReleaseInfo: TGroupBox
      Left = 790
      Top = 24
      Width = 267
      Height = 256
      Caption = 'Release Info'
      TabOrder = 1
      object edtpd_ConstructionReleaseDate: TcxDBDateEdit
        Left = 140
        Top = 74
        DataBinding.DataField = 'pd_ConstructionReleaseDate'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 120
      end
      object cxLabel40: TcxLabel
        Left = 64
        Top = 75
        Caption = 'Release Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 134
      end
      object cxLabel57: TcxLabel
        Left = 35
        Top = 181
        Caption = 'Sales Release Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 134
      end
      object cxLabel2: TcxLabel
        Left = 91
        Top = 17
        Caption = 'Release'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 134
      end
      object edRelease: TcxDBTextEdit
        Left = 140
        Top = 16
        DataBinding.DataField = 'pd_Release'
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
        TabOrder = 0
        Width = 120
      end
      object cxLabel58: TcxLabel
        Left = 49
        Top = 102
        Caption = 'Build Sequence'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 134
      end
      object edBuildSequence: TcxDBTextEdit
        Left = 140
        Top = 101
        DataBinding.DataField = 'pd_BuildSequence'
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
        Width = 120
      end
      object edtContractAmendmentNumber: TcxDBCurrencyEdit
        Left = 140
        Top = 127
        DataBinding.DataField = 'ContractAddendum'
        DataBinding.DataSource = dsStakeHolders
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 120
      end
      object cxLabel30: TcxLabel
        Left = 10
        Top = 128
        Caption = 'Base House Contract #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 134
      end
      object cxLabel49: TcxLabel
        Left = 10
        Top = 155
        Caption = 'Base Contract Amount'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 9
        AnchorX = 134
      end
      object edtBaseContractAmount: TcxDBCurrencyEdit
        Left = 140
        Top = 154
        DataBinding.DataField = 'BaseHouseAmount'
        DataBinding.DataSource = dsPlanAmendment
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0.00;($,0.00)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 120
      end
      object btnReleaseInfo: TButton
        Left = 3
        Top = 0
        Width = 82
        Height = 19
        Caption = 'Release Info'
        TabOrder = 11
        OnClick = btnReleaseInfoClick
      end
      object edtSalesReleaseDate: TcxDBDateEdit
        Left = 140
        Top = 181
        DataBinding.DataField = 'SalesReleaseDate'
        DataBinding.DataSource = dsProductionData
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 120
      end
      object cxLabel28: TcxLabel
        Left = 11
        Top = 46
        Caption = 'Projected Release Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 13
        AnchorX = 134
      end
      object edtProjectedReleaseDate: TcxDBDateEdit
        Left = 140
        Top = 45
        DataBinding.DataField = 'ProjectedReleaseDate'
        DataBinding.DataSource = dsProductionData
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 14
        Width = 120
      end
    end
    object gbPlanInfo: TGroupBox
      Left = 559
      Top = 24
      Width = 225
      Height = 256
      Caption = 'Plan && Lot Info'
      TabOrder = 2
      object cxLabel4: TcxLabel
        Left = 72
        Top = 41
        Caption = 'Lot #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 103
      end
      object edLotNum: TcxDBTextEdit
        Left = 109
        Top = 40
        DataBinding.DataField = 'Lot_Num'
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
        TabOrder = 0
        Width = 110
      end
      object edElevation: TcxDBTextEdit
        Left = 109
        Top = 147
        DataBinding.DataField = 'Elevation'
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
        Width = 110
      end
      object edtArchitecturalLayout: TcxDBTextEdit
        Left = 109
        Top = 174
        DataBinding.DataField = 'ArchitecturalLayout'
        DataBinding.DataSource = dsProductionData
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 110
      end
      object cxLabel1: TcxLabel
        Left = 76
        Top = 68
        Caption = 'Plan'
        TabOrder = 6
      end
      object cxLabel51: TcxLabel
        Left = 51
        Top = 148
        Caption = 'Elevation'
        TabOrder = 7
      end
      object cxLabel52: TcxLabel
        Left = 39
        Top = 175
        Caption = 'Arc. Layout'
        TabOrder = 8
      end
      object cxLabel53: TcxLabel
        Left = 37
        Top = 202
        Caption = 'Garage Loc.'
        TabOrder = 9
      end
      object cxLabel44: TcxLabel
        Left = 45
        Top = 17
        Caption = 'Building #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 103
      end
      object cxLabel45: TcxLabel
        Left = 41
        Top = 95
        Caption = 'Plan Name'
        TabOrder = 11
      end
      object edtPlanName: TcxDBTextEdit
        Left = 109
        Top = 94
        DataBinding.DataField = 'PlanName'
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
        TabOrder = 3
        Width = 110
      end
      object edtUnitType: TcxDBTextEdit
        Left = 109
        Top = 121
        DataBinding.DataField = 'StructuralOptions'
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
        TabOrder = 4
        Width = 110
      end
      object edtGarageLocation: TcxDBTextEdit
        Left = 109
        Top = 201
        DataBinding.DataField = 'GarageLocation'
        DataBinding.DataSource = dsProductionData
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
      object btnLotPlan: TButton
        Left = 3
        Top = 0
        Width = 94
        Height = 19
        Caption = 'Plan && Lot Info'
        TabOrder = 13
        OnClick = btnLotPlanClick
      end
      object edtProjectPlanName: TcxDBTextEdit
        Left = 109
        Top = 67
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
        TabOrder = 15
        Width = 110
      end
      object edtBuildingNumber: TcxDBTextEdit
        Left = 109
        Top = 14
        DataBinding.DataField = 'BuildingNumber'
        DataBinding.DataSource = dsProductionData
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
      object cxLabel48: TcxLabel
        Left = 10
        Top = 122
        Caption = '# of Struct. Opts.'
        TabOrder = 14
      end
      object cxLabel74: TcxLabel
        Left = 34
        Top = 229
        Hint = 'A11Y'
        Caption = 'Access. Req.'
        ParentShowHint = False
        ShowHint = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 17
        AnchorX = 103
      end
      object edtAccessibilityRequirements: TcxDBTextEdit
        Left = 109
        Top = 228
        DataBinding.DataField = 'AccessibilityRequirements'
        DataBinding.DataSource = dsProductionData
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 18
        Width = 110
      end
    end
    object gbJobInfo: TGroupBox
      Left = 2
      Top = 24
      Width = 295
      Height = 255
      Caption = 'Job Info'
      TabOrder = 3
      object edJobnum: TcxDBTextEdit
        Left = 84
        Top = 12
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
        TabOrder = 0
        Width = 77
      end
      object lblPart: TcxLabel
        Left = 212
        Top = 13
        Caption = 'Part'
        TabOrder = 1
      end
      object edPart: TcxDBTextEdit
        Left = 243
        Top = 12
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
        TabOrder = 2
        Width = 46
      end
      object edContractor: TcxDBTextEdit
        Left = 84
        Top = 39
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
        TabOrder = 3
        Width = 205
      end
      object cbProjectID: TcxDBLookupComboBox
        Left = 84
        Top = 66
        DataBinding.DataField = 'ProjectID'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'ProjectName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsProjectList
        Properties.OnChange = cbProjectIDPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 205
      end
      object edJobName: TcxDBTextEdit
        Left = 84
        Top = 93
        TabStop = False
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 205
      end
      object cbPCTPM: TcxDBLookupComboBox
        Left = 189
        Top = 174
        DataBinding.DataField = 'pd_pctPM'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'FirstName'
        Properties.ListColumns = <
          item
            FieldName = 'FirstName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsPCTOrderProcess
        Properties.OnCloseUp = cbpdpctPMPropertiesCloseUp
        Properties.OnInitPopup = cbpdpctPMPropertiesInitPopup
        StyleDisabled.TextColor = clWindowText
        StyleFocused.TextColor = clWindowText
        TabOrder = 7
        OnExit = cbpdpctPMPropertiesCloseUp
        Width = 100
      end
      object cbpd_pctDES: TcxDBLookupComboBox
        Left = 189
        Top = 147
        DataBinding.DataField = 'pd_pctDES'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'FirstName'
        Properties.ListColumns = <
          item
            FieldName = 'FirstName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsPCTDesigner
        Properties.OnCloseUp = cbpd_pctDESPropertiesCloseUp
        Properties.OnInitPopup = cbpd_pctDESPropertiesInitPopup
        StyleDisabled.TextColor = clWindowText
        StyleFocused.TextColor = clWindowText
        TabOrder = 6
        OnExit = cbpd_pctDESPropertiesCloseUp
        Width = 100
      end
      object cxLabel3: TcxLabel
        Left = 68
        Top = 175
        Caption = 'Order Processing PM'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        TabOrder = 8
        Width = 115
        AnchorX = 183
      end
      object cxLabel7: TcxLabel
        Left = 109
        Top = 148
        Caption = 'PCT Designer'
        TabOrder = 9
      end
      object cxLabel10: TcxLabel
        Left = 21
        Top = 95
        Caption = 'Job Name'
        TabOrder = 10
      end
      object cxLabel46: TcxLabel
        Left = 2
        Top = 67
        Caption = 'Project Name'
        TabOrder = 11
      end
      object cxLabel54: TcxLabel
        Left = 17
        Top = 40
        Caption = 'Contractor'
        TabOrder = 12
      end
      object cxLabel55: TcxLabel
        Left = 46
        Top = 13
        Caption = 'Job #'
        TabOrder = 13
      end
      object cxLabel64: TcxLabel
        Left = 130
        Top = 202
        Caption = 'CAD Tool'
        Properties.Alignment.Horz = taCenter
        TabOrder = 14
        AnchorX = 157
      end
      object cbCADTool: TcxDBComboBox
        Left = 189
        Top = 201
        DataBinding.DataField = 'CADTool'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          'Cabnetware'
          'Cabinet Vision'
          'N/A')
        TabOrder = 15
        Width = 100
      end
      object cxLabel60: TcxLabel
        Left = 127
        Top = 229
        Caption = 'Lot Status'
        TabOrder = 16
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 189
        Top = 228
        DataBinding.DataField = 'SpecHomeID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSpecHome
        TabOrder = 17
        OnEnter = lcSpecHomeIDEnter
        Width = 100
      end
      object cbBidMerchPM: TcxDBLookupComboBox
        Left = 189
        Top = 120
        DataBinding.DataField = 'BidMerchPM'
        DataBinding.DataSource = dsProjectData
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'UserID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBidandMerch
        TabOrder = 18
        Width = 100
      end
      object cxLabel62: TcxLabel
        Left = 91
        Top = 121
        Caption = 'Bid && Merch PM'
        TabOrder = 19
      end
    end
    object gbSite: TGroupBox
      Left = 300
      Top = 31
      Width = 253
      Height = 248
      TabOrder = 4
      object cxLabel34: TcxLabel
        Left = 12
        Top = 17
        Caption = 'Street #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 56
      end
      object edtStreetNum: TcxDBTextEdit
        Left = 62
        Top = 16
        DataBinding.DataField = 'Street_Num'
        DataBinding.DataSource = dsCustomTeamLog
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
        Width = 67
      end
      object cxLabel35: TcxLabel
        Left = 4
        Top = 46
        Caption = 'St. Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 56
      end
      object edtStreetName: TcxDBTextEdit
        Left = 62
        Top = 45
        DataBinding.DataField = 'Street_Name'
        DataBinding.DataSource = dsCustomTeamLog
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
        Width = 180
      end
      object cxLabel36: TcxLabel
        Left = 13
        Top = 70
        Caption = 'Suite / PO Box'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        TabOrder = 4
        Width = 42
        AnchorX = 55
      end
      object edtSuitePOBox: TcxDBTextEdit
        Left = 62
        Top = 74
        DataBinding.DataField = 'SuitePOBox'
        DataBinding.DataSource = dsCustomTeamLog
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 83
      end
      object cxLabel42: TcxLabel
        Left = 31
        Top = 104
        Caption = 'City'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 56
      end
      object edtJobLocation: TcxDBTextEdit
        Left = 62
        Top = 103
        DataBinding.DataField = 'Job_Location'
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
        TabOrder = 7
        Width = 83
      end
      object cxLabel43: TcxLabel
        Left = 26
        Top = 133
        Caption = 'State'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 56
      end
      object edtState: TcxDBTextEdit
        Left = 62
        Top = 132
        DataBinding.DataField = 'State'
        DataBinding.DataSource = dsCustomTeamLog
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 43
      end
      object edtZip: TcxDBTextEdit
        Left = 168
        Top = 132
        DataBinding.DataField = 'Zip'
        DataBinding.DataSource = dsCustomTeamLog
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
        Width = 74
      end
      object cxLabel47: TcxLabel
        Left = 141
        Top = 133
        Caption = 'Zip'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 11
        AnchorX = 162
      end
    end
    object btnJobSiteInfo: TButton
      Left = 303
      Top = 24
      Width = 75
      Height = 19
      Caption = 'Job Site Info'
      TabOrder = 5
      OnClick = btnJobSiteInfoClick
    end
  end
  object pnlContactsFollowUps: TPanel
    Left = 0
    Top = 330
    Width = 1040
    Height = 647
    Align = alClient
    TabOrder = 1
    object pnlJobContacts: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1038
      Height = 207
      Align = alTop
      Buttons = []
      BorderStyle = bsNone
      Caption = 'Job Contacts'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 1036
        Height = 182
        Align = alClient
        TabOrder = 0
        object tvJobContacts: TcxGridDBTableView
          PopupMenu = pmClearContacts
          OnDblClick = tvJobContactsDblClick
          OnEditing = tvJobContactsEditing
          DataController.DataSource = dsJobContacts
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          Styles.ContentOdd = dmProdSchedule.styOddRow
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
            Width = 125
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 115
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 115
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
            Width = 145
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
    object pcFollowUpsDates: TcxPageControl
      Left = 1
      Top = 208
      Width = 1038
      Height = 438
      Align = alClient
      TabOrder = 1
      Properties.ActivePage = tsFollowUps
      Properties.CustomButtons.Buttons = <>
      ClientRectBottom = 438
      ClientRectRight = 1038
      ClientRectTop = 26
      object tsFollowUps: TcxTabSheet
        Caption = 'Sales FollowUps'
        ImageIndex = 0
        object pnlBidFollowUp: TJvCaptionPanel
          Left = 0
          Top = 0
          Width = 1038
          Height = 412
          Align = alClient
          Buttons = []
          Caption = 'Follow-Up Information'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          Locked = True
          OutlookLook = True
          Resizable = False
          TabOrder = 0
          object grdFollowUps: TcxGrid
            Left = 1
            Top = 24
            Width = 1030
            Height = 381
            Align = alClient
            TabOrder = 0
            object tvFollowUps: TcxGridDBTableView
              OnKeyDown = tvFollowUpsKeyDown
              OnCanFocusRecord = tvFollowUpsCanFocusRecord
              OnEditing = tvFollowUpsEditing
              OnEditKeyDown = tvFollowUpsEditKeyDown
              DataController.DataSource = dsFollowUps
              DataController.Filter.Active = True
              DataController.KeyFieldNames = 'ID'
              DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
              NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
              NewItemRow.Visible = True
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.Deleting = False
              OptionsView.CellAutoHeight = True
              OptionsView.GroupByBox = False
              OptionsView.HeaderAutoHeight = True
              OptionsView.Indicator = True
              Styles.ContentOdd = dmProdSchedule.styOddRow
              OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
              object tvFollowUpsLogin_Date: TcxGridDBColumn
                Caption = 'Logged In Date'
                DataBinding.FieldName = 'datelogged'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                SortIndex = 0
                SortOrder = soDescending
                Width = 75
              end
              object tvFollowUpsUser_Name: TcxGridDBColumn
                Caption = 'Logged In By'
                DataBinding.FieldName = 'userlogged'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Width = 75
              end
              object tvFollowUpsFollowUpSource: TcxGridDBColumn
                Caption = 'Teams'
                DataBinding.FieldName = 'FollowUpSource'
                PropertiesClassName = 'TcxComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DropDownListStyle = lsFixedList
                Properties.Items.Strings = (
                  'AM'
                  'Cab'
                  'APP'
                  'CF'
                  'SS'
                  'FL'
                  'DS'
                  'WC'
                  'Sales and Merch.'
                  'Cabinet Design'
                  'Selections Processing'
                  'Order Processing PM')
                HeaderAlignmentHorz = taCenter
                Width = 110
              end
              object tvFollowUpsContact: TcxGridDBColumn
                DataBinding.FieldName = 'Contact'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 125
              end
              object tvFollowUpsComments: TcxGridDBColumn
                Caption = 'Comments'
                DataBinding.FieldName = 'why'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taLeftJustify
                HeaderAlignmentHorz = taCenter
                Width = 533
              end
              object tvFollowUpsFollowUp_Date: TcxGridDBColumn
                Caption = 'Follow-Up Date'
                DataBinding.FieldName = 'changeto'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                HeaderAlignmentHorz = taCenter
                Width = 75
              end
            end
            object lvFollowUps: TcxGridLevel
              GridView = tvFollowUps
            end
          end
        end
      end
      object tsDates: TcxTabSheet
        Caption = 'Scheduling'
        ImageIndex = 1
        object JvCaptionPanel2: TJvCaptionPanel
          Left = 0
          Top = 0
          Width = 1038
          Height = 412
          Align = alClient
          Buttons = []
          Caption = 'Date Change Information'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -11
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          Locked = True
          OutlookLook = True
          Resizable = False
          TabOrder = 0
          object grdChangeLog: TcxGrid
            Left = 1
            Top = 57
            Width = 1030
            Height = 348
            Align = alClient
            TabOrder = 0
            object tvChangeLog: TcxGridDBTableView
              OnKeyDown = tvChangeLogKeyDown
              FilterBox.CustomizeDialog = False
              OnCanFocusRecord = tvChangeLogCanFocusRecord
              OnEditing = tvChangeLogEditing
              OnEditKeyDown = tvChangeLogEditKeyDown
              DataController.DataSource = dsChangeLog
              DataController.KeyFieldNames = 'ID'
              DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
              DateTimeHandling.IgnoreTimeForFiltering = True
              DateTimeHandling.Grouping = dtgByDate
              NewItemRow.Visible = True
              OptionsBehavior.FocusCellOnTab = True
              OptionsCustomize.ColumnFiltering = False
              OptionsCustomize.ColumnGrouping = False
              OptionsCustomize.ColumnHidingOnGrouping = False
              OptionsCustomize.ColumnMoving = False
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.Appending = True
              OptionsData.Deleting = False
              OptionsView.CellAutoHeight = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.HeaderAutoHeight = True
              Styles.ContentOdd = dmProdSchedule.styOddRow
              OnColumnHeaderClick = tvChangeLogColumnHeaderClick
              object tvChangeLogID: TcxGridDBColumn
                DataBinding.FieldName = 'ID'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 50
              end
              object tvChangeLogJobID: TcxGridDBColumn
                DataBinding.FieldName = 'JobID'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
              end
              object tvChangeLogLogInDate: TcxGridDBColumn
                Caption = 'Logged In Date'
                DataBinding.FieldName = 'LogInDate'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                SortIndex = 0
                SortOrder = soDescending
                Width = 75
              end
              object tvChangeLogLoggedInBy: TcxGridDBColumn
                Caption = 'Logged In By'
                DataBinding.FieldName = 'LoggedInBy'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 75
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
                  'Re-scheduled-Confirmed')
                HeaderAlignmentHorz = taCenter
                Width = 100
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
                VisibleForCustomization = False
                Width = 90
              end
              object tvChangeLogSiteReady: TcxGridDBColumn
                Caption = 'Site Ready'
                DataBinding.FieldName = 'SiteReady'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ShowTime = False
                Properties.OnGetDayState = tvChangeLogSiteReadyPropertiesGetDayState
                Properties.OnValidate = tvChangeLogSiteReadyPropertiesValidate
                HeaderAlignmentHorz = taCenter
                Width = 70
              end
              object tvChangeLogMfgStart: TcxGridDBColumn
                Caption = 'Mfg Start'
                DataBinding.FieldName = 'MfgStart'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ShowTime = False
                Properties.OnGetDayState = tvChangeLogMfgStartPropertiesGetDayState
                Properties.OnValidate = tvChangeLogMfgStartPropertiesValidate
                HeaderAlignmentHorz = taCenter
                Width = 70
              end
              object tvChangeLogCommittedDelivery: TcxGridDBColumn
                Caption = 'Committed Delivery'
                DataBinding.FieldName = 'CommittedDelivery'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ShowTime = False
                Properties.OnGetDayState = tvChangeLogCommittedDeliveryPropertiesGetDayState
                HeaderAlignmentHorz = taCenter
                Width = 70
              end
              object tvChangeLogPlannedInstall: TcxGridDBColumn
                Caption = 'Planned Install'
                DataBinding.FieldName = 'PlannedInstall'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ShowTime = False
                Properties.OnGetDayState = tvChangeLogPlannedInstallPropertiesGetDayState
                HeaderAlignmentHorz = taCenter
                Width = 70
              end
              object tvChangeLogComment: TcxGridDBColumn
                Caption = 'Date Change Comments'
                DataBinding.FieldName = 'Comment'
                PropertiesClassName = 'TcxTextEditProperties'
                HeaderAlignmentHorz = taCenter
                Width = 195
              end
              object tvChangeLogNextFollowUp: TcxGridDBColumn
                Caption = 'Next Follow-Up'
                DataBinding.FieldName = 'NextFollowUp'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Properties.ShowTime = False
                HeaderAlignmentHorz = taCenter
                Width = 70
              end
              object tvChangeLogCommit7: TcxGridDBColumn
                DataBinding.FieldName = 'Commit7New'
                Visible = False
                VisibleForCustomization = False
                Width = 75
              end
              object tvChangeLogSite7: TcxGridDBColumn
                DataBinding.FieldName = 'Site7New'
                Visible = False
                VisibleForCustomization = False
                Width = 75
              end
            end
            object lvChangeLog: TcxGridLevel
              GridView = tvChangeLog
            end
          end
          object Panel1: TPanel
            Left = 1
            Top = 24
            Width = 1030
            Height = 33
            Align = alTop
            TabOrder = 1
            object Label1: TLabel
              Left = 728
              Top = 7
              Width = 104
              Height = 15
              Caption = 'Construction Status'
            end
            object cbSiteReadyCalc: TcxCheckBox
              Left = 12
              Top = 9
              Caption = 'Calculate From Site Ready'
              Style.TransparentBorder = False
              TabOrder = 0
            end
            object cbMfgStartCalc: TcxCheckBox
              Left = 196
              Top = 9
              Caption = 'Calculate From Mfg Start'
              Style.TransparentBorder = False
              TabOrder = 1
            end
            object cbIgnoreSelectionHold: TcxDBCheckBox
              Left = 380
              Top = 9
              Caption = 'Ignore Selection Hold'
              DataBinding.DataField = 'IgnoreSelectionHold'
              DataBinding.DataSource = dsProductionData
              Properties.NullStyle = nssUnchecked
              Style.TransparentBorder = False
              TabOrder = 2
            end
            object cbConstructionStatus: TcxDBComboBox
              Left = 838
              Top = 5
              DataBinding.DataField = 'pd_ConstructionStatus'
              DataBinding.DataSource = dsJobInfo
              Properties.Alignment.Horz = taCenter
              Properties.DropDownListStyle = lsFixedList
              Properties.Items.Strings = (
                ''
                'Framing Hold'
                'Sheetrock Hold')
              TabOrder = 3
              Width = 150
            end
          end
        end
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1482
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 282
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentColor = False
      TabOrder = 0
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
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnGoldenKey: TToolButton
        Left = 141
        Top = 0
        Caption = 'btnGoldenKey'
        Enabled = False
        ImageIndex = 23
        OnClick = btnGoldenKeyClick
      end
      object ToolButton6: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 188
        Top = 0
        Hint = 'Admin (Paul or Maria)'
        Caption = 'Admin'
        ImageIndex = 24
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton3: TToolButton
        Left = 227
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 25
        Style = tbsSeparator
      end
      object btnSilver: TToolButton
        Left = 235
        Top = 0
        Hint = 'Sold Data Admin'
        Caption = 'Almost Admin'
        ImageIndex = 39
        Style = tbsCheck
        OnClick = btnSilverClick
      end
      object ToolButton5: TToolButton
        Left = 274
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 40
        Style = tbsSeparator
      end
    end
    object btnJobFolderLink: TButton
      Left = 316
      Top = 6
      Width = 140
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 1
      WordWrap = True
      OnClick = btnJobFolderLinkClick
      OnMouseDown = btnJobFolderLinkMouseDown
    end
    object btnProjectFolderLink: TButton
      Left = 482
      Top = 6
      Width = 140
      Height = 25
      Caption = 'Project Folder Link'
      TabOrder = 2
      WordWrap = True
      OnClick = btnProjectFolderLinkClick
    end
    object btnCloseOut: TButton
      Left = 648
      Top = 6
      Width = 140
      Height = 25
      Caption = 'Close Out'
      TabOrder = 3
      OnClick = btnCloseOutClick
    end
    object btnLateChanges: TButton
      Left = 1312
      Top = 6
      Width = 140
      Height = 25
      Caption = 'Late Changes'
      TabOrder = 4
      OnClick = btnLateChangesClick
    end
    object btnLotPCO: TButton
      Left = 1146
      Top = 6
      Width = 140
      Height = 25
      Caption = 'Lot PCO'
      TabOrder = 5
      OnClick = btnLotPCOClick
    end
    object btnMakeJobSelections: TButton
      Left = 980
      Top = 6
      Width = 140
      Height = 25
      Caption = 'Make Job Selections'
      TabOrder = 6
      OnClick = btnMakeJobSelectionsClick
    end
    object btnViewSelections: TButton
      Left = 816
      Top = 6
      Width = 137
      Height = 25
      Caption = 'View Selections'
      TabOrder = 7
      OnClick = btnViewSelectionsClick
    end
  end
  object pnlSelectSchedule: TPanel
    Left = 1040
    Top = 330
    Width = 442
    Height = 647
    Align = alRight
    TabOrder = 3
    object pnlJobDescription: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 440
      Height = 161
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Cabinet Job Description'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object edtDescription: TcxDBMemo
        Left = 1
        Top = 24
        Align = alClient
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsJobInfo
        TabOrder = 0
        Height = 130
        Width = 432
      end
    end
    object pcSelectionScheduling: TcxPageControl
      Left = 1
      Top = 162
      Width = 440
      Height = 484
      Align = alClient
      TabOrder = 1
      Properties.ActivePage = tsScheduling
      Properties.CustomButtons.Buttons = <>
      ClientRectBottom = 484
      ClientRectRight = 440
      ClientRectTop = 26
      object tsBid: TcxTabSheet
        Caption = 'Bid'
        ImageIndex = 2
        object Label5: TLabel
          Left = 8
          Top = 427
          Width = 124
          Height = 15
          Alignment = taRightJustify
          Caption = 'Sales Process Complete'
        end
        object JvCaptionPanel1: TJvCaptionPanel
          Left = 0
          Top = 0
          Width = 440
          Height = 217
          Align = alTop
          AutoDrag = False
          Buttons = []
          Caption = '1 - Qualifying'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Segoe UI'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 0
          object Label45: TLabel
            Left = 86
            Top = 27
            Width = 43
            Height = 15
            Alignment = taRightJustify
            Caption = 'Bid Sent'
          end
          object Label203: TLabel
            Left = 70
            Top = 54
            Width = 59
            Height = 15
            Alignment = taRightJustify
            Caption = 'Bid Sent By'
          end
          object Label46: TLabel
            Left = 65
            Top = 81
            Width = 64
            Height = 15
            Alignment = taRightJustify
            Caption = 'Bid Amount'
          end
          object Label47: TLabel
            Left = 97
            Top = 108
            Width = 32
            Height = 15
            Alignment = taRightJustify
            Caption = 'Bid LF'
          end
          object Label387: TLabel
            Left = 60
            Top = 135
            Width = 69
            Height = 15
            Alignment = taRightJustify
            Caption = 'Bid Price / LF'
          end
          object Label161: TLabel
            Left = 50
            Top = 189
            Width = 79
            Height = 15
            Alignment = taRightJustify
            Caption = 'Complete Date'
          end
          object Label162: TLabel
            Left = 255
            Top = 189
            Width = 13
            Height = 15
            Alignment = taRightJustify
            Caption = 'By'
          end
          object Label17: TLabel
            Left = 43
            Top = 162
            Width = 86
            Height = 15
            Alignment = taRightJustify
            Caption = 'Sales Probability'
          end
          object edtProdBidDate: TcxDBDateEdit
            Tag = 2
            Left = 135
            Top = 23
            DataBinding.DataField = 'bidsubmitted'
            DataBinding.DataSource = dsJobInfo
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ReadOnly = True
            ShowHint = True
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            OnEnter = edtProdBidDateEnter
            Width = 110
          end
          object edtProdCabBidBy: TcxDBTextEdit
            Left = 135
            Top = 50
            DataBinding.DataField = 'BidBy'
            DataBinding.DataSource = dsJobInfo
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            OnEnter = edtProdBidDateEnter
            Width = 110
          end
          object edtProdBidAmount: TcxDBCurrencyEdit
            Tag = 2
            Left = 135
            Top = 77
            DataBinding.DataField = 'bidamount'
            DataBinding.DataSource = dsJobInfo
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '$,0;($,0)'
            Properties.ReadOnly = True
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            OnEnter = edtProdBidDateEnter
            Width = 110
          end
          object edtProdBidLF: TcxDBCurrencyEdit
            Left = 135
            Top = 104
            DataBinding.DataField = 'LFbid'
            DataBinding.DataSource = dsJobInfo
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            Properties.ReadOnly = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            OnEnter = edtProdBidDateEnter
            Width = 110
          end
          object edtProdBidPricePerLF: TcxCurrencyEdit
            Left = 135
            Top = 131
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 4
            Width = 110
          end
          object edtQualifyStageCompleteDate: TcxDBDateEdit
            Tag = 2
            Left = 135
            Top = 185
            DataBinding.DataField = 'QualifyStageCompleteDate'
            DataBinding.DataSource = dsProjectData
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            Properties.ReadOnly = False
            Properties.OnCloseUp = edtQualifyStageCompleteDatePropertiesCloseUp
            ShowHint = True
            Style.Color = clWindow
            StyleDisabled.TextColor = clWindowText
            TabOrder = 6
            OnExit = edtQualifyStageCompleteDatePropertiesCloseUp
            Width = 110
          end
          object edtQualifyStageCompleteBy: TcxDBTextEdit
            Left = 274
            Top = 185
            DataBinding.DataField = 'QualifyStageCompleteBy'
            DataBinding.DataSource = dsProjectData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 7
            Width = 85
          end
          object cbSalesProbability: TcxDBComboBox
            Left = 135
            Top = 158
            DataBinding.DataField = 'SalesProbability'
            DataBinding.DataSource = dsJobInfo
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              '1-High'
              '2-Med'
              '3-Low')
            TabOrder = 5
            Width = 110
          end
        end
        object JvCaptionPanel3: TJvCaptionPanel
          Left = 0
          Top = 217
          Width = 440
          Height = 164
          Align = alTop
          AutoDrag = False
          Buttons = []
          Caption = '2 - Bid'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -13
          CaptionFont.Name = 'Segoe UI'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object Label2: TLabel
            Left = 59
            Top = 27
            Width = 70
            Height = 15
            Alignment = taRightJustify
            Caption = 'Sold Amount'
          end
          object Label3: TLabel
            Left = 79
            Top = 54
            Width = 50
            Height = 15
            Alignment = taRightJustify
            Caption = 'Sold Date'
          end
          object Label4: TLabel
            Left = 91
            Top = 81
            Width = 38
            Height = 15
            Alignment = taRightJustify
            Caption = 'LF Sold'
          end
          object Label12: TLabel
            Left = 36
            Top = 108
            Width = 93
            Height = 15
            Alignment = taRightJustify
            Caption = 'Finalized Amount'
          end
          object Label13: TLabel
            Left = 56
            Top = 135
            Width = 73
            Height = 15
            Alignment = taRightJustify
            Caption = 'Finalized Date'
          end
          object edtBidSales_Amount: TcxDBCurrencyEdit
            Left = 135
            Top = 23
            DataBinding.DataField = 'Sales_Amount'
            DataBinding.DataSource = dsJobInfo
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 110
          end
          object edtBidApproved_Sales: TcxDBDateEdit
            Left = 135
            Top = 50
            DataBinding.DataField = 'Approved_Sales'
            DataBinding.DataSource = dsJobInfo
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 110
          end
          object edtLFSize: TcxDBCurrencyEdit
            Left = 135
            Top = 77
            DataBinding.DataField = 'LF_SIZE'
            DataBinding.DataSource = dsJobInfo
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            Width = 110
          end
          object edtBidFinalizedSalesAmount: TcxDBCurrencyEdit
            Left = 135
            Top = 104
            DataBinding.DataField = 'Finalized_Sales_Amount'
            DataBinding.DataSource = dsJobInfo
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            Width = 110
          end
          object edtBidFinalizedSales: TcxDBDateEdit
            Left = 135
            Top = 131
            DataBinding.DataField = 'Finalized_Sales'
            DataBinding.DataSource = dsJobInfo
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 4
            Width = 110
          end
        end
        object edtSalesProcessCompleteDate: TcxDBDateEdit
          Left = 138
          Top = 423
          DataBinding.DataField = 'SalesProcessCompleteDate'
          DataBinding.DataSource = dsProductionData
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 110
        end
        object Panel3: TPanel
          Left = 0
          Top = 381
          Width = 440
          Height = 36
          Align = alTop
          TabOrder = 3
          object Label21: TLabel
            Left = 28
            Top = 10
            Width = 104
            Height = 15
            Hint = 'Approved Drawings Moves Job records to Stage 6 - Project Setup'
            Alignment = taRightJustify
            Caption = 'Approved Drawings'
            ParentShowHint = False
            ShowHint = True
          end
          object edtpdDrawingsAuth: TcxDBDateEdit
            Left = 138
            Top = 6
            Hint = 'Approved Drawings Moves Job records to Stage 6 - Project Setup'
            DataBinding.DataField = 'pd_DrawingsAuth'
            DataBinding.DataSource = dsJobInfo
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            ShowHint = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 110
          end
        end
      end
      object tsSelections: TcxTabSheet
        Caption = 'Selections'
        ImageIndex = 0
        object ScrollBox1: TScrollBox
          Left = 0
          Top = 0
          Width = 440
          Height = 458
          Align = alClient
          TabOrder = 0
          OnMouseWheel = ScrollBox1MouseWheel
          object pnlSelections: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 412
            Height = 950
            Buttons = []
            Caption = 'Customer Meeting Information:'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object gbStage1: TcxGroupBox
              Left = 1
              Top = 24
              Align = alTop
              Caption = 'Stage : 2 - Sales Release'
              ParentBackground = False
              ParentFont = False
              Style.BorderColor = clWindowFrame
              Style.Edges = [bLeft, bTop, bRight, bBottom]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.LookAndFeel.SkinName = ''
              Style.Shadow = False
              Style.IsFontAssigned = True
              StyleDisabled.LookAndFeel.SkinName = ''
              TabOrder = 0
              Height = 230
              Width = 404
              object cxLabel9: TcxLabel
                Left = 77
                Top = 63
                Caption = 'Customer Name'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 0
                Transparent = True
                AnchorX = 157
              end
              object cxLabel25: TcxLabel
                Left = 130
                Top = 117
                Caption = 'Customer Notification'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 1
                Transparent = True
                AnchorX = 237
              end
              object edtpd_BuyerNotification: TcxDBDateEdit
                Left = 243
                Top = 116
                DataBinding.DataField = 'pd_BuyerNotification'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 11
                OnEnter = edtpd_BuyerNotificationEnter
                Width = 100
              end
              object cxLabel23: TcxLabel
                Left = 134
                Top = 171
                Caption = 'Construction Cut-off'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 2
                Transparent = True
                AnchorX = 237
              end
              object edtpd_SelectionsNeeded: TcxDBDateEdit
                Left = 243
                Top = 143
                DataBinding.DataField = 'pd_SelectionsNeeded'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 12
                Width = 100
              end
              object cbpdMeetingRequiredBox: TcxDBCheckBox
                Left = 178
                Top = 12
                BiDiMode = bdRightToLeft
                Caption = 'Selections Meeting Needed'
                DataBinding.DataField = 'pd_MeetingRequiredBox'
                DataBinding.DataSource = dsJobInfo
                Enabled = False
                ParentBiDiMode = False
                Properties.NullStyle = nssUnchecked
                Style.TransparentBorder = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 7
              end
              object cbCustomerName: TcxDBComboBox
                Left = 162
                Top = 62
                DataBinding.DataField = 'pd_JobContact'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 9
                Width = 181
              end
              object cxLabel41: TcxLabel
                Left = 184
                Top = 36
                Caption = 'Lot Status'
                TabOrder = 3
              end
              object lcSpecHomeID: TcxDBLookupComboBox
                Left = 243
                Top = 35
                DataBinding.DataField = 'SpecHomeID'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DropDownListStyle = lsFixedList
                Properties.KeyFieldNames = 'ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'Description'
                  end>
                Properties.ListOptions.GridLines = glNone
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = dsSpecHome
                TabOrder = 8
                OnEnter = lcSpecHomeIDEnter
                Width = 100
              end
              object cxLabel50: TcxLabel
                Left = 153
                Top = 90
                Caption = 'Contracted Date'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 4
                Transparent = True
                AnchorX = 237
              end
              object edtpd_ContractedDate: TcxDBDateEdit
                Left = 243
                Top = 89
                DataBinding.DataField = 'pd_ContractedDate'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 10
                Width = 100
              end
              object cxLabel56: TcxLabel
                Left = 147
                Top = 144
                Caption = 'Customer Cut-Off'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 5
                Transparent = True
                AnchorX = 237
              end
              object cxLabel59: TcxLabel
                Left = 162
                Top = 198
                Hint = 'Close of Escrow'
                Caption = 'Estimated COE'
                ParentColor = False
                ParentShowHint = False
                ShowHint = True
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 6
                Transparent = True
                AnchorX = 237
              end
              object edtpd_COE: TcxDBTextEdit
                Left = 243
                Top = 197
                Hint = 'Close of Escrow'
                DataBinding.DataField = 'pd_COE'
                DataBinding.DataSource = dsJobInfo
                ParentShowHint = False
                Properties.Alignment.Horz = taCenter
                ShowHint = True
                TabOrder = 14
                Width = 100
              end
              object edtpd_ConstructionCutOffDate: TcxDBDateEdit
                Left = 243
                Top = 170
                DataBinding.DataField = 'pd_ConstructionCutOffDate'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 13
                Width = 100
              end
            end
            object gbStage2: TcxGroupBox
              Left = 1
              Top = 254
              Align = alTop
              Caption = 'Stage : 2.1 - Customer Meeting'
              ParentBackground = False
              Style.Edges = [bLeft, bTop, bRight, bBottom]
              TabOrder = 1
              Height = 126
              Width = 404
              object dbCustomerMeeting: TcxDBDateEdit
                Left = 243
                Top = 14
                DataBinding.DataField = 'pd_CustomerMeeting'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.ShowTime = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                OnEnter = dbCustomerMeetingEnter
                Width = 100
              end
              object cxLabel11: TcxLabel
                Left = 104
                Top = 15
                Caption = 'Scheduled Meeting Date'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 1
                Transparent = True
                AnchorX = 237
              end
              object cxLabel14: TcxLabel
                Left = 159
                Top = 41
                Caption = 'Meeting Time'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 2
                Transparent = True
                AnchorX = 237
              end
              object dbCustomerMeetingTime: TcxDBTimeEdit
                Left = 243
                Top = 40
                DataBinding.DataField = 'pd_CustomerMeetingTime'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.ClearKey = 46
                Properties.TimeFormat = tfHourMin
                Properties.Use24HourFormat = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
                OnEnter = dbCustomerMeetingEnter
                Width = 100
              end
              object cxLabel13: TcxLabel
                Left = 161
                Top = 93
                Caption = 'Proposal Sent'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 4
                Transparent = True
                AnchorX = 237
              end
              object dbProposalSent: TcxDBDateEdit
                Left = 243
                Top = 92
                DataBinding.DataField = 'pd_ProposalSent'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 5
                OnEnter = dbProposalSentEnter
                Width = 100
              end
              object cxLabel16: TcxLabel
                Left = 95
                Top = 67
                Caption = 'Cabinet Upgrade Proposal'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                Properties.WordWrap = True
                TabOrder = 6
                Transparent = True
                Width = 142
                AnchorX = 237
              end
              object edCabQuote: TcxDBCurrencyEdit
                Left = 243
                Top = 66
                DataBinding.DataField = 'pd_CabinetUpgradeQuote'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 7
                Width = 100
              end
            end
            object gbStage4: TcxGroupBox
              Left = 1
              Top = 514
              Align = alTop
              Caption = 'Stage : 2.3 - Customer Drawings Approval'
              ParentBackground = False
              Style.Edges = [bLeft, bTop, bRight, bBottom]
              TabOrder = 3
              Height = 161
              Width = 404
              object cxLabel6: TcxLabel
                Left = 145
                Top = 102
                Caption = 'Drawings Signed'
                ParentColor = False
                Style.Color = clBtnFace
                TabOrder = 7
                Transparent = True
              end
              object dbDrawingsAuth: TcxDBDateEdit
                Left = 243
                Top = 101
                DataBinding.DataField = 'pd_DrawingsAuth'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 5
                Width = 100
              end
              object cxLabel8: TcxLabel
                Left = 127
                Top = 131
                Caption = 'Docs Sent to Builder'
                ParentColor = False
                Style.Color = clBtnFace
                TabOrder = 8
                Transparent = True
              end
              object dbDocsSentBuilder: TcxDBDateEdit
                Left = 243
                Top = 130
                DataBinding.DataField = 'pd_CustomerApproval'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 6
                OnEnter = dbDocsSentBuilderEnter
                Width = 100
              end
              object cxLabel15: TcxLabel
                Left = 126
                Top = 15
                Caption = 'Drawings Requested'
                ParentColor = False
                Style.Color = clBtnFace
                TabOrder = 9
                Transparent = True
              end
              object edtDrawingsRequested: TcxDBDateEdit
                Left = 243
                Top = 14
                DataBinding.DataField = 'DrawingsRequested'
                DataBinding.DataSource = dsProductionData
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 100
              end
              object ckDrawingsRequestedNA: TcxDBCheckBox
                Left = 353
                Top = 15
                Caption = 'NA'
                DataBinding.DataField = 'DrawingsRequestedNA'
                DataBinding.DataSource = dsProductionData
                Properties.Alignment = taLeftJustify
                Properties.NullStyle = nssUnchecked
                Properties.OnChange = cbRequiredPropertiesChange
                Style.TransparentBorder = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
              end
              object cxLabel19: TcxLabel
                Left = 133
                Top = 44
                Caption = 'Drawings Returned'
                ParentColor = False
                Style.Color = clBtnFace
                TabOrder = 10
                Transparent = True
              end
              object edtDrawingsReturned: TcxDBDateEdit
                Left = 243
                Top = 43
                DataBinding.DataField = 'DrawingsReturned'
                DataBinding.DataSource = dsProductionData
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
              object ckDrawingsReturnedNA: TcxDBCheckBox
                Left = 353
                Top = 44
                Caption = 'NA'
                DataBinding.DataField = 'DrawingsReturnedNA'
                DataBinding.DataSource = dsProductionData
                Properties.Alignment = taLeftJustify
                Properties.NullStyle = nssUnchecked
                Properties.OnChange = cbRequiredPropertiesChange
                Style.TransparentBorder = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
              end
              object cxLabel26: TcxLabel
                Left = 87
                Top = 73
                Caption = 'Drawings Sent For Approval'
                ParentColor = False
                Style.Color = clBtnFace
                TabOrder = 11
                Transparent = True
              end
              object edtDrawingsSentForApproval: TcxDBDateEdit
                Left = 243
                Top = 72
                DataBinding.DataField = 'DrawingsSentForApproval'
                DataBinding.DataSource = dsProductionData
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 100
              end
            end
            object gbStage3: TcxGroupBox
              Left = 1
              Top = 380
              Align = alTop
              Caption = 'Stage : 2.2 - Customer Selection Approval'
              ParentBackground = False
              Style.Edges = [bLeft, bTop, bRight, bBottom]
              TabOrder = 2
              Height = 134
              Width = 404
              object cxLabel12: TcxLabel
                Left = 141
                Top = 102
                Caption = 'Selections Signed'
                ParentColor = False
                Style.Color = clBtnFace
                TabOrder = 4
                Transparent = True
              end
              object dbSelectionsAuth: TcxDBDateEdit
                Left = 243
                Top = 101
                DataBinding.DataField = 'pd_SelectionsAuth'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
                Width = 100
              end
              object cxLabel17: TcxLabel
                Left = 118
                Top = 15
                Caption = 'Cabinet Upgrade Sold'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taLeftJustify
                TabOrder = 5
                Transparent = True
              end
              object cxLabel18: TcxLabel
                Left = 106
                Top = 44
                Caption = 'Appliance Upgrade Sold'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taLeftJustify
                TabOrder = 6
                Transparent = True
              end
              object edCabSold: TcxDBCurrencyEdit
                Left = 243
                Top = 14
                DataBinding.DataField = 'pd_CabinetUpgradeAmount'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 100
              end
              object edAppSold: TcxDBCurrencyEdit
                Left = 243
                Top = 43
                DataBinding.DataField = 'pd_ApplianceUpgradeAmount'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0;($,0)'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 100
              end
              object cxLabel21: TcxLabel
                Left = 150
                Top = 73
                Caption = 'Check Received'
                ParentColor = False
                Style.Color = clBtnFace
                TabOrder = 7
                Transparent = True
              end
              object dbCheckReceived: TcxDBDateEdit
                Left = 243
                Top = 72
                DataBinding.DataField = 'pd_CheckReceived'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object gbNotes: TcxGroupBox
              Left = 1
              Top = 775
              Align = alTop
              Caption = 'Notes'
              TabOrder = 4
              Height = 163
              Width = 404
              object mComments: TcxDBMemo
                Left = 2
                Top = 20
                Align = alClient
                DataBinding.DataField = 'pd_CustomerPricingComments'
                DataBinding.DataSource = dsJobInfo
                Properties.ScrollBars = ssVertical
                TabOrder = 0
                Height = 141
                Width = 400
              end
            end
            object dbSIApprovedField: TcxDBDateEdit
              Left = 38
              Top = 444
              DataBinding.DataField = 'pd_SIApprovedField'
              DataBinding.DataSource = dsJobInfo
              Properties.Alignment.Horz = taCenter
              TabOrder = 5
              Visible = False
              Width = 54
            end
            object cxLabel20: TcxLabel
              Left = 20
              Top = 400
              AutoSize = False
              Caption = 'Signed SI from Construction'
              ParentColor = False
              Style.Color = clBtnFace
              Properties.Alignment.Horz = taCenter
              Properties.WordWrap = True
              TabOrder = 6
              Transparent = True
              Visible = False
              Height = 38
              Width = 105
              AnchorX = 73
            end
            object dbNotifyCM: TcxDBDateEdit
              Left = 27
              Top = 226
              DataBinding.DataField = 'pd_NotifyCM'
              DataBinding.DataSource = dmProdSchedule.dsMeetingForm
              Properties.Alignment.Horz = taCenter
              TabOrder = 7
              Visible = False
              Width = 50
            end
            object cxLabel32: TcxLabel
              Left = 18
              Top = 186
              AutoSize = False
              Caption = 'Notify CM Payment Due'
              ParentColor = False
              Style.Color = clBtnFace
              Properties.Alignment.Horz = taCenter
              Properties.WordWrap = True
              TabOrder = 8
              Transparent = True
              Visible = False
              Height = 34
              Width = 81
              AnchorX = 59
            end
            object gbStage5: TcxGroupBox
              Left = 1
              Top = 675
              Align = alTop
              Caption = 'Stage : 2.4 - Builder Approval'
              ParentBackground = False
              Style.Edges = [bLeft, bTop, bRight, bBottom]
              TabOrder = 9
              Height = 100
              Width = 404
              object cxLabel65: TcxLabel
                Left = 98
                Top = 15
                Caption = 'Selections && PO Received'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 1
                Transparent = True
                AnchorX = 237
              end
              object edtSelectionsReceived: TcxDBDateEdit
                Left = 243
                Top = 14
                DataBinding.DataField = 'SelectionsReceived'
                DataBinding.DataSource = dsProductionData
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.ShowTime = False
                Properties.OnChange = edtSelectionsReceivedPropertiesChange
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 100
              end
              object cxLabel22: TcxLabel
                Left = 209
                Top = 44
                Caption = 'Date'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 2
                Transparent = True
                AnchorX = 237
              end
              object cxLabel27: TcxLabel
                Left = 220
                Top = 73
                Caption = 'By'
                ParentColor = False
                Style.Color = clBtnFace
                Properties.Alignment.Horz = taRightJustify
                TabOrder = 3
                Transparent = True
                AnchorX = 237
              end
              object edtSelectionsReceivedDate: TcxDBDateEdit
                Left = 243
                Top = 43
                DataBinding.DataField = 'SelectionsReceivedDate'
                DataBinding.DataSource = dsProductionData
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.ShowTime = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 100
              end
              object edtSelectionsReceivedBy: TcxDBTextEdit
                Left = 243
                Top = 72
                DataBinding.DataField = 'SelectionsReceivedBy'
                DataBinding.DataSource = dsProductionData
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 5
                Width = 100
              end
            end
          end
        end
      end
      object tsSelectionsProcessing: TcxTabSheet
        Caption = 'Selections Processing'
        ImageIndex = 3
        object cxGroupBox1: TcxGroupBox
          Left = 0
          Top = 102
          Caption = '2.5 Selections Processing'
          TabOrder = 0
          Height = 218
          Width = 440
          object cxLabel75: TcxLabel
            Left = 13
            Top = 51
            Caption = 'Selections Complete'
            ParentColor = False
            Style.Color = clBtnFace
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            Transparent = True
            AnchorX = 125
          end
          object edtSelectionsComplete: TcxDBDateEdit
            Left = 131
            Top = 50
            DataBinding.DataField = 'SelectionsComplete'
            DataBinding.DataSource = dsProductionData
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            StyleDisabled.TextColor = clWindowText
            TabOrder = 4
            Width = 100
          end
          object cxLabel76: TcxLabel
            Left = 11
            Top = 80
            Caption = 'PO Posted Complete'
            ParentColor = False
            Style.Color = clBtnFace
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 1
            Transparent = True
            AnchorX = 125
          end
          object edtPOApproval: TcxDBDateEdit
            Left = 131
            Top = 79
            DataBinding.DataField = 'pd_POApproval'
            DataBinding.DataSource = dsJobInfo
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            StyleDisabled.TextColor = clWindowText
            TabOrder = 5
            Width = 100
          end
          object cxLabel77: TcxLabel
            Left = 58
            Top = 109
            Caption = 'PO Amount'
            ParentColor = False
            Style.Color = clBtnFace
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 2
            Transparent = True
            AnchorX = 125
          end
          object edtPOAmount: TcxDBCurrencyEdit
            Left = 131
            Top = 108
            DataBinding.DataField = 'pd_POAmount'
            DataBinding.DataSource = dsJobInfo
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 6
            Width = 100
          end
          object cxLabel78: TcxLabel
            Left = 25
            Top = 138
            Caption = 'PO AR Comments'
            ParentColor = False
            Style.Color = clBtnFace
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 3
            Transparent = True
            AnchorX = 125
          end
          object mpdPOARComments: TcxDBMemo
            Left = 131
            Top = 137
            DataBinding.DataField = 'pd_PO_AR_Comments'
            DataBinding.DataSource = dsJobInfo
            Properties.ScrollBars = ssVertical
            TabOrder = 7
            Height = 72
            Width = 286
          end
          object btnMissingInfo: TcxButton
            Left = 64
            Top = 19
            Width = 321
            Height = 25
            Caption = 'Missing Information'
            TabOrder = 8
            OnClick = btnMissingInfoClick
          end
        end
        object GroupBox1: TGroupBox
          Left = 0
          Top = 31
          Width = 440
          Height = 67
          Align = alTop
          Caption = '2.4 Builder Approval'
          TabOrder = 1
          object Label6: TLabel
            Left = 37
            Top = 18
            Width = 135
            Height = 15
            Caption = 'Selections && PO Received'
          end
          object Label7: TLabel
            Left = 260
            Top = 18
            Width = 24
            Height = 15
            Caption = 'Date'
          end
          object Label8: TLabel
            Left = 368
            Top = 18
            Width = 13
            Height = 15
            Caption = 'By'
          end
          object edtSPSelectionsReceived: TcxDBDateEdit
            Left = 16
            Top = 34
            DataBinding.DataField = 'SelectionsReceived'
            DataBinding.DataSource = dsProductionData
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.ShowTime = False
            Properties.OnChange = edtSPSelectionsReceivedPropertiesChange
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 193
          end
          object edtSPSelectionsReceivedDate: TcxDBDateEdit
            Left = 222
            Top = 34
            DataBinding.DataField = 'SelectionsReceivedDate'
            DataBinding.DataSource = dsProductionData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.ShowTime = False
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 100
          end
          object edtSPSelectionsReceivedBy: TcxDBTextEdit
            Left = 336
            Top = 34
            DataBinding.DataField = 'SelectionsReceivedBy'
            DataBinding.DataSource = dsProductionData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            Width = 78
          end
        end
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 440
          Height = 31
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 2
          object cxDBCheckBox1: TcxDBCheckBox
            Left = 16
            Top = 8
            BiDiMode = bdRightToLeft
            Caption = 'Selections Meeting Needed'
            DataBinding.DataField = 'pd_MeetingRequiredBox'
            DataBinding.DataSource = dsJobInfo
            Enabled = False
            ParentBiDiMode = False
            Properties.NullStyle = nssUnchecked
            Style.TransparentBorder = False
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
          end
        end
        object GroupBox2: TGroupBox
          Left = 0
          Top = 322
          Width = 440
          Height = 100
          Caption = 'Finalize Info'
          TabOrder = 3
          object Label9: TLabel
            Left = 127
            Top = 17
            Width = 73
            Height = 15
            Alignment = taRightJustify
            Caption = 'Finalized Date'
          end
          object Label10: TLabel
            Left = 58
            Top = 75
            Width = 142
            Height = 15
            Alignment = taRightJustify
            Caption = 'Targeted Finalized Amount'
          end
          object Label11: TLabel
            Left = 107
            Top = 46
            Width = 93
            Height = 15
            Alignment = taRightJustify
            Caption = 'Finalized Amount'
          end
          object edtSPFinalizedSalesAmount: TcxDBCurrencyEdit
            Left = 206
            Top = 43
            DataBinding.DataField = 'Finalized_Sales_Amount'
            DataBinding.DataSource = dsJobInfo
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 100
          end
          object edtFinalizedSales: TcxDBDateEdit
            Left = 206
            Top = 14
            DataBinding.DataField = 'Finalized_Sales'
            DataBinding.DataSource = dsJobInfo
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 100
          end
          object edtTargetFinalizedAmount: TcxDBCurrencyEdit
            Left = 206
            Top = 72
            DataBinding.DataField = 'Target_Finalized_Amount'
            DataBinding.DataSource = dsJobInfo
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            Width = 100
          end
        end
      end
      object tsScheduling: TcxTabSheet
        Caption = 'Order Processing'
        ImageIndex = 1
        object sbOrderProcessing: TScrollBox
          Left = 0
          Top = 0
          Width = 440
          Height = 458
          VertScrollBar.Position = 78
          Align = alClient
          TabOrder = 0
          object pnlOrderProcessing: TJvCaptionPanel
            Left = 0
            Top = -78
            Width = 419
            Height = 85
            Align = alTop
            AutoDrag = False
            Buttons = []
            Caption = 'Order Processing'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Segoe UI'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Label19: TLabel
              Left = 69
              Top = 55
              Width = 85
              Height = 15
              Caption = 'Master Contract'
              FocusControl = edtMasterContract
            end
            object Label20: TLabel
              Left = 10
              Top = 76
              Width = 111
              Height = 30
              Alignment = taRightJustify
              Caption = 'Appliance Plumbing Counters'
              FocusControl = edtAppliancePlumbingCounters
              Visible = False
              WordWrap = True
            end
            object Label18: TLabel
              Left = 191
              Top = 55
              Width = 22
              Height = 15
              Alignment = taRightJustify
              Caption = 'Rev.'
            end
            object Label33: TLabel
              Left = 132
              Top = 82
              Width = 22
              Height = 15
              Alignment = taRightJustify
              Caption = 'Rev.'
              Visible = False
            end
            object Label14: TLabel
              Left = 69
              Top = 26
              Width = 101
              Height = 15
              Caption = 'Master Cabinet File'
              FocusControl = edtMasterCabinetFile
            end
            object Label15: TLabel
              Left = 191
              Top = 26
              Width = 19
              Height = 15
              Alignment = taRightJustify
              Caption = 'Ver.'
            end
            object edtMasterContract: TcxDBTextEdit
              Left = 221
              Top = 52
              DataBinding.DataField = 'MasterContract'
              DataBinding.DataSource = dsStakeHolders
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 65
            end
            object edtAppliancePlumbingCounters: TcxDBTextEdit
              Left = 162
              Top = 79
              DataBinding.DataField = 'AppliancePlumbingCounters'
              DataBinding.DataSource = dsStakeHolders
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Visible = False
              Width = 65
            end
            object edtMasterCabinetFile: TcxDBTextEdit
              Left = 221
              Top = 23
              DataBinding.DataField = 'MasterCabinetFile'
              DataBinding.DataSource = dsStakeHolders
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 65
            end
          end
          object pnlSalesMeasure: TJvCaptionPanel
            Left = 0
            Top = 7
            Width = 419
            Height = 358
            Align = alTop
            AutoDrag = False
            Buttons = []
            Caption = 'Sales Measure'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Segoe UI'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Label22: TLabel
              Left = 87
              Top = 23
              Width = 92
              Height = 13
              Alignment = taRightJustify
              Caption = 'Ready for Measure'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label23: TLabel
              Left = 156
              Top = 49
              Width = 23
              Height = 13
              Alignment = taRightJustify
              Caption = 'Date'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label24: TLabel
              Left = 167
              Top = 78
              Width = 12
              Height = 13
              Alignment = taRightJustify
              Caption = 'By'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label25: TLabel
              Left = 69
              Top = 117
              Width = 110
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scheduled for Measure'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label26: TLabel
              Left = 66
              Top = 146
              Width = 113
              Height = 13
              Alignment = taRightJustify
              Caption = 'First Measure Complete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label27: TLabel
              Left = 60
              Top = 172
              Width = 119
              Height = 13
              Alignment = taRightJustify
              Caption = 'Second Measure Needed'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label28: TLabel
              Left = 22
              Top = 198
              Width = 157
              Height = 13
              Alignment = taRightJustify
              Caption = 'Second Scheduled Measure Date'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label29: TLabel
              Left = 20
              Top = 227
              Width = 159
              Height = 13
              Alignment = taRightJustify
              Caption = 'Second Measure Completed Date'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label30: TLabel
              Left = 88
              Top = 264
              Width = 91
              Height = 13
              Alignment = taRightJustify
              Caption = 'Final Field Measure'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object ckReadyForMeasure: TcxDBCheckBox
              Left = 185
              Top = 21
              DataBinding.DataField = 'ReadyForMeasure'
              DataBinding.DataSource = dsJobFieldMeasure
              Properties.NullStyle = nssUnchecked
              Properties.OnEditValueChanged = ckReadyForMeasurePropertiesEditValueChanged
              Style.TransparentBorder = False
              TabOrder = 0
            end
            object edtReadyForMeasureDate: TcxDBDateEdit
              Left = 185
              Top = 44
              DataBinding.DataField = 'ReadyForMeasureDate'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 121
            end
            object edtReadyForMeasureBy: TcxDBTextEdit
              Left = 185
              Top = 73
              DataBinding.DataField = 'ReadyForMeasureBy'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 121
            end
            object edtScheduledForMeasure: TcxDBDateEdit
              Left = 185
              Top = 112
              DataBinding.DataField = 'ScheduledForMeasureDate'
              DataBinding.DataSource = dsJobFieldMeasure
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 121
            end
            object edtFirstMeasureCompleted: TcxDBDateEdit
              Left = 185
              Top = 141
              DataBinding.DataField = 'FirstMeasureCompleted'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 121
            end
            object ckSecondMeasureNeeded: TcxDBCheckBox
              Left = 185
              Top = 170
              DataBinding.DataField = 'SecondMeasureNeeded'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              Properties.NullStyle = nssUnchecked
              Style.TransparentBorder = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
            end
            object edtSecondScheduledMeasureDate: TcxDBDateEdit
              Left = 185
              Top = 193
              DataBinding.DataField = 'SecondScheduledMeasureDate'
              DataBinding.DataSource = dsJobFieldMeasure
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 121
            end
            object edtSecondMeasureCompletedDate: TcxDBDateEdit
              Left = 185
              Top = 222
              DataBinding.DataField = 'SecondMeasureCompletedDate'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 121
            end
            object edtFinalFieldMeasure: TcxDBDateEdit
              Left = 185
              Top = 259
              DataBinding.DataField = 'FinalFieldMeasure'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 121
            end
            object cxLabel5: TcxLabel
              Left = 49
              Top = 296
              Caption = 'Final Measure Reviewed'
              TabOrder = 9
            end
            object edtFinalMeasureReviewed: TcxDBDateEdit
              Left = 185
              Top = 295
              DataBinding.DataField = 'FinalMeasureReviewed'
              DataBinding.DataSource = dsJobInfo
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              TabOrder = 10
              OnEnter = edtFinalMeasureReviewedEnter
              Width = 100
            end
            object btnSiteIssues: TcxButton
              Left = 291
              Top = 296
              Width = 110
              Height = 22
              Caption = 'Site Concerns (0)'
              TabOrder = 11
              OnClick = edtFinalMeasureReviewedEnter
            end
            object cxLabel39: TcxLabel
              Left = 50
              Top = 325
              Caption = 'Site Concerns Sent Date'
              TabOrder = 12
            end
            object dbSiteIssuesSent: TcxDBDateEdit
              Left = 185
              Top = 324
              DataBinding.DataField = 'Site_Issues_Sent'
              DataBinding.DataSource = dsJobInfo
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              TabOrder = 13
              OnEnter = edtFinalMeasureReviewedEnter
              Width = 100
            end
          end
          object pnlScheduling: TJvCaptionPanel
            Left = 0
            Top = 365
            Width = 419
            Height = 140
            Align = alTop
            Buttons = []
            Caption = 'Scheduling Process'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Segoe UI'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object gbFieldInfo: TGroupBox
              Left = 5
              Top = 23
              Width = 420
              Height = 106
              Caption = 'Field Info'
              TabOrder = 0
              object dbContractComp: TcxDBDateEdit
                Left = 193
                Top = 16
                DataBinding.DataField = 'Contract_Complete'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                TabOrder = 0
                Width = 100
              end
              object dbSentMeasure: TcxDBDateEdit
                Left = 193
                Top = 45
                DataBinding.DataField = 'Scheduled_For_Measure'
                DataBinding.DataSource = dsJobInfo
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                TabOrder = 1
                Width = 100
              end
              object dbFinalMeasure: TcxDBDateEdit
                Left = 193
                Top = 74
                DataBinding.DataField = 'Final_Field_Measure'
                DataBinding.DataSource = dsJobInfo
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
              object cxLabel24: TcxLabel
                Left = 55
                Top = 17
                Caption = 'Contract Complete Date'
                TabOrder = 3
              end
              object cxLabel37: TcxLabel
                Left = 62
                Top = 46
                Caption = 'Scheduled for Measure'
                TabOrder = 4
              end
              object cxLabel38: TcxLabel
                Left = 82
                Top = 75
                Caption = 'Final Field Measure'
                TabOrder = 5
              end
              object btnMeasureSheet: TcxButton
                Left = 299
                Top = 45
                Width = 100
                Height = 22
                Caption = 'Measure Sheet'
                TabOrder = 6
                OnClick = btnMeasureSheetClick
              end
            end
          end
          object JvCaptionPanel4: TJvCaptionPanel
            Left = 0
            Top = 505
            Width = 419
            Height = 89
            Align = alTop
            AutoDrag = False
            Buttons = []
            Caption = 'Selections Finalized'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Segoe UI'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            object Label16: TLabel
              Left = 306
              Top = 58
              Width = 13
              Height = 15
              Caption = 'By'
            end
            object btnCreatePOs: TcxButton
              Left = 120
              Top = 24
              Width = 137
              Height = 25
              Caption = 'PO Items'
              TabOrder = 0
              OnClick = btnCreatePOsClick
            end
            object cxLabel29: TcxLabel
              Left = 72
              Top = 56
              Caption = 'Final Sign Off Date'
              TabOrder = 1
            end
            object edtFinalSignOffDate: TcxDBDateEdit
              Left = 183
              Top = 55
              DataBinding.DataField = 'FinalSignOffDate'
              DataBinding.DataSource = dsProductionData
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.OnCloseUp = edtFinalSignOffDatePropertiesCloseUp
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              OnExit = edtFinalSignOffDatePropertiesCloseUp
              Width = 100
            end
            object edtFinalSignOffBy: TcxDBTextEdit
              Left = 325
              Top = 55
              DataBinding.DataField = 'FinalSignOffBy'
              DataBinding.DataSource = dsProductionData
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 76
            end
          end
        end
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 722
    Top = 6
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Selections Schedule Form')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45758.453526666660000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object spUpdateProductionStages: TADOStoredProc
    Connection = dmProdSchedule.dbMPCS
    ProcedureName = 'spUpdateProductionStages;1'
    Parameters = <>
    Left = 404
    Top = 472
  end
  object qryProductLineSummary: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTS TABLE (JobID INT,' +
      ' ProductLine VARCHAR(50), SortOrder INT)'#13#10#13#10'INSERT INTO @PRODUCT' +
      'S VALUES (@JOBID, '#39'Design Service'#39',1)'#13#10'INSERT INTO @PRODUCTS VAL' +
      'UES (@JOBID, '#39'Cabinets'#39',2)'#13#10'INSERT INTO @PRODUCTS VALUES (@JOBID' +
      ', '#39'Solid Surface'#39',3)'#13#10'INSERT INTO @PRODUCTS VALUES (@JOBID, '#39'Til' +
      'e'#39',4)'#13#10'INSERT INTO @PRODUCTS VALUES (@JOBID, '#39'Wood'#39',5)'#13#10'INSERT I' +
      'NTO @PRODUCTS VALUES (@JOBID, '#39'Carpet'#39',6)'#13#10'INSERT INTO @PRODUCTS' +
      ' VALUES (@JOBID, '#39'Appliance'#39',7)'#13#10'INSERT INTO @PRODUCTS VALUES (@' +
      'JOBID, '#39'Window Covering'#39',8)'#13#10#13#10'SELECT PL.JobID'#13#10#9',PL.ProductLine' +
      #13#10#9',PL.SortOrder'#13#10#9',ISNULL(RECS.Stage, '#39'No Bid'#39') As Stage'#13#10#9',REC' +
      'S.StageDate'#13#10#9',RECS.CommittedDeliveryDate'#13#10'FROM @PRODUCTS PL'#13#10#9' ' +
      'LEFT OUTER JOIN'#13#10#9#9'('#13#10#9#9'SELECT '#13#10#9#9#9' JD.ID AS JobID'#13#10#9#9#9',CS.Cabi' +
      'netJobStage AS Stage'#13#10#9#9#9',CS.CabinetJobStageDate AS StageDate'#13#10#9 +
      #9#9','#39'Cabinets'#39' AS ProductLine'#13#10#9#9#9',JD.Committed_Delivery_Date AS ' +
      'CommittedDeliveryDate'#13#10#9#9'FROM PCJobData JD'#13#10#9#9#9'INNER JOIN vCabin' +
      'etStage CS ON CS.ID = JD.ID'#13#10#9#9'WHERE JD.ID = @JOBID'#13#10#9#9'UNION ALL' +
      #13#10#9#9'SELECT '#13#10#9#9#9' AJ.JobID'#13#10#9#9#9',S.ApplianceStage'#13#10#9#9#9',S.Appliance' +
      'StageDate'#13#10#9#9#9','#39'Appliance'#39#13#10#9#9#9',AJ.DeliveryInstall_Scheduled'#13#10#9#9 +
      'FROM Appliance_Jobs AJ'#13#10#9#9#9'INNER JOIN vApplianceStage S ON S.App' +
      '_Job_ID = AJ.App_Job_ID'#13#10#9#9'WHERE AJ.JobID = @JOBID'#13#10#9#9'UNION ALL'#13 +
      #10#9#9'SELECT '#13#10#9#9#9' CT.JobID'#13#10#9#9#9',S.CounterTopStage'#13#10#9#9#9',S.CounterTo' +
      'pStageDate'#13#10#9#9#9','#39'Solid Surface'#39#13#10#9#9#9',CT.DeliveryInstall_Schedule' +
      'd'#13#10#9#9'FROM CounterTop_Jobs CT'#13#10#9#9#9'INNER JOIN vCounterTopStage S O' +
      'N S.ID = CT.ID'#13#10#9#9'WHERE CT.JobID = @JOBID'#13#10#9#9') RECS ON RECS.JobI' +
      'D = PL.JobID AND RECS.ProductLine = PL.ProductLine'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 395147
      end>
    Left = 1123
    Top = 145
  end
  object dsProductLineSummary: TDataSource
    DataSet = qryProductLineSummary
    Left = 1123
    Top = 177
  end
  object srProductLines: TcxStyleRepository
    Left = 587
    Top = 664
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
  object cxStyleRepository1: TcxStyleRepository
    Left = 224
    Top = 341
    PixelsPerInch = 96
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 488
    Top = 368
  end
  object qryJobContacts: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort,Billin' +
      'gContact) AS'#13#10#9'(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9 +
      #9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name' +
      #13#10#9#9',LC.Title'#13#10#9#9','#39'Sales Agent'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9#9',LC' +
      '.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Con' +
      'tacts LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION' +
      ' ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last' +
      '_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.T' +
      'itle'#13#10#9#9','#39'Purchasing Agent'#39' AS RoleType'#13#10#9#9',1 AS Sort'#13#10#9#9',LC.Bil' +
      'lingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contact' +
      's LC ON LC.ID = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNIO' +
      'N ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Las' +
      't_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.' +
      'Title'#13#10#9#9','#39'CustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9#9',LC.Bil' +
      'lingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contact' +
      's LC ON LC.ID = JD.Role_CustomerService'#13#10#9'WHERE JD.ID = @JOBID'#13#10 +
      #9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',L' +
      'C.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9 +
      #9',LC.Title'#13#10#9#9','#39'Designer'#39' AS RoleType'#13#10#9#9',5 AS Sort'#13#10#9#9',LC.Billi' +
      'ngContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts ' +
      'LC ON LC.ID = JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION AL' +
      'L'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Na' +
      'me'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Titl' +
      'e'#13#10#9#9','#39'JobSuper'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9#9',LC.BillingContact' +
      #13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.' +
      'ID = JD.Role_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELEC' +
      'T '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC' +
      '.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Ot' +
      'her'#39' AS RoleType'#13#10#9#9',8 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJo' +
      'bData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role' +
      '_Other'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9 +
      #9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.C' +
      'ell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleTyp' +
      'e'#13#10#9#9',3 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEF' +
      'T OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Owner'#13#10#9'WHERE ' +
      'JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.' +
      'First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Emai' +
      'l'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13#10#9#9',4 AS So' +
      'rt'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN ' +
      'Leads_Contacts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JO' +
      'BID'#13#10#9')'#13#10#13#10'SELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 398913
      end>
    Left = 976
    Top = 468
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 976
    Top = 516
  end
  object pmClearContacts: TPopupMenu
    Left = 912
    Top = 673
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmProdSchedule.dbMPCS
    Parameters = <>
    Left = 912
    Top = 727
  end
  object qrySpecHome: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM SpecHome'
    Parameters = <>
    Left = 512
    Top = 503
  end
  object dsSpecHome: TDataSource
    DataSet = qrySpecHome
    Left = 544
    Top = 503
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 752
    Top = 8
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datJobInfoAfterOpen
    BeforePost = datJobInfoBeforePost
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.ContractorID'#13#10#9',C' +
      '.Name AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.OWNER'#13#10#9',JD.Approved_Sa' +
      'les'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Final_Field_Measure'#13#10#9',JD.Committe' +
      'd_Delivery_Date'#13#10#9',JD.Site_Ready_Date'#13#10#9',JD.Shipped'#13#10#9',JD.pd_Rel' +
      'ease'#13#10#9',JD.pd_FieldManager'#13#10#9',JD.pd_Plan'#13#10#9',JD.pd_ApprovedSiteIs' +
      'sues'#13#10#9',JD.pd_CabinetSelections'#13#10#9',JD.pd_Comments'#13#10#9',JD.Sales_Cl' +
      'ass'#13#10#9',JD.Job_Location'#13#10#9',JD.Green_Folder_Completed'#13#10#9',JD.Finali' +
      'zed_Sales'#13#10#9',JD.Finalized_Sales_Amount'#13#10#9',JD.Construction_Type'#13#10 +
      #9',JD.Wood_Type_Final'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.Finish_Type'#13#10#9',JD' +
      '.Planned_Install_Date'#13#10#9',JD.PreLien_Sent'#13#10#9',JD.Committed_Deliver' +
      'y_Original'#13#10#9',JD.Mfg_Start'#13#10#9',JD.RevenuePerShopHour'#13#10#9',JD.Revenu' +
      'ePerFinalLF'#13#10#9',JD.WIP_Mfg_Total_WIP'#13#10#9',JD.MasterSchedule_Comment' +
      #13#10#9',JD.Closed_by_payment'#13#10#9',JD.Stain_Finish'#13#10#9',JD.Scheduled_For_' +
      'Measure'#13#10#9',JD.Sales_Amount'#13#10#9',JD.Finalized_Sales_Amount_Gross'#13#10#9 +
      ',JD.pd_WoodFinish_Amt'#13#10#9',JD.pd_WoodFinish_Notes'#13#10#9',JD.pd_Doors_A' +
      'mt'#13#10#9',JD.pd_Doors_Notes'#13#10#9',JD.pd_Knobs_Amt'#13#10#9',JD.pd_Knobs_Notes'#13 +
      #10#9',JD.pd_OptFeatures_Amt'#13#10#9',JD.pd_OptFeatures_Notes'#13#10#9',JD.pd_Opt' +
      'Cabs_Amt'#13#10#9',JD.pd_OptCabs_Notes'#13#10#9',JD.pd_BuiltCabs_Amt'#13#10#9',JD.pd_' +
      'BuiltCabs_Notes'#13#10#9',JD.pd_Total_Upgrade_Amt'#13#10#9',JD.pd_Total_Upgrad' +
      'e_Amt + JD.Sales_Amount AS Total_Finalized_Sales_Amount'#13#10#9',JD.Lo' +
      't_Num'#13#10#9',JD.pd_DaysStartCommit'#13#10#9',JD.pd_7beforeCommit'#13#10#9',JD.pd_7' +
      'beforeSite'#13#10#9',JD.pd_Base'#13#10#9',JD.pd_TotalFinalized'#13#10#9',JD.pd_Select' +
      'ionsLoggedBy'#13#10#9',JD.pd_SelectionsLoggedDate'#13#10#9',JD.pd_SelectionsCo' +
      'mments'#13#10#9',JD.pd_GrandTotal'#13#10#9',JD.pd_Finish_Notes'#13#10#9',JD.pd_POComp' +
      'lete'#13#10#9',JD.pd_SignedDrawings'#13#10#9',JD.pd_MeetingDate'#13#10#9',JD.pd_Meeti' +
      'ngTime'#13#10#9',JD.pd_MeetingAction'#13#10#9',JD.pd_MeetingComments'#13#10#9',JD.pd_' +
      'JobContact'#13#10#9',JD.pd_MeetingRequired'#13#10#9',JD.pd_pctPM'#13#10#9',JD.pd_Meet' +
      'ingRequiredBox'#13#10#9',JD.pd_BuildSequence'#13#10#9',JD.pd_TotalJobMarkup'#13#10#9 +
      ',JD.pd_TotalCabMarkup'#13#10#9',JD.pd_CustomerPricingComments'#13#10#9',JD.pd_' +
      'Specs'#13#10#9',JD.pd_SelectionsNeeded'#13#10#9',JD.pd_TotalTotalCost'#13#10#9',JD.pd' +
      '_TotalCabCost'#13#10#9',JD.pd_TotalCompCost'#13#10#9',JD.pd_CustomerMeeting'#13#10#9 +
      ',JD.pd_MeetingComplete'#13#10#9',JD.pd_ProposalSent'#13#10#9',JD.pd_Selections' +
      'Stage'#13#10#9',JD.pd_CustomerApproval'#13#10#9',JD.pd_CabinetUpgradeQuote'#13#10#9',' +
      'JD.pd_ApplianceUpgradeQuote'#13#10#9',JD.pd_CabinetUpgradeBid'#13#10#9',JD.pd_' +
      'ApplianceUpgradeBid'#13#10#9',JD.pd_CabinetUpgradeAmount'#13#10#9',JD.pd_Appli' +
      'anceUpgradeAmount'#13#10#9',JD.pd_CabinetUpgradeCurrent'#13#10#9',JD.pd_Applia' +
      'nceUpgradeCurrent'#13#10#9',JD.pd_CustomerMeetingTime'#13#10#9',JD.pd_Delivery' +
      'Stage'#13#10#9',JD.pd_POApproval'#13#10#9',JD.pd_POApproval_CabAmt'#13#10#9',JD.pd_PO' +
      'Approval_AppAmt'#13#10#9',JD.pd_KitchUpg_Amt'#13#10#9',JD.pd_KitchUpg_Notes'#13#10#9 +
      ',JD.pd_ConsUpg_Amt'#13#10#9',JD.pd_ConsUpg_Notes'#13#10#9',JD.pd_pctDES'#13#10#9',JD.' +
      'pd_SelectionGroup'#13#10#9',JD.pd_PlannedFinalized'#13#10#9',JD.pd_BuyerNotifi' +
      'cation'#13#10#9',JD.pd_SelectionsAuth'#13#10#9',JD.pd_DrawingsAuth'#13#10#9',JD.pd_Ap' +
      'provedSelSent'#13#10#9',JD.pd_SIApprovedSales'#13#10#9',JD.pd_BuilderApproval'#13 +
      #10#9',JD.pd_SIApprovedField'#13#10#9',JD.pd_CheckReceived'#13#10#9',JD.pd_CheckRe' +
      'ceivedNA'#13#10#9',JD.pd_SalesPacketApproved'#13#10#9',JD.pd_SentPODocs'#13#10#9',JD.' +
      'pd_SurverySent1'#13#10#9',JD.pd_SurveySent2'#13#10#9',JD.pd_SurveyReceived'#13#10#9',' +
      'JD.pd_owneremail'#13#10#9',JD.pd_ThirdSurvey'#13#10#9',JD.pd_BouncedSurvey'#13#10#9',' +
      'JD.pd_OptOutSurvey'#13#10#9',JD.pd_SurveyLink'#13#10#9',JD.pd_AgingStage'#13#10#9',JD' +
      '.pd_AgingStatus'#13#10#9',JD.DaysBetween_Prop_Sent'#13#10#9',JD.DaysBetween_Me' +
      'et_Prop'#13#10#9',JD.DaysBetween_Sel_Draw'#13#10#9',JD.pd_SelectorRev'#13#10#9',JD.pd' +
      '_PricingRev'#13#10#9',JD.pd_DrawingsRev'#13#10#9',JD.LinkToMeasure'#13#10#9',JD.DaysB' +
      'etween_BuyNot_Commit'#13#10#9',JD.DaysBetween_PO_Commit'#13#10#9',JD.pd_PODueD' +
      'ate'#13#10#9',JD.Committed_Delivery_Qualifier'#13#10#9',JD.PreSched_Notes'#13#10#9',J' +
      'D.Request_New_CDD'#13#10#9',JD.DaysBetween_CommitSite'#13#10#9',JD.Eng_Start'#13#10 +
      #9',JD.Lot_Status'#13#10#9',JD.Site_Issues_Sent'#13#10#9',JD.Contract_Complete'#13#10 +
      #9',JD.Cabinet_Delivery'#13#10#9',JD.RevisedCom_Delivery_Qualifier'#13#10#9',JD.' +
      'pd_NotifyCM'#13#10#9',JD.pd_PaymentReceived'#13#10#9',JD.pd_POAmount'#13#10#9',JD.pd_' +
      'PO_AR_Comments'#13#10#9',JD.pd_LinkToPDF'#13#10#9',JD.pd_PreEng'#13#10#9',JD.pd_OnHol' +
      'd'#13#10#9',JD.pd_WeeksTillComm AS pd_WeeksTillCommOLD'#13#10#9',JD.pd_Schedul' +
      'ing_Comments'#13#10#9',JD.DaysBetween_GF_CDD'#13#10#9',JD.Services'#13#10#9',JD.pd_pc' +
      'tPA'#13#10#9',JD.Elevation'#13#10#9',JD.JobFolderLink'#13#10#9',JD.PlannedMfgStart'#13#10#9 +
      ',JD.Layout'#13#10#9',JD.SpecHomeID'#13#10#9',JD.pd_ConstructionReleaseDate'#13#10#9',' +
      'JD.pd_ConstructionReleaseBy'#13#10#9',JD.ProjectID'#13#10#9',JD.pd_ContractAme' +
      'ndmentID'#13#10#9',JD.pd_ConstructionStatus'#13#10#9',JD.Description'#13#10#9',JD.CAD' +
      'Tool'#13#10#9',JD.LF_SIZE'#13#10#9',JD.Role_Buyer'#13#10#9',JD.Role_Contractor'#13#10#9',JD.' +
      'Role_CustomerService'#13#10#9',JD.Role_Designer'#13#10#9',JD.Role_JobSuper'#13#10#9',' +
      'JD.Role_Other'#13#10#9',JD.Role_Owner'#13#10#9',JD.Role_Owner_2'#13#10#9',JD.FinalMea' +
      'sureReviewed'#13#10#9',JD.pd_ContractedDate'#13#10#9',JD.pd_COE'#13#10#9',JD.pd_Const' +
      'ructionCutOffDate'#13#10#9',JD.Target_Finalized_Amount'#13#10#9',JD.SalesProba' +
      'bility'#13#10#9',CTL.bidlogtype'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9 +
      ',CTL.SuitePOBox'#13#10#9',CTL.CustomerJobStatus'#13#10#9',CTL.State'#13#10#9',CTL.Zip' +
      #13#10#9',CTL.Comments'#13#10#9',CTL.LFbid'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.BidBy'#13#10 +
      #9',CTL.bidamount'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_Amount'#13#10#9',CT' +
      'L.loggedin'#13#10#9',CTL.LoggedInBy'#13#10#9',CTL.LeadCompleteBy'#13#10#9',CTL.LeadCo' +
      'mpleteDate'#13#10#9',CTL.AccountManagerNotes'#13#10#9',CTL.bidresultdate'#13#10#9',CT' +
      'L.Number_Of_Units'#13#10#9',PP.ManagedSelfManaged'#13#10'FROM dbo.PCJobData J' +
      'D'#13#10#9'INNER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10#9'INNER JO' +
      'IN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Pro' +
      'ductProjects PP ON PP.ID = JD.ProjectID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 512
    Top = 335
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 544
    Top = 334
  end
  object datFollowUps: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpsBeforePost
    OnNewRecord = datFollowUpsNewRecord
    CommandText = 'SELECT    * '#13#10'FROM ChangeLog'#13#10'WHERE JobID_New = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 410847
      end>
    Left = 188
    Top = 724
  end
  object dsFollowUps: TDataSource
    DataSet = datFollowUps
    Left = 222
    Top = 724
  end
  object qryAllowEmployee: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT UserID , ISNULL(AllowEmployee ,0) AS AllowEmployee'#13#10'FROM ' +
      'gasBinder.dbo.Users '#13#10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 756
    Top = 342
  end
  object qryProjectList: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',ProjectName'#13#10#9',BuilderID'#13#10'FROM ProductProjects'#13#10 +
      'WHERE BuilderID = :ContractorID '#13#10#9'OR ID IN (371,373)'#13#10'ORDER BY ' +
      'ProjectName'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 361
    Top = 344
  end
  object dsProjectList: TDataSource
    DataSet = qryProjectList
    Left = 360
    Top = 400
  end
  object qryContractAmendments: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CA.ID'#13#10#9',CA.ProjectID'#13#10#9',CA.Code'#13#10#9',PP.ProjectName'#13#10'FROM ' +
      'ProjectContractAmendments CA'#13#10#9'INNER JOIN ProductProjects PP ON ' +
      'PP.ID = CA.ProjectID'#13#10'WHERE PP.ProjectName = :ProjectName'#13#10
    Parameters = <
      item
        Name = 'ProjectName'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = Null
      end>
    Left = 726
    Top = 649
  end
  object dsContractAmendments: TDataSource
    DataSet = qryContractAmendments
    Left = 766
    Top = 649
  end
  object qryContractAmended: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 *'#13#10'FROM ChangeLog_ContractAmendments'#13#10'WHERE JobID =' +
      ' :JobID'#13#10'ORDER BY ID DESC'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 617
    Top = 374
  end
  object dsContractAmended: TDataSource
    DataSet = qryContractAmended
    Left = 617
    Top = 430
  end
  object datProductionData: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datProductionDataAfterOpen
    BeforePost = datProductionDataBeforePost
    OnNewRecord = datProductionDataNewRecord
    CommandText = 
      'SELECT PD.JobID'#13#10#9',PD.ArchitecturalLayout'#13#10#9',PD.PlanName'#13#10#9',PD.U' +
      'nitType'#13#10#9',PD.CabOptionsVersion'#13#10#9',PD.AppSinkCTVersion'#13#10#9',PD.Ign' +
      'oreSelectionHold'#13#10#9',PD.BuildingNumber'#13#10#9',PD.ContractAmendmentNum' +
      'ber'#13#10#9',PD.BaseContractAmount'#13#10#9',PD.HasStructuralOptions'#13#10#9',PD.Pl' +
      'anID'#13#10#9',PD.PCOID'#13#10#9',PD.PlanAmendmentID'#13#10#9',PP.PlanName AS Project' +
      'PlanName'#13#10#9',PD.SelectionsReceived'#13#10#9',PD.SelectionsReceivedDate'#13#10 +
      #9',PD.SelectionsReceivedBy'#13#10#9',PD.SelectionsComplete'#13#10#9',PD.AllSele' +
      'ctionsCompleteDate'#13#10#9',PD.SalesReleaseDate'#13#10#9',PD.SalesProcessComp' +
      'leteDate'#13#10#9',PD.ClosingReportStatusID'#13#10#9',PD.ProjectedReleaseDate'#13 +
      #10#9',DrawingsRequested'#13#10#9',DrawingsRequestedNA'#13#10#9',DrawingsReturned'#13 +
      #10#9',DrawingsReturnedNA'#13#10#9',DrawingsSentForApproval'#13#10#9',CASE '#13#10#9#9'WHE' +
      'N PD.AccessibilityRequirements = 1 THEN '#39'Yes'#39' '#13#10#9#9'WHEN PD.Access' +
      'ibilityRequirements = 0 THEN '#39'No'#39#13#10#9#9'ELSE NULL '#13#10#9' END AS Access' +
      'ibilityRequirements'#13#10#9',CRS.Description AS ClosingReportStatus'#13#10#9 +
      ',CASE '#13#10#9#9'WHEN PD.ArchitecturalLayout = '#39'Standard'#39' THEN Standard' +
      'GarageLocation '#13#10#9#9'WHEN PD.ArchitecturalLayout = '#39'Reverse'#39' THEN ' +
      'ReverseGarageLocation '#13#10#9' END AS GarageLocation'#13#10#9',FinalSignOffB' +
      'y'#13#10#9',FinalSignOffDate'#13#10'FROM PCProductionData PD'#13#10#9'LEFT OUTER JOI' +
      'N ProjectPlans PP ON PP.ID = PD.PlanID'#13#10#9'LEFT OUTER JOIN Closing' +
      'ReportStatus CRS ON CRS.ID = PD.ClosingReportStatusID'#13#10'WHERE PD.' +
      'JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 385
    Top = 648
  end
  object dsProductionData: TDataSource
    DataSet = datProductionData
    Left = 385
    Top = 688
  end
  object qryPCTDesigner: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    Filter = 'EmployeeStatus = '#39'Active'#39
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'EL.PCTUserID As UserID'#13#10#9',EL.ID AS EmployeeID'#13#10#9',EL.Fi' +
      'rstName'#13#10#9',EL.FullName'#13#10#9',EL.Department'#13#10#9',EL.JobTitle'#13#10#9',ISNULL' +
      '(U.ProductionBidandMerch,0) AS BidandMerchPM'#13#10#9',ISNULL(U.Product' +
      'ionOP,0) AS OrderProcessingPM'#13#10#9',ISNULL(U.ProductionDES,0) AS PC' +
      'TDesigner'#13#10#9',EL.EmployeeStatus'#13#10'FROM gasBinder.dbo.Users U'#13#10#9'INN' +
      'ER JOIN HR.dbo.vEmployeeList EL ON  EL.PCTUserID = U.UserID'#13#10'WHE' +
      'RE ISNULL(U.ProductionDES,0) = 1 AND  EL.ID IN (SELECT EmployeeI' +
      'D FROM DesEngDeptEmployees WHERE DepartmentID = 11) AND EL.Emplo' +
      'yeeStatus = '#39'ACTIVE'#39#13#10'ORDER BY EL.PCTUserID'
    Parameters = <>
    Left = 632
    Top = 344
  end
  object dsPCTDesigner: TDataSource
    DataSet = qryPCTDesigner
    Left = 680
    Top = 344
  end
  object qryCustomTeamLog: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT jobnum'#13#10#9',Street_Num'#13#10#9',Street_Name'#13#10#9',SuitePOBox'#13#10#9',Stat' +
      'e'#13#10#9',Zip'#13#10'FROM CustomTeamLog'#13#10'WHERE jobnum = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 65
    Top = 688
  end
  object dsCustomTeamLog: TDataSource
    DataSet = qryCustomTeamLog
    Left = 65
    Top = 736
  end
  object datChangeLog: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    BeforePost = datChangeLogBeforePost
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM ChangeLog_Master'#13#10'WHERE JobID = :JobID'#13#10'ORDER BY' +
      ' ID DESC'#13#10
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
    Left = 185
    Top = 786
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 217
    Top = 786
  end
  object cmdUpdDaysStartCommit: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @STARTDATE DATETIME = :MfgS' +
      'tart '#13#10'DECLARE @DELIVERY DATETIME = :CommittedDeliveryDate'#13#10#13#10'DE' +
      'CLARE @COUNT INT'#13#10'SELECT @COUNT + COUNT(ID)'#13#10'FROM Calendar '#13#10'WHE' +
      'RE CalendarDays >= @STARTDATE '#13#10#9'AND CalendarDays < @DELIVERY AN' +
      'D OfficeWorkdays LIKE '#39'Workday'#39#13#10#13#10'UPDATE PCJobData '#13#10#9'SET pd_Da' +
      'ysStartCommit = @COUNT'#13#10'WHERE ID = @JOBID'#13#10
    Connection = dmProdSchedule.dbMPCS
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
    Left = 161
    Top = 441
  end
  object qryLastChangeLog: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1'#13#10#9'JobID'#13#10#9',CASE '#13#10#9#9'WHEN ([Services] = '#39'Delivery On' +
      'ly'#39') OR ([Services] = '#39'Will Call'#39') THEN NULL'#13#10#9' ELSE [Services]'#13 +
      #10#9' END AS [Services]'#13#10#9',SiteReady'#13#10#9',MfgStart'#13#10#9',CASE '#13#10#9#9'WHEN (' +
      '[Services] = '#39'Will Call'#39') THEN NULL'#13#10#9' ELSE CommittedDelivery'#13#10#9 +
      ' END AS CommittedDelivery'#13#10#9',CASE '#13#10#9#9'WHEN ([Services] = '#39'Delive' +
      'ry Only'#39') OR ([Services] = '#39'Will Call'#39') THEN NULL'#13#10#9' ELSE Planne' +
      'dInstall'#13#10#9' END AS PlannedInstall'#13#10'FROM ChangeLog_Master '#13#10'WHERE' +
      ' JobID = :JobID'#13#10'ORDER BY LogInDate DESC'#13#10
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
    Left = 409
    Top = 754
  end
  object qryPCTOrderProcess: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    Filter = 'EmployeeStatus = '#39'Active'#39
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'EL.PCTUserID As UserID'#13#10#9',EL.ID AS EmployeeID'#13#10#9',ISNUL' +
      'L(EL.PreferredFirstName, EL.FirstName) AS FirstName'#13#10#9',EL.FullNa' +
      'me'#13#10#9',EL.Department'#13#10#9',EL.JobTitle'#13#10#9',ISNULL(U.ProductionBidandM' +
      'erch,0) AS BidandMerchPM'#13#10#9',ISNULL(U.ProductionOP,0) AS OrderPro' +
      'cessingPM'#13#10#9',ISNULL(U.ProductionDES,0) AS PCTDesigner'#13#10#9',EL.Empl' +
      'oyeeStatus'#13#10'FROM gasBinder.dbo.Users U'#13#10#9'INNER JOIN HR.dbo.vEmpl' +
      'oyeeList EL ON  EL.PCTUserID = U.UserID'#13#10'WHERE ISNULL(U.Producti' +
      'onOP,0)  = 1 AND  EL.ID IN (SELECT EmployeeID FROM DesEngDeptEmp' +
      'loyees WHERE DepartmentID = 11) AND EL.EmployeeStatus = '#39'ACTIVE'#39 +
      #13#10'ORDER BY EL.PCTUserID'
    Parameters = <>
    Left = 72
    Top = 371
  end
  object dsPCTOrderProcess: TDataSource
    DataSet = qryPCTOrderProcess
    Left = 104
    Top = 371
  end
  object qryPlanAmendment: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM ProjectPlansContractAddendum PPA'#13#10'WHERE ProjectID' +
      ' = :ProjectID '#13#10#9'AND PlanID = :PlanID'#13#10#9'AND ContractAddendumID =' +
      ' :ContractAddendumID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'PlanID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ContractAddendumID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 857
    Top = 381
  end
  object dsPlanAmendment: TDataSource
    DataSet = qryPlanAmendment
    Left = 945
    Top = 381
  end
  object qryPlanInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 * '#13#10'FROM ProjectPlans '#13#10'WHERE ID = :PlanID'#13#10'ORDER B' +
      'Y ID DESC'
    Parameters = <
      item
        Name = 'PlanID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 364
    Top = 256
  end
  object dsPlanInfo: TDataSource
    DataSet = qryPlanInfo
    Left = 428
    Top = 256
  end
  object qryProjectInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ProductProjects '#13#10'WHERE ID = :ProjectID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 514
    Top = 209
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 514
    Top = 257
  end
  object datProjectData: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    OnNewRecord = datProjectDataNewRecord
    CommandText = 'SELECT *'#13#10'FROM PCProjectData'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 634
    Top = 774
  end
  object dsProjectData: TDataSource
    DataSet = datProjectData
    Left = 634
    Top = 826
  end
  object qryAllowSilver: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT ISNULL(AllowLotSales,0) AS AllowLotSales'#13#10'FROM gasBinder.' +
      'dbo.Users'#13#10'WHERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 473
    Top = 69
  end
  object qryStakeHolders: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ProjectID'#13#10#9',PCOID'#13#10#9',ContractAddendum'#13#10#9',ContractAddendu' +
      'mID'#13#10#9',MasterCabinetFile'#13#10#9',MasterContract'#13#10'FROM PCOProjectStake' +
      'Holders'#13#10'WHERE ProjectID = :ProjectID'#13#10#9'AND PCOID = :PCOID'
    Parameters = <
      item
        Name = 'PRojectID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'PCOID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 737
    Top = 421
  end
  object dsStakeHolders: TDataSource
    DataSet = qryStakeHolders
    Left = 736
    Top = 480
  end
  object qryCustomerName: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProductionCustomerName'
    Parameters = <>
    Left = 753
    Top = 764
  end
  object qrySiteIssuesCount: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ID) AS SiteIssuesCount'#13#10'FROM ProductionSiteIssues'#13#10 +
      'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 1113
    Top = 406
  end
  object qryCanBuilderApprove: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CAST(CASE WHEN COUNT(*) > 0 THEN 1 ELSE 0 END AS BIT) AS ' +
      'CanBuilderApprove'#13#10'FROM CompanyOptions.dbo.LotSelectionVersions'#13 +
      #10'WHERE JobID = :JobID'#13#10#9'AND VersionStatusID = 5'#13#10#9'AND FinalVersi' +
      'onDate IS NOT NULL'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 497
    Top = 820
  end
  object frxFieldMeasureBook: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection, pbWatermarks]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 46002.314095752300000000
    ReportOptions.LastChange = 46002.459146469900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 1201
    Top = 390
    Datasets = <
      item
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
      MirrorMode = []
      object Memo15: TfrxMemoView
        AllowVectorExport = True
        Left = 0.960000000000000000
        Top = 268.400000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          'Comments')
        ParentFont = False
        VAlign = vaCenter
      end
      object Picture1: TfrxPictureView
        AllowVectorExport = True
        Left = 564.799975590000000000
        Top = 10.199999240000000000
        Width = 169.920000000000000000
        Height = 45.120000000000000000
        Frame.Typ = []
        Picture.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D494844520000008A0000
          002E0802000000786816CB000000017352474200AECE1CE90000000467414D41
          0000B18F0BFC6105000000097048597300000EC300000EC301C76FA864000022
          604944415478DAED5C675454D7DA3ED3188AD23B282AF696581393DC44B15C15
          2C281AAA221D35D108888225160C962F1115C54A5111A9521588B1976822F658
          621223962802D299FA3DE7EC99C39961D0DC6FAD6FADFCB8FBDE857066CF2EEF
          F396E77DF73EE129954AEABFED9FDA78FF85E79FDC6878D0783CDEDBFB292825
          5F13CBB77F452E97F3D183CF57AA9B402078E76A300B8FA2C76597A454604A25
          0F63513AA623DDD8557197A45028F013DFC33F3C756FAC47E3EB4C3701B34876
          34EE206D232BE951F043CEF4D7BD7725FD3F343E3320B30BF2654A6B4CADAF2B
          A9B6BD717FA758EB91C96472B942269592E1F83C2256059F2F3030346037CC6E
          40A950B4B4B6AA36C00CC96386E209F806FAFA647A2220566A72A94C2291E021
          560F712BDB6D0CDDC4F4779935B252562A850CAE356FDED4BD79C3A781571819
          1959595B91D95971E04FA9548A8D600A9148A4A7A7C70A03AB25CAD1505F5F5D
          5D8D15C9E532A34E9DACADAD596522EB44C308AD1209A30E3C7DF55E18C12BD0
          43A1540805423C686C6A7CF5F295802FC0744291D0C1DE81C8156BE00BF84499
          5839B4AA658595D38AAB0930C66E6D950079995CA66F6020140A35E0217B5B1A
          B5F4CAA54BFAFA0602A180E83E79DEB973E77F7DFAA9B7AFAFA595A54A25F97C
          EC61454CEC850B173A1919E121ABC2F8A553E7CE9F8D1EEDE5E3656961C98A0F
          1F9D39757AE5CA956D1BD66C2D2D2D03070F4A48482072548D866D50D4FDFBF7
          0F1F3A7CF1FCF9E6A6261E2D2025A43F7CF8F0790101F80AAB3498E5CC9933B1
          31B158FC5CFFB96161615CFCEADED4A5A424171716D5D5D5090442B9420E29F4
          EBD7CFD3D3D365DCD8B61979BC8A6B15CB972FAFADA9719B3265C5CA15AC7761
          37525DF53AEDE0C1F2F2B2D7AFAB018F80C64DD9D5C96986C7CCE9EEEE1896EB
          90F0B3B5A5252C34ECB7478F0422617474F4BF274E243ACADDFEEA55ABCA4BCB
          4C4C4CBE4B48E8DBAFAF363C186586FB8CD29212F400D42C6602A6410010C78E
          9D89CE3D7B92A1A1233E5EDE274A8E1B191936B7B6B2EE08BF407672A572C4C8
          91893B137BF4E8C16E3B3F37CFD7D7D7D8D818E3035D2D789A9A9A477EF8C1B9
          F3E788205446C6E3A51F3E1C1F1FFFE2E9730C2DC1C298898865D8D9DBAF59BB
          D67DE60CA21F68C7F28EF9FAF8606DD1CB97AD5DBB96C5E6AF177F2D5EB4E8E4
          F7DFE3CBAD8C05635390237E8AC5622F1F9FC8C8082B6B6B32E9C50B1766CE98
          59535DEDEFEF9FB4670FEDD3944A408ECE98E2EAD5AB2B63622B2A2AF0101329
          E40A58074C1506C41708A74C715BBB6E9D8D9D2DD9356013F0F8CD8D4D635D5C
          EEFDF20BC43874D8B0CCEC2C4B4B4BADEDCFF59B93999161626A5A5452327CC4
          701DF078797A959795999A9ADAD8D8C0414182D80114F6F19F7F62654D0D0D13
          264E4C494B25A291CBE4F3E6CE2D3D7EDCD4D4CCCAD6060FC9204D4D4D957FFE
          899DC3114D7275DD9F920C73211F951414060505013C2CCEDCDC5C4AFB136246
          886A145CE5A0C1839376EFA6FD9E5AAC070E1C802C78B4F391191B9BF41F30C0
          D2CABABEAEEED6AD9B5555AF857C9ED8C02071D7AE4993272999A055985F1012
          140417BA242A2A76452CABF5D1514BF7ECD9D3D9886E03070F860AC2C53D7CF8
          B0EAD52B3DA1106E73DB8E1DF302E611BF7FE5D2651F6FEF9A9A6A1F1FDF84C4
          1DC4C1CA950A115F00548202839EFCF158241488F5C403060EB0B7B76F964A1F
          FFF1C7837BF7B0B5C6860618C7EEBD7B3B9B182B18678880DDD2D4EC3679F2BD
          BBBF880DF4DFD4D5CDFF622154470B9EB090D09CCC4C6353D3ECDC9C2143876A
          C71E342F2FAF13C52550C9E494946EDD9C100311221A1A1ACACBCBB77EFB6D4B
          5313C499929A3A6EFC38E2ACE7CDF52F292AEADAA5CB8EA424676767B80BC4CC
          BABAFAD2D213DBB626604DD0F7D4C387468F1943C62F38961F1A1484E810B620
          7CD1E2AF6432695BE4A4CD45091DB4B4B45045001EEFCAE51F610A503D28E967
          2E63E62F5C386AD487B4722895D7AE5DDBB279CBE9933F20000C7AEFFDDC63B9
          248A141516050504C818786256C492791FDE7FE03E6D1AE0B4B5B35DBF216ED2
          E4C9D03618E29D3B77B232B3929393E14CD28F1CB1B3B323FD7FC4BC5E5EB5D5
          D59E3E3EDB7726B2111B6A31C7D7EFE2B9F3423D21BC4854D4521717974EC69D
          F1E9D3CAA75959593B13139B1A1B21A82F172F5EB5E66BC661D23C07CE6DF2C4
          49F7EFDD33108B255299482C4A4E4D45BCE0321AC09375F4A8B985C5D1AC4C58
          986E784A19784ACBCB1DBB386A78C695AB76EFDC259149974446AC58B99285A7
          B8B0B05BB76EB985054E5DBB72FB2F8F5E96BC6F3F44BE383262796C0C795804
          EB090880675B161B13BD6C19A5AB29687DA78501488203024B8A8B21CA71E3C7
          C3444C4C4D280EED81FA07F9CFFBE3F1E32F167DE9E9E5656060A0014F6464CC
          CA1564CC6339B95F2E5C28914ABD7D7CBE4DD8AA35E3C183076D6D6DC78F1FCF
          8E4CC3E349C3E3E5E7BB8DB11E55CFB4B4A82511708836F6F6290753070D1CA4
          35547A7A7AECB2E5929616F8A8CCDC9C810307127C5A18787EB97BD7C8C0005E
          A7B9A579D8C89119994711D4593F111A1C929395656A66969593DDA1F510780A
          8B8B7B38AB620671D3A74EFEE0E7EDD3D4D2EC3BC76FDBF6ED1AF074EF7E3427
          ABA7734FEE424B8A8AE78786C1317AFAFA246CDF461EC2F3040506CA65B2AF22
          236257ACE0F6D7C8BD18CA74F5CAD559336782495AD9D8646666F6EAD39B0498
          B65E3CDEEF8F7E8306F4E8D593C195B6759DF01C3E7408CE4D2A91CC9E3D7BFB
          AE9DC41428754454A9853A7A75040FB4CAF373CF8BE7CEC1E1C76FDE3467CE1C
          9692506ACA875F16CE5F9095998948B528027B54992F0B0FBCBA9E48F4EAD5AB
          A69696E86558D45276DEFF1C1E4AC57B806DE989130173FC5B24AD7E73E76C4D
          4878273C60010B172C8044E01FB66E4B60AD27382808960EEB591A1DADDB7AB0
          67F0113EFFBBEFBE8B8FDB00E9070407C76F8C278C512B7B20E447F5119318E9
          84E7E4C9930173FD311438ABDF9C39B33D3FEFD3A70F7746BE3A392303EA84E7
          C18307D3DDA680B3F5E9DF2F37FF98858545FB25E1F70BE7CE7B7B79412F3FF9
          F4D3F48C2388BB6A7826DEA8B801EEE33EC37DFDBAF5D051F0DBF4F423C346A8
          FCD87F004FF9C993F60EF65CA9CD0F0BCFCBCE46308F5EBE3C6A6914179EEEDD
          BB1F2B2E7474D07086982C3F2F0F228C8E89F92A6289CA7A0A0A117B60DDD33C
          66F8F8F8807AB026C363122F070787010306901D878484E465651B1A1A6C4F4A
          9A3A654A7B59701D1D9D06D0B9A26EEBA97D53EBE13EF3E6F5EBE005702C8E5D
          BA62968F3FFEE8A38F3EEEDBBF1F4932B84C57273C8585855F8484373537CDF0
          9C9594B45BADBAEADC599D0EC2323C66CC0449737474048A4E4E4E2A78FE3DF1
          FAF58AF7860C2D2C2A8C5812712C2707EAF4F1BFFE7530FD3071CB7F0B9EB292
          E3A06D1B376F86A448B6595B5B7BE2C409703E18AC482C86467CF0E18714871A
          601DABD7ADEDE6D40DE40AEBABA9AE397EFC380C1CABC6CE8F6667B33411F084
          04061A191AC9C046E949955C4137343642B5B76DDB46FE04B53D7BEA149434A7
          E0D8C00103B99E8DFD85906C1E83AE9271893AE1412B2B2B5BBCF08BAAAA2A03
          7D030C459250F0B7511F7D04774DF21E551CEF009EE40307562C8B01FDF972C9
          573131315A2E914D1EE003FD7C7C7FF8FE7B6313133821503BD6B9413FFAF6EF
          7FF6FCB9DF1EFD36C3DDFDF5AB5732B9FCEB355F872F58803E61A1A1591947CD
          687872860CD3058FB7B7F7F7274A9197E88BC58837724623C07791D0812F3536
          D40705076FDCB299AC83C0535E5A8AB454CFD090A9F7204A095B9B9B6ADFBC01
          C504E503D75AB7218EA796291430785E4067A34EAD7070120937DED069637DFD
          5CFF79497B92C8B6DDA7BB5F387BD6DACA2ABFB8B857EF5E2A13D14AB659E643
          51448D75C2432CE3D2C54B89DBB641F435B5356483788834404F5F7F71C492C5
          8B1723C1243C5F273C49BB92D6AC5E8DA1229782B22D65293BEB12D9B9FCE7CC
          3D5E5C6CD4B9737E41FE7BEFBFDF06CFB56BFD070F3E5E566A646898949404B6
          2512082C2C2D33B232911DC37A72B3B240AC33B3B3870DD7C5DCBCBDBC4F9695
          C103809B2375E03382C04FF05D18A0EB9429EBE3E2CC2DCCC9CAD4F094818DC0
          7B801761C3A022F8882EA888C5C89FC1D9F0842D34D049497030D63470D0A0A1
          23864B91992ADBB6259148477D3C6AF6E79F9307B367CD3E595E6E61667E242B
          13CBEDA8AAC626F32465690F8F92430164AD92CB3FFE78F9D2A50B172FDEBF7F
          BFB6A68654059142ECDCB96BFA8CE96F716E0753D3A2972E850746D6F2F5D75F
          539A6C826DCDCDCDDE9E5E17CF9FEF646C5C54520CB9B3F0DCAAB8DE6FD0C092
          13C73B75EA8427E0E8674E9DC2A713DD5C91C97C317F41467A3A285F765EEE50
          9DCE0D31ADFC442912C6612346C036E1CD688BA0283CF96CCC98091326088402
          76B7041EA4A574FFE1C3CDCDCCEA1B1A2E5CB880A80807BA3D7107497758A784
          9F6DC43A2606593DA5ABB131E08B855F1C4D4FD71389B76CFDD6D3CB936A5749
          648B9804FB0EE1A1D8C2641BB410E26FBF3ECA2F2840AA51FDFA755373F3F809
          13D20E1D247148273C3F9C3C89FDD6D7D7BB4D9D9A76308D2CA63D424F2B2BA7
          4D9DF6E71F8F9D7BF5CCC9CB45D2DA663D1515FD060D2A395E0295C5C39F7FFA
          C9C7CBBBA1BE5E4E2977ECD881742A3535D584893D1DC2036A60EFE078A2BCD4
          C1D151A7ECC88268D7C7A1067985055DBA744187A0A0A063D939627DFDAFD7AD
          0D0E0E66EA9C142B9A827CA4A5C1B0CBA865CB9675000F8B416A4AEAD2C8489E
          92729D3E6DFFFE7D94AE42AF06541DC41EAEF5207250342D6C2B9C9795962E08
          9FDF585FE7DCBB4F0E725B2BEB8EE081DCDD26B93E7FFEDCC6DE2E2737A767CF
          9E1AAE553D455E5E1E0644EA33C9D535252D95D40F5978FA0E1870A2AC14D643
          CADE9BE3112B360B45A21ECE3D8D0CF46FDDBA2D3632CC063C4386E880C7CBD3
          13D6636D635374BCA4478F1EDA2220EBE090253859C0839E19D959582E1E5EB9
          72C5D7CBFB4D6DAD538FEEC7F20BECEDEDB84E49653D1249C4D2A81524EF5183
          C716DF59007E7DF870FA94A9F03F2203FDBDFBF68F63A2B7821001751F380798
          ACDB9429ECF254F048A54B2222000FABDDD7AF5F078541DA8111F81CAE259548
          278C1B77FBD6ADDE7DFB66E5E6D833850375D5A0C6CBD78785074341B78EE51D
          C3B7BE58FCE5CA55AB284EF05332510091CCC7D3EBD2C58BF873DDFAF52161A1
          E45375ECA91830785011633D64F6FA37759039323C03430326A8F2143C2A272F
          6FE8505DF0C07A4E941C873DE617153A3B3B6B1D3C683578E100FF79C47A101E
          7AF5EA45FAC329651C3E8C99162E5EB46AF52AD605C1FF14E717C0A4B0D6D855
          AB222223743B37702AB5BB4006BE77779248AC8FD42A71E7CE219C45A3555CBB
          1612185459598970B566ED5A5373338AA1BF210181F09F4BA2A2E862B3823E28
          7AF1FC39C86E0F67E7F88D1BB512866B3FFDECE3E5F5BAAA0A693C6CC2D0C888
          86E7C71F7D3EF7ACA9ADF5F5F54DD8B19D982756555E561E30772E3CAF40A4B7
          71CBA659B3677387924AA56B567F9DBC771F3C8653F7EE59B9B98E8E0EE423C0
          3665B2EB0D069E92D21388EE0AA6E80BDB3AF3C3A9007F7FB030FACC49AE1088
          84A006DACC8D80499C9B9D83437E61A1734F67EAAD4D054F41A15337A74CC6D8
          49D8B879E3E66C0F0F1890B9A525F4B17FBF7EAC7B2966541BDDA64E9FEE31CB
          432193B3A3C9E94337A5A9A9E9471F7F4C9244FCACFCF389A7A7E7C37BF71012
          6CECEC0203033F1DFD99AD9D1D98E49933A777EFD953F9C763D0F171E3C7A7A4
          A4743631A668EB290C0E0C92B4B646A86B6E58E7AA152B921277222B40BA83E4
          01B9A19D9D9D542AABB85EB163DBF65B376F02CEE090906F36C693C5FC78F9B2
          AFB70FEDDC603D3B68EB511D09523C30BCB4D45443A463868648DD26BBBA76ED
          DA15C67AF7EEDD8C8C0CB84A32E3A62D5B90BFB3BB43A8739B3419C4BA4FFFFE
          C4B97129DFCA98D85DBB7681E52BE81AB4282BB75DDEA3AE587B96961C475A5A
          505CF44EEBA1CF54FCE6C07AD093580FFB517464D481FDFBB123A414A4C440AC
          01B20B9A1700DD51796AF5611DF17D8D4D4D233FF8E0587E3E124C76F560C30B
          C3C31F3F7E0CEA8819E178B1B7E69616180460065D1C3C78F0DEFDFBA01CC49B
          173253D0CE2D323296B11E88F5C0BE7D6B56AF91C9A4642596D6D6C69D3B6334
          041200832FDADADB1D3D7A946659CC9EAFFC78C5FB73CFEAEAD7BE7E7EC4B991
          71B09ED755AFC3C3C27E38F9BDBE9E18590B783FCDA194CA972F5F926324A95C
          B668F1A298D858227A2258D6B981B9011E23F5091959CF5FCF5FC0101F300553
          814894999DA5BB24EA3E7D7A517EBE836397F29327916ABCD3B979CDF6CC3F96
          07E7565052DCA74F1FD64AEEFF726FC6B4698F9F3C31EADC29FDC891B163C792
          55E6E4E6CEF5F1353230C4B8D89B463984A21A1B1B3FFC68D4F7277F20F0A851
          E3DDBE7D7BED9A35972F5E828B40F04178A7B31FE61C73D4C71FAD8B5BDF9731
          50E836722F44663F6F1FA455312B56AC59B79604073AEC15156DDEB809F18C3E
          CAA2F352059341F11096BB393BC36EC68C1E4D8E7DE10C2F9CBFE0E1EE5E535D
          EDE7EFBF97B012623D4C7BF9EAD5A66FE23151FD9B377266172473403A616B6F
          3F7FC182E09060AC904D27887373F96CF4B59F7E1A3C64C8A933A7D9D8C386C6
          828202386A696BAB502C46701A315CFBBC87FE6DDFBE3DF7EFFE822F83DA5B59
          59A9CED62975D8D53A7D562893930FDCB9751B897D506808A9E7AB8903EFE8E1
          C33FFDFC335CEAA8511F7B787810206EDCB87EF0601A7404DFA5E8759341E953
          6201F26D89A4AB9353F882F96C058CE5AC906979595979F9F77FFCFE3B481194
          D4CECED6C565ACBBC70C7D0303529AE40B04E80AD77A302D15E3BB8C1D3BD9CD
          952D04A055555515171583FABF7AF117F262CC6266663E7CF870F75933E1A054
          A48359CFA3478F5293935B9A5B9030787A7B11091078C8A11C1E601CF8EA07F7
          EF373436E089A9A9D97B43DE777777275E846B1C242C6D4FD8F6FCE9536B5BDB
          2F167D29168B59E55330D111EBDF9BB4FBE1C307C817C3C2C3BB72CAFF2A7818
          67C2C9F8B01A3AE7619831CD4BF0B7F6450E3EA5D19FF3098F7B4EAB54C89803
          472022A4DED5B83CB87D5601356C6C6AD413E9C15373FB939E5AC7C344EBD89A
          05FB1CE1AAB9B94924142107E4B13DD5F36A55015443713204EE68481290C2A3
          BF85B9B9D616A876F3B6EFA0732EADC6C0430321E7F1799C3B2D8CEDD0772818
          B5A211D61E883BB5D6652C8DAA9842A97AC201987944628F00FF6821CFB59EF6
          8513AD7DB6BF5EC31D815BF3D7B97F95F1A9C7D7BA56A025506E794DC7851BCD
          3B4FDCDFB5AE136921C41D536BA9CC23399D0ED042D3B83EC25E9E826EF2799A
          F6A125289D1FB1254B0CAB6486D2F88A82BE42C3F8B70EEE2E71F6A9B52BF6CF
          B728A0CE34B6FD085C4B6527D5297A9D83EB5CB94EFCB89FB2C50E6EA55CE782
          993D2B9452C64484949CFB914ABF98723DF57F6A08E5CC510CB957A481A244CE
          17D1B76EE8BB5AE40CEE6F4A960DAA5CE968DD7DD159106B3F148B2E373F6B3F
          A0C6C905B9C3F6AEC1DF7209F09D1DDAC143299BA5F293576FBFAC6F16AA2F0B
          D2CC5721B73437B53437BBFBF037A140DC368186A03544CBF90881546A696E6C
          616AF2F0F7C7F4C539A0AFEE29974AECCC0C5D460C16A93CAAF66A9F3D7B0696
          0CDA06710C1D3A14ACD2D844E3309B884F2695E5E6E6F6EAD593E40A4ACD5B89
          67CE9CB975EB167D99866948775CC6BA585A5AB21D20EE533FFCD0AF7F7FFA00
          85C1E6C58B17172F5E9C387122921BAE1CAF5EBD0A2D0359200F1175CACACA1E
          FDF61B4F0D15E23F58D274777763633A03BB72E5CAD9B367C57A7A200EC80A9A
          9A9BE9EB73ADAD63C68C19397224BBD4CB972F171717BF7AF5AA4B972EAE9327
          BF3F4423F566E1A15A2492C4FCF34FAAAAF5DAEEC0D141DDC9C1A4AF836DF195
          3B7A42D1DF419BDB64327937078B9ED696276F3E105042101F25C5065585B3A3
          F97CB7CF18C2A5EDD04A4B4B376EDC08CA8E9DC0F79D3E7DBABEBE7ECDDA3574
          AD50134650C7712E2E93A7B8ED3F7080D20C5AF813296A7575F59021438022F4
          E6E6CD9BC063476222438D689F8A04768EDF9CB0F0B0D163C6902F5654544C71
          755B111B1BB6603E77B4B55FAFD1D3D35B16B39CCC8B34002933F8AA9393935C
          2225489B9B9B0706078171E0CF53A74E9594947432346AA8AB0390E3264C3031
          33456EE4E6E6367AF46872F47EF8D0E15D3B774D9C3CD1D1C1F1FEBD7B674E9F
          F6F5F50D5FB8A05DEC61E0D95D7CE9A9363CBCAEF6C6BDED6D4EFCF40BE7F97F
          004F577B0B672B8BD3B71F6AC3235574B7370F99F4890A1EAAADE606855ABC78
          F192254B66CD9AC51253642DD8DB37F1F13CBE063C5B366D06996E6E69C6473D
          7BF5D48A4621C1C1EED3DD27B94E267FB6343507040420455BCD5CA3A197D1DA
          1A1810884CE5D3CF3E234F7EFEF9E7F961E1C8700FA4A6F4EDDB97B05A88326E
          7D9CBE581C111549BA353434040606AE5DBB967B2E4E714820BB86D72F5F0507
          07EFD9B7D792CE55547D2086CA2795737DE720771E4B0E0329EAFCD97350C4A5
          4B97EAE9B739AA7F063C6AB102096F6F6FE8D702E60C914DEEE432796D6DADB9
          85B906CF6E6CF4F2F25EB776EDA143871CBB74F972D1975A21243438C4D5D56D
          EAF4A9A4F8862799194791424158E4B235E0090A0C0A0A0E023CC45090D01C3D
          92616E66F6E88FDF535252C83878BE216E033C150B0FAC27282828262666D020
          D57D1D96C473AF88E0EBCF2B9F868484ECD9B7CFCEDE8EE204C5F3E7CF6F581F
          5772E238C52150ED65F84F818748012E7BF5EAD5E9E9E9A6A6A6DCF8AF935095
          9796EDDEB33B2B3BBBA4B8F82032DE8307C96D484AED24010F52C5899327B15F
          D9B163C7C3FB0FE8CB438C3825AD92A0C040020FE980C0939A9C121F1FEF3777
          0E02093E25414E0B1E9872686828960A0BD3B21EAD653FAB7C1A1A16B62B6997
          A3A3237B6302EDEE9DBB810101090909233FFCA023CB6B830749FBAE42C49E5A
          1606E666A4C0C9CEB8B783CDF12B77F544221EFB06014F55DB67CB043AE1914A
          65DD1C2C7BD95A9FBE755F4009E8DBD1EF8207BEF8D6ED5B3B77EEE4922BADDB
          30ECEFD19151669616CB962DAB7E5DEDE3E3BD3E2E6ED8B0615CCE1616123A6A
          D4A8899326CAF190E2FDF9E7E3846DDBE0F1E8A342069ED696D6E0206DEBD9B7
          676F726ACA85F31722A322D3D2D24821400B1EC44238B7F0F0F07EFDFA313727
          E8D58A84424B2B4B9EDAE0481515F0848486428DC03EB8C88129C46FF8E66866
          E6ACD9B3A64D9BDAB74F5F3173AD478B82AAE091B436679CBA5659DB2C527368
          64A22D727E0FEB4EDDEDAD4E573CA4EF7AF315524A4017BE65129E9E211FF18D
          022BE23319AB8E9784A43269775B0B1323A373B71E084911549D994AA4F26EF6
          E66193FEC567E041A86450E76D8ADF585D531DBF71A352DDD8DB52E4A201FBB0
          AAAA0A8174F3E6CDC4BD2C8B5ED6C9C868C5AA95DC62D7FCF0F08A6B15505BC4
          6DB942FECB9DBBB33FFF7CFD86387A3E8A26F4AD2D2DC141C11AD673E1E2BEBD
          7B77EFDD231289A2A3A331CBBE7DFB30EF37711BF0247269144111CE0DB3C3DF
          9A9999411E78D2DCDC0CA8E2BED9406EDEB0EDD9D367A1212118909C9C721B96
          9A9D9D0DE6F9E0FEFD2E8E5DB0362F6F2FAD348EB96F0E4B91496E3FAF91B736
          F359F554F2143C9181402EE0291B6490A214590CC517E9F195FA42515D0B5D53
          60E0A1E5AED37A90EC1A1B193C7D56557AFD579E402CA2A41CEBD184073265DE
          5AF976F396172FFFDAB47933F7AD074A9DEB70738ECCCC4C50238407D2E1D2C5
          4BFFB3654B724A4AA7CE9DD83E90CBB021C3C68C73618A4ECAA79595494949D0
          FA0913FF4D46E35A0F179E5DBB93C46231B0993D7B3602BB979717341D14392A
          5A750904D4002CC3CFCF0FCE4D21A30B71B0067D0383AE4E5DB5E4AB131EEEBE
          F0C547BFFE5A58509876E820A68B8D8DD5666E4ABAECD8B2B7F8E2D3D76FF484
          EABC8707D9F318CD962B0462018D81420AA7646BD9AB5B975357AE2B614E24E5
          57E8301D7C2093497ADA5938585B9DBEFD88C713099552254F373C2C41CACF3B
          967EE4C8E1F4C3DCD730B4AA23E417B87EFC0ED9426D2191E6A6A698E531DF7E
          F7DD27FFFA84ED0FD1CF9AE93161D2447655C7F2F28E661C4D4D4BD313EB519A
          D440039EA42431439F0A0A0A366DDA949F9F9F96928A6197A84F11010F605BB3
          664DEFDEBDA9B7B68EE061DD00BB2384BD455F2E02CDE9D3B78D0DB2D4A0754F
          D1A54A0E35A02B3A4C59947EC34DAE14F00470085299A2BBB579CF6EB6A77FBA
          05DB12F2940A52CBD7D52472A5838D652F7BCBB3D7EF0A8562BE42A6E8001EB6
          BD7E55356BF6ECB80D7188196DE54E66131427443D7DFAD4C3C303DE9C3EB767
          0E584502E1DD3B77C64F98B06EFD3AB65B7868D8A44993A64E9F46F81C9EFCFA
          EBAF7808CB33B3A08B989296D6A020DDF0003F22BEF9F3E79B9898585958E2EB
          5F452C21D8D7D5D785048740D3E15A557480297BB5AF30BDC5B9B599114FF542
          A0B7A7D7BC808009FF9EA0098F926A964A928A2E3F7B5D2D66A90105D1C1AF2A
          E852335DD7846BA3A47245376B939EDD1C4E5FBD43090CF872295D38D2157828
          26F6F4B43577B2B5387DE30125140B942A6AA0A45983BCBBBD59280D0F5925B3
          42E69F84AD09A565A588C9DC97607EBA7AF5C6CD9BF3E6CD235E6BEFDEBD67CE
          9CD9BD7B37A50E4B7A22BDB367CE2068651CCD40F64EBE0509CEF2F018CFD96D
          5656D6E18387323232F49957FE745ACFDE3D7B9276EF86F51024A00A01F302EA
          EBEAE6CE9D1B1A1E46A62379CF860D1B9C9DDF71ACDC113CE0A82F5EBC983A75
          2AFB040467D6CC995BB7250C1A3C58CB7A944D525952F185E77FBDD613B1F070
          5F7854322FCBF1243279771BB35E80E7CA0DDAE391373795725D0B534A644A67
          3B73271B8BD3371F5160D66D057E658B5409E442A67E22A0492034AF4DE95A9A
          5B2223221E3F7E8CD4A75FFFFE58DE8F972F272626221F0A9B1F4E3167C3C8D8
          A74C9902BDE7CE0733727575F5F7F7C7A7E489BFFFBC3E7D7A8FFE6C34719E4F
          1EFFB935616B704808244B3AD0973AFDFCC2C2C25C5C5C0818E7CE9D437CDABF
          7FBFBEBE3E4BA200AA8F8F0FBC1CF265722CDBD8D088F5CC7077EFDDA737D14D
          84104343C3C18307AB5E9A54B7CACA4A68D5810307C86526B621EF41EA3D6DDA
          346CC4DAD2EA4965E5CEC444B08FC49D3B457A6D051A95736B42DE5370BAB2EA
          8DA883FC86A71201AF8B9549AF1E8E67AFDE50F0840CD5EE881A2811A89CEDAD
          BBD8585CB8F980391D52AAA9015DE2EBED6815E8F6A93E8F4FBFA5A4E912A412
          694A72726161216C028C0B2B84E6BACF9C410E5E80DCBA75EB56AD5A456E30AB
          2663840B96F5D75F7F215B240E1DE90BF2701363632C908CE3E6E6E63BC70F52
          20FD010F86828C468C1841C0A8A8A80095C20806CC411F5BDF8B888878EFBDF7
          2068D2ADA5A9199EEDC183078084380F24D4B00F8CC6DA2E99E2E5CB97717171
          CB972FB7B5B5D512D0D5AB579187A1834967E3FABAFABEFDFA624C734B0B0DB1
          33E73D4A99527EFBF18BA656A940E70912FD7F39C37F784662A14967C3E755B5
          143966E00978BA7D1B7DB6686CA0676264F8B4AA06248FDF76DEC3C3749DC57A
          FD9D6C98D768990BD2ACADAA6D0CACF7C99327F8087448C4A8249D61502ABEA0
          F59E37CB852026D00AB6C08C46F75732AF100B854431D9B0AC64DE4AE4711AC9
          F995CC7BE45A170DD97235A57203CCCB8B9CDBBCE8039BE3861FF6B49BAC964B
          C958D37CF6EC594D750D3CB98DAD0D77FB1C78186E2D78D7C91DD73028DEDFAC
          9012C3D2393210972AF8428A87FC49C05D54FB3763B5DE2EEEE8B8817B78F3CE
          A3202E21E4B276EE291F7B29402010683DEFE884B0FD194F47673F6FDF05071E
          7A81500A9952A0DBB331A766349103C5E6D197E5604A34ADE333FFA9808EAE8C
          F04899131B07487C9E42631D0AFA217D544A4B85716E6D9252AAFF2308AC4DB0
          80B1F26A7F1D5EEBAC817B10C97EC4564DD8FEEC41B896257191D0029EFB75ED
          2D6B2E494B513A3A75D45AA48E8AF5DF6D5AF777DE7E9D475D4BE0753C50FB01
          746EFBFFAFB5D7EBF6E7A4FFE7F5B437D3FFB4FDF73FDAF28F6EFF85E71FDDFE
          17FE6E84EF6DF04FB90000000049454E44AE426082}
        HightQuality = False
        Transparent = False
        TransparentColor = clWhite
      end
      object Memo1: TfrxMemoView
        AllowVectorExport = True
        Left = 2.400000000000000000
        Top = 139.600000000000000000
        Width = 70.072476920000000000
        Height = 18.897651670000000000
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
          'Contractor:')
        ParentFont = False
      end
      object Memo2: TfrxMemoView
        AllowVectorExport = True
        Left = 0.999999240000000000
        Top = 0.599999240000000000
        Width = 547.200003810000000000
        Height = 64.320000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -29
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = [ftRight, ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          'Field Measure Book')
        ParentFont = False
      end
      object Memo3: TfrxMemoView
        AllowVectorExport = True
        Left = 41.999999240000000000
        Top = 43.000000000000000000
        Width = 233.272476920000000000
        Height = 18.897651670000000000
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
          'Schedule for Field Measure:')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookScheduled_For_Measure: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 274.000000000000000000
        Top = 43.000000000000000000
        Width = 115.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Scheduled_For_Measure'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Scheduled_For_Measure"]')
        ParentFont = False
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Left = 0.999999240000000000
        Top = 64.800000000000000000
        Width = 739.200000000000000000
        Height = 28.497651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop]
        Fill.BackColor = clSilver
        HAlign = haCenter
        Memo.UTF8W = (
          
            'Lic#: 470191                                                    ' +
            '                         145 Middlefield Court, Brentwood, CA 94' +
            '513 - Tel (925)634-5552 - Fax (925)634-7460 ')
        ParentFont = False
        VAlign = vaCenter
      end
      object Memo5: TfrxMemoView
        AllowVectorExport = True
        Left = 0.999999240000000000
        Top = 93.200000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          'Job Information')
        ParentFont = False
        VAlign = vaCenter
      end
      object Memo6: TfrxMemoView
        AllowVectorExport = True
        Left = 12.000000000000000000
        Top = 161.800000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Job #:')
        ParentFont = False
      end
      object Memo7: TfrxMemoView
        AllowVectorExport = True
        Left = 12.000000000000000000
        Top = 187.600000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Plan:')
        ParentFont = False
      end
      object Memo8: TfrxMemoView
        AllowVectorExport = True
        Left = 2.400000000000000000
        Top = 212.400000000000000000
        Width = 70.072476920000000000
        Height = 18.897651670000000000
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
          'Building #:')
        ParentFont = False
      end
      object Memo9: TfrxMemoView
        AllowVectorExport = True
        Left = 326.400000000000000000
        Top = 139.600000000000000000
        Width = 89.272476920000000000
        Height = 18.897651670000000000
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
          'Project Name:')
        ParentFont = False
      end
      object Memo10: TfrxMemoView
        AllowVectorExport = True
        Left = 355.200000000000000000
        Top = 161.800000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Lot #:')
        ParentFont = False
      end
      object Memo11: TfrxMemoView
        AllowVectorExport = True
        Left = 326.400000000000000000
        Top = 187.600000000000000000
        Width = 89.272476920000000000
        Height = 18.897651670000000000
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
          'Arch. Layout:')
        ParentFont = False
      end
      object Memo12: TfrxMemoView
        AllowVectorExport = True
        Left = 355.200000000000000000
        Top = 212.400000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Release:')
        ParentFont = False
      end
      object Memo13: TfrxMemoView
        AllowVectorExport = True
        Left = 528.000000000000000000
        Top = 212.400000000000000000
        Width = 79.672476920000000000
        Height = 18.897651670000000000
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
          'Garage Loc:')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookContractor: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 139.600000000000000000
        Width = 249.600000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Contractor'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Contractor"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookJobNum: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 161.800000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'JobNum'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."JobNum"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookPlan: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 187.600000000000000000
        Width = 96.000000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Plan'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Plan"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookBuildingNumber: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 212.400000000000000000
        Width = 220.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'BuildingNumber'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."BuildingNumber"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookProjectName: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 139.600000000000000000
        Width = 307.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'ProjectName'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."ProjectName"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookLot_Num: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 161.800000000000000000
        Width = 403.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Lot_Num'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Lot_Num"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookArchitecturalLayout: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 187.600000000000000000
        Width = 288.000000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'ArchitecturalLayout'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."ArchitecturalLayout"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookpd_Release: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 212.400000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'pd_Release'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."pd_Release"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookGarageLocation: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 607.800000000000000000
        Top = 212.400000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'GarageLocation'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."GarageLocation"]')
        ParentFont = False
      end
      object Memo14: TfrxMemoView
        AllowVectorExport = True
        Left = 9.600000000000000000
        Top = 244.200000000000000000
        Width = 108.472476920000000000
        Height = 18.897651670000000000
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
          'Job Supervisor:')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookJobSuperInfo: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 118.200000000000000000
        Top = 244.200000000000000000
        Width = 403.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'JobSuperInfo'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."JobSuperInfo"]')
        ParentFont = False
      end
      object Line1: TfrxLineView
        AllowVectorExport = True
        Left = -0.000001530000000000
        Top = 38.400000000000000000
        Width = 547.200000000000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line3: TfrxLineView
        AllowVectorExport = True
        Left = 0.000001530000000000
        Top = 240.000006100000000000
        Width = 739.200000000000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object MemofrxDBFieldMeasureBookFieldMeasureBookComments: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Top = 297.600000000000000000
        Width = 739.200000000000000000
        Height = 172.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'FieldMeasureBookComments'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."FieldMeasureBookComments"]')
        ParentFont = False
      end
      object Memo16: TfrxMemoView
        AllowVectorExport = True
        Left = 0.960000000000000000
        Top = 474.800000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          
            ' Project No Site Concerns Required                              ' +
            '       Field Measure Standards')
        ParentFont = False
        VAlign = vaCenter
      end
      object MemofrxDBFieldMeasureBookConcernsList: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 9.000000000000000000
        Top = 508.800000000000000000
        Width = 364.800000000000000000
        Height = 192.000000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'ConcernsList'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."ConcernsList"]')
        ParentFont = False
      end
      object Memo17: TfrxMemoView
        AllowVectorExport = True
        Left = 395.600006100000000000
        Top = 541.800000000000000000
        Width = 326.399969480000000000
        Height = 124.800012210000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '1 Room per Page'
          ''
          'Highlight all Cabinet Areas Measured'
          ''
          'Number Rooms the same as on Contract'
          ''
          'Note Floor Level if Multiple Stories')
        ParentFont = False
      end
      object Memo18: TfrxMemoView
        AllowVectorExport = True
        Left = 0.960000000000000000
        Top = 712.200000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          
            ' Field Engineer Information                                     ' +
            '              Field Engineer Comments')
        ParentFont = False
        VAlign = vaCenter
      end
      object Line4: TfrxLineView
        AllowVectorExport = True
        Left = 384.000024410000000000
        Top = 474.800000000000000000
        Height = 504.960000000000000000
        Color = clBlack
        Frame.Typ = [ftLeft]
      end
      object Memo19: TfrxMemoView
        AllowVectorExport = True
        Left = 105.600000000000000000
        Top = 768.000000000000000000
        Width = 98.872476920000000000
        Height = 18.897651670000000000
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
          'Field Engineer:')
        ParentFont = False
      end
      object Memo20: TfrxMemoView
        AllowVectorExport = True
        Left = 38.400000000000000000
        Top = 813.400000000000000000
        Width = 166.072476920000000000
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
          'Check Field Measure Content:')
        ParentFont = False
      end
      object Memo21: TfrxMemoView
        AllowVectorExport = True
        Left = 86.400000000000000000
        Top = 864.000000000000000000
        Width = 118.072476920000000000
        Height = 18.897651670000000000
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
          'Verified Site Map:')
        ParentFont = False
      end
      object Memo22: TfrxMemoView
        AllowVectorExport = True
        Left = 9.600000000000000000
        Top = 912.400000000000000000
        Width = 194.872476920000000000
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
          'Pictures Taken of All Rooms & Site:')
        ParentFont = False
      end
      object Line5: TfrxLineView
        AllowVectorExport = True
        Left = 204.400006100000000000
        Top = 787.200012210000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Memo23: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 768.000000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Initial')
        ParentFont = False
      end
      object Memo24: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 813.400000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Date')
        ParentFont = False
      end
      object Memo25: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 864.000000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Date')
        ParentFont = False
      end
      object Memo26: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 912.400000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Date')
        ParentFont = False
      end
      object Line6: TfrxLineView
        AllowVectorExport = True
        Left = 204.400000000000000000
        Top = 835.200000000000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line7: TfrxLineView
        AllowVectorExport = True
        Left = 204.400000000000000000
        Top = 883.200000000000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line8: TfrxLineView
        AllowVectorExport = True
        Left = 204.400000000000000000
        Top = 931.200000000000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
    end
  end
  object frxDBFieldMeasureBook: TfrxDBDataset
    UserName = 'frxDBFieldMeasureBook'
    CloseDataSource = False
    DataSet = qryFieldMeasureBook
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1257
    Top = 398
  end
  object qryFieldMeasureBook: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PROJECTID INT'#13#10#13#10'SET @PROJ' +
      'ECTID = (SELECT ProjectID FROM PCjobData WHERE ID = @JOBID)'#13#10#13#10'D' +
      'ECLARE @LIST VARCHAR(8000)'#13#10#13#10'SELECT @LIST = '#39#39#13#10'SELECT @LIST = ' +
      #13#10'        CASE @LIST'#13#10'                WHEN '#39#39' THEN ISNULL(C.Desc' +
      'ription, '#39#39')'#13#10'        ELSE @LIST + CHAR(10) + ISNULL(C.Descripti' +
      'on, '#39#39')'#13#10'        END'#13#10'FROM ProjectNoConcernTypes NC'#13#10#9'INNER JOIN' +
      ' NoConcerns C ON C.ID = NC.NoConcernID'#13#10'WHERE NC.ProjectID = @PR' +
      'OJECTID'#13#10#13#10'SELECT '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS ' +
      'Contractor'#13#10#9',P.ProjectName'#13#10#9',JD.Lot_Num'#13#10#9',PP.[Plan]'#13#10#9',PD.Bui' +
      'ldingNumber'#13#10#9',PD.ArchitecturalLayout'#13#10#9',JD.pd_Release'#13#10#9',CASE '#13 +
      #10#9#9'WHEN PD.ArchitecturalLayout = '#39'Standard'#39' THEN StandardGarageL' +
      'ocation '#13#10#9#9'WHEN PD.ArchitecturalLayout = '#39'Reverse'#39' THEN Reverse' +
      'GarageLocation '#13#10#9' END AS GarageLocation'#13#10#9',PD.GarageLocation'#13#10#9 +
      ',JD.Scheduled_For_Measure'#13#10#9',JD.Role_JobSuper'#13#10#9',LC.Name +'#39' - '#39'+' +
      ' COALESCE(LC.Cell,LC.Phone) AS JobSuperInfo'#13#10#9',P.FieldMeasureBoo' +
      'kComments'#13#10#9',@LIST AS ConcernsList'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUT' +
      'ER JOIN PCProductionData PD ON PD.JobID = JD.ID'#13#10#9'LEFT OUTER JOI' +
      'N ProductProjects P ON P.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Pro' +
      'jectPlans PP ON PP.ProjectID = JD.ProjectID AND PP.ID = PD.PlanI' +
      'D'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10#9'LEF' +
      'T OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_JobSuper'#13#10'WHER' +
      'E JD.ID = @JOBID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 412739
      end>
    Left = 1369
    Top = 406
  end
  object frxFieldMeasureBookGreen: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection, pbWatermarks]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 46002.314095752300000000
    ReportOptions.LastChange = 46008.638219351850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 1201
    Top = 422
    Datasets = <
      item
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
      MirrorMode = []
      object Memo15: TfrxMemoView
        AllowVectorExport = True
        Left = 0.960000000000000000
        Top = 268.400000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          'Comments')
        ParentFont = False
        VAlign = vaCenter
      end
      object Picture1: TfrxPictureView
        AllowVectorExport = True
        Left = 564.799975590000000000
        Top = 10.199999240000000000
        Width = 169.920000000000000000
        Height = 45.120000000000000000
        Frame.Typ = []
        Picture.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D494844520000008A0000
          002E0802000000786816CB000000017352474200AECE1CE90000000467414D41
          0000B18F0BFC6105000000097048597300000EC300000EC301C76FA864000022
          604944415478DAED5C675454D7DA3ED3188AD23B282AF696581393DC44B15C15
          2C281AAA221D35D108888225160C962F1115C54A5111A9521588B1976822F658
          621223962802D299FA3DE7EC99C39961D0DC6FAD6FADFCB8FBDE857066CF2EEF
          F396E77DF73EE129954AEABFED9FDA78FF85E79FDC6878D0783CDEDBFB292825
          5F13CBB77F452E97F3D183CF57AA9B402078E76A300B8FA2C76597A454604A25
          0F63513AA623DDD8557197A45028F013DFC33F3C756FAC47E3EB4C3701B34876
          34EE206D232BE951F043CEF4D7BD7725FD3F343E3320B30BF2654A6B4CADAF2B
          A9B6BD717FA758EB91C96472B942269592E1F83C2256059F2F3030346037CC6E
          40A950B4B4B6AA36C00CC96386E209F806FAFA647A2220566A72A94C2291E021
          560F712BDB6D0CDDC4F4779935B252562A850CAE356FDED4BD79C3A781571819
          1959595B91D95971E04FA9548A8D600A9148A4A7A7C70A03AB25CAD1505F5F5D
          5D8D15C9E532A34E9DACADAD596522EB44C308AD1209A30E3C7DF55E18C12BD0
          43A1540805423C686C6A7CF5F295802FC0744291D0C1DE81C8156BE00BF84499
          5839B4AA658595D38AAB0930C66E6D950079995CA66F6020140A35E0217B5B1A
          B5F4CAA54BFAFA0602A180E83E79DEB973E77F7DFAA9B7AFAFA595A54A25F97C
          EC61454CEC850B173A1919E121ABC2F8A553E7CE9F8D1EEDE5E3656961C98A0F
          1F9D39757AE5CA956D1BD66C2D2D2D03070F4A48482072548D866D50D4FDFBF7
          0F1F3A7CF1FCF9E6A6261E2D2025A43F7CF8F0790101F80AAB3498E5CC9933B1
          31B158FC5CFFB96161615CFCEADED4A5A424171716D5D5D5090442B9420E29F4
          EBD7CFD3D3D365DCD8B61979BC8A6B15CB972FAFADA9719B3265C5CA15AC7761
          37525DF53AEDE0C1F2F2B2D7AFAB018F80C64DD9D5C96986C7CCE9EEEE1896EB
          90F0B3B5A5252C34ECB7478F0422617474F4BF274E243ACADDFEEA55ABCA4BCB
          4C4C4CBE4B48E8DBAFAF363C186586FB8CD29212F400D42C6602A6410010C78E
          9D89CE3D7B92A1A1233E5EDE274A8E1B191936B7B6B2EE08BF407672A572C4C8
          91893B137BF4E8C16E3B3F37CFD7D7D7D8D818E3035D2D789A9A9A477EF8C1B9
          F3E788205446C6E3A51F3E1C1F1FFFE2E9730C2DC1C298898865D8D9DBAF59BB
          D67DE60CA21F68C7F28EF9FAF8606DD1CB97AD5DBB96C5E6AF177F2D5EB4E8E4
          F7DFE3CBAD8C05635390237E8AC5622F1F9FC8C8082B6B6B32E9C50B1766CE98
          59535DEDEFEF9FB4670FEDD3944A408ECE98E2EAD5AB2B63622B2A2AF0101329
          E40A58074C1506C41708A74C715BBB6E9D8D9D2DD9356013F0F8CD8D4D635D5C
          EEFDF20BC43874D8B0CCEC2C4B4B4BADEDCFF59B93999161626A5A5452327CC4
          701DF078797A959795999A9ADAD8D8C0414182D80114F6F19F7F62654D0D0D13
          264E4C494B25A291CBE4F3E6CE2D3D7EDCD4D4CCCAD6060FC9204D4D4D957FFE
          899DC3114D7275DD9F920C73211F951414060505013C2CCEDCDC5C4AFB136246
          886A145CE5A0C1839376EFA6FD9E5AAC070E1C802C78B4F391191B9BF41F30C0
          D2CABABEAEEED6AD9B5555AF857C9ED8C02071D7AE4993272999A055985F1012
          140417BA242A2A76452CABF5D1514BF7ECD9D3D9886E03070F860AC2C53D7CF8
          B0EAD52B3DA1106E73DB8E1DF302E611BF7FE5D2651F6FEF9A9A6A1F1FDF84C4
          1DC4C1CA950A115F00548202839EFCF158241488F5C403060EB0B7B76F964A1F
          FFF1C7837BF7B0B5C6860618C7EEBD7B3B9B182B18678880DDD2D4EC3679F2BD
          BBBF880DF4DFD4D5CDFF622154470B9EB090D09CCC4C6353D3ECDC9C2143876A
          C71E342F2FAF13C52550C9E494946EDD9C100311221A1A1ACACBCBB77EFB6D4B
          5313C499929A3A6EFC38E2ACE7CDF52F292AEADAA5CB8EA424676767B80BC4CC
          BABAFAD2D213DBB626604DD0F7D4C387468F1943C62F38961F1A1484E810B620
          7CD1E2AF6432695BE4A4CD45091DB4B4B45045001EEFCAE51F610A503D28E967
          2E63E62F5C386AD487B4722895D7AE5DDBB279CBE9933F20000C7AEFFDDC63B9
          248A141516050504C818786256C492791FDE7FE03E6D1AE0B4B5B35DBF216ED2
          E4C9D03618E29D3B77B232B3929393E14CD28F1CB1B3B323FD7FC4BC5E5EB5D5
          D59E3E3EDB7726B2111B6A31C7D7EFE2B9F3423D21BC4854D4521717974EC69D
          F1E9D3CAA75959593B13139B1A1B21A82F172F5EB5E66BC661D23C07CE6DF2C4
          49F7EFDD33108B255299482C4A4E4D45BCE0321AC09375F4A8B985C5D1AC4C58
          986E784A19784ACBCB1DBB386A78C695AB76EFDC259149974446AC58B99285A7
          B8B0B05BB76EB985054E5DBB72FB2F8F5E96BC6F3F44BE383262796C0C795804
          EB090880675B161B13BD6C19A5AB29687DA78501488203024B8A8B21CA71E3C7
          C3444C4C4D280EED81FA07F9CFFBE3F1E32F167DE9E9E5656060A0014F6464CC
          CA1564CC6339B95F2E5C28914ABD7D7CBE4DD8AA35E3C183076D6D6DC78F1FCF
          8E4CC3E349C3E3E5E7BB8DB11E55CFB4B4A82511708836F6F6290753070D1CA4
          35547A7A7AECB2E5929616F8A8CCDC9C810307127C5A18787EB97BD7C8C0005E
          A7B9A579D8C89119994711D4593F111A1C929395656A66969593DDA1F510780A
          8B8B7B38AB620671D3A74EFEE0E7EDD3D4D2EC3BC76FDBF6ED1AF074EF7E3427
          ABA7734FEE424B8A8AE78786C1317AFAFA246CDF461EC2F3040506CA65B2AF22
          236257ACE0F6D7C8BD18CA74F5CAD559336782495AD9D8646666F6EAD39B0498
          B65E3CDEEF8F7E8306F4E8D593C195B6759DF01C3E7408CE4D2A91CC9E3D7BFB
          AE9DC41428754454A9853A7A75040FB4CAF373CF8BE7CEC1E1C76FDE3467CE1C
          9692506ACA875F16CE5F9095998948B528027B54992F0B0FBCBA9E48F4EAD5AB
          A69696E86558D45276DEFF1C1E4AC57B806DE989130173FC5B24AD7E73E76C4D
          4878273C60010B172C8044E01FB66E4B60AD27382808960EEB591A1DADDB7AB0
          67F0113EFFBBEFBE8B8FDB00E9070407C76F8C278C512B7B20E447F5119318E9
          84E7E4C9930173FD311438ABDF9C39B33D3FEFD3A70F7746BE3A392303EA84E7
          C18307D3DDA680B3F5E9DF2F37FF98858545FB25E1F70BE7CE7B7B79412F3FF9
          F4D3F48C2388BB6A7826DEA8B801EEE33EC37DFDBAF5D051F0DBF4F423C346A8
          FCD87F004FF9C993F60EF65CA9CD0F0BCFCBCE46308F5EBE3C6A6914179EEEDD
          BB1F2B2E7474D07086982C3F2F0F228C8E89F92A6289CA7A0A0A117B60DDD33C
          66F8F8F8807AB026C363122F070787010306901D878484E465651B1A1A6C4F4A
          9A3A654A7B59701D1D9D06D0B9A26EEBA97D53EBE13EF3E6F5EBE005702C8E5D
          BA62968F3FFEE8A38F3EEEDBBF1F4932B84C57273C8585855F8484373537CDF0
          9C9594B45BADBAEADC599D0EC2323C66CC0449737474048A4E4E4E2A78FE3DF1
          FAF58AF7860C2D2C2A8C5812712C2707EAF4F1BFFE7530FD3071CB7F0B9EB292
          E3A06D1B376F86A448B6595B5B7BE2C409703E18AC482C86467CF0E18714871A
          601DABD7ADEDE6D40DE40AEBABA9AE397EFC380C1CABC6CE8F6667B33411F084
          04061A191AC9C046E949955C4137343642B5B76DDB46FE04B53D7BEA149434A7
          E0D8C00103B99E8DFD85906C1E83AE9271893AE1412B2B2B5BBCF08BAAAA2A03
          7D030C459250F0B7511F7D04774DF21E551CEF009EE40307562C8B01FDF972C9
          573131315A2E914D1EE003FD7C7C7FF8FE7B6313133821503BD6B9413FFAF6EF
          7FF6FCB9DF1EFD36C3DDFDF5AB5732B9FCEB355F872F58803E61A1A1591947CD
          687872860CD3058FB7B7F7F7274A9197E88BC58837724623C07791D0812F3536
          D40705076FDCB299AC83C0535E5A8AB454CFD090A9F7204A095B9B9B6ADFBC01
          C504E503D75AB7218EA796291430785E4067A34EAD7070120937DED069637DFD
          5CFF79497B92C8B6DDA7BB5F387BD6DACA2ABFB8B857EF5E2A13D14AB659E643
          51448D75C2432CE3D2C54B89DBB641F435B5356483788834404F5F7F71C492C5
          8B1723C1243C5F273C49BB92D6AC5E8DA1229782B22D65293BEB12D9B9FCE7CC
          3D5E5C6CD4B9737E41FE7BEFBFDF06CFB56BFD070F3E5E566A646898949404B6
          2512082C2C2D33B232911DC37A72B3B240AC33B3B3870DD7C5DCBCBDBC4F9695
          C103809B2375E03382C04FF05D18A0EB9429EBE3E2CC2DCCC9CAD4F094818DC0
          7B801761C3A022F8882EA888C5C89FC1D9F0842D34D049497030D63470D0A0A1
          23864B91992ADBB6259148477D3C6AF6E79F9307B367CD3E595E6E61667E242B
          13CBEDA8AAC626F32465690F8F92430164AD92CB3FFE78F9D2A50B172FDEBF7F
          BFB6A68654059142ECDCB96BFA8CE96F716E0753D3A2972E850746D6F2F5D75F
          539A6C826DCDCDCDDE9E5E17CF9FEF646C5C54520CB9B3F0DCAAB8DE6FD0C092
          13C73B75EA8427E0E8674E9DC2A713DD5C91C97C317F41467A3A285F765EEE50
          9DCE0D31ADFC442912C6612346C036E1CD688BA0283CF96CCC98091326088402
          76B7041EA4A574FFE1C3CDCDCCEA1B1A2E5CB880A80807BA3D7107497758A784
          9F6DC43A2606593DA5ABB131E08B855F1C4D4FD71389B76CFDD6D3CB936A5749
          648B9804FB0EE1A1D8C2641BB410E26FBF3ECA2F2840AA51FDFA755373F3F809
          13D20E1D247148273C3F9C3C89FDD6D7D7BB4D9D9A76308D2CA63D424F2B2BA7
          4D9DF6E71F8F9D7BF5CCC9CB45D2DA663D1515FD060D2A395E0295C5C39F7FFA
          C9C7CBBBA1BE5E4E2977ECD881742A3535D584893D1DC2036A60EFE078A2BCD4
          C1D151A7ECC88268D7C7A1067985055DBA744187A0A0A063D939627DFDAFD7AD
          0D0E0E66EA9C142B9A827CA4A5C1B0CBA865CB9675000F8B416A4AEAD2C8489E
          92729D3E6DFFFE7D94AE42AF06541DC41EAEF5207250342D6C2B9C9795962E08
          9FDF585FE7DCBB4F0E725B2BEB8EE081DCDD26B93E7FFEDCC6DE2E2737A767CF
          9E1AAE553D455E5E1E0644EA33C9D535252D95D40F5978FA0E1870A2AC14D643
          CADE9BE3112B360B45A21ECE3D8D0CF46FDDBA2D3632CC063C4386E880C7CBD3
          13D6636D635374BCA4478F1EDA2220EBE090253859C0839E19D959582E1E5EB9
          72C5D7CBFB4D6DAD538FEEC7F20BECEDEDB84E49653D1249C4D2A81524EF5183
          C716DF59007E7DF870FA94A9F03F2203FDBDFBF68F63A2B7821001751F380798
          ACDB9429ECF254F048A54B2222000FABDDD7AF5F078541DA8111F81CAE259548
          278C1B77FBD6ADDE7DFB66E5E6D833850375D5A0C6CBD78785074341B78EE51D
          C3B7BE58FCE5CA55AB284EF05332510091CCC7D3EBD2C58BF873DDFAF52161A1
          E45375ECA91830785011633D64F6FA37759039323C03430326A8F2143C2A272F
          6FE8505DF0C07A4E941C873DE617153A3B3B6B1D3C683578E100FF79C47A101E
          7AF5EA45FAC329651C3E8C99162E5EB46AF52AD605C1FF14E717C0A4B0D6D855
          AB222223743B37702AB5BB4006BE77779248AC8FD42A71E7CE219C45A3555CBB
          1612185459598970B566ED5A5373338AA1BF210181F09F4BA2A2E862B3823E28
          7AF1FC39C86E0F67E7F88D1BB512866B3FFDECE3E5F5BAAA0A693C6CC2D0C888
          86E7C71F7D3EF7ACA9ADF5F5F54DD8B19D982756555E561E30772E3CAF40A4B7
          71CBA659B3677387924AA56B567F9DBC771F3C8653F7EE59B9B98E8E0EE423C0
          3665B2EB0D069E92D21388EE0AA6E80BDB3AF3C3A9007F7FB030FACC49AE1088
          84A006DACC8D80499C9B9D83437E61A1734F67EAAD4D054F41A15337A74CC6D8
          49D8B879E3E66C0F0F1890B9A525F4B17FBF7EAC7B2966541BDDA64E9FEE31CB
          432193B3A3C9E94337A5A9A9E9471F7F4C9244FCACFCF389A7A7E7C37BF71012
          6CECEC0203033F1DFD99AD9D1D98E49933A777EFD953F9C763D0F171E3C7A7A4
          A4743631A668EB290C0E0C92B4B646A86B6E58E7AA152B921277222B40BA83E4
          01B9A19D9D9D542AABB85EB163DBF65B376F02CEE090906F36C693C5FC78F9B2
          AFB70FEDDC603D3B68EB511D09523C30BCB4D45443A463868648DD26BBBA76ED
          DA15C67AF7EEDD8C8C0CB84A32E3A62D5B90BFB3BB43A8739B3419C4BA4FFFFE
          C4B97129DFCA98D85DBB7681E52BE81AB4282BB75DDEA3AE587B96961C475A5A
          505CF44EEBA1CF54FCE6C07AD093580FFB517464D481FDFBB123A414A4C440AC
          01B20B9A1700DD51796AF5611DF17D8D4D4D233FF8E0587E3E124C76F560C30B
          C3C31F3F7E0CEA8819E178B1B7E69616180460065D1C3C78F0DEFDFBA01CC49B
          173253D0CE2D323296B11E88F5C0BE7D6B56AF91C9A4642596D6D6C69D3B6334
          041200832FDADADB1D3D7A946659CC9EAFFC78C5FB73CFEAEAD7BE7E7EC4B991
          71B09ED755AFC3C3C27E38F9BDBE9E18590B783FCDA194CA972F5F926324A95C
          B668F1A298D858227A2258D6B981B9011E23F5091959CF5FCF5FC0101F300553
          814894999DA5BB24EA3E7D7A517EBE836397F29327916ABCD3B979CDF6CC3F96
          07E7565052DCA74F1FD64AEEFF726FC6B4698F9F3C31EADC29FDC891B163C792
          55E6E4E6CEF5F1353230C4B8D89B463984A21A1B1B3FFC68D4F7277F20F0A851
          E3DDBE7D7BED9A35972F5E828B40F04178A7B31FE61C73D4C71FAD8B5BDF9731
          50E836722F44663F6F1FA455312B56AC59B79604073AEC15156DDEB809F18C3E
          CAA2F352059341F11096BB393BC36EC68C1E4D8E7DE10C2F9CBFE0E1EE5E535D
          EDE7EFBF97B012623D4C7BF9EAD5A66FE23151FD9B377266172473403A616B6F
          3F7FC182E09060AC904D27887373F96CF4B59F7E1A3C64C8A933A7D9D8C386C6
          828202386A696BAB502C46701A315CFBBC87FE6DDFBE3DF7EFFE822F83DA5B59
          59A9CED62975D8D53A7D562893930FDCB9751B897D506808A9E7AB8903EFE8E1
          C33FFDFC335CEAA8511F7B787810206EDCB87EF0601A7404DFA5E8759341E953
          6201F26D89A4AB9353F882F96C058CE5AC906979595979F9F77FFCFE3B481194
          D4CECED6C565ACBBC70C7D0303529AE40B04E80AD77A302D15E3BB8C1D3BD9CD
          952D04A055555515171583FABF7AF117F262CC6266663E7CF870F75933E1A054
          A48359CFA3478F5293935B9A5B9030787A7B11091078C8A11C1E601CF8EA07F7
          EF373436E089A9A9D97B43DE777777275E846B1C242C6D4FD8F6FCE9536B5BDB
          2F167D29168B59E55330D111EBDF9BB4FBE1C307C817C3C2C3BB72CAFF2A7818
          67C2C9F8B01A3AE7619831CD4BF0B7F6450E3EA5D19FF3098F7B4EAB54C89803
          472022A4DED5B83CB87D5601356C6C6AD413E9C15373FB939E5AC7C344EBD89A
          05FB1CE1AAB9B94924142107E4B13DD5F36A55015443713204EE68481290C2A3
          BF85B9B9D616A876F3B6EFA0732EADC6C0430321E7F1799C3B2D8CEDD0772818
          B5A211D61E883BB5D6652C8DAA9842A97AC201987944628F00FF6821CFB59EF6
          8513AD7DB6BF5EC31D815BF3D7B97F95F1A9C7D7BA56A025506E794DC7851BCD
          3B4FDCDFB5AE136921C41D536BA9CC23399D0ED042D3B83EC25E9E826EF2799A
          F6A125289D1FB1254B0CAB6486D2F88A82BE42C3F8B70EEE2E71F6A9B52BF6CF
          B728A0CE34B6FD085C4B6527D5297A9D83EB5CB94EFCB89FB2C50E6EA55CE782
          993D2B9452C64484949CFB914ABF98723DF57F6A08E5CC510CB957A481A244CE
          17D1B76EE8BB5AE40CEE6F4A960DAA5CE968DD7DD159106B3F148B2E373F6B3F
          A0C6C905B9C3F6AEC1DF7209F09D1DDAC143299BA5F293576FBFAC6F16AA2F0B
          D2CC5721B73437B53437BBFBF037A140DC368186A03544CBF90881546A696E6C
          616AF2F0F7C7F4C539A0AFEE29974AECCC0C5D460C16A93CAAF66A9F3D7B0696
          0CDA06710C1D3A14ACD2D844E3309B884F2695E5E6E6F6EAD593E40A4ACD5B89
          67CE9CB975EB167D99866948775CC6BA585A5AB21D20EE533FFCD0AF7F7FFA00
          85C1E6C58B17172F5E9C387122921BAE1CAF5EBD0A2D0359200F1175CACACA1E
          FDF61B4F0D15E23F58D274777763633A03BB72E5CAD9B367C57A7A200EC80A9A
          9A9BE9EB73ADAD63C68C19397224BBD4CB972F171717BF7AF5AA4B972EAE9327
          BF3F4423F566E1A15A2492C4FCF34FAAAAF5DAEEC0D141DDC9C1A4AF836DF195
          3B7A42D1DF419BDB64327937078B9ED696276F3E105042101F25C5065585B3A3
          F97CB7CF18C2A5EDD04A4B4B376EDC08CA8E9DC0F79D3E7DBABEBE7ECDDA3574
          AD50134650C7712E2E93A7B8ED3F7080D20C5AF813296A7575F59021438022F4
          E6E6CD9BC063476222438D689F8A04768EDF9CB0F0B0D163C6902F5654544C71
          755B111B1BB6603E77B4B55FAFD1D3D35B16B39CCC8B34002933F8AA9393935C
          2225489B9B9B0706078171E0CF53A74E9594947432346AA8AB0390E3264C3031
          33456EE4E6E6367AF46872F47EF8D0E15D3B774D9C3CD1D1C1F1FEBD7B674E9F
          F6F5F50D5FB8A05DEC61E0D95D7CE9A9363CBCAEF6C6BDED6D4EFCF40BE7F97F
          004F577B0B672B8BD3B71F6AC3235574B7370F99F4890A1EAAADE606855ABC78
          F192254B66CD9AC51253642DD8DB37F1F13CBE063C5B366D06996E6E69C6473D
          7BF5D48A4621C1C1EED3DD27B94E267FB6343507040420455BCD5CA3A197D1DA
          1A1810884CE5D3CF3E234F7EFEF9E7F961E1C8700FA4A6F4EDDB97B05A88326E
          7D9CBE581C111549BA353434040606AE5DBB967B2E4E714820BB86D72F5F0507
          07EFD9B7D792CE55547D2086CA2795737DE720771E4B0E0329EAFCD97350C4A5
          4B97EAE9B739AA7F063C6AB102096F6F6FE8D702E60C914DEEE432796D6DADB9
          85B906CF6E6CF4F2F25EB776EDA143871CBB74F972D1975A21243438C4D5D56D
          EAF4A9A4F8862799194791424158E4B235E0090A0C0A0A0E023CC45090D01C3D
          92616E66F6E88FDF535252C83878BE216E033C150B0FAC27282828262666D020
          D57D1D96C473AF88E0EBCF2B9F868484ECD9B7CFCEDE8EE204C5F3E7CF6F581F
          5772E238C52150ED65F84F818748012E7BF5EAD5E9E9E9A6A6A6DCF8AF935095
          9796EDDEB33B2B3BBBA4B8F82032DE8307C96D484AED24010F52C5899327B15F
          D9B163C7C3FB0FE8CB438C3825AD92A0C040020FE980C0939A9C121F1FEF3777
          0E02093E25414E0B1E9872686828960A0BD3B21EAD653FAB7C1A1A16B62B6997
          A3A3237B6302EDEE9DBB810101090909233FFCA023CB6B830749FBAE42C49E5A
          1606E666A4C0C9CEB8B783CDF12B77F544221EFB06014F55DB67CB043AE1914A
          65DD1C2C7BD95A9FBE755F4009E8DBD1EF8207BEF8D6ED5B3B77EEE4922BADDB
          30ECEFD19151669616CB962DAB7E5DEDE3E3BD3E2E6ED8B0615CCE1616123A6A
          D4A8899326CAF190E2FDF9E7E3846DDBE0F1E8A342069ED696D6E0206DEBD9B7
          676F726ACA85F31722A322D3D2D24821400B1EC44238B7F0F0F07EFDFA313727
          E8D58A84424B2B4B9EDAE0481515F0848486428DC03EB8C88129C46FF8E66866
          E6ACD9B3A64D9BDAB74F5F3173AD478B82AAE091B436679CBA5659DB2C527368
          64A22D727E0FEB4EDDEDAD4E573CA4EF7AF315524A4017BE65129E9E211FF18D
          022BE23319AB8E9784A43269775B0B1323A373B71E084911549D994AA4F26EF6
          E66193FEC567E041A86450E76D8ADF585D531DBF71A352DDD8DB52E4A201FBB0
          AAAA0A8174F3E6CDC4BD2C8B5ED6C9C868C5AA95DC62D7FCF0F08A6B15505BC4
          6DB942FECB9DBBB33FFF7CFD86387A3E8A26F4AD2D2DC141C11AD673E1E2BEBD
          7B77EFDD231289A2A3A331CBBE7DFB30EF37711BF0247269144111CE0DB3C3DF
          9A9999411E78D2DCDC0CA8E2BED9406EDEB0EDD9D367A1212118909C9C721B96
          9A9D9D0DE6F9E0FEFD2E8E5DB0362F6F2FAD348EB96F0E4B91496E3FAF91B736
          F359F554F2143C9181402EE0291B6490A214590CC517E9F195FA42515D0B5D53
          60E0A1E5AED37A90EC1A1B193C7D56557AFD579E402CA2A41CEBD184073265DE
          5AF976F396172FFFDAB47933F7AD074A9DEB70738ECCCC4C50238407D2E1D2C5
          4BFFB3654B724A4AA7CE9DD83E90CBB021C3C68C73618A4ECAA79595494949D0
          FA0913FF4D46E35A0F179E5DBB93C46231B0993D7B3602BB979717341D14392A
          5A750904D4002CC3CFCF0FCE4D21A30B71B0067D0383AE4E5DB5E4AB131EEEBE
          F0C547BFFE5A58509876E820A68B8D8DD5666E4ABAECD8B2B7F8E2D3D76FF484
          EABC8707D9F318CD962B0462018D81420AA7646BD9AB5B975357AE2B614E24E5
          57E8301D7C2093497ADA5938585B9DBEFD88C713099552254F373C2C41CACF3B
          967EE4C8E1F4C3DCD730B4AA23E417B87EFC0ED9426D2191E6A6A698E531DF7E
          F7DD27FFFA84ED0FD1CF9AE93161D2447655C7F2F28E661C4D4D4BD313EB519A
          D440039EA42431439F0A0A0A366DDA949F9F9F96928A6197A84F11010F605BB3
          664DEFDEBDA9B7B68EE061DD00BB2384BD455F2E02CDE9D3B78D0DB2D4A0754F
          D1A54A0E35A02B3A4C59947EC34DAE14F00470085299A2BBB579CF6EB6A77FBA
          05DB12F2940A52CBD7D52472A5838D652F7BCBB3D7EF0A8562BE42A6E8001EB6
          BD7E55356BF6ECB80D7188196DE54E66131427443D7DFAD4C3C303DE9C3EB767
          0E584502E1DD3B77C64F98B06EFD3AB65B7868D8A44993A64E9F46F81C9EFCFA
          EBAF7808CB33B3A08B989296D6A020DDF0003F22BEF9F3E79B9898585958E2EB
          5F452C21D8D7D5D785048740D3E15A557480297BB5AF30BDC5B9B599114FF542
          A0B7A7D7BC808009FF9EA0098F926A964A928A2E3F7B5D2D66A90105D1C1AF2A
          E852335DD7846BA3A47245376B939EDD1C4E5FBD43090CF872295D38D2157828
          26F6F4B43577B2B5387DE30125140B942A6AA0A45983BCBBBD59280D0F5925B3
          42E69F84AD09A565A588C9DC97607EBA7AF5C6CD9BF3E6CD235E6BEFDEBD67CE
          9CD9BD7B37A50E4B7A22BDB367CE2068651CCD40F64EBE0509CEF2F018CFD96D
          5656D6E18387323232F49957FE745ACFDE3D7B9276EF86F51024A00A01F302EA
          EBEAE6CE9D1B1A1E46A62379CF860D1B9C9DDF71ACDC113CE0A82F5EBC983A75
          2AFB040467D6CC995BB7250C1A3C58CB7A944D525952F185E77FBDD613B1F070
          5F7854322FCBF1243279771BB35E80E7CA0DDAE391373795725D0B534A644A67
          3B73271B8BD3371F5160D66D057E658B5409E442A67E22A0492034AF4DE95A9A
          5B2223221E3F7E8CD4A75FFFFE58DE8F972F272626221F0A9B1F4E3167C3C8D8
          A74C9902BDE7CE0733727575F5F7F7C7A7E489BFFFBC3E7D7A8FFE6C34719E4F
          1EFFB935616B704808244B3AD0973AFDFCC2C2C25C5C5C0818E7CE9D437CDABF
          7FBFBEBE3E4BA200AA8F8F0FBC1CF265722CDBD8D088F5CC7077EFDDA737D14D
          84104343C3C18307AB5E9A54B7CACA4A68D5810307C86526B621EF41EA3D6DDA
          346CC4DAD2EA4965E5CEC444B08FC49D3B457A6D051A95736B42DE5370BAB2EA
          8DA883FC86A71201AF8B9549AF1E8E67AFDE50F0840CD5EE881A2811A89CEDAD
          BBD8585CB8F980391D52AAA9015DE2EBED6815E8F6A93E8F4FBFA5A4E912A412
          694A72726161216C028C0B2B84E6BACF9C410E5E80DCBA75EB56AD5A456E30AB
          2663840B96F5D75F7F215B240E1DE90BF2701363632C908CE3E6E6E63BC70F52
          20FD010F86828C468C1841C0A8A8A80095C20806CC411F5BDF8B888878EFBDF7
          2068D2ADA5A9199EEDC183078084380F24D4B00F8CC6DA2E99E2E5CB97717171
          CB972FB7B5B5D512D0D5AB579187A1834967E3FABAFABEFDFA624C734B0B0DB1
          33E73D4A99527EFBF18BA656A940E70912FD7F39C37F784662A14967C3E755B5
          143966E00978BA7D1B7DB6686CA0676264F8B4AA06248FDF76DEC3C3749DC57A
          FD9D6C98D768990BD2ACADAA6D0CACF7C99327F8087448C4A8249D61502ABEA0
          F59E37CB852026D00AB6C08C46F75732AF100B854431D9B0AC64DE4AE4711AC9
          F995CC7BE45A170DD97235A57203CCCB8B9CDBBCE8039BE3861FF6B49BAC964B
          C958D37CF6EC594D750D3CB98DAD0D77FB1C78186E2D78D7C91DD73028DEDFAC
          9012C3D2393210972AF8428A87FC49C05D54FB3763B5DE2EEEE8B8817B78F3CE
          A3202E21E4B276EE291F7B29402010683DEFE884B0FD194F47673F6FDF05071E
          7A81500A9952A0DBB331A766349103C5E6D197E5604A34ADE333FFA9808EAE8C
          F04899131B07487C9E42631D0AFA217D544A4B85716E6D9252AAFF2308AC4DB0
          80B1F26A7F1D5EEBAC817B10C97EC4564DD8FEEC41B896257191D0029EFB75ED
          2D6B2E494B513A3A75D45AA48E8AF5DF6D5AF777DE7E9D475D4BE0753C50FB01
          746EFBFFAFB5D7EBF6E7A4FFE7F5B437D3FFB4FDF73FDAF28F6EFF85E71FDDFE
          17FE6E84EF6DF04FB90000000049454E44AE426082}
        HightQuality = False
        Transparent = False
        TransparentColor = clWhite
      end
      object Memo1: TfrxMemoView
        AllowVectorExport = True
        Left = 2.400000000000000000
        Top = 139.600000000000000000
        Width = 70.072476920000000000
        Height = 18.897651670000000000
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
          'Contractor:')
        ParentFont = False
      end
      object Memo2: TfrxMemoView
        AllowVectorExport = True
        Left = 0.999999240000000000
        Top = 0.599999240000000000
        Width = 547.200003810000000000
        Height = 64.320000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -29
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = [ftRight, ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          'Field Measure Book')
        ParentFont = False
      end
      object Memo3: TfrxMemoView
        AllowVectorExport = True
        Left = 41.999999240000000000
        Top = 43.000000000000000000
        Width = 233.272476920000000000
        Height = 18.897651670000000000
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
          'Schedule for Field Measure:')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookScheduled_For_Measure: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 274.000000000000000000
        Top = 43.000000000000000000
        Width = 115.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Scheduled_For_Measure'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Scheduled_For_Measure"]')
        ParentFont = False
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Left = 0.999999240000000000
        Top = 64.800000000000000000
        Width = 739.200000000000000000
        Height = 28.497651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop]
        Fill.BackColor = clSilver
        HAlign = haCenter
        Memo.UTF8W = (
          
            'Lic#: 470191                                                    ' +
            '                         145 Middlefield Court, Brentwood, CA 94' +
            '513 - Tel (925)634-5552 - Fax (925)634-7460 ')
        ParentFont = False
        VAlign = vaCenter
      end
      object Memo5: TfrxMemoView
        AllowVectorExport = True
        Left = 0.999999240000000000
        Top = 93.200000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          'Job Information')
        ParentFont = False
        VAlign = vaCenter
      end
      object Memo6: TfrxMemoView
        AllowVectorExport = True
        Left = 12.000000000000000000
        Top = 161.800000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Job #:')
        ParentFont = False
      end
      object Memo7: TfrxMemoView
        AllowVectorExport = True
        Left = 12.000000000000000000
        Top = 187.600000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Plan:')
        ParentFont = False
      end
      object Memo8: TfrxMemoView
        AllowVectorExport = True
        Left = 2.400000000000000000
        Top = 212.400000000000000000
        Width = 70.072476920000000000
        Height = 18.897651670000000000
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
          'Building #:')
        ParentFont = False
      end
      object Memo9: TfrxMemoView
        AllowVectorExport = True
        Left = 326.400000000000000000
        Top = 139.600000000000000000
        Width = 89.272476920000000000
        Height = 18.897651670000000000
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
          'Project Name:')
        ParentFont = False
      end
      object Memo10: TfrxMemoView
        AllowVectorExport = True
        Left = 355.200000000000000000
        Top = 161.800000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Lot #:')
        ParentFont = False
      end
      object Memo11: TfrxMemoView
        AllowVectorExport = True
        Left = 326.400000000000000000
        Top = 187.600000000000000000
        Width = 89.272476920000000000
        Height = 18.897651670000000000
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
          'Arch. Layout:')
        ParentFont = False
      end
      object Memo12: TfrxMemoView
        AllowVectorExport = True
        Left = 355.200000000000000000
        Top = 212.400000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Release:')
        ParentFont = False
      end
      object Memo13: TfrxMemoView
        AllowVectorExport = True
        Left = 528.000000000000000000
        Top = 212.400000000000000000
        Width = 79.672476920000000000
        Height = 18.897651670000000000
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
          'Garage Loc:')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookContractor: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 139.600000000000000000
        Width = 249.600000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Contractor'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Contractor"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookJobNum: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 161.800000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'JobNum'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."JobNum"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookPlan: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 187.600000000000000000
        Width = 96.000000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Plan'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Plan"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookBuildingNumber: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 212.400000000000000000
        Width = 220.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'BuildingNumber'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."BuildingNumber"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookProjectName: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 139.600000000000000000
        Width = 307.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'ProjectName'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."ProjectName"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookLot_Num: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 161.800000000000000000
        Width = 403.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Lot_Num'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Lot_Num"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookArchitecturalLayout: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 187.600000000000000000
        Width = 288.000000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        DataField = 'ArchitecturalLayout'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Color = clNone
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Frame.Width = 2.000000000000000000
        Fill.BackColor = clLime
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."ArchitecturalLayout"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookpd_Release: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 212.400000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'pd_Release'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."pd_Release"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookGarageLocation: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 607.800000000000000000
        Top = 212.400000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'GarageLocation'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."GarageLocation"]')
        ParentFont = False
      end
      object Memo14: TfrxMemoView
        AllowVectorExport = True
        Left = 9.600000000000000000
        Top = 244.200000000000000000
        Width = 108.472476920000000000
        Height = 18.897651670000000000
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
          'Job Supervisor:')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookJobSuperInfo: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 118.200000000000000000
        Top = 244.200000000000000000
        Width = 403.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'JobSuperInfo'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."JobSuperInfo"]')
        ParentFont = False
      end
      object Line1: TfrxLineView
        AllowVectorExport = True
        Left = -0.000001530000000000
        Top = 38.400000000000000000
        Width = 547.200000000000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line3: TfrxLineView
        AllowVectorExport = True
        Left = 0.000001530000000000
        Top = 240.000006100000000000
        Width = 739.200000000000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object MemofrxDBFieldMeasureBookFieldMeasureBookComments: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Top = 297.600000000000000000
        Width = 739.200000000000000000
        Height = 172.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'FieldMeasureBookComments'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."FieldMeasureBookComments"]')
        ParentFont = False
      end
      object Memo16: TfrxMemoView
        AllowVectorExport = True
        Left = 0.960000000000000000
        Top = 474.800000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          
            ' Project No Site Concerns Required                              ' +
            '       Field Measure Standards')
        ParentFont = False
        VAlign = vaCenter
      end
      object MemofrxDBFieldMeasureBookConcernsList: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 9.000000000000000000
        Top = 508.800000000000000000
        Width = 364.800000000000000000
        Height = 192.000000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'ConcernsList'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."ConcernsList"]')
        ParentFont = False
      end
      object Memo17: TfrxMemoView
        AllowVectorExport = True
        Left = 395.600006100000000000
        Top = 541.800000000000000000
        Width = 326.399969480000000000
        Height = 124.800012210000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '1 Room per Page'
          ''
          'Highlight all Cabinet Areas Measured'
          ''
          'Number Rooms the same as on Contract'
          ''
          'Note Floor Level if Multiple Stories')
        ParentFont = False
      end
      object Memo18: TfrxMemoView
        AllowVectorExport = True
        Left = 0.960000000000000000
        Top = 712.200000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          
            ' Field Engineer Information                                     ' +
            '              Field Engineer Comments')
        ParentFont = False
        VAlign = vaCenter
      end
      object Line4: TfrxLineView
        AllowVectorExport = True
        Left = 384.000024410000000000
        Top = 474.800000000000000000
        Height = 504.960000000000000000
        Color = clBlack
        Frame.Typ = [ftLeft]
      end
      object Memo19: TfrxMemoView
        AllowVectorExport = True
        Left = 105.600000000000000000
        Top = 768.000000000000000000
        Width = 98.872476920000000000
        Height = 18.897651670000000000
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
          'Field Engineer:')
        ParentFont = False
      end
      object Memo20: TfrxMemoView
        AllowVectorExport = True
        Left = 38.400000000000000000
        Top = 813.400000000000000000
        Width = 166.072476920000000000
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
          'Check Field Measure Content:')
        ParentFont = False
      end
      object Memo21: TfrxMemoView
        AllowVectorExport = True
        Left = 86.400000000000000000
        Top = 864.000000000000000000
        Width = 118.072476920000000000
        Height = 18.897651670000000000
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
          'Verified Site Map:')
        ParentFont = False
      end
      object Memo22: TfrxMemoView
        AllowVectorExport = True
        Left = 9.600000000000000000
        Top = 912.400000000000000000
        Width = 194.872476920000000000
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
          'Pictures Taken of All Rooms & Site:')
        ParentFont = False
      end
      object Line5: TfrxLineView
        AllowVectorExport = True
        Left = 204.400006100000000000
        Top = 787.200012210000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Memo23: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 768.000000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Initial')
        ParentFont = False
      end
      object Memo24: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 813.400000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Date')
        ParentFont = False
      end
      object Memo25: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 864.000000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Date')
        ParentFont = False
      end
      object Memo26: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 912.400000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Date')
        ParentFont = False
      end
      object Line6: TfrxLineView
        AllowVectorExport = True
        Left = 204.400000000000000000
        Top = 835.200000000000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line7: TfrxLineView
        AllowVectorExport = True
        Left = 204.400000000000000000
        Top = 883.200000000000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line8: TfrxLineView
        AllowVectorExport = True
        Left = 204.400000000000000000
        Top = 931.200000000000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
    end
  end
  object frxFieldMeasureBookRed: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection, pbWatermarks]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 46002.314095752300000000
    ReportOptions.LastChange = 46008.639855127320000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 1209
    Top = 302
    Datasets = <
      item
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
      MirrorMode = []
      object Memo15: TfrxMemoView
        AllowVectorExport = True
        Left = 0.960000000000000000
        Top = 268.400000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          'Comments')
        ParentFont = False
        VAlign = vaCenter
      end
      object Picture1: TfrxPictureView
        AllowVectorExport = True
        Left = 564.799975590000000000
        Top = 10.199999240000000000
        Width = 169.920000000000000000
        Height = 45.120000000000000000
        Frame.Typ = []
        Picture.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D494844520000008A0000
          002E0802000000786816CB000000017352474200AECE1CE90000000467414D41
          0000B18F0BFC6105000000097048597300000EC300000EC301C76FA864000022
          604944415478DAED5C675454D7DA3ED3188AD23B282AF696581393DC44B15C15
          2C281AAA221D35D108888225160C962F1115C54A5111A9521588B1976822F658
          621223962802D299FA3DE7EC99C39961D0DC6FAD6FADFCB8FBDE857066CF2EEF
          F396E77DF73EE129954AEABFED9FDA78FF85E79FDC6878D0783CDEDBFB292825
          5F13CBB77F452E97F3D183CF57AA9B402078E76A300B8FA2C76597A454604A25
          0F63513AA623DDD8557197A45028F013DFC33F3C756FAC47E3EB4C3701B34876
          34EE206D232BE951F043CEF4D7BD7725FD3F343E3320B30BF2654A6B4CADAF2B
          A9B6BD717FA758EB91C96472B942269592E1F83C2256059F2F3030346037CC6E
          40A950B4B4B6AA36C00CC96386E209F806FAFA647A2220566A72A94C2291E021
          560F712BDB6D0CDDC4F4779935B252562A850CAE356FDED4BD79C3A781571819
          1959595B91D95971E04FA9548A8D600A9148A4A7A7C70A03AB25CAD1505F5F5D
          5D8D15C9E532A34E9DACADAD596522EB44C308AD1209A30E3C7DF55E18C12BD0
          43A1540805423C686C6A7CF5F295802FC0744291D0C1DE81C8156BE00BF84499
          5839B4AA658595D38AAB0930C66E6D950079995CA66F6020140A35E0217B5B1A
          B5F4CAA54BFAFA0602A180E83E79DEB973E77F7DFAA9B7AFAFA595A54A25F97C
          EC61454CEC850B173A1919E121ABC2F8A553E7CE9F8D1EEDE5E3656961C98A0F
          1F9D39757AE5CA956D1BD66C2D2D2D03070F4A48482072548D866D50D4FDFBF7
          0F1F3A7CF1FCF9E6A6261E2D2025A43F7CF8F0790101F80AAB3498E5CC9933B1
          31B158FC5CFFB96161615CFCEADED4A5A424171716D5D5D5090442B9420E29F4
          EBD7CFD3D3D365DCD8B61979BC8A6B15CB972FAFADA9719B3265C5CA15AC7761
          37525DF53AEDE0C1F2F2B2D7AFAB018F80C64DD9D5C96986C7CCE9EEEE1896EB
          90F0B3B5A5252C34ECB7478F0422617474F4BF274E243ACADDFEEA55ABCA4BCB
          4C4C4CBE4B48E8DBAFAF363C186586FB8CD29212F400D42C6602A6410010C78E
          9D89CE3D7B92A1A1233E5EDE274A8E1B191936B7B6B2EE08BF407672A572C4C8
          91893B137BF4E8C16E3B3F37CFD7D7D7D8D818E3035D2D789A9A9A477EF8C1B9
          F3E788205446C6E3A51F3E1C1F1FFFE2E9730C2DC1C298898865D8D9DBAF59BB
          D67DE60CA21F68C7F28EF9FAF8606DD1CB97AD5DBB96C5E6AF177F2D5EB4E8E4
          F7DFE3CBAD8C05635390237E8AC5622F1F9FC8C8082B6B6B32E9C50B1766CE98
          59535DEDEFEF9FB4670FEDD3944A408ECE98E2EAD5AB2B63622B2A2AF0101329
          E40A58074C1506C41708A74C715BBB6E9D8D9D2DD9356013F0F8CD8D4D635D5C
          EEFDF20BC43874D8B0CCEC2C4B4B4BADEDCFF59B93999161626A5A5452327CC4
          701DF078797A959795999A9ADAD8D8C0414182D80114F6F19F7F62654D0D0D13
          264E4C494B25A291CBE4F3E6CE2D3D7EDCD4D4CCCAD6060FC9204D4D4D957FFE
          899DC3114D7275DD9F920C73211F951414060505013C2CCEDCDC5C4AFB136246
          886A145CE5A0C1839376EFA6FD9E5AAC070E1C802C78B4F391191B9BF41F30C0
          D2CABABEAEEED6AD9B5555AF857C9ED8C02071D7AE4993272999A055985F1012
          140417BA242A2A76452CABF5D1514BF7ECD9D3D9886E03070F860AC2C53D7CF8
          B0EAD52B3DA1106E73DB8E1DF302E611BF7FE5D2651F6FEF9A9A6A1F1FDF84C4
          1DC4C1CA950A115F00548202839EFCF158241488F5C403060EB0B7B76F964A1F
          FFF1C7837BF7B0B5C6860618C7EEBD7B3B9B182B18678880DDD2D4EC3679F2BD
          BBBF880DF4DFD4D5CDFF622154470B9EB090D09CCC4C6353D3ECDC9C2143876A
          C71E342F2FAF13C52550C9E494946EDD9C100311221A1A1ACACBCBB77EFB6D4B
          5313C499929A3A6EFC38E2ACE7CDF52F292AEADAA5CB8EA424676767B80BC4CC
          BABAFAD2D213DBB626604DD0F7D4C387468F1943C62F38961F1A1484E810B620
          7CD1E2AF6432695BE4A4CD45091DB4B4B45045001EEFCAE51F610A503D28E967
          2E63E62F5C386AD487B4722895D7AE5DDBB279CBE9933F20000C7AEFFDDC63B9
          248A141516050504C818786256C492791FDE7FE03E6D1AE0B4B5B35DBF216ED2
          E4C9D03618E29D3B77B232B3929393E14CD28F1CB1B3B323FD7FC4BC5E5EB5D5
          D59E3E3EDB7726B2111B6A31C7D7EFE2B9F3423D21BC4854D4521717974EC69D
          F1E9D3CAA75959593B13139B1A1B21A82F172F5EB5E66BC661D23C07CE6DF2C4
          49F7EFDD33108B255299482C4A4E4D45BCE0321AC09375F4A8B985C5D1AC4C58
          986E784A19784ACBCB1DBB386A78C695AB76EFDC259149974446AC58B99285A7
          B8B0B05BB76EB985054E5DBB72FB2F8F5E96BC6F3F44BE383262796C0C795804
          EB090880675B161B13BD6C19A5AB29687DA78501488203024B8A8B21CA71E3C7
          C3444C4C4D280EED81FA07F9CFFBE3F1E32F167DE9E9E5656060A0014F6464CC
          CA1564CC6339B95F2E5C28914ABD7D7CBE4DD8AA35E3C183076D6D6DC78F1FCF
          8E4CC3E349C3E3E5E7BB8DB11E55CFB4B4A82511708836F6F6290753070D1CA4
          35547A7A7AECB2E5929616F8A8CCDC9C810307127C5A18787EB97BD7C8C0005E
          A7B9A579D8C89119994711D4593F111A1C929395656A66969593DDA1F510780A
          8B8B7B38AB620671D3A74EFEE0E7EDD3D4D2EC3BC76FDBF6ED1AF074EF7E3427
          ABA7734FEE424B8A8AE78786C1317AFAFA246CDF461EC2F3040506CA65B2AF22
          236257ACE0F6D7C8BD18CA74F5CAD559336782495AD9D8646666F6EAD39B0498
          B65E3CDEEF8F7E8306F4E8D593C195B6759DF01C3E7408CE4D2A91CC9E3D7BFB
          AE9DC41428754454A9853A7A75040FB4CAF373CF8BE7CEC1E1C76FDE3467CE1C
          9692506ACA875F16CE5F9095998948B528027B54992F0B0FBCBA9E48F4EAD5AB
          A69696E86558D45276DEFF1C1E4AC57B806DE989130173FC5B24AD7E73E76C4D
          4878273C60010B172C8044E01FB66E4B60AD27382808960EEB591A1DADDB7AB0
          67F0113EFFBBEFBE8B8FDB00E9070407C76F8C278C512B7B20E447F5119318E9
          84E7E4C9930173FD311438ABDF9C39B33D3FEFD3A70F7746BE3A392303EA84E7
          C18307D3DDA680B3F5E9DF2F37FF98858545FB25E1F70BE7CE7B7B79412F3FF9
          F4D3F48C2388BB6A7826DEA8B801EEE33EC37DFDBAF5D051F0DBF4F423C346A8
          FCD87F004FF9C993F60EF65CA9CD0F0BCFCBCE46308F5EBE3C6A6914179EEEDD
          BB1F2B2E7474D07086982C3F2F0F228C8E89F92A6289CA7A0A0A117B60DDD33C
          66F8F8F8807AB026C363122F070787010306901D878484E465651B1A1A6C4F4A
          9A3A654A7B59701D1D9D06D0B9A26EEBA97D53EBE13EF3E6F5EBE005702C8E5D
          BA62968F3FFEE8A38F3EEEDBBF1F4932B84C57273C8585855F8484373537CDF0
          9C9594B45BADBAEADC599D0EC2323C66CC0449737474048A4E4E4E2A78FE3DF1
          FAF58AF7860C2D2C2A8C5812712C2707EAF4F1BFFE7530FD3071CB7F0B9EB292
          E3A06D1B376F86A448B6595B5B7BE2C409703E18AC482C86467CF0E18714871A
          601DABD7ADEDE6D40DE40AEBABA9AE397EFC380C1CABC6CE8F6667B33411F084
          04061A191AC9C046E949955C4137343642B5B76DDB46FE04B53D7BEA149434A7
          E0D8C00103B99E8DFD85906C1E83AE9271893AE1412B2B2B5BBCF08BAAAA2A03
          7D030C459250F0B7511F7D04774DF21E551CEF009EE40307562C8B01FDF972C9
          573131315A2E914D1EE003FD7C7C7FF8FE7B6313133821503BD6B9413FFAF6EF
          7FF6FCB9DF1EFD36C3DDFDF5AB5732B9FCEB355F872F58803E61A1A1591947CD
          687872860CD3058FB7B7F7F7274A9197E88BC58837724623C07791D0812F3536
          D40705076FDCB299AC83C0535E5A8AB454CFD090A9F7204A095B9B9B6ADFBC01
          C504E503D75AB7218EA796291430785E4067A34EAD7070120937DED069637DFD
          5CFF79497B92C8B6DDA7BB5F387BD6DACA2ABFB8B857EF5E2A13D14AB659E643
          51448D75C2432CE3D2C54B89DBB641F435B5356483788834404F5F7F71C492C5
          8B1723C1243C5F273C49BB92D6AC5E8DA1229782B22D65293BEB12D9B9FCE7CC
          3D5E5C6CD4B9737E41FE7BEFBFDF06CFB56BFD070F3E5E566A646898949404B6
          2512082C2C2D33B232911DC37A72B3B240AC33B3B3870DD7C5DCBCBDBC4F9695
          C103809B2375E03382C04FF05D18A0EB9429EBE3E2CC2DCCC9CAD4F094818DC0
          7B801761C3A022F8882EA888C5C89FC1D9F0842D34D049497030D63470D0A0A1
          23864B91992ADBB6259148477D3C6AF6E79F9307B367CD3E595E6E61667E242B
          13CBEDA8AAC626F32465690F8F92430164AD92CB3FFE78F9D2A50B172FDEBF7F
          BFB6A68654059142ECDCB96BFA8CE96F716E0753D3A2972E850746D6F2F5D75F
          539A6C826DCDCDCDDE9E5E17CF9FEF646C5C54520CB9B3F0DCAAB8DE6FD0C092
          13C73B75EA8427E0E8674E9DC2A713DD5C91C97C317F41467A3A285F765EEE50
          9DCE0D31ADFC442912C6612346C036E1CD688BA0283CF96CCC98091326088402
          76B7041EA4A574FFE1C3CDCDCCEA1B1A2E5CB880A80807BA3D7107497758A784
          9F6DC43A2606593DA5ABB131E08B855F1C4D4FD71389B76CFDD6D3CB936A5749
          648B9804FB0EE1A1D8C2641BB410E26FBF3ECA2F2840AA51FDFA755373F3F809
          13D20E1D247148273C3F9C3C89FDD6D7D7BB4D9D9A76308D2CA63D424F2B2BA7
          4D9DF6E71F8F9D7BF5CCC9CB45D2DA663D1515FD060D2A395E0295C5C39F7FFA
          C9C7CBBBA1BE5E4E2977ECD881742A3535D584893D1DC2036A60EFE078A2BCD4
          C1D151A7ECC88268D7C7A1067985055DBA744187A0A0A063D939627DFDAFD7AD
          0D0E0E66EA9C142B9A827CA4A5C1B0CBA865CB9675000F8B416A4AEAD2C8489E
          92729D3E6DFFFE7D94AE42AF06541DC41EAEF5207250342D6C2B9C9795962E08
          9FDF585FE7DCBB4F0E725B2BEB8EE081DCDD26B93E7FFEDCC6DE2E2737A767CF
          9E1AAE553D455E5E1E0644EA33C9D535252D95D40F5978FA0E1870A2AC14D643
          CADE9BE3112B360B45A21ECE3D8D0CF46FDDBA2D3632CC063C4386E880C7CBD3
          13D6636D635374BCA4478F1EDA2220EBE090253859C0839E19D959582E1E5EB9
          72C5D7CBFB4D6DAD538FEEC7F20BECEDEDB84E49653D1249C4D2A81524EF5183
          C716DF59007E7DF870FA94A9F03F2203FDBDFBF68F63A2B7821001751F380798
          ACDB9429ECF254F048A54B2222000FABDDD7AF5F078541DA8111F81CAE259548
          278C1B77FBD6ADDE7DFB66E5E6D833850375D5A0C6CBD78785074341B78EE51D
          C3B7BE58FCE5CA55AB284EF05332510091CCC7D3EBD2C58BF873DDFAF52161A1
          E45375ECA91830785011633D64F6FA37759039323C03430326A8F2143C2A272F
          6FE8505DF0C07A4E941C873DE617153A3B3B6B1D3C683578E100FF79C47A101E
          7AF5EA45FAC329651C3E8C99162E5EB46AF52AD605C1FF14E717C0A4B0D6D855
          AB222223743B37702AB5BB4006BE77779248AC8FD42A71E7CE219C45A3555CBB
          1612185459598970B566ED5A5373338AA1BF210181F09F4BA2A2E862B3823E28
          7AF1FC39C86E0F67E7F88D1BB512866B3FFDECE3E5F5BAAA0A693C6CC2D0C888
          86E7C71F7D3EF7ACA9ADF5F5F54DD8B19D982756555E561E30772E3CAF40A4B7
          71CBA659B3677387924AA56B567F9DBC771F3C8653F7EE59B9B98E8E0EE423C0
          3665B2EB0D069E92D21388EE0AA6E80BDB3AF3C3A9007F7FB030FACC49AE1088
          84A006DACC8D80499C9B9D83437E61A1734F67EAAD4D054F41A15337A74CC6D8
          49D8B879E3E66C0F0F1890B9A525F4B17FBF7EAC7B2966541BDDA64E9FEE31CB
          432193B3A3C9E94337A5A9A9E9471F7F4C9244FCACFCF389A7A7E7C37BF71012
          6CECEC0203033F1DFD99AD9D1D98E49933A777EFD953F9C763D0F171E3C7A7A4
          A4743631A668EB290C0E0C92B4B646A86B6E58E7AA152B921277222B40BA83E4
          01B9A19D9D9D542AABB85EB163DBF65B376F02CEE090906F36C693C5FC78F9B2
          AFB70FEDDC603D3B68EB511D09523C30BCB4D45443A463868648DD26BBBA76ED
          DA15C67AF7EEDD8C8C0CB84A32E3A62D5B90BFB3BB43A8739B3419C4BA4FFFFE
          C4B97129DFCA98D85DBB7681E52BE81AB4282BB75DDEA3AE587B96961C475A5A
          505CF44EEBA1CF54FCE6C07AD093580FFB517464D481FDFBB123A414A4C440AC
          01B20B9A1700DD51796AF5611DF17D8D4D4D233FF8E0587E3E124C76F560C30B
          C3C31F3F7E0CEA8819E178B1B7E69616180460065D1C3C78F0DEFDFBA01CC49B
          173253D0CE2D323296B11E88F5C0BE7D6B56AF91C9A4642596D6D6C69D3B6334
          041200832FDADADB1D3D7A946659CC9EAFFC78C5FB73CFEAEAD7BE7E7EC4B991
          71B09ED755AFC3C3C27E38F9BDBE9E18590B783FCDA194CA972F5F926324A95C
          B668F1A298D858227A2258D6B981B9011E23F5091959CF5FCF5FC0101F300553
          814894999DA5BB24EA3E7D7A517EBE836397F29327916ABCD3B979CDF6CC3F96
          07E7565052DCA74F1FD64AEEFF726FC6B4698F9F3C31EADC29FDC891B163C792
          55E6E4E6CEF5F1353230C4B8D89B463984A21A1B1B3FFC68D4F7277F20F0A851
          E3DDBE7D7BED9A35972F5E828B40F04178A7B31FE61C73D4C71FAD8B5BDF9731
          50E836722F44663F6F1FA455312B56AC59B79604073AEC15156DDEB809F18C3E
          CAA2F352059341F11096BB393BC36EC68C1E4D8E7DE10C2F9CBFE0E1EE5E535D
          EDE7EFBF97B012623D4C7BF9EAD5A66FE23151FD9B377266172473403A616B6F
          3F7FC182E09060AC904D27887373F96CF4B59F7E1A3C64C8A933A7D9D8C386C6
          828202386A696BAB502C46701A315CFBBC87FE6DDFBE3DF7EFFE822F83DA5B59
          59A9CED62975D8D53A7D562893930FDCB9751B897D506808A9E7AB8903EFE8E1
          C33FFDFC335CEAA8511F7B787810206EDCB87EF0601A7404DFA5E8759341E953
          6201F26D89A4AB9353F882F96C058CE5AC906979595979F9F77FFCFE3B481194
          D4CECED6C565ACBBC70C7D0303529AE40B04E80AD77A302D15E3BB8C1D3BD9CD
          952D04A055555515171583FABF7AF117F262CC6266663E7CF870F75933E1A054
          A48359CFA3478F5293935B9A5B9030787A7B11091078C8A11C1E601CF8EA07F7
          EF373436E089A9A9D97B43DE777777275E846B1C242C6D4FD8F6FCE9536B5BDB
          2F167D29168B59E55330D111EBDF9BB4FBE1C307C817C3C2C3BB72CAFF2A7818
          67C2C9F8B01A3AE7619831CD4BF0B7F6450E3EA5D19FF3098F7B4EAB54C89803
          472022A4DED5B83CB87D5601356C6C6AD413E9C15373FB939E5AC7C344EBD89A
          05FB1CE1AAB9B94924142107E4B13DD5F36A55015443713204EE68481290C2A3
          BF85B9B9D616A876F3B6EFA0732EADC6C0430321E7F1799C3B2D8CEDD0772818
          B5A211D61E883BB5D6652C8DAA9842A97AC201987944628F00FF6821CFB59EF6
          8513AD7DB6BF5EC31D815BF3D7B97F95F1A9C7D7BA56A025506E794DC7851BCD
          3B4FDCDFB5AE136921C41D536BA9CC23399D0ED042D3B83EC25E9E826EF2799A
          F6A125289D1FB1254B0CAB6486D2F88A82BE42C3F8B70EEE2E71F6A9B52BF6CF
          B728A0CE34B6FD085C4B6527D5297A9D83EB5CB94EFCB89FB2C50E6EA55CE782
          993D2B9452C64484949CFB914ABF98723DF57F6A08E5CC510CB957A481A244CE
          17D1B76EE8BB5AE40CEE6F4A960DAA5CE968DD7DD159106B3F148B2E373F6B3F
          A0C6C905B9C3F6AEC1DF7209F09D1DDAC143299BA5F293576FBFAC6F16AA2F0B
          D2CC5721B73437B53437BBFBF037A140DC368186A03544CBF90881546A696E6C
          616AF2F0F7C7F4C539A0AFEE29974AECCC0C5D460C16A93CAAF66A9F3D7B0696
          0CDA06710C1D3A14ACD2D844E3309B884F2695E5E6E6F6EAD593E40A4ACD5B89
          67CE9CB975EB167D99866948775CC6BA585A5AB21D20EE533FFCD0AF7F7FFA00
          85C1E6C58B17172F5E9C387122921BAE1CAF5EBD0A2D0359200F1175CACACA1E
          FDF61B4F0D15E23F58D274777763633A03BB72E5CAD9B367C57A7A200EC80A9A
          9A9BE9EB73ADAD63C68C19397224BBD4CB972F171717BF7AF5AA4B972EAE9327
          BF3F4423F566E1A15A2492C4FCF34FAAAAF5DAEEC0D141DDC9C1A4AF836DF195
          3B7A42D1DF419BDB64327937078B9ED696276F3E105042101F25C5065585B3A3
          F97CB7CF18C2A5EDD04A4B4B376EDC08CA8E9DC0F79D3E7DBABEBE7ECDDA3574
          AD50134650C7712E2E93A7B8ED3F7080D20C5AF813296A7575F59021438022F4
          E6E6CD9BC063476222438D689F8A04768EDF9CB0F0B0D163C6902F5654544C71
          755B111B1BB6603E77B4B55FAFD1D3D35B16B39CCC8B34002933F8AA9393935C
          2225489B9B9B0706078171E0CF53A74E9594947432346AA8AB0390E3264C3031
          33456EE4E6E6367AF46872F47EF8D0E15D3B774D9C3CD1D1C1F1FEBD7B674E9F
          F6F5F50D5FB8A05DEC61E0D95D7CE9A9363CBCAEF6C6BDED6D4EFCF40BE7F97F
          004F577B0B672B8BD3B71F6AC3235574B7370F99F4890A1EAAADE606855ABC78
          F192254B66CD9AC51253642DD8DB37F1F13CBE063C5B366D06996E6E69C6473D
          7BF5D48A4621C1C1EED3DD27B94E267FB6343507040420455BCD5CA3A197D1DA
          1A1810884CE5D3CF3E234F7EFEF9E7F961E1C8700FA4A6F4EDDB97B05A88326E
          7D9CBE581C111549BA353434040606AE5DBB967B2E4E714820BB86D72F5F0507
          07EFD9B7D792CE55547D2086CA2795737DE720771E4B0E0329EAFCD97350C4A5
          4B97EAE9B739AA7F063C6AB102096F6F6FE8D702E60C914DEEE432796D6DADB9
          85B906CF6E6CF4F2F25EB776EDA143871CBB74F972D1975A21243438C4D5D56D
          EAF4A9A4F8862799194791424158E4B235E0090A0C0A0A0E023CC45090D01C3D
          92616E66F6E88FDF535252C83878BE216E033C150B0FAC27282828262666D020
          D57D1D96C473AF88E0EBCF2B9F868484ECD9B7CFCEDE8EE204C5F3E7CF6F581F
          5772E238C52150ED65F84F818748012E7BF5EAD5E9E9E9A6A6A6DCF8AF935095
          9796EDDEB33B2B3BBBA4B8F82032DE8307C96D484AED24010F52C5899327B15F
          D9B163C7C3FB0FE8CB438C3825AD92A0C040020FE980C0939A9C121F1FEF3777
          0E02093E25414E0B1E9872686828960A0BD3B21EAD653FAB7C1A1A16B62B6997
          A3A3237B6302EDEE9DBB810101090909233FFCA023CB6B830749FBAE42C49E5A
          1606E666A4C0C9CEB8B783CDF12B77F544221EFB06014F55DB67CB043AE1914A
          65DD1C2C7BD95A9FBE755F4009E8DBD1EF8207BEF8D6ED5B3B77EEE4922BADDB
          30ECEFD19151669616CB962DAB7E5DEDE3E3BD3E2E6ED8B0615CCE1616123A6A
          D4A8899326CAF190E2FDF9E7E3846DDBE0F1E8A342069ED696D6E0206DEBD9B7
          676F726ACA85F31722A322D3D2D24821400B1EC44238B7F0F0F07EFDFA313727
          E8D58A84424B2B4B9EDAE0481515F0848486428DC03EB8C88129C46FF8E66866
          E6ACD9B3A64D9BDAB74F5F3173AD478B82AAE091B436679CBA5659DB2C527368
          64A22D727E0FEB4EDDEDAD4E573CA4EF7AF315524A4017BE65129E9E211FF18D
          022BE23319AB8E9784A43269775B0B1323A373B71E084911549D994AA4F26EF6
          E66193FEC567E041A86450E76D8ADF585D531DBF71A352DDD8DB52E4A201FBB0
          AAAA0A8174F3E6CDC4BD2C8B5ED6C9C868C5AA95DC62D7FCF0F08A6B15505BC4
          6DB942FECB9DBBB33FFF7CFD86387A3E8A26F4AD2D2DC141C11AD673E1E2BEBD
          7B77EFDD231289A2A3A331CBBE7DFB30EF37711BF0247269144111CE0DB3C3DF
          9A9999411E78D2DCDC0CA8E2BED9406EDEB0EDD9D367A1212118909C9C721B96
          9A9D9D0DE6F9E0FEFD2E8E5DB0362F6F2FAD348EB96F0E4B91496E3FAF91B736
          F359F554F2143C9181402EE0291B6490A214590CC517E9F195FA42515D0B5D53
          60E0A1E5AED37A90EC1A1B193C7D56557AFD579E402CA2A41CEBD184073265DE
          5AF976F396172FFFDAB47933F7AD074A9DEB70738ECCCC4C50238407D2E1D2C5
          4BFFB3654B724A4AA7CE9DD83E90CBB021C3C68C73618A4ECAA79595494949D0
          FA0913FF4D46E35A0F179E5DBB93C46231B0993D7B3602BB979717341D14392A
          5A750904D4002CC3CFCF0FCE4D21A30B71B0067D0383AE4E5DB5E4AB131EEEBE
          F0C547BFFE5A58509876E820A68B8D8DD5666E4ABAECD8B2B7F8E2D3D76FF484
          EABC8707D9F318CD962B0462018D81420AA7646BD9AB5B975357AE2B614E24E5
          57E8301D7C2093497ADA5938585B9DBEFD88C713099552254F373C2C41CACF3B
          967EE4C8E1F4C3DCD730B4AA23E417B87EFC0ED9426D2191E6A6A698E531DF7E
          F7DD27FFFA84ED0FD1CF9AE93161D2447655C7F2F28E661C4D4D4BD313EB519A
          D440039EA42431439F0A0A0A366DDA949F9F9F96928A6197A84F11010F605BB3
          664DEFDEBDA9B7B68EE061DD00BB2384BD455F2E02CDE9D3B78D0DB2D4A0754F
          D1A54A0E35A02B3A4C59947EC34DAE14F00470085299A2BBB579CF6EB6A77FBA
          05DB12F2940A52CBD7D52472A5838D652F7BCBB3D7EF0A8562BE42A6E8001EB6
          BD7E55356BF6ECB80D7188196DE54E66131427443D7DFAD4C3C303DE9C3EB767
          0E584502E1DD3B77C64F98B06EFD3AB65B7868D8A44993A64E9F46F81C9EFCFA
          EBAF7808CB33B3A08B989296D6A020DDF0003F22BEF9F3E79B9898585958E2EB
          5F452C21D8D7D5D785048740D3E15A557480297BB5AF30BDC5B9B599114FF542
          A0B7A7D7BC808009FF9EA0098F926A964A928A2E3F7B5D2D66A90105D1C1AF2A
          E852335DD7846BA3A47245376B939EDD1C4E5FBD43090CF872295D38D2157828
          26F6F4B43577B2B5387DE30125140B942A6AA0A45983BCBBBD59280D0F5925B3
          42E69F84AD09A565A588C9DC97607EBA7AF5C6CD9BF3E6CD235E6BEFDEBD67CE
          9CD9BD7B37A50E4B7A22BDB367CE2068651CCD40F64EBE0509CEF2F018CFD96D
          5656D6E18387323232F49957FE745ACFDE3D7B9276EF86F51024A00A01F302EA
          EBEAE6CE9D1B1A1E46A62379CF860D1B9C9DDF71ACDC113CE0A82F5EBC983A75
          2AFB040467D6CC995BB7250C1A3C58CB7A944D525952F185E77FBDD613B1F070
          5F7854322FCBF1243279771BB35E80E7CA0DDAE391373795725D0B534A644A67
          3B73271B8BD3371F5160D66D057E658B5409E442A67E22A0492034AF4DE95A9A
          5B2223221E3F7E8CD4A75FFFFE58DE8F972F272626221F0A9B1F4E3167C3C8D8
          A74C9902BDE7CE0733727575F5F7F7C7A7E489BFFFBC3E7D7A8FFE6C34719E4F
          1EFFB935616B704808244B3AD0973AFDFCC2C2C25C5C5C0818E7CE9D437CDABF
          7FBFBEBE3E4BA200AA8F8F0FBC1CF265722CDBD8D088F5CC7077EFDDA737D14D
          84104343C3C18307AB5E9A54B7CACA4A68D5810307C86526B621EF41EA3D6DDA
          346CC4DAD2EA4965E5CEC444B08FC49D3B457A6D051A95736B42DE5370BAB2EA
          8DA883FC86A71201AF8B9549AF1E8E67AFDE50F0840CD5EE881A2811A89CEDAD
          BBD8585CB8F980391D52AAA9015DE2EBED6815E8F6A93E8F4FBFA5A4E912A412
          694A72726161216C028C0B2B84E6BACF9C410E5E80DCBA75EB56AD5A456E30AB
          2663840B96F5D75F7F215B240E1DE90BF2701363632C908CE3E6E6E63BC70F52
          20FD010F86828C468C1841C0A8A8A80095C20806CC411F5BDF8B888878EFBDF7
          2068D2ADA5A9199EEDC183078084380F24D4B00F8CC6DA2E99E2E5CB97717171
          CB972FB7B5B5D512D0D5AB579187A1834967E3FABAFABEFDFA624C734B0B0DB1
          33E73D4A99527EFBF18BA656A940E70912FD7F39C37F784662A14967C3E755B5
          143966E00978BA7D1B7DB6686CA0676264F8B4AA06248FDF76DEC3C3749DC57A
          FD9D6C98D768990BD2ACADAA6D0CACF7C99327F8087448C4A8249D61502ABEA0
          F59E37CB852026D00AB6C08C46F75732AF100B854431D9B0AC64DE4AE4711AC9
          F995CC7BE45A170DD97235A57203CCCB8B9CDBBCE8039BE3861FF6B49BAC964B
          C958D37CF6EC594D750D3CB98DAD0D77FB1C78186E2D78D7C91DD73028DEDFAC
          9012C3D2393210972AF8428A87FC49C05D54FB3763B5DE2EEEE8B8817B78F3CE
          A3202E21E4B276EE291F7B29402010683DEFE884B0FD194F47673F6FDF05071E
          7A81500A9952A0DBB331A766349103C5E6D197E5604A34ADE333FFA9808EAE8C
          F04899131B07487C9E42631D0AFA217D544A4B85716E6D9252AAFF2308AC4DB0
          80B1F26A7F1D5EEBAC817B10C97EC4564DD8FEEC41B896257191D0029EFB75ED
          2D6B2E494B513A3A75D45AA48E8AF5DF6D5AF777DE7E9D475D4BE0753C50FB01
          746EFBFFAFB5D7EBF6E7A4FFE7F5B437D3FFB4FDF73FDAF28F6EFF85E71FDDFE
          17FE6E84EF6DF04FB90000000049454E44AE426082}
        HightQuality = False
        Transparent = False
        TransparentColor = clWhite
      end
      object Memo1: TfrxMemoView
        AllowVectorExport = True
        Left = 2.400000000000000000
        Top = 139.600000000000000000
        Width = 70.072476920000000000
        Height = 18.897651670000000000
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
          'Contractor:')
        ParentFont = False
      end
      object Memo2: TfrxMemoView
        AllowVectorExport = True
        Left = 0.999999240000000000
        Top = 0.599999240000000000
        Width = 547.200003810000000000
        Height = 64.320000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -29
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = [ftRight, ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          'Field Measure Book')
        ParentFont = False
      end
      object Memo3: TfrxMemoView
        AllowVectorExport = True
        Left = 41.999999240000000000
        Top = 43.000000000000000000
        Width = 233.272476920000000000
        Height = 18.897651670000000000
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
          'Schedule for Field Measure:')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookScheduled_For_Measure: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 274.000000000000000000
        Top = 43.000000000000000000
        Width = 115.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Scheduled_For_Measure'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Scheduled_For_Measure"]')
        ParentFont = False
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Left = 0.999999240000000000
        Top = 64.800000000000000000
        Width = 739.200000000000000000
        Height = 28.497651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop]
        Fill.BackColor = clSilver
        HAlign = haCenter
        Memo.UTF8W = (
          
            'Lic#: 470191                                                    ' +
            '                         145 Middlefield Court, Brentwood, CA 94' +
            '513 - Tel (925)634-5552 - Fax (925)634-7460 ')
        ParentFont = False
        VAlign = vaCenter
      end
      object Memo5: TfrxMemoView
        AllowVectorExport = True
        Left = 0.999999240000000000
        Top = 93.200000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          'Job Information')
        ParentFont = False
        VAlign = vaCenter
      end
      object Memo6: TfrxMemoView
        AllowVectorExport = True
        Left = 12.000000000000000000
        Top = 161.800000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Job #:')
        ParentFont = False
      end
      object Memo7: TfrxMemoView
        AllowVectorExport = True
        Left = 12.000000000000000000
        Top = 187.600000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Plan:')
        ParentFont = False
      end
      object Memo8: TfrxMemoView
        AllowVectorExport = True
        Left = 2.400000000000000000
        Top = 212.400000000000000000
        Width = 70.072476920000000000
        Height = 18.897651670000000000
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
          'Building #:')
        ParentFont = False
      end
      object Memo9: TfrxMemoView
        AllowVectorExport = True
        Left = 326.400000000000000000
        Top = 139.600000000000000000
        Width = 89.272476920000000000
        Height = 18.897651670000000000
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
          'Project Name:')
        ParentFont = False
      end
      object Memo10: TfrxMemoView
        AllowVectorExport = True
        Left = 355.200000000000000000
        Top = 161.800000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Lot #:')
        ParentFont = False
      end
      object Memo11: TfrxMemoView
        AllowVectorExport = True
        Left = 326.400000000000000000
        Top = 187.600000000000000000
        Width = 89.272476920000000000
        Height = 18.897651670000000000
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
          'Arch. Layout:')
        ParentFont = False
      end
      object Memo12: TfrxMemoView
        AllowVectorExport = True
        Left = 355.200000000000000000
        Top = 212.400000000000000000
        Width = 60.472476920000000000
        Height = 18.897651670000000000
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
          'Release:')
        ParentFont = False
      end
      object Memo13: TfrxMemoView
        AllowVectorExport = True
        Left = 528.000000000000000000
        Top = 212.400000000000000000
        Width = 79.672476920000000000
        Height = 18.897651670000000000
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
          'Garage Loc:')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookContractor: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 139.600000000000000000
        Width = 249.600000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Contractor'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Contractor"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookJobNum: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 161.800000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'JobNum'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."JobNum"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookPlan: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 187.600000000000000000
        Width = 96.000000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Plan'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Plan"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookBuildingNumber: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 72.400000000000000000
        Top = 212.400000000000000000
        Width = 220.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'BuildingNumber'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."BuildingNumber"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookProjectName: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 139.600000000000000000
        Width = 307.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'ProjectName'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."ProjectName"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookLot_Num: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 161.800000000000000000
        Width = 403.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Lot_Num'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."Lot_Num"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookArchitecturalLayout: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 187.600000000000000000
        Width = 288.000000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        DataField = 'ArchitecturalLayout'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Color = clNone
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Frame.Width = 2.000000000000000000
        Fill.BackColor = clRed
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."ArchitecturalLayout"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookpd_Release: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 416.400000000000000000
        Top = 212.400000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'pd_Release'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."pd_Release"]')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookGarageLocation: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 607.800000000000000000
        Top = 212.400000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'GarageLocation'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."GarageLocation"]')
        ParentFont = False
      end
      object Memo14: TfrxMemoView
        AllowVectorExport = True
        Left = 9.600000000000000000
        Top = 244.200000000000000000
        Width = 108.472476920000000000
        Height = 18.897651670000000000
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
          'Job Supervisor:')
        ParentFont = False
      end
      object MemofrxDBFieldMeasureBookJobSuperInfo: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 118.200000000000000000
        Top = 244.200000000000000000
        Width = 403.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'JobSuperInfo'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."JobSuperInfo"]')
        ParentFont = False
      end
      object Line1: TfrxLineView
        AllowVectorExport = True
        Left = -0.000001530000000000
        Top = 38.400000000000000000
        Width = 547.200000000000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line3: TfrxLineView
        AllowVectorExport = True
        Left = 0.000001530000000000
        Top = 240.000006100000000000
        Width = 739.200000000000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object MemofrxDBFieldMeasureBookFieldMeasureBookComments: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Top = 297.600000000000000000
        Width = 739.200000000000000000
        Height = 172.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'FieldMeasureBookComments'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."FieldMeasureBookComments"]')
        ParentFont = False
      end
      object Memo16: TfrxMemoView
        AllowVectorExport = True
        Left = 0.960000000000000000
        Top = 474.800000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          
            ' Project No Site Concerns Required                              ' +
            '       Field Measure Standards')
        ParentFont = False
        VAlign = vaCenter
      end
      object MemofrxDBFieldMeasureBookConcernsList: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 9.000000000000000000
        Top = 508.800000000000000000
        Width = 364.800000000000000000
        Height = 192.000000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'ConcernsList'
        DataSet = frxDBFieldMeasureBook
        DataSetName = 'frxDBFieldMeasureBook'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBFieldMeasureBook."ConcernsList"]')
        ParentFont = False
      end
      object Memo17: TfrxMemoView
        AllowVectorExport = True
        Left = 395.600006100000000000
        Top = 541.800000000000000000
        Width = 326.399969480000000000
        Height = 124.800012210000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '1 Room per Page'
          ''
          'Highlight all Cabinet Areas Measured'
          ''
          'Number Rooms the same as on Contract'
          ''
          'Note Floor Level if Multiple Stories')
        ParentFont = False
      end
      object Memo18: TfrxMemoView
        AllowVectorExport = True
        Left = 0.960000000000000000
        Top = 712.200000000000000000
        Width = 739.200000000000000000
        Height = 28.800000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftTop, ftBottom]
        Fill.BackColor = 14136213
        Memo.UTF8W = (
          
            ' Field Engineer Information                                     ' +
            '              Field Engineer Comments')
        ParentFont = False
        VAlign = vaCenter
      end
      object Line4: TfrxLineView
        AllowVectorExport = True
        Left = 384.000024410000000000
        Top = 474.800000000000000000
        Height = 504.960000000000000000
        Color = clBlack
        Frame.Typ = [ftLeft]
      end
      object Memo19: TfrxMemoView
        AllowVectorExport = True
        Left = 105.600000000000000000
        Top = 768.000000000000000000
        Width = 98.872476920000000000
        Height = 18.897651670000000000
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
          'Field Engineer:')
        ParentFont = False
      end
      object Memo20: TfrxMemoView
        AllowVectorExport = True
        Left = 38.400000000000000000
        Top = 813.400000000000000000
        Width = 166.072476920000000000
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
          'Check Field Measure Content:')
        ParentFont = False
      end
      object Memo21: TfrxMemoView
        AllowVectorExport = True
        Left = 86.400000000000000000
        Top = 864.000000000000000000
        Width = 118.072476920000000000
        Height = 18.897651670000000000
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
          'Verified Site Map:')
        ParentFont = False
      end
      object Memo22: TfrxMemoView
        AllowVectorExport = True
        Left = 9.600000000000000000
        Top = 912.400000000000000000
        Width = 194.872476920000000000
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
          'Pictures Taken of All Rooms & Site:')
        ParentFont = False
      end
      object Line5: TfrxLineView
        AllowVectorExport = True
        Left = 204.400006100000000000
        Top = 787.200012210000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Memo23: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 768.000000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Initial')
        ParentFont = False
      end
      object Memo24: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 813.400000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Date')
        ParentFont = False
      end
      object Memo25: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 864.000000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Date')
        ParentFont = False
      end
      object Memo26: TfrxMemoView
        AllowVectorExport = True
        Left = 325.000000000000000000
        Top = 912.400000000000000000
        Width = 41.272476920000000000
        Height = 18.897651670000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Date')
        ParentFont = False
      end
      object Line6: TfrxLineView
        AllowVectorExport = True
        Left = 204.400000000000000000
        Top = 835.200000000000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line7: TfrxLineView
        AllowVectorExport = True
        Left = 204.400000000000000000
        Top = 883.200000000000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line8: TfrxLineView
        AllowVectorExport = True
        Left = 204.400000000000000000
        Top = 931.200000000000000000
        Width = 115.199993900000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
    end
  end
  object qryBidandMerch: TADODataSet
    Connection = dmProjectDetails.conMPCS
    CursorType = ctStatic
    Filter = 'EmployeeStatus = '#39'Active'#39
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'EL.PCTUserID As UserID'#13#10#9',EL.ID AS EmployeeID'#13#10#9',EL.Fi' +
      'rstName'#13#10#9',EL.FullName'#13#10#9',EL.Department'#13#10#9',EL.JobTitle'#13#10#9',ISNULL' +
      '(U.ProductionBidandMerch,0) AS BidandMerchPM'#13#10#9',ISNULL(U.Product' +
      'ionOP,0) AS OrderProcessingPM'#13#10#9',ISNULL(U.ProductionDES,0) AS PC' +
      'TDesigner'#13#10#9',EL.EmployeeStatus'#13#10'FROM gasBinder.dbo.Users U'#13#10#9'INN' +
      'ER JOIN HR.dbo.vEmployeeList EL ON  EL.PCTUserID = U.UserID'#13#10'WHE' +
      'RE ISNULL(U.ProductionBidandMerch,0) = 1 AND  EL.ID IN (SELECT E' +
      'mployeeID FROM DesEngDeptEmployees WHERE DepartmentID = 11) AND ' +
      'EL.EmployeeStatus = '#39'ACTIVE'#39#13#10'ORDER BY EL.PCTUserID'#13#10
    Parameters = <>
    Left = 40
    Top = 435
  end
  object dsBidandMerch: TDataSource
    DataSet = qryBidandMerch
    Left = 72
    Top = 435
  end
  object cmdCreatePOs: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID'#13#10#13#10'IF OBJECT_ID('#39'tempdb..#SourceData'#39') IS NOT NULL'#13#10'    DROP ' +
      'TABLE #SourceData;'#13#10#13#10'CREATE TABLE #SourceData'#13#10#9'('#13#10#9#9'VendorID I' +
      'NT,'#13#10#9#9'JobID INT,'#13#10#9#9'UOM VARCHAR(10),'#13#10#9#9'PartNumber VARCHAR(50),' +
      #13#10#9#9'Description VARCHAR(100),'#13#10#9#9'Cost DECIMAL(18,2)'#13#10#9');'#13#10#13#10'INSE' +
      'RT INTO #SourceData (VendorID, JobID, UOM, PartNumber, Descripti' +
      'on, Cost)'#13#10'SELECT VendorID, @JOBID, '#39'Qty'#39', MTO.PartNumber, Mater' +
      'ial, Cost'#13#10'FROM'#13#10#9'(SELECT LSV.JobID'#13#10#9#9',SKU.HardwareID1 AS Hardw' +
      'areID'#13#10#9#9',PR1.ProductID'#13#10#9#9',PR1.VendorID'#13#10#9#9',PR1.PartNumber'#13#10#9#9',' +
      'HF1.Description AS Material'#13#10#9#9',V1.CompanyName As VendorName'#13#10#9#9 +
      ',(SELECT TOP 1 Cost FROM Hardware.dbo.SKUCosts WHERE SKUID = SKU' +
      '.HardwareID1 AND CAST(EffectiveDate AS DATE) <= CAST(GETDATE() A' +
      'S DATE) ORDER BY EffectiveDate DESC) AS Cost'#13#10#9#9',SKU.HardwareID1' +
      #13#10#9'FROM CompanyOptions.dbo.LotSelectionVersions LSV'#13#10#9#9'INNER JOI' +
      'N CompanyOptions.dbo.LotHardwareChoices1 LHC1 ON LHC1.JobID = LS' +
      'V.JobID AND LHC1.VersionID = LSV.ID'#13#10#9#9'INNER JOIN CompanyOptions' +
      '.dbo.LotHardwareChoices2 LHC2 ON LHC2.JobID = LSV.JobID AND LHC2' +
      '.VersionID = LSV.ID'#13#10#9#9'INNER JOIN mpcs.dbo.ChoiceHardwareStyleSi' +
      'zeCenter SSC ON SSC.StyleID = LHC1.StyleID AND SSC.SizeID = LHC1' +
      '.SizeID AND SSC.CenterID = LHC1.CenterID'#13#10#9#9'INNER JOIN mpcs.dbo.' +
      'ChoiceHardwareSKUs SKU ON SKU.HardwareChoiceID = SSC.ID AND SKU.' +
      'HardwareFinishID = LHC2.FinishID'#13#10#9#9'LEFT OUTER JOIN Hardware.dbo' +
      '.SKUs PR1 ON PR1.ID = SKU.HardwareID1 '#13#10#9#9'LEFT OUTER JOIN Hardwa' +
      're.dbo.ProductFinishes PF1 ON PF1.ProductID = PR1.ProductID AND ' +
      'PF1.HardwareFinishID = PR1.ProductFinishID'#13#10#9#9'LEFT OUTER JOIN Ha' +
      'rdware.dbo.HardwareFinishes HF1 ON HF1.ID = PF1.HardwareFinishID' +
      #13#10#9#9'LEFT OUTER JOIN mpcs.dbo.Vendor V1 ON V1.VendorID = PR1.Vend' +
      'orID'#13#10#9#9'LEFT OUTER JOIN Hardware.dbo.SKUs PR2 ON PR2.ID = SKU.Ha' +
      'rdwareID2'#13#10#9#9'LEFT OUTER JOIN Hardware.dbo.ProductFinishes PF2 ON' +
      ' PF2.ProductID = PR2.ProductID AND PF2.HardwareFinishID = PR2.Pr' +
      'oductFinishID'#13#10#9#9'LEFT OUTER JOIN Hardware.dbo.HardwareFinishes H' +
      'F2 ON HF2.ID = PF2.HardwareFinishID'#13#10#9#9'LEFT OUTER JOIN mpcs.dbo.' +
      'Vendor V2 ON V2.VendorID = PR2.VendorID'#13#10#9'WHERE LSV.FinalVersion' +
      'Date IS NOT NULL AND LSV.JobID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT LSV' +
      '.JobID'#13#10#9#9',SKU.HardwareID2'#13#10#9#9',PR2.ProductID'#13#10#9#9',PR2.VendorID'#13#10#9 +
      #9',PR2.PartNumber'#13#10#9#9',HF2.Description AS Part2Finish'#13#10#9#9',V2.Compa' +
      'nyName As Part2VendorName'#13#10#9#9',(SELECT TOP 1 Cost FROM Hardware.d' +
      'bo.SKUCosts WHERE SKUID = SKU.HardwareID2 AND CAST(EffectiveDate' +
      ' AS DATE) <= CAST(GETDATE() AS DATE) ORDER BY EffectiveDate DESC' +
      ') AS Cost2'#13#10#9#9',SKU.HardwareID2'#13#10#9'FROM CompanyOptions.dbo.LotSele' +
      'ctionVersions LSV'#13#10#9#9'INNER JOIN CompanyOptions.dbo.LotHardwareCh' +
      'oices1 LHC1 ON LHC1.JobID = LSV.JobID AND LHC1.VersionID = LSV.I' +
      'D'#13#10#9#9'INNER JOIN CompanyOptions.dbo.LotHardwareChoices2 LHC2 ON L' +
      'HC2.JobID = LSV.JobID AND LHC2.VersionID = LSV.ID'#13#10#9#9'INNER JOIN ' +
      'mpcs.dbo.ChoiceHardwareStyleSizeCenter SSC ON SSC.StyleID = LHC1' +
      '.StyleID AND SSC.SizeID = LHC1.SizeID AND SSC.CenterID = LHC1.Ce' +
      'nterID'#13#10#9#9'INNER JOIN mpcs.dbo.ChoiceHardwareSKUs SKU ON SKU.Hard' +
      'wareChoiceID = SSC.ID AND SKU.HardwareFinishID = LHC2.FinishID'#13#10 +
      #9#9'LEFT OUTER JOIN Hardware.dbo.SKUs PR1 ON PR1.ID = SKU.Hardware' +
      'ID1 '#13#10#9#9'LEFT OUTER JOIN Hardware.dbo.ProductFinishes PF1 ON PF1.' +
      'ProductID = PR1.ProductID AND PF1.HardwareFinishID = PR1.Product' +
      'FinishID'#13#10#9#9'LEFT OUTER JOIN Hardware.dbo.HardwareFinishes HF1 ON' +
      ' HF1.ID = PF1.HardwareFinishID'#13#10#9#9'LEFT OUTER JOIN mpcs.dbo.Vendo' +
      'r V1 ON V1.VendorID = PR1.VendorID'#13#10#9#9'LEFT OUTER JOIN Hardware.d' +
      'bo.SKUs PR2 ON PR2.ID = SKU.HardwareID2'#13#10#9#9'LEFT OUTER JOIN Hardw' +
      'are.dbo.ProductFinishes PF2 ON PF2.ProductID = PR2.ProductID AND' +
      ' PF2.HardwareFinishID = PR2.ProductFinishID'#13#10#9#9'LEFT OUTER JOIN H' +
      'ardware.dbo.HardwareFinishes HF2 ON HF2.ID = PF2.HardwareFinishI' +
      'D'#13#10#9#9'LEFT OUTER JOIN mpcs.dbo.Vendor V2 ON V2.VendorID = PR2.Ven' +
      'dorID'#13#10#9'WHERE LSV.FinalVersionDate IS NOT NULL AND LSV.JobID = @' +
      'JOBID'#13#10#9') MTO'#13#10'WHERE MTO.PartNumber IS NOT NULL'#13#10#13#10#13#10'INSERT INTO' +
      ' #SourceData VALUES (1001, 417139, '#39'Qty'#39', '#39'TK111NSB'#39', '#39'New Item'#39 +
      ', 10)'#13#10'INSERT INTO #SourceData VALUES (1001, 417140, '#39'Qty'#39', '#39'TK1' +
      '12NSB'#39', '#39'New Item'#39', 20)'#13#10#13#10'DECLARE @ITEMCOUNT INT'#13#10#13#10'SELECT @ITE' +
      'MCOUNT = (SELECT COUNT(*) FROM #SourceData)'#13#10#13#10'IF @ITEMCOUNT > 0' +
      #13#10'BEGIN'#13#10#13#10#9'DECLARE @POHeaderMap TABLE'#13#10#9'('#13#10#9#9'POHeaderID INT,'#13#10#9 +
      #9'VendorID   INT,'#13#10#9#9'JobID      INT'#13#10#9');'#13#10#13#10#9'-- Existing headers'#13 +
      #10#9'INSERT INTO @POHeaderMap'#13#10#9'('#13#10#9#9'POHeaderID,'#13#10#9#9'VendorID,'#13#10#9#9'Jo' +
      'bID'#13#10#9')'#13#10#9'SELECT'#13#10#9#9'ID,'#13#10#9#9'VendorID,'#13#10#9#9'JobID'#13#10#9'FROM POHeaders'#13#10 +
      #9'WHERE EXISTS'#13#10#9'('#13#10#9#9'SELECT 1'#13#10#9#9'FROM #SourceData s'#13#10#9#9'WHERE s.V' +
      'endorID = POHeaders.VendorID'#13#10#9#9'  AND s.JobID = POHeaders.JobID'#13 +
      #10#9');'#13#10#13#10#9'-- New headers'#13#10#9'INSERT INTO POHeaders'#13#10#9'('#13#10#9#9'VendorID,' +
      #13#10#9#9'JobID'#13#10#9')'#13#10#9'OUTPUT'#13#10#9#9'INSERTED.ID,'#13#10#9#9'INSERTED.VendorID,'#13#10#9#9 +
      'INSERTED.JobID'#13#10#9'INTO @POHeaderMap'#13#10#9'SELECT DISTINCT'#13#10#9#9's.Vendor' +
      'ID,'#13#10#9#9's.JobID'#13#10#9'FROM #SourceData s'#13#10#9'WHERE NOT EXISTS'#13#10#9'('#13#10#9#9'SE' +
      'LECT 1'#13#10#9#9'FROM POHeaders h'#13#10#9#9'WHERE h.VendorID = s.VendorID'#13#10#9#9' ' +
      ' AND h.JobID = s.JobID'#13#10#9');'#13#10#13#10#9'-- New items only'#13#10#9'INSERT INTO ' +
      'POItems'#13#10#9'('#13#10#9#9'POHeaderID,'#13#10#9#9'PartNumber,'#13#10#9#9'Cost'#13#10#9')'#13#10#9'SELECT'#13#10 +
      #9#9'm.POHeaderID,'#13#10#9#9's.PartNumber,'#13#10#9#9's.Cost'#13#10#9'FROM #SourceData s'#13 +
      #10#9'INNER JOIN @POHeaderMap m'#13#10#9#9'ON m.VendorID = s.VendorID'#13#10#9'   A' +
      'ND m.JobID = s.JobID'#13#10#9'WHERE NOT EXISTS'#13#10#9'('#13#10#9#9'SELECT 1'#13#10#9#9'FROM ' +
      'POItems i'#13#10#9#9'WHERE i.POHeaderID = m.POHeaderID'#13#10#9#9'  AND i.PartNu' +
      'mber = s.PartNumber'#13#10#9');'#13#10#13#10'END'#13#10#13#10'DROP TABLE #SourceData'#13#10
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 849
    Top = 547
  end
  object qryHardwareSelectedCount: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      #9'SELECT COUNT(LSV.JobID) AS HardwareOptions'#13#10#9'FROM CompanyOption' +
      's.dbo.LotSelectionVersions LSV'#13#10#9#9'INNER JOIN CompanyOptions.dbo.' +
      'LotHardwareChoices1 LHC1 ON LHC1.JobID = LSV.JobID AND LHC1.Vers' +
      'ionID = LSV.ID'#13#10#9#9'INNER JOIN CompanyOptions.dbo.LotHardwareChoic' +
      'es2 LHC2 ON LHC2.JobID = LSV.JobID AND LHC2.VersionID = LSV.ID'#13#10 +
      #9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyleSizeCenter SSC ON ' +
      'SSC.StyleID = LHC1.StyleID AND SSC.SizeID = LHC1.SizeID AND SSC.' +
      'CenterID = LHC1.CenterID'#13#10#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardw' +
      'areSKUs SKU ON SKU.HardwareChoiceID = SSC.ID AND SKU.HardwareFin' +
      'ishID = LHC2.FinishID'#13#10#9#9'LEFT OUTER JOIN Hardware.dbo.SKUs PR1 O' +
      'N PR1.ID = SKU.HardwareID1 '#13#10#9#9'LEFT OUTER JOIN Hardware.dbo.Prod' +
      'uctFinishes PF1 ON PF1.ProductID = PR1.ProductID AND PF1.Hardwar' +
      'eFinishID = PR1.ProductFinishID'#13#10#9#9'LEFT OUTER JOIN Hardware.dbo.' +
      'HardwareFinishes HF1 ON HF1.ID = PF1.HardwareFinishID'#13#10#9#9'LEFT OU' +
      'TER JOIN mpcs.dbo.Vendor V1 ON V1.VendorID = PR1.VendorID'#13#10#9#9'LEF' +
      'T OUTER JOIN Hardware.dbo.SKUs PR2 ON PR2.ID = SKU.HardwareID2'#13#10 +
      #9#9'LEFT OUTER JOIN Hardware.dbo.ProductFinishes PF2 ON PF2.Produc' +
      'tID = PR2.ProductID AND PF2.HardwareFinishID = PR2.ProductFinish' +
      'ID'#13#10#9#9'LEFT OUTER JOIN Hardware.dbo.HardwareFinishes HF2 ON HF2.I' +
      'D = PF2.HardwareFinishID'#13#10#9#9'LEFT OUTER JOIN mpcs.dbo.Vendor V2 O' +
      'N V2.VendorID = PR2.VendorID'#13#10#9'WHERE LSV.FinalVersionDate IS NOT' +
      ' NULL '#13#10#9#9'AND LSV.JobID = :JobID'#13#10#9#9'AND PR1.PartNumber IS NOT NU' +
      'LL'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 817
    Top = 547
  end
  object datJobFieldMeasure: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datJobFieldMeasureNewRecord
    CommandText = 'SELECT *'#13#10'FROM JobFieldMeasures'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 1117
    Top = 654
  end
  object dsJobFieldMeasure: TDataSource
    DataSet = datJobFieldMeasure
    Left = 1150
    Top = 654
  end
end
