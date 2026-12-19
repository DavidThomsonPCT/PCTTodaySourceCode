inherited frmSelectionsForm: TfrmSelectionsForm
  Left = 2097
  Top = 61
  Caption = 'Selections Data Entry Form'
  ClientHeight = 909
  ClientWidth = 642
  ExplicitWidth = 656
  ExplicitHeight = 949
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 890
    Width = 642
    ExplicitTop = 889
    ExplicitWidth = 638
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 642
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    GradientEndColor = clBtnFace
    Images = dmProdSchedule.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 638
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
      Caption = 'btnPost'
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
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [2]
    Left = 0
    Top = 179
    Width = 642
    Height = 711
    Align = alClient
    Buttons = []
    Caption = 'Cabinet Selection Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 638
    ExplicitHeight = 710
    object Label12: TLabel
      Left = 108
      Top = 77
      Width = 28
      Height = 13
      Caption = 'Doors'
    end
    object Label13: TLabel
      Left = 51
      Top = 314
      Width = 85
      Height = 13
      Caption = 'Optional Cabinets'
    end
    object Label14: TLabel
      Left = 60
      Top = 375
      Width = 77
      Height = 13
      Caption = 'Built-in Cabinets'
    end
    object Label15: TLabel
      Left = 50
      Top = 131
      Width = 86
      Height = 13
      Caption = 'Optional Features'
    end
    object Label16: TLabel
      Left = 107
      Top = 104
      Width = 29
      Height = 13
      Caption = 'Knobs'
    end
    object Label17: TLabel
      Left = 68
      Top = 50
      Width = 68
      Height = 13
      Caption = 'Wood && Finish'
    end
    object Label18: TLabel
      Left = 48
      Top = 448
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Total Upgrades'
      WordWrap = True
    end
    object Label19: TLabel
      Left = 56
      Top = 475
      Width = 65
      Height = 13
      Caption = 'Sales Amount'
    end
    object Label20: TLabel
      Left = 43
      Top = 567
      Width = 81
      Height = 13
      Caption = 'Overall Finalized '
    end
    object Label21: TLabel
      Left = 218
      Top = 526
      Width = 62
      Height = 13
      Caption = 'Related Jobs'
    end
    object Label2: TLabel
      Left = 218
      Top = 432
      Width = 101
      Height = 13
      Caption = 'Selections Comments'
    end
    object Label4: TLabel
      Left = 65
      Top = 502
      Width = 56
      Height = 13
      Alignment = taRightJustify
      Caption = 'Grand Total'
      WordWrap = True
    end
    object Label1: TLabel
      Left = 52
      Top = 541
      Width = 69
      Height = 13
      Caption = 'Finalized Sales'
    end
    object Label5: TLabel
      Left = 403
      Top = 50
      Width = 27
      Height = 13
      Caption = 'Finish'
      WordWrap = True
    end
    object Label6: TLabel
      Left = 218
      Top = 50
      Width = 55
      Height = 13
      Caption = 'Wood Type'
    end
    object Label7: TLabel
      Left = 218
      Top = 77
      Width = 50
      Height = 13
      Caption = 'Door Style'
    end
    object Label8: TLabel
      Left = 218
      Top = 104
      Width = 51
      Height = 13
      Caption = 'Knob Style'
    end
    object Label9: TLabel
      Left = 29
      Top = 591
      Width = 92
      Height = 13
      Caption = 'Overall Job Markup'
    end
    object Label10: TLabel
      Left = 9
      Top = 613
      Width = 112
      Height = 13
      Caption = 'Overall Cabinet Markup'
    end
    object Label3: TLabel
      Left = 40
      Top = 655
      Width = 81
      Height = 26
      Alignment = taRightJustify
      Caption = 'Overall Resulting Cabinet Price'
      WordWrap = True
    end
    object Label11: TLabel
      Left = 12
      Top = 685
      Width = 109
      Height = 13
      Caption = 'Overall Computer Cost'
    end
    object Label22: TLabel
      Left = 35
      Top = 637
      Width = 86
      Height = 13
      Caption = 'Overall Total Cost'
    end
    object Label23: TLabel
      Left = 52
      Top = 192
      Width = 84
      Height = 13
      Caption = 'Kitchen Upgrades'
    end
    object Label24: TLabel
      Left = 26
      Top = 253
      Width = 110
      Height = 13
      Caption = 'Construction Upgrades'
    end
    object edWoodFinish: TcxDBCurrencyEdit
      Left = 142
      Top = 47
      DataBinding.DataField = 'pd_WoodFinish_Amt'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.OnEditValueChanged = edWoodFinishPropertiesEditValueChanged
      TabOrder = 0
      Width = 65
    end
    object edDoors: TcxDBCurrencyEdit
      Left = 142
      Top = 74
      DataBinding.DataField = 'pd_Doors_Amt'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.OnEditValueChanged = edWoodFinishPropertiesEditValueChanged
      TabOrder = 1
      Width = 65
    end
    object edKnobs: TcxDBCurrencyEdit
      Left = 142
      Top = 101
      DataBinding.DataField = 'pd_Knobs_Amt'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.OnEditValueChanged = edWoodFinishPropertiesEditValueChanged
      TabOrder = 2
      Width = 65
    end
    object edOptFeatures: TcxDBCurrencyEdit
      Left = 142
      Top = 128
      DataBinding.DataField = 'pd_OptFeatures_Amt'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.OnEditValueChanged = edWoodFinishPropertiesEditValueChanged
      TabOrder = 3
      Width = 65
    end
    object edOptCabs: TcxDBCurrencyEdit
      Left = 142
      Top = 311
      DataBinding.DataField = 'pd_OptCabs_Amt'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.OnEditValueChanged = edWoodFinishPropertiesEditValueChanged
      TabOrder = 6
      Width = 65
    end
    object edBuiltInCabs: TcxDBCurrencyEdit
      Left = 142
      Top = 372
      DataBinding.DataField = 'pd_BuiltCabs_Amt'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.OnEditValueChanged = edWoodFinishPropertiesEditValueChanged
      TabOrder = 7
      Width = 65
    end
    object memOptFeatures: TcxDBMemo
      Left = 217
      Top = 128
      DataBinding.DataField = 'pd_OptFeatures_Notes'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 19
      Height = 55
      Width = 334
    end
    object memOptCabs: TcxDBMemo
      Left = 217
      Top = 311
      DataBinding.DataField = 'pd_OptCabs_Notes'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 23
      Height = 55
      Width = 334
    end
    object memBuiltinCabs: TcxDBMemo
      Left = 217
      Top = 372
      DataBinding.DataField = 'pd_BuiltCabs_Notes'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 25
      Height = 55
      Width = 334
    end
    object cxGrid1: TcxGrid
      Left = 218
      Top = 543
      Width = 620
      Height = 162
      TabOrder = 8
      object gvJobs: TcxGridDBTableView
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
        DataController.DataSource = dmProdSchedule.dsJobs
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = '0.0'
            Kind = skAverage
            Position = spFooter
            Column = gvJobsJobMargin
          end
          item
            Format = '0.0'
            Kind = skAverage
            Position = spFooter
            Column = gvJobsFactor
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = gvJobsJobNum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = gvJobsSales_Amount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = gvJobsFinalized_Sales_Amount
          end
          item
            Format = '0.00'
            Kind = skAverage
            Column = gvJobsJobMargin
          end
          item
            Format = '0.00'
            Kind = skAverage
            Column = gvJobsFactor
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = gvJobsCabinetCost
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = gvJobsComputerCost
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = gvJobsTotalCost
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = gvJobsFinalized_Sales_Amount_Gross
          end>
        DataController.Summary.SummaryGroups = <>
        DataController.Summary.OnAfterSummary = gvJobsDataControllerSummaryAfterSummary
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.Inactive = dmProdSchedule.cxStyle3
        object gvJobsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvJobsJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvJobsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvJobsSales_Amount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'Sales_Amount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvJobsFinalized_Sales: TcxGridDBColumn
          Caption = 'Finalized Sales Date'
          DataBinding.FieldName = 'Finalized_Sales'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvJobsFinalized_Sales_Amount: TcxGridDBColumn
          Caption = 'Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Sales_Amount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvJobsFinalized_Sales_Amount_Gross: TcxGridDBColumn
          Caption = 'Gross Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvJobsTotalCost: TcxGridDBColumn
          Caption = 'Total Cost'
          DataBinding.FieldName = 'TotalCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvJobsCabinetCost: TcxGridDBColumn
          Caption = 'Resulting Cabinet Price'
          DataBinding.FieldName = 'CabinetCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvJobsComputerCost: TcxGridDBColumn
          Caption = 'Computer Cost'
          DataBinding.FieldName = 'ComputerCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvJobsJobMargin: TcxGridDBColumn
          Caption = 'Job Markup'
          DataBinding.FieldName = 'JobMargin'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvJobsFactor: TcxGridDBColumn
          Caption = 'Cabinet Markup'
          DataBinding.FieldName = 'Factor'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvJobs
      end
    end
    object edBase: TcxDBCurrencyEdit
      Left = 127
      Top = 472
      DataBinding.DataField = 'Sales_Amount'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 9
      Width = 80
    end
    object memSelComments: TcxDBMemo
      Left = 217
      Top = 445
      DataBinding.DataField = 'pd_SelectionsComments'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 27
      Height = 75
      Width = 334
    end
    object edFinalizedSalesDate: TcxDBDateEdit
      Left = 127
      Top = 538
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 80
    end
    object edGrandTotal: TcxCurrencyEdit
      Left = 127
      Top = 499
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 11
      Width = 80
    end
    object edTotalFinalized: TcxCurrencyEdit
      Left = 127
      Top = 562
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 12
      Width = 80
    end
    object edTotalUpgrades: TcxCurrencyEdit
      Left = 127
      Top = 445
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 13
      Width = 80
    end
    object cbWoodType: TcxDBComboBox
      Left = 279
      Top = 47
      DataBinding.DataField = 'pd_WoodFinish_Notes'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.OnCloseUp = cbWoodTypePropertiesCloseUp
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 14
      OnEnter = cbWoodTypeEnter
      Width = 115
    end
    object cbFinishType: TcxDBComboBox
      Left = 436
      Top = 47
      DataBinding.DataField = 'pd_Finish_Notes'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.OnCloseUp = cbFinishTypePropertiesCloseUp
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 15
      OnEnter = cbFinishTypeEnter
      Width = 115
    end
    object cbDoorStyle: TcxDBComboBox
      Left = 279
      Top = 74
      DataBinding.DataField = 'pd_Doors_Notes'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.OnCloseUp = cbDoorStylePropertiesCloseUp
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 16
      OnEnter = cbDoorStyleEnter
      Width = 272
    end
    object cbKnobs: TcxDBComboBox
      Left = 279
      Top = 101
      DataBinding.DataField = 'pd_Knobs_Notes'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.OnCloseUp = cbKnobsPropertiesCloseUp
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 17
      OnEnter = cbKnobsEnter
      Width = 272
    end
    object cbRequired: TcxDBCheckBox
      Left = 380
      Top = 20
      Caption = 'NO Selections Meeting Needed'
      DataBinding.DataField = 'pd_MeetingRequiredBox'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 18
    end
    object edTotalJobMarkup: TcxCurrencyEdit
      Left = 127
      Top = 586
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = '0.00'
      TabOrder = 22
      Width = 80
    end
    object edTotalCabMarkup: TcxCurrencyEdit
      Left = 127
      Top = 610
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = '0.00'
      TabOrder = 24
      Width = 80
    end
    object edTotalCabCost: TcxCurrencyEdit
      Left = 127
      Top = 658
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 26
      Width = 80
    end
    object edTotalCompCost: TcxCurrencyEdit
      Left = 127
      Top = 682
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 28
      Width = 80
    end
    object edTotalTotalCost: TcxCurrencyEdit
      Left = 127
      Top = 634
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 29
      Width = 80
    end
    object edKitchUpg: TcxDBCurrencyEdit
      Left = 142
      Top = 189
      DataBinding.DataField = 'pd_KitchUpg_Amt'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.OnEditValueChanged = edWoodFinishPropertiesEditValueChanged
      TabOrder = 4
      Width = 65
    end
    object edConsUpg: TcxDBCurrencyEdit
      Left = 142
      Top = 250
      DataBinding.DataField = 'pd_ConsUpg_Amt'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.OnEditValueChanged = edWoodFinishPropertiesEditValueChanged
      TabOrder = 5
      Width = 65
    end
    object memConsUpg: TcxDBMemo
      Left = 217
      Top = 250
      DataBinding.DataField = 'pd_ConsUpg_Notes'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 21
      Height = 55
      Width = 334
    end
    object memKitchUpg: TcxDBMemo
      Left = 218
      Top = 189
      DataBinding.DataField = 'pd_KitchUpg_Notes'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      TabOrder = 20
      Height = 55
      Width = 334
    end
  end
  object pnlJobInfo: TJvCaptionPanel [3]
    Left = 0
    Top = 39
    Width = 642
    Height = 140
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
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 638
    object lblJobnum: TcxLabel
      Left = 50
      Top = 24
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 88
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 0
      Width = 65
    end
    object lblPart: TcxLabel
      Left = 204
      Top = 24
      Caption = 'Part'
    end
    object lblContractor: TcxLabel
      Left = 26
      Top = 51
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 88
      Top = 50
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 7
      Width = 192
    end
    object lblJobName: TcxLabel
      Left = 31
      Top = 105
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 88
      Top = 104
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 9
      Width = 192
    end
    object lblJobLocation: TcxLabel
      Left = 46
      Top = 78
      Caption = 'Owner'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edOwner: TcxDBTextEdit
      Left = 88
      Top = 77
      TabStop = False
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 11
      Width = 192
    end
    object edPart: TcxDBTextEdit
      Left = 234
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 12
      Width = 46
    end
    object edRelease: TcxDBTextEdit
      Left = 451
      Top = 50
      DataBinding.DataField = 'pd_Release'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 2
      Width = 100
    end
    object cxLabel2: TcxLabel
      Left = 403
      Top = 51
      Caption = 'Release'
    end
    object cxLabel3: TcxLabel
      Left = 421
      Top = 78
      Caption = 'Plan'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel4: TcxLabel
      Left = 415
      Top = 24
      Caption = 'Lot #'
    end
    object edLotNum: TcxDBTextEdit
      Left = 451
      Top = 23
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 1
      Width = 100
    end
    object edPlan: TcxDBTextEdit
      Left = 451
      Top = 77
      DataBinding.DataField = 'pd_Plan'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesEditValueChanged
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 3
      Width = 100
    end
    object cxLabel7: TcxLabel
      Left = 405
      Top = 105
      Caption = 'PCT PM'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cbPCTPM: TcxDBComboBox
      Left = 451
      Top = 104
      DataBinding.DataField = 'pd_pctPM'
      DataBinding.DataSource = dmProdSchedule.dsSelectionsForm
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edCabinetSelectionsPropertiesCloseUp
      TabOrder = 17
      OnEnter = cbPCTPMEnter
      Width = 100
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 388
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 420
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 356
    Top = 6
  end
end
