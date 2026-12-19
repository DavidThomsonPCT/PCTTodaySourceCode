inherited frmJobCosting: TfrmJobCosting
  Left = 1946
  Top = 44
  Caption = 'Job Costing and Margin Form'
  ClientHeight = 677
  ClientWidth = 904
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 922
  ExplicitHeight = 718
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 658
    Width = 904
    ExplicitTop = 658
    ExplicitWidth = 904
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 904
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmJobDataEntry.ButtonImageList
    ParentColor = False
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
      ImageIndex = 0
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 1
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
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 279
    Width = 904
    Height = 379
    Align = alClient
    Buttons = []
    Caption = 'Job Costing Information'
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
    object Label1: TLabel
      Left = 51
      Top = 63
      Width = 71
      Height = 13
      Caption = 'Upgrades Cost'
    end
    object Label2: TLabel
      Left = 68
      Top = 144
      Width = 54
      Height = 13
      Caption = 'Install Cost'
    end
    object Label3: TLabel
      Left = 51
      Top = 171
      Width = 71
      Height = 13
      Caption = 'Touch-Up Cost'
    end
    object Label4: TLabel
      Left = 58
      Top = 117
      Width = 64
      Height = 13
      Caption = 'Delivery Cost'
    end
    object Label5: TLabel
      Left = 50
      Top = 90
      Width = 72
      Height = 13
      Caption = 'Pre-Finish Cost'
    end
    object Label6: TLabel
      Left = 55
      Top = 36
      Width = 67
      Height = 13
      Caption = 'Cabinets Cost'
    end
    object Label7: TLabel
      Left = 73
      Top = 263
      Width = 49
      Height = 13
      Caption = 'Total Cost'
    end
    object Label8: TLabel
      Left = 11
      Top = 290
      Width = 111
      Height = 13
      Caption = 'Gross Finalized Amount'
    end
    object Label9: TLabel
      Left = 66
      Top = 317
      Width = 56
      Height = 13
      Caption = 'Gross Profit'
    end
    object Label10: TLabel
      Left = 67
      Top = 343
      Width = 55
      Height = 13
      Caption = 'Job Markup'
    end
    object Label11: TLabel
      Left = 58
      Top = 198
      Width = 64
      Height = 13
      Caption = 'Referral Cost'
    end
    object edCabinetsCost: TcxDBCurrencyEdit
      Left = 128
      Top = 33
      DataBinding.DataField = 'CabinetsCost'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      TabOrder = 0
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
    object edOptionsCost: TcxDBCurrencyEdit
      Left = 128
      Top = 60
      DataBinding.DataField = 'OptionsCost'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      TabOrder = 1
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
    object edFinishCost: TcxDBCurrencyEdit
      Left = 128
      Top = 87
      DataBinding.DataField = 'FinishCost'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      TabOrder = 2
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
    object edDeliveryCost: TcxDBCurrencyEdit
      Left = 128
      Top = 114
      DataBinding.DataField = 'DeliveryCost'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      TabOrder = 3
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
    object edInstallCost: TcxDBCurrencyEdit
      Left = 128
      Top = 141
      DataBinding.DataField = 'InstallCost'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      TabOrder = 4
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
    object edTouchupCost: TcxDBCurrencyEdit
      Left = 128
      Top = 168
      DataBinding.DataField = 'TouchUpCost'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      TabOrder = 5
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
    object edTotalCost: TcxDBCurrencyEdit
      Left = 128
      Top = 260
      DataBinding.DataField = 'TotalCost'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      Enabled = False
      TabOrder = 7
      Width = 100
    end
    object edGrossProfit: TcxDBCurrencyEdit
      Left = 128
      Top = 314
      DataBinding.DataField = 'ActualGrossProfit'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      Enabled = False
      TabOrder = 8
      Width = 100
    end
    object btnCalculate2: TButton
      Left = 128
      Top = 226
      Width = 100
      Height = 25
      Caption = 'Calculate'
      TabOrder = 9
      OnClick = edCabinetsCostExit
    end
    object edFinalizedAmount: TcxCurrencyEdit
      Left = 128
      Top = 287
      TabOrder = 10
      Width = 100
    end
    object edReferralCost: TcxDBCurrencyEdit
      Left = 128
      Top = 195
      DataBinding.DataField = 'ReferralCost'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      TabOrder = 6
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
    object GroupBox1: TGroupBox
      Left = 249
      Top = 29
      Width = 642
      Height = 335
      Caption = 'Job Totals'
      TabOrder = 11
      object Label20: TLabel
        Left = 39
        Top = 27
        Width = 68
        Height = 13
        Caption = 'Total Finalized'
      end
      object Label12: TLabel
        Left = 427
        Top = 27
        Width = 82
        Height = 13
        Caption = 'Total Job Markup'
      end
      object Label13: TLabel
        Left = 214
        Top = 27
        Width = 102
        Height = 13
        Caption = 'Total Cabinet Markup'
      end
      object cxGrid1: TcxGrid
        Left = 2
        Top = 60
        Width = 638
        Height = 273
        Align = alBottom
        TabOrder = 0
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
          DataController.DataSource = dmJobDataEntry.dsJobs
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
            Visible = False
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
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object gvJobsTotalCost: TcxGridDBColumn
            Caption = 'Total Cost'
            DataBinding.FieldName = 'TotalCost'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object gvJobsCabinetCost: TcxGridDBColumn
            Caption = 'Cabinet Cost'
            DataBinding.FieldName = 'CabinetCost'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object gvJobsComputerCost: TcxGridDBColumn
            Caption = 'Computer Cost'
            DataBinding.FieldName = 'ComputerCost'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '$,0;($,0)'
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object gvJobsJobMargin: TcxGridDBColumn
            Caption = 'Job Markup'
            DataBinding.FieldName = 'JobMargin'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00;(0.00)'
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object gvJobsFactor: TcxGridDBColumn
            Caption = 'Cabinet Markup'
            DataBinding.FieldName = 'Factor'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00;(0.00)'
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = gvJobs
        end
      end
      object edTotalFinalized: TcxCurrencyEdit
        Left = 113
        Top = 24
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        TabOrder = 1
        Width = 80
      end
      object edTotalJobMarkup: TcxCurrencyEdit
        Left = 515
        Top = 24
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '0.00'
        TabOrder = 2
        Width = 80
      end
      object edTotalCabMarkup: TcxCurrencyEdit
        Left = 322
        Top = 24
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '0.00'
        TabOrder = 3
        Width = 80
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [3]
    Left = 0
    Top = 39
    Width = 904
    Height = 240
    Align = alTop
    Buttons = []
    Caption = 'Margin Information'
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
    object lblAdjustedLF: TcxLabel
      Left = 57
      Top = 37
      Caption = 'Adj. Total LF'
      TabOrder = 0
    end
    object lblCabinetCost: TcxLabel
      Left = 8
      Top = 64
      Caption = 'Resulting Cabinet Price'
      TabOrder = 1
    end
    object lblComputerCost: TcxLabel
      Left = 46
      Top = 91
      Caption = 'Computer Cost'
      TabOrder = 2
    end
    object lblGrossProfit: TcxLabel
      Left = 62
      Top = 151
      Caption = 'Gross Profit'
      TabOrder = 3
    end
    object lblGrossProfitPerLF: TcxLabel
      Left = 41
      Top = 178
      Caption = 'Gross Profit / LF'
      TabOrder = 4
    end
    object lblFactor: TcxLabel
      Left = 43
      Top = 205
      Caption = 'Cabinet Markup'
      TabOrder = 5
    end
    object edAdjustedLF: TcxDBMaskEdit
      Left = 128
      Top = 36
      BeepOnEnter = False
      DataBinding.DataField = 'AdjustedLF'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      Properties.Alignment.Horz = taLeftJustify
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '[-0-9]+'
      Properties.MaxLength = 0
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 6
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
    object edCabinetCost: TcxDBCurrencyEdit
      Left = 128
      Top = 63
      BeepOnEnter = False
      DataBinding.DataField = 'CabinetCost'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      Properties.Alignment.Horz = taLeftJustify
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.EditFormat = '$,0;($,0)'
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 7
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
    object edComputerCost: TcxDBCurrencyEdit
      Left = 128
      Top = 90
      BeepOnEnter = False
      DataBinding.DataField = 'ComputerCost'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      Properties.Alignment.Horz = taLeftJustify
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.EditFormat = '$,0;($,0)'
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 8
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
    object btnCalculate1: TButton
      Left = 128
      Top = 117
      Width = 100
      Height = 25
      Caption = 'Calculate'
      TabOrder = 9
      OnClick = btnCalculate1Click
    end
    object edMarginGrossProfit: TcxDBCurrencyEdit
      Left = 128
      Top = 150
      DataBinding.DataField = 'GrossProfit'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.EditFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 10
      Width = 100
    end
    object edGrossProfitPerLF: TcxDBCurrencyEdit
      Left = 128
      Top = 177
      DataBinding.DataField = 'GrossProfitPerLF'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.EditFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 11
      Width = 100
    end
    object edSalesMargin: TcxDBMaskEdit
      Left = 128
      Top = 204
      DataBinding.DataField = 'Factor'
      DataBinding.DataSource = dmJobDataEntry.dsJobCosting
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+?.?\d?\d?'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 12
      OnKeyDown = edAdjustedLFKeyDown
      Width = 100
    end
  end
  object edJobMargin: TcxDBMaskEdit [4]
    Left = 131
    Top = 622
    DataBinding.DataField = 'JobMargin'
    DataBinding.DataSource = dmJobDataEntry.dsJobCosting
    Enabled = False
    Properties.Alignment.Horz = taRightJustify
    Properties.MaskKind = emkRegExpr
    Properties.EditMask = '\d+?.?\d?\d?'
    Properties.MaxLength = 0
    Properties.ReadOnly = True
    StyleFocused.Color = clInfoBk
    StyleHot.Color = clSkyBlue
    TabOrder = 4
    OnKeyDown = edAdjustedLFKeyDown
    Width = 100
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 220
    Top = 2
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 324
    Top = 2
  end
  inherited tmrCheckUpdate: TTimer
    Left = 254
    Top = 2
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 289
    Top = 2
  end
end
