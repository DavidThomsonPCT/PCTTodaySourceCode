inherited frmJobSummary: TfrmJobSummary
  Left = 2009
  Top = 455
  Caption = 'Job Summary'
  ClientHeight = 280
  ClientWidth = 703
  ExplicitLeft = 2009
  ExplicitTop = 455
  ExplicitWidth = 713
  ExplicitHeight = 309
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 179
    Width = 703
    Height = 82
    ExplicitTop = 179
    ExplicitWidth = 702
    ExplicitHeight = 82
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 261
    Width = 703
    ExplicitTop = 261
    ExplicitWidth = 702
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 703
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
    TabOrder = 1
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
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 13
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel [3]
    Left = 0
    Top = 39
    Width = 703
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
    TabOrder = 2
    object Label15: TLabel
      Left = 531
      Top = 53
      Width = 55
      Height = 13
      Caption = 'Shop Hours'
    end
    object Label1: TLabel
      Left = 313
      Top = 53
      Width = 71
      Height = 13
      Caption = 'Mfg Start Date'
    end
    object Label2: TLabel
      Left = 558
      Top = 27
      Width = 28
      Height = 13
      Caption = 'Order'
    end
    object Label5: TLabel
      Left = 320
      Top = 27
      Width = 64
      Height = 13
      Caption = 'Mfg Cut Date'
    end
    object Label6: TLabel
      Left = 517
      Top = 99
      Width = 69
      Height = 26
      Alignment = taRightJustify
      Caption = 'Closed By Manufacturing'
      WordWrap = True
    end
    object Label3: TLabel
      Left = 328
      Top = 79
      Width = 56
      Height = 13
      Caption = 'Days in Mfg'
    end
    object Label4: TLabel
      Left = 313
      Top = 99
      Width = 71
      Height = 26
      Alignment = taRightJustify
      Caption = 'Mfg Target Complete Date'
      WordWrap = True
    end
    object Label7: TLabel
      Left = 507
      Top = 79
      Width = 79
      Height = 13
      Caption = '% Job Complete'
    end
    object lblJobnum: TcxLabel
      Left = 36
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 73
      Top = 24
      DataBinding.DataField = 'JobNum'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 0
      Width = 60
    end
    object lblPart: TcxLabel
      Left = 137
      Top = 25
      Caption = 'Part'
    end
    object lblSalesRep: TcxLabel
      Left = 206
      Top = 25
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 258
      Top = 24
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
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
      Width = 35
    end
    object lblContractor: TcxLabel
      Left = 12
      Top = 51
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 73
      Top = 50
      TabStop = False
      DataBinding.DataField = 'Contractor'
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
      Width = 220
    end
    object lblJobName: TcxLabel
      Left = 17
      Top = 77
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 73
      Top = 76
      TabStop = False
      DataBinding.DataField = 'Job_Name'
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
      Width = 220
    end
    object lblJobLocation: TcxLabel
      Left = 1
      Top = 104
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 73
      Top = 101
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 10
      Width = 220
    end
    object edPart: TcxDBTextEdit
      Left = 161
      Top = 24
      DataBinding.DataField = 'Part'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 11
      Width = 35
    end
    object edShopHours: TcxDBTextEdit
      Left = 592
      Top = 50
      DataBinding.DataField = 'HoursPerJob'
      Enabled = False
      TabOrder = 12
      Width = 100
    end
    object edStartDate: TcxDBDateEdit
      Left = 390
      Top = 50
      DataBinding.DataField = 'Mfg_Start'
      Enabled = False
      TabOrder = 13
      Width = 100
    end
    object edOrder: TcxDBTextEdit
      Left = 592
      Top = 24
      DataBinding.DataField = 'Orders'
      Enabled = False
      TabOrder = 14
      Width = 100
    end
    object edCutDate: TcxDBDateEdit
      Left = 390
      Top = 24
      DataBinding.DataField = 'Cut_Job'
      Enabled = False
      TabOrder = 15
      Width = 100
    end
    object edClosedByMfg: TcxDBDateEdit
      Left = 592
      Top = 101
      DataBinding.DataField = 'Closed_by_Mfg'
      TabOrder = 16
      Width = 100
    end
    object edMfgDays: TcxDBTextEdit
      Left = 390
      Top = 76
      DataBinding.DataField = 'Mfg_Days'
      Enabled = False
      TabOrder = 17
      Width = 100
    end
    object edCompleteDate: TcxDBDateEdit
      Left = 390
      Top = 101
      DataBinding.DataField = 'Mfg_Complete'
      Enabled = False
      TabOrder = 18
      Width = 100
    end
    object edPercentJobComplete: TcxDBTextEdit
      Left = 592
      Top = 76
      DataBinding.DataField = 'Percent_Complete_of_Job'
      Properties.OnEditValueChanged = edPercentJobCompletePropertiesEditValueChanged
      TabOrder = 19
      Width = 100
    end
  end
  object pnlJobSummary: TJvCaptionPanel [4]
    Left = 0
    Top = 179
    Width = 703
    Height = 82
    Align = alClient
    Buttons = []
    Caption = 'Job Summary:'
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
    object cxGrid1: TcxGrid
      Left = 1
      Top = 20
      Width = 695
      Height = 55
      Align = alClient
      TabOrder = 0
      object gvJobSummary: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.KeyFieldNames = 'JobID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.HideSelection = True
        OptionsView.ScrollBars = ssNone
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.Content = dmMfgQuantities.cxStyle4
        object gvJobSummaryJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          Visible = False
          Width = 50
        end
        object gvJobSummaryMfg_Total_PercentComplete: TcxGridDBColumn
          Caption = 'Manufacturing % Complete'
          DataBinding.FieldName = 'Mfg_Total_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          OnGetDisplayText = gvJobSummaryMfg_Total_PercentCompleteGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object gvJobSummaryTotal_PercentComplete: TcxGridDBColumn
          Caption = 'Engineering % Complete'
          DataBinding.FieldName = 'Total_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          OnGetDisplayText = gvJobSummaryMfg_Total_PercentCompleteGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object gvJobSummaryDoorOrder_PercentComplete: TcxGridDBColumn
          Caption = 'Door Order'
          DataBinding.FieldName = 'DoorOrder_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryJobPrep_PercentComplete: TcxGridDBColumn
          Caption = 'Job Prep'
          DataBinding.FieldName = 'JobPrep_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryJobEng_PercentComplete: TcxGridDBColumn
          Caption = 'Job Eng '
          DataBinding.FieldName = 'JobEng_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryCheckOptimization_PercentComplete: TcxGridDBColumn
          Caption = 'Check Optimization '
          DataBinding.FieldName = 'CheckOptimization_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryJobReview_PercentComplete: TcxGridDBColumn
          Caption = 'Job Review '
          DataBinding.FieldName = 'JobReview_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFF_Total_PercentComplete: TcxGridDBColumn
          Caption = 'Face Frame % Complete'
          DataBinding.FieldName = 'FF_Total_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          OnGetDisplayText = gvJobSummaryMfg_Total_PercentCompleteGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object gvJobSummaryFF_Cutting_PercentComplete: TcxGridDBColumn
          Caption = 'Cutting'
          DataBinding.FieldName = 'FF_Cutting_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFF_Kitting_PercentComplete: TcxGridDBColumn
          Caption = 'Kitting'
          DataBinding.FieldName = 'FF_Kitting_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFF_Assembly_PercentComplete: TcxGridDBColumn
          Caption = 'Assembly'
          DataBinding.FieldName = 'FF_Assembly_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFF_BeadedOpenings_PercentComplete: TcxGridDBColumn
          Caption = 'BeadedOpenings'
          DataBinding.FieldName = 'FF_BeadedOpenings_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFF_ShapeSandRaisedPanels_PercentComplete: TcxGridDBColumn
          Caption = 'ShapeSandRaisedPanels'
          DataBinding.FieldName = 'FF_ShapeSandRaisedPanels_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFF_CutGlueRaisedPanels_PercentComplete: TcxGridDBColumn
          Caption = 'CutGlueRaisedPanels'
          DataBinding.FieldName = 'FF_CutGlueRaisedPanels_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFF_ShakerPanels_PercentComplete: TcxGridDBColumn
          Caption = 'ShakerPanels'
          DataBinding.FieldName = 'FF_ShakerPanels_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFF_Flutes_PercentComplete: TcxGridDBColumn
          Caption = 'Flutes'
          DataBinding.FieldName = 'FF_Flutes_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFF_Corbels_PercentComplete: TcxGridDBColumn
          Caption = 'Corbels'
          DataBinding.FieldName = 'FF_Corbels_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFF_PulloutShelves_PercentComplete: TcxGridDBColumn
          Caption = 'PulloutShelves'
          DataBinding.FieldName = 'FF_PulloutShelves_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryMil_Total_PercentComplete: TcxGridDBColumn
          Caption = 'Milling % Complete'
          DataBinding.FieldName = 'Mil_Total_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          OnGetDisplayText = gvJobSummaryMfg_Total_PercentCompleteGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object gvJobSummaryMil_SheetGoods_PercentComplete: TcxGridDBColumn
          Caption = 'SheetGoods'
          DataBinding.FieldName = 'Mil_SheetGoods_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryMil_NailStretchToes_PercentComplete: TcxGridDBColumn
          Caption = 'NailStretchToes'
          DataBinding.FieldName = 'Mil_NailStretchToes_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryMil_DrawerCutting_PercentComplete: TcxGridDBColumn
          Caption = 'DrawerCutting'
          DataBinding.FieldName = 'Mil_DrawerCutting_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryMil_DrawerDado_PercentComplete: TcxGridDBColumn
          Caption = 'DrawerDado'
          DataBinding.FieldName = 'Mil_DrawerDado_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryMil_EdgeBand_PercentComplete: TcxGridDBColumn
          Caption = 'EdgeBand'
          DataBinding.FieldName = 'Mil_EdgeBand_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryNail_Total_PercentComplete: TcxGridDBColumn
          Caption = 'Nailing % Complete'
          DataBinding.FieldName = 'Nail_Total_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          OnGetDisplayText = gvJobSummaryMfg_Total_PercentCompleteGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object gvJobSummaryNail_Stacking_PercentComplete: TcxGridDBColumn
          Caption = 'Stacking'
          DataBinding.FieldName = 'Nail_Stacking_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryNail_CustomNail_PercentComplete: TcxGridDBColumn
          Caption = 'CustomNail'
          DataBinding.FieldName = 'Nail_CustomNail_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryNail_ProductNail_PercentComplete: TcxGridDBColumn
          Caption = 'ProductNail'
          DataBinding.FieldName = 'Nail_ProductNail_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryNail_Sanding_PercentComplete: TcxGridDBColumn
          Caption = 'Sanding'
          DataBinding.FieldName = 'Nail_Sanding_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryNail_PanelEnds_PercentComplete: TcxGridDBColumn
          Caption = 'PanelEnds'
          DataBinding.FieldName = 'Nail_PanelEnds_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryCDR_Total_PercentComplete: TcxGridDBColumn
          Caption = 'CDR % Complete'
          DataBinding.FieldName = 'CDR_Total_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          OnGetDisplayText = gvJobSummaryMfg_Total_PercentCompleteGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object gvJobSummaryCDR_DoorReceive_PercentComplete: TcxGridDBColumn
          Caption = 'DoorReceive'
          DataBinding.FieldName = 'CDR_DoorReceive_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryCDR_DoorBoring_PercentComplete: TcxGridDBColumn
          Caption = 'DoorBoring'
          DataBinding.FieldName = 'CDR_DoorBoring_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryCDR_DoorSanding_PercentComplete: TcxGridDBColumn
          Caption = 'DoorSanding'
          DataBinding.FieldName = 'CDR_DoorSanding_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryCDR_CutGluePanels_PercentComplete: TcxGridDBColumn
          Caption = 'CutGluePanels'
          DataBinding.FieldName = 'CDR_CutGluePanels_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryCDR_AssembleDetailPanels_PercentComplete: TcxGridDBColumn
          Caption = 'AssembleDetailPanels'
          DataBinding.FieldName = 'CDR_AssembleDetailPanels_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryCDR_CustomItems_PercentComplete2: TcxGridDBColumn
          Caption = 'CustomItems'
          DataBinding.FieldName = 'CDR_CustomItems_PercentComplete2'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinish_Total_PercentComplete: TcxGridDBColumn
          Caption = 'Finishing % Complete'
          DataBinding.FieldName = 'Finish_Total_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          OnGetDisplayText = gvJobSummaryMfg_Total_PercentCompleteGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object gvJobSummaryFinish_Cabinets_Masking_PercentComplete: TcxGridDBColumn
          Caption = 'Cabinets_Masking'
          DataBinding.FieldName = 'Finish_Cabinets_Masking_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinish_DDP_Towline_PercentComplete: TcxGridDBColumn
          Caption = 'DDP_Towline'
          DataBinding.FieldName = 'Finish_DDP_Towline_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinish_Moldings_PercentComplete: TcxGridDBColumn
          Caption = 'Moldings'
          DataBinding.FieldName = 'Finish_Moldings_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinish_DDP_Cleaning_PercentComplete: TcxGridDBColumn
          Caption = 'DDP_Cleaning'
          DataBinding.FieldName = 'Finish_DDP_Cleaning_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinish_Moldings_Cleaning_PercentComplete: TcxGridDBColumn
          Caption = 'Moldings_Cleaning'
          DataBinding.FieldName = 'Finish_Moldings_Cleaning_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinish_Cabinets_QA_PercentComplete: TcxGridDBColumn
          Caption = 'Cabinets_QA'
          DataBinding.FieldName = 'Finish_Cabinets_QA_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinish_DDP_Glazing_PercentComplete: TcxGridDBColumn
          Caption = 'DDP_Glazing'
          DataBinding.FieldName = 'Finish_DDP_Glazing_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinish_Moldings_Glazing_PercentComplete: TcxGridDBColumn
          Caption = 'Moldings_Glazing'
          DataBinding.FieldName = 'Finish_Moldings_Glazing_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinish_Cabinets_Glazing_PercentComplete: TcxGridDBColumn
          Caption = 'Cabinets_Glazing'
          DataBinding.FieldName = 'Finish_Cabinets_Glazing_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinal_Total_PercentComplete: TcxGridDBColumn
          Caption = 'Final Assembly % Complete'
          DataBinding.FieldName = 'Final_Total_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          OnGetDisplayText = gvJobSummaryMfg_Total_PercentCompleteGetDisplayText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object gvJobSummaryFinal_DrawerBox_PercentComplete: TcxGridDBColumn
          Caption = 'DrawerBox'
          DataBinding.FieldName = 'Final_DrawerBox_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinal_DrawerFaceSlide_PercentComplete: TcxGridDBColumn
          Caption = 'DrawerFaceSlide'
          DataBinding.FieldName = 'Final_DrawerFaceSlide_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinal_DrawerInstall_PercentComplete: TcxGridDBColumn
          Caption = 'DrawerInstall'
          DataBinding.FieldName = 'Final_DrawerInstall_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinal_SpecialHardware_PercentComplete: TcxGridDBColumn
          Caption = 'SpecialHardware'
          DataBinding.FieldName = 'Final_SpecialHardware_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object gvJobSummaryFinal_FinalInspection_PercentComplete: TcxGridDBColumn
          Caption = 'FinalInspection'
          DataBinding.FieldName = 'Final_FinalInspection_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '0.00;(0.00)'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvJobSummary
      end
    end
  end
end
