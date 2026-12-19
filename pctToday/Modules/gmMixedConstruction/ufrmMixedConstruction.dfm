object frmMixedConstruction: TfrmMixedConstruction
  Left = 0
  Top = 0
  Caption = 'Mixed Construction'
  ClientHeight = 856
  ClientWidth = 1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1099
    Height = 109
    Align = alTop
    AutoDrag = False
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
    object lblFinalDate: TLabel
      Left = 432
      Top = 27
      Width = 73
      Height = 15
      Caption = 'Finalized Date'
    end
    object lblFinalAmount: TLabel
      Left = 411
      Top = 54
      Width = 93
      Height = 15
      Caption = 'Finalized Amount'
    end
    object lblFinalLF: TLabel
      Left = 444
      Top = 81
      Width = 61
      Height = 15
      Caption = 'Finalized LF'
    end
    object Label36: TLabel
      Left = 653
      Top = 27
      Width = 76
      Height = 15
      Caption = 'Mfg Start Date'
    end
    object lblJobnum: TcxLabel
      Left = 56
      Top = 24
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
      Transparent = True
    end
    object lblSalesRep: TcxLabel
      Left = 229
      Top = 24
      Caption = 'Rep'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 1
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 27
      Top = 51
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 2
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 32
      Top = 78
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object edtFinalizedAmount: TcxDBCurrencyEdit
      Left = 511
      Top = 50
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 84
    end
    object edtFinalizedLF: TcxDBTextEdit
      Left = 511
      Top = 77
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 84
    end
    object cxLabel1: TcxLabel
      Left = 795
      Top = 78
      Caption = 'Construct. Type'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 6
      Transparent = True
    end
    object edtConstructionType: TcxDBTextEdit
      Left = 888
      Top = 77
      TabStop = False
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object lblClosedbyMfg: TcxLabel
      Left = 872
      Top = 24
      Caption = 'Closed by Mfg'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 8
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Left = 149
      Top = 24
      Caption = 'Part'
      ParentColor = False
      Style.Color = clBtnFace
      StyleDisabled.BorderStyle = ebsNone
      TabOrder = 9
      Transparent = True
    end
    object edtFinalizedDate: TcxDBTextEdit
      Left = 511
      Top = 23
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 84
    end
    object edtMfgStartDate: TcxDBTextEdit
      Left = 735
      Top = 23
      TabStop = False
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 84
    end
    object edtClosedByMfg: TcxDBTextEdit
      Left = 959
      Top = 23
      TabStop = False
      DataBinding.DataField = 'Closed_by_Mfg'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 84
    end
    object edtJobNum: TcxDBTextEdit
      Left = 94
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 50
    end
    object edtPart: TcxDBTextEdit
      Left = 180
      Top = 22
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 35
    end
    object edtSalesRep: TcxDBTextEdit
      Left = 259
      Top = 22
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 35
    end
    object edtContractor: TcxDBTextEdit
      Left = 94
      Top = 51
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobData
      Enabled = False
      ParentShowHint = False
      Properties.Alignment.Horz = taCenter
      ShowHint = False
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 200
    end
    object edtJobName: TcxDBTextEdit
      Left = 95
      Top = 77
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 200
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 109
    Width = 1099
    Height = 747
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Parts'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object pnlMain: TPanel
      Left = 1
      Top = 24
      Width = 839
      Height = 716
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object ToolBar1: TToolBar
        Left = 0
        Top = 0
        Width = 839
        Height = 51
        ButtonHeight = 54
        ButtonWidth = 43
        Caption = 'ToolBar1'
        Images = dmMixedConstruction.cxImageList1
        ShowCaptions = True
        TabOrder = 0
        object btnSave: TToolButton
          Left = 0
          Top = 0
          Action = acSave
        end
        object ToolButton2: TToolButton
          Left = 43
          Top = 0
          Action = acCancel
          Style = tbsTextButton
        end
      end
      object grdParts: TcxGrid
        Left = 0
        Top = 51
        Width = 839
        Height = 665
        Align = alClient
        TabOrder = 1
        RootLevelOptions.DetailTabsPosition = dtpTop
        OnActiveTabChanged = grdPartsActiveTabChanged
        object tvMain: TcxGridDBTableView
          OnDblClick = tvMainDblClick
          FindPanel.Behavior = fcbFilter
          FindPanel.DisplayMode = fpdmAlways
          OnEditing = tvMainEditing
          OnEditValueChanged = tvMainEditValueChanged
          DataController.DataSource = dsMain
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'PartID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvMainPart
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Column = tvMainTotalPartQty
            end>
          NewItemRow.InfoText = 'Click here to add a new Part'
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmMixedConstruction.styOdd
          Styles.Header = dmMixedConstruction.styBold
          object tvMainConstructionTypeID: TcxGridDBColumn
            DataBinding.FieldName = 'ConstructionTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Properties.ReadOnly = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvMainConstructionType: TcxGridDBColumn
            Caption = 'Construction Type'
            DataBinding.FieldName = 'ConstructionType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 100
          end
          object tvMainPartTypeID: TcxGridDBColumn
            DataBinding.FieldName = 'PartTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Properties.ReadOnly = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvMainPartType: TcxGridDBColumn
            DataBinding.FieldName = 'PartType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 250
          end
          object tvMainPartID: TcxGridDBColumn
            DataBinding.FieldName = 'PartID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Properties.ReadOnly = True
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvMainPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 250
          end
          object tvMainTotalPartQty: TcxGridDBColumn
            Caption = 'Part Qty'
            DataBinding.FieldName = 'TotalPartQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;-,0.0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvMainComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxMemoProperties'
            HeaderAlignmentHorz = taCenter
            Width = 350
          end
          object tvMainDisplaySequence: TcxGridDBColumn
            Caption = 'Display Sequence'
            DataBinding.FieldName = 'DisplaySequence'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
        end
        object tvFinishes: TcxGridDBTableView
          FindPanel.Behavior = fcbFilter
          FindPanel.DisplayMode = fpdmAlways
          OnEditing = tvFinishesEditing
          OnFocusedRecordChanged = tvFinishesFocusedRecordChanged
          DataController.DataSource = dsFinishes
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvFinishesFinishType
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Column = tvFinishesTotalPartQty
            end>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmMixedConstruction.styOdd
          Styles.Header = dmMixedConstruction.styBold
          object tvFinishesConstructionTypeID: TcxGridDBColumn
            Caption = 'Construction Type ID'
            DataBinding.FieldName = 'ConstructionTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvFinishesConstructionType: TcxGridDBColumn
            Caption = 'Construction Type'
            DataBinding.FieldName = 'ConstructionType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 100
          end
          object tvFinishesPartTypeID: TcxGridDBColumn
            Caption = 'Part Type ID'
            DataBinding.FieldName = 'PartTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvFinishesPartType: TcxGridDBColumn
            Caption = 'Part Type'
            DataBinding.FieldName = 'PartType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 100
          end
          object tvFinishesPartID: TcxGridDBColumn
            Caption = 'Part ID'
            DataBinding.FieldName = 'PartID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvFinishesPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 200
          end
          object tvFinishesFinishType: TcxGridDBColumn
            Caption = 'Finish Type'
            DataBinding.FieldName = 'FinishType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 120
          end
          object tvFinishesFinishesID: TcxGridDBColumn
            Caption = 'Wood | Finish | Color'
            DataBinding.FieldName = 'FinishesID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'FinishesID'
            Properties.ListColumns = <
              item
                FieldName = 'Finish'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsFinish
            HeaderAlignmentHorz = taCenter
            Width = 200
          end
          object tvFinishesCalculated: TcxGridDBColumn
            DataBinding.FieldName = 'Calculated'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            VisibleForCustomization = False
            Width = 65
          end
          object tvFinishesDisplaySequence: TcxGridDBColumn
            Caption = 'Display Sequence'
            DataBinding.FieldName = 'DisplaySequence'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvFinishesTotalPartQty: TcxGridDBColumn
            Caption = 'Part Qty'
            DataBinding.FieldName = 'TotalPartQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;-,0.0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvFinishesComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxMemoProperties'
            HeaderAlignmentHorz = taCenter
            Width = 252
          end
        end
        object tvWood: TcxGridDBTableView
          FindPanel.Behavior = fcbFilter
          FindPanel.DisplayMode = fpdmAlways
          OnEditing = tvWoodEditing
          DataController.DataSource = dsWood
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvWoodPart
            end
            item
              Format = ',0.0;,-0.0'
              Kind = skSum
              Column = tvWoodTotalPartQty
            end>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmMixedConstruction.styOdd
          Styles.Header = dmMixedConstruction.styBold
          object tvWoodConstructionTypeID: TcxGridDBColumn
            Caption = 'Construction Type ID'
            DataBinding.FieldName = 'ConstructionTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvWoodConstructionType: TcxGridDBColumn
            Caption = 'Construction Type'
            DataBinding.FieldName = 'ConstructionType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 100
          end
          object tvWoodPartTypeID: TcxGridDBColumn
            Caption = 'Part Type ID'
            DataBinding.FieldName = 'PartTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvWoodPartType: TcxGridDBColumn
            Caption = 'Part Type'
            DataBinding.FieldName = 'PartType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 150
          end
          object tvWoodPartID: TcxGridDBColumn
            Caption = 'Part ID'
            DataBinding.FieldName = 'PartID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvWoodPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 250
          end
          object tvWoodTotalPartQty: TcxGridDBColumn
            Caption = 'Part Qty'
            DataBinding.FieldName = 'TotalPartQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;-,0.0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvWoodComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxMemoProperties'
            HeaderAlignmentHorz = taCenter
            Width = 350
          end
          object tvWoodCalculated: TcxGridDBColumn
            DataBinding.FieldName = 'Calculated'
            Visible = False
            Options.Focusing = False
            VisibleForCustomization = False
            Width = 55
          end
          object tvWoodDisplaySequence: TcxGridDBColumn
            Caption = 'Display Sequence'
            DataBinding.FieldName = 'DisplaySequence'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            Options.Focusing = False
            Width = 55
          end
        end
        object tvPanels: TcxGridDBTableView
          FindPanel.Behavior = fcbFilter
          FindPanel.DisplayMode = fpdmAlways
          OnEditing = tvPanelsEditing
          DataController.DataSource = dsPanels
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvPanelsPart
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Column = tvPanelsTotalPartQty
            end>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmMixedConstruction.styOdd
          Styles.Header = dmMixedConstruction.styBold
          object tvPanelsConstructionTypeID: TcxGridDBColumn
            DataBinding.FieldName = 'ConstructionTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvPanelsConstructionType: TcxGridDBColumn
            Caption = 'Construction Type'
            DataBinding.FieldName = 'ConstructionType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 100
          end
          object tvPanelsPartTypeID: TcxGridDBColumn
            DataBinding.FieldName = 'PartTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvPanelsPartType: TcxGridDBColumn
            Caption = 'Part Type'
            DataBinding.FieldName = 'PartType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 150
          end
          object tvPanelsPartID: TcxGridDBColumn
            DataBinding.FieldName = 'PartID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvPanelsPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 250
          end
          object tvPanelsTotalPartQty: TcxGridDBColumn
            Caption = 'Part Qty'
            DataBinding.FieldName = 'TotalPartQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;1,0.0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvPanelsComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxMemoProperties'
            HeaderAlignmentHorz = taCenter
            Width = 350
          end
          object tvPanelsCalculated: TcxGridDBColumn
            DataBinding.FieldName = 'Calculated'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            VisibleForCustomization = False
            Width = 55
          end
          object tvPanelsDisplaySequence: TcxGridDBColumn
            DataBinding.FieldName = 'DisplaySequence'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
        end
        object tvHardware: TcxGridDBTableView
          FindPanel.Behavior = fcbFilter
          FindPanel.DisplayMode = fpdmAlways
          OnEditing = tvHardwareEditing
          DataController.DataSource = dsHardware
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvHardwarePart
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Column = tvHardwareTotalPartQty
            end>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmMixedConstruction.styOdd
          Styles.Header = dmMixedConstruction.styBold
          object tvHardwareConstructionTypeID: TcxGridDBColumn
            Caption = 'Construction Type ID'
            DataBinding.FieldName = 'ConstructionTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvHardwareConstructionType: TcxGridDBColumn
            Caption = 'Construction Type'
            DataBinding.FieldName = 'ConstructionType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 100
          end
          object tvHardwarePartTypeID: TcxGridDBColumn
            Caption = 'Part Type ID'
            DataBinding.FieldName = 'PartTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvHardwarePartType: TcxGridDBColumn
            Caption = 'Part Type'
            DataBinding.FieldName = 'PartType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 150
          end
          object tvHardwarePartID: TcxGridDBColumn
            Caption = 'Part ID'
            DataBinding.FieldName = 'PartID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvHardwarePart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 250
          end
          object tvHardwareTotalPartQty: TcxGridDBColumn
            Caption = 'Part Qty'
            DataBinding.FieldName = 'TotalPartQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;-,0.0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvHardwareComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxMemoProperties'
            HeaderAlignmentHorz = taCenter
            Width = 350
          end
          object tvHardwareCalculated: TcxGridDBColumn
            DataBinding.FieldName = 'Calculated'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            VisibleForCustomization = False
            Width = 55
          end
          object tvHardwareDisplaySequence: TcxGridDBColumn
            Caption = 'Display Sequence'
            DataBinding.FieldName = 'DisplaySequence'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
        end
        object tvMiscTasks: TcxGridDBTableView
          FindPanel.Behavior = fcbFilter
          FindPanel.DisplayMode = fpdmAlways
          OnEditing = tvMiscTasksEditing
          DataController.DataSource = dsMiscTasks
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvMiscTasksPart
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Column = tvMiscTasksTotalPartQty
            end>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmMixedConstruction.styOdd
          Styles.Header = dmMixedConstruction.styBold
          object tvMiscTasksConstructionTypeID: TcxGridDBColumn
            Caption = 'Construction Type ID'
            DataBinding.FieldName = 'ConstructionTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            Options.Focusing = False
            Width = 55
          end
          object tvMiscTasksConstructionType: TcxGridDBColumn
            Caption = 'Construction Type'
            DataBinding.FieldName = 'ConstructionType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 100
          end
          object tvMiscTasksPartTypeID: TcxGridDBColumn
            Caption = 'Part Type ID'
            DataBinding.FieldName = 'PartTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
          object tvMiscTasksPartType: TcxGridDBColumn
            Caption = 'Part Type'
            DataBinding.FieldName = 'PartType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 150
          end
          object tvMiscTasksPartID: TcxGridDBColumn
            Caption = 'Part ID'
            DataBinding.FieldName = 'PartID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 65
          end
          object tvMiscTasksPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 250
          end
          object tvMiscTasksTotalPartQty: TcxGridDBColumn
            Caption = 'Part Qty'
            DataBinding.FieldName = 'TotalPartQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;-,0.0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvMiscTasksComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxMemoProperties'
            HeaderAlignmentHorz = taCenter
            Width = 350
          end
          object tvMiscTasksCalculated: TcxGridDBColumn
            DataBinding.FieldName = 'Calculated'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            VisibleForCustomization = False
            Width = 55
          end
          object tvMiscTasksDisplaySequence: TcxGridDBColumn
            Caption = 'Display Sequence'
            DataBinding.FieldName = 'DisplaySequence'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Options.Focusing = False
            Width = 55
          end
        end
        object lvMain: TcxGridLevel
          Caption = 'Framed/Frameless'
          GridView = tvMain
        end
        object lvFinishes: TcxGridLevel
          Caption = 'Finishes'
          GridView = tvFinishes
        end
        object lvWood: TcxGridLevel
          Caption = 'Wood Options'
          GridView = tvWood
        end
        object lvPanels: TcxGridLevel
          Caption = 'Panels'
          GridView = tvPanels
        end
        object lvHardware: TcxGridLevel
          Caption = 'Hardware'
          GridView = tvHardware
        end
        object lvMiscTasks: TcxGridLevel
          Caption = 'Misc Task'
          GridView = tvMiscTasks
        end
      end
      object btnFilter: TcxButton
        Left = 672
        Top = 92
        Width = 150
        Height = 31
        Caption = 'Framed / Frameless / Both'
        TabOrder = 2
        OnClick = btnFilterClick
      end
    end
    object pnlRight: TPanel
      Left = 840
      Top = 24
      Width = 252
      Height = 716
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 1
      object pcTotals: TcxPageControl
        Left = 3
        Top = 104
        Width = 248
        Height = 355
        TabOrder = 0
        Properties.ActivePage = tsMain
        Properties.CustomButtons.Buttons = <>
        ClientRectBottom = 355
        ClientRectRight = 248
        ClientRectTop = 26
        object tsMain: TcxTabSheet
          Caption = 'Totals'
          ImageIndex = 0
          object grdMainTotals: TcxGrid
            Left = 0
            Top = 0
            Width = 248
            Height = 329
            Align = alClient
            Enabled = False
            TabOrder = 0
            object tvMainTotals: TcxGridDBTableView
              OnEditing = tvMainTotalsEditing
              DataController.DataSource = dsMainTotals
              DataController.KeyFieldNames = 'PartID'
              OptionsBehavior.CellHints = True
              OptionsCustomize.ColumnFiltering = False
              OptionsCustomize.ColumnGrouping = False
              OptionsCustomize.ColumnHidingOnGrouping = False
              OptionsCustomize.ColumnHorzSizing = False
              OptionsCustomize.ColumnMoving = False
              OptionsCustomize.ColumnSorting = False
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.HideSelection = True
              OptionsSelection.InvertSelect = False
              OptionsSelection.UnselectFocusedRecordOnExit = False
              OptionsView.FocusRect = False
              OptionsView.ScrollBars = ssNone
              OptionsView.GridLines = glNone
              OptionsView.GroupByBox = False
              OptionsView.Header = False
              Styles.Content = dmMixedConstruction.styBold
              object tvMainTotalsPart: TcxGridDBColumn
                DataBinding.FieldName = 'Part'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taLeftJustify
                Width = 150
              end
              object tvMainTotalsTotalPartQty: TcxGridDBColumn
                DataBinding.FieldName = 'TotalPartQty'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 1
                Properties.DisplayFormat = ',0.0;-,0.0'
                Width = 75
              end
            end
            object lvMainTotals: TcxGridLevel
              GridView = tvMainTotals
            end
          end
        end
        object tsFinishes: TcxTabSheet
          Caption = 'Totals'
          ImageIndex = 1
          object grdFinishesTotals: TcxGrid
            Left = 0
            Top = 0
            Width = 248
            Height = 241
            Align = alTop
            TabOrder = 0
            object tvFinishesTotals: TcxGridDBTableView
              OnEditing = tvMainTotalsEditing
              DataController.DataSource = dsFinishesTotals
              OptionsBehavior.CellHints = True
              OptionsCustomize.ColumnFiltering = False
              OptionsCustomize.ColumnGrouping = False
              OptionsCustomize.ColumnHidingOnGrouping = False
              OptionsCustomize.ColumnHorzSizing = False
              OptionsCustomize.ColumnMoving = False
              OptionsCustomize.ColumnSorting = False
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.HideSelection = True
              OptionsSelection.InvertSelect = False
              OptionsSelection.UnselectFocusedRecordOnExit = False
              OptionsView.FocusRect = False
              OptionsView.ScrollBars = ssNone
              OptionsView.GridLines = glNone
              OptionsView.GroupByBox = False
              OptionsView.Header = False
              Styles.Content = dmMixedConstruction.styBold
              object tvFinishesTotalsPart: TcxGridDBColumn
                DataBinding.FieldName = 'Part'
                PropertiesClassName = 'TcxTextEditProperties'
                Width = 150
              end
              object tvFinishesTotalsPartID: TcxGridDBColumn
                Caption = 'Part ID'
                DataBinding.FieldName = 'PartID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Visible = False
                Width = 55
              end
              object tvFinishesTotalsFinishesID: TcxGridDBColumn
                Caption = 'Finishes ID'
                DataBinding.FieldName = 'FinishesID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Visible = False
                Width = 55
              end
              object tvFinishesTotalsTotalPartQty: TcxGridDBColumn
                DataBinding.FieldName = 'TotalPartQty'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.DecimalPlaces = 1
                Properties.DisplayFormat = ',0.0;-,0.0'
              end
            end
            object lvFinishesTotals: TcxGridLevel
              GridView = tvFinishesTotals
            end
          end
        end
      end
    end
  end
  object dsJobData: TDataSource
    DataSet = datJobData
    Left = 360
    Top = 32
  end
  object datJobData: TFDQuery
    Connection = dmMixedConstruction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT'
      #9' ID'
      #9',JobNum'
      #9',Part'
      #9',Job_Name'
      #9',LongLeadMaterial'
      #9',LongLeadComments'
      #9',LF_Size_Final'
      #9',Construction_Type'
      #9',Contractor'
      #9',Job_Location '
      #9',Closed_by_Mfg'
      #9',Mfg_Start'
      #9',Sales_Initial'
      #9',Finalized_Sales'
      #9',Finalized_Sales_Amount'
      #9',Finish_Type'
      #9',Wood_Type_Final'
      
        #9',CAST(CASE WHEN Shipped IS NULL THEN 0 ELSE 1 END AS BIT) AS Ha' +
        'sShipped'
      'FROM PCJobData'
      'WHERE ID = :JobID ')
    Left = 328
    Top = 32
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
  end
  object datMain: TFDQuery
    CachedUpdates = True
    Connection = dmMixedConstruction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'P.ConstructionTypeID'
      #9',P.ConstructionType'
      #9',P.PartTypeID'
      #9',P.PartType'
      #9',P.PartID'
      #9',P.Part'
      #9',P.FinishType'
      #9',P.Calculated'
      #9',P.DisplaySequence'
      #9',Q.TotalPartQty'
      #9',Q.Comments'
      #9',Q.FinishesID'
      'FROM _vMfgAllParts P'
      
        #9'LEFT OUTER JOIN _MfgPartsQty Q ON Q.JobID = @JOBID AND Q.PartID' +
        ' = P.PartID'
      'WHERE P.ConstructionTypeID IN (1,2)'
      #9'AND P.PartTypeID IN (5,6)'
      #9'AND ISNULL(P.Active,0) = 1'
      ' '#9'AND ISNULL(P.Calculated,0) = 0'
      'ORDER BY P.DisplaySequence')
    Left = 136
    Top = 367
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
  end
  object dsMain: TDataSource
    DataSet = datMain
    Left = 136
    Top = 423
  end
  object datFinishes: TFDQuery
    CachedUpdates = True
    Connection = dmMixedConstruction.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'P.ConstructionTypeID'
      #9',P.ConstructionType'
      #9',P.PartTypeID'
      #9',P.PartType'
      #9',P.PartID'
      #9',P.Part'
      #9',P.FinishType'
      #9',P.Calculated'
      #9',P.DisplaySequence'
      #9',Q.TotalPartQty'
      #9',Q.Comments'
      #9',Q.FinishesID'
      'FROM _vMfgAllParts P'
      
        #9'LEFT OUTER JOIN _MfgPartsQty Q ON Q.JobID = @JOBID AND Q.PartID' +
        ' = P.PartID'
      'WHERE P.ConstructionTypeID IN (1,2)'
      #9'AND P.PartTypeID IN (8)'
      #9'AND ISNULL(P.Active,0) = 1'
      #9'AND ISNULL(P.Calculated,0) = 0'
      'ORDER BY P.DisplaySequence')
    Left = 296
    Top = 415
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
  end
  object dsFinishes: TDataSource
    DataSet = datFinishes
    Left = 296
    Top = 471
  end
  object datWood: TFDQuery
    CachedUpdates = True
    Connection = dmMixedConstruction.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'P.ConstructionTypeID'
      #9',P.ConstructionType'
      #9',P.PartTypeID'
      #9',P.PartType'
      #9',P.PartID'
      #9',P.Part'
      #9',P.FinishType'
      #9',P.Calculated'
      #9',P.DisplaySequence'
      #9',Q.TotalPartQty'
      #9',Q.Comments'
      #9',Q.FinishesID'
      'FROM _vMfgAllParts P'
      
        #9'LEFT OUTER JOIN _MfgPartsQty Q ON Q.JobID = @JOBID AND Q.PartID' +
        ' = P.PartID'
      'WHERE P.ConstructionTypeID IN (1,2)'
      #9'AND P.PartTypeID IN (1)'
      #9'AND ISNULL(P.Active,0) = 1')
    Left = 352
    Top = 415
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
  end
  object dsWood: TDataSource
    DataSet = datWood
    Left = 352
    Top = 471
  end
  object datPanels: TFDQuery
    CachedUpdates = True
    Connection = dmMixedConstruction.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'P.ConstructionTypeID'
      #9',P.ConstructionType'
      #9',P.PartTypeID'
      #9',P.PartType'
      #9',P.PartID'
      #9',P.Part'
      #9',P.FinishType'
      #9',P.Calculated'
      #9',P.DisplaySequence'
      #9',Q.TotalPartQty'
      #9',Q.Comments'
      #9',Q.FinishesID'
      'FROM _vMfgAllParts P'
      
        #9'LEFT OUTER JOIN _MfgPartsQty Q ON Q.JobID = @JOBID AND Q.PartID' +
        ' = P.PartID'
      'WHERE P.ConstructionTypeID IN (1,2)'
      #9'AND P.PartTypeID IN (10)'
      #9'AND ISNULL(P.Active,0) = 1')
    Left = 408
    Top = 415
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
  end
  object dsPanels: TDataSource
    DataSet = datPanels
    Left = 408
    Top = 471
  end
  object datHardware: TFDQuery
    CachedUpdates = True
    Connection = dmMixedConstruction.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'P.ConstructionTypeID'
      #9',P.ConstructionType'
      #9',P.PartTypeID'
      #9',P.PartType'
      #9',P.PartID'
      #9',P.Part'
      #9',P.FinishType'
      #9',P.Calculated'
      #9',P.DisplaySequence'
      #9',Q.TotalPartQty'
      #9',Q.Comments'
      #9',Q.FinishesID'
      'FROM _vMfgAllParts P'
      
        #9'LEFT OUTER JOIN _MfgPartsQty Q ON Q.JobID = @JOBID AND Q.PartID' +
        ' = P.PartID'
      'WHERE P.ConstructionTypeID IN (1,2)'
      #9'AND P.PartTypeID IN (2)'
      #9'AND ISNULL(P.Active,0) = 1')
    Left = 480
    Top = 415
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
  end
  object dsHardware: TDataSource
    DataSet = datHardware
    Left = 480
    Top = 471
  end
  object datMiscTasks: TFDQuery
    CachedUpdates = True
    Connection = dmMixedConstruction.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'P.ConstructionTypeID'
      #9',P.ConstructionType'
      #9',P.PartTypeID'
      #9',P.PartType'
      #9',P.PartID'
      #9',P.Part'
      #9',P.FinishType'
      #9',P.Calculated'
      #9',P.DisplaySequence'
      #9',Q.TotalPartQty'
      #9',Q.Comments'
      #9',Q.FinishesID'
      'FROM _vMfgAllParts P'
      
        #9'LEFT OUTER JOIN _MfgPartsQty Q ON Q.JobID = @JOBID AND Q.PartID' +
        ' = P.PartID'
      'WHERE P.ConstructionTypeID IN (1,2)'
      #9'AND P.PartTypeID IN (9)'
      #9'AND ISNULL(P.Active,0) = 1')
    Left = 552
    Top = 407
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
  end
  object dsMiscTasks: TDataSource
    DataSet = datMiscTasks
    Left = 552
    Top = 463
  end
  object datMainTotals: TFDQuery
    CachedUpdates = True
    Connection = dmMixedConstruction.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'P.ConstructionTypeID'
      #9',P.ConstructionType'
      #9',P.PartTypeID'
      #9',P.PartType'
      #9',P.PartID'
      #9',P.Part'
      #9',P.Calculated'
      #9',P.DisplaySequence'
      #9',Q.TotalPartQty'
      ' '#9',Q.Comments'
      'FROM _vMfgAllParts P'
      
        #9'LEFT OUTER JOIN _MfgPartsQty Q ON Q.JobID = @JOBID AND Q.PartID' +
        ' = P.PartID'
      'WHERE P.ConstructionTypeID IN (1,2)'
      #9'AND P.PartTypeID IN (5,6)'
      #9'AND ISNULL(P.Active,0) = 1'
      ' '#9'AND ISNULL(P.Calculated,0) = 1'
      'ORDER BY P.DisplaySequence')
    Left = 128
    Top = 575
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
  end
  object dsMainTotals: TDataSource
    DataSet = datMainTotals
    Left = 128
    Top = 631
  end
  object updMfgPartsQty: TFDCommand
    Connection = dmMixedConstruction.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PARTID INT = :PartID'
      'DECLARE @TOTALPARTQTY FLOAT = :TotalPartQty'
      'DECLARE @FINISHESID INT = :FinishesID'
      'DECLARE @COMMENTS VARCHAR(MAX) = :Comments'
      ''
      ';WITH inputRecord AS ('
      #9'SELECT '
      #9#9' @JOBID AS JobID'
      #9#9',@PARTID AS PartID'
      #9#9',@TOTALPARTQTY AS TotalPartQty'
      #9#9',@FINISHESID AS FinishesID'
      #9#9',@COMMENTS AS Comments'
      #9')'
      ''
      ' MERGE _MfgPartsQty mpq'
      ' USING inputRecord iR'
      #9'ON mpq.JobID = iR.JobID AND mpq.PartID = iR.PartID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE SET '
      #9#9#9' mpq.TotalPartQty =  iR.TotalPartQty'
      #9#9#9',mpq.FinishesID = iR.FinishesID'
      #9#9#9',mpq.Comments = iR.Comments'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (JobID, PartID, TotalPartQty, FinishesID, Comments)'
      
        #9'VALUES (iR.JobID, iR.PartID, iR.TotalPartQty, iR.FinishesID, iR' +
        '.Comments);'
      '')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PARTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TOTALPARTQTY'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FINISHESID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 496
    Top = 317
  end
  object MainMenu1: TMainMenu
    Left = 248
    Top = 293
    object Module1: TMenuItem
      Caption = 'Modules'
      object asks1: TMenuItem
        Caption = 'Tasks'
        OnClick = asks1Click
      end
      object Finishes1: TMenuItem
        Caption = 'Finishes'
        OnClick = Finishes1Click
      end
    end
  end
  object updManufTaskQuantities: TFDCommand
    Connection = dmMixedConstruction.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      ';WITH inputRecord AS '
      #9'(SELECT PQ.PartsQtyID'
      #9#9',PQ.JobID'
      #9#9',PQ.PartID'
      #9#9',PQ.TotalPartQty'
      #9#9',PQ.FinishesID'
      #9#9',PQ.Comments'
      #9#9',PT.LaborID'
      #9#9',MRL.Department'
      #9'FROM _MfgPartsQty PQ'
      #9#9'INNER JOIN _vMfgPartsTasks PT ON PT.PartID = PQ.PartID'
      
        #9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = PT.Labor' +
        'ID'
      #9'WHERE PQ.JobID = @JOBID'
      #9')'
      ''
      ''
      ' MERGE Manuf_Task_Quantities mtq'
      ' USING inputRecord iR'
      
        #9'ON mtq.JobID = iR.JobID AND mtq.PartID = iR.PartID AND mtq.Part' +
        'sQtyID = iR.PartsQtyID AND mtq.Task_ID = iR.LaborID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE SET '
      #9#9#9' mtq.TotalQty =  iR.TotalPartQty'
      #9#9#9',mtq.Department = iR.Department'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (JobID,PartsQtyID,PartID,Task_ID,TotalQty,Schedule,Depar' +
        'tment)'
      
        #9'VALUES (iR.JobID,iR.PartsQtyID,iR.PartID,iR.LaborID,iR.TotalPar' +
        'tQty,'#39'Unscheduled'#39',iR.Department);')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
    Left = 560
    Top = 341
  end
  object qryFinish: TFDQuery
    Connection = dmMixedConstruction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      
        #9',ISNULL(WoodType, '#39'No Wood'#39')+'#39' | '#39'+ISNULL(FinishType,'#39'No Finish' +
        #39') +'#39' | '#39'+ISNULL(FinishColor,'#39'No Color'#39') AS Finish'
      'FROM _vMfgFinishes '
      
        'ORDER BY ISNULL(WoodType, '#39'No Wood'#39')+'#39' | '#39'+ISNULL(FinishType,'#39'No' +
        ' Finish'#39') +'#39' | '#39'+ISNULL(FinishColor,'#39'No Color'#39') ')
    Left = 448
    Top = 573
  end
  object dsFinish: TDataSource
    DataSet = qryFinish
    Left = 496
    Top = 565
  end
  object qryFinishesTotals: TFDQuery
    Connection = dmMixedConstruction.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9' P.PartID'
      #9',Q.FinishesID'
      #9',P.Part'
      #9',FT.TotalPartQty'
      'FROM _vMfgAllParts P'
      
        #9'LEFT OUTER JOIN _MfgPartsQty Q ON Q.JobID = @JOBID AND Q.PartID' +
        ' = P.PartID'
      #9'LEFT OUTER JOIN '
      #9'('
      
        #9'SELECT JobID, PartID, FinishesID, SUM(TotalPartQty) AS TotalPar' +
        'tQty'
      #9'FROM _MfgPartsQty'
      #9'GROUP BY JobID, PartID, FinishesID'
      
        #9') FT ON FT.JobID = @JOBID AND FT.PartID = P.PartID AND FT.Finis' +
        'hesID = Q.FinishesID'
      'WHERE P.ConstructionTypeID IN (1,2)'
      #9'AND P.PartTypeID IN (8)'
      #9'AND ISNULL(P.Active,0) = 1'
      #9'AND ISNULL(P.Calculated,0) = 1'
      #9'AND Q.FinishesID IS NOT NULL'
      'ORDER BY Q.FinishesID, P.DisplaySequence')
    Left = 948
    Top = 391
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 420832
      end>
  end
  object dsFinishesTotals: TDataSource
    DataSet = qryFinishesTotals
    Left = 948
    Top = 447
  end
  object updPaintCans: TFDCommand
    Connection = dmMixedConstruction.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @JOBNUM INT'
      ''
      'SELECT @JOBNUM = JobNum FROM PCJobData WHERE ID = @JOBID;'
      ''
      'WITH PaintCans AS ('
      'SELECT '
      #9'D.JobID'
      #9',D.PartID'
      #9',D.FinishesID'
      #9',D.ConstructionTypeID'
      #9',D.RealPartID'
      'FROM '
      #9'(SELECT PC.*'
      
        #9#9',ROW_NUMBER() OVER(PARTITION BY PartID, FinishesID ORDER BY Jo' +
        'bID) AS ID'
      #9'FROM '
      #9#9'(SELECT DISTINCT'
      #9#9#9'@JOBNUM AS JobNum'
      #9#9#9',PQ.JobID'
      
        #9#9#9',CASE WHEN CAN.PaintCanPartID IN (SELECT PartID FROM _MfgPart' +
        ' WHERE IsPaintCan = 1) THEN (SELECT TOP 1 PartID FROM _MfgPart W' +
        'HERE IsPaintCan = 1 ) END AS PartID'
      #9#9#9',PQ.FinishesID'
      #9#9#9',CANPARTS.TotalPartQty'
      #9#9#9',CAN.ConstructionTypeID'
      
        #9#9#9',(SELECT PartID FROM _MfgPart WHERE IsPaintCan = 1 AND Constr' +
        'uctionTypeID = CAN.ConstructionTypeID) AS RealPartID'
      #9#9'FROM _MfgPartsQty PQ'
      #9#9#9'INNER JOIN _vMfgFinishes F ON F.FinishesID = PQ.FinishesID'
      #9#9#9'INNER JOIN _MfgPart P ON P.PartID = PQ.PartID'
      
        #9#9#9'INNER JOIN (SELECT PartID AS PaintCanPartID, ConstructionType' +
        'ID FROM _MfgPart WHERE IsPaintCan = 1) CAN ON CAN.ConstructionTy' +
        'peID = P.ConstructionTypeID'
      
        #9#9#9'LEFT OUTER JOIN (SELECT * FROM _MfgPartsQty) CANPARTS ON CANP' +
        'ARTS.JobID = PQ.JobID AND CANPARTS.PartID = CAN.PaintCanPartID A' +
        'ND CANPARTS.FinishesID = PQ.FinishesID'
      #9#9'WHERE PQ.FinishesID IS NOT NULL'
      #9#9#9'AND F.FinishTypeID = 3'
      
        #9#9#9'AND PQ.JobID IN (SELECT ID FROM PCJobData WHERE JobNum = @JOB' +
        'NUM)'
      #9#9') PC'
      #9') D'
      'WHERE D.ID = 1'
      #9#9')'
      
        'INSERT _MfgPartsQty (JobID, PartID, FinishesID, TotalPartQty, Co' +
        'mments)'
      
        'SELECT PC.JobID, PC.RealPartID, PC.FinishesID, 1 AS TotalPartQty' +
        ', '#39'Paint Can'#39' AS Comments'
      'FROM PaintCans PC'
      
        #9'LEFT OUTER JOIN _MfgPartsQty PQ ON PQ.JobID = PC.JobID AND PQ.P' +
        'artID = RealPartID AND PQ.FinishesID = PC.FinishesID'
      'WHERE PQ.PartsQtyID IS NULL')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 432
    Top = 293
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
      end>
    Images = dmMixedConstruction.cxImageList1
    OnUpdate = ActionManager1Update
    Left = 712
    Top = 309
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 2
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 3
      OnExecute = acCancelExecute
    end
  end
  object datJobInfo: TFDQuery
    OnNewRecord = datJobInfoNewRecord
    Connection = dmMixedConstruction.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM _MfgJobInfo'
      'WHERE JobID = :JobID ')
    Left = 664
    Top = 64
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 408731
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 696
    Top = 64
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    Left = 129
    Top = 493
  end
end
