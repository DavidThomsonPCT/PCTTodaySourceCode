object frmJobCosting: TfrmJobCosting
  Left = 1946
  Top = 44
  Caption = 'Job Costing and Margin Form'
  ClientHeight = 748
  ClientWidth = 1003
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1003
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmFinalizeCabinetJobs.ButtonImageList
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
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 275
    Width = 1003
    Height = 473
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Job Costing Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 384
    object Label6: TLabel
      Left = 62
      Top = 117
      Width = 73
      Height = 15
      Alignment = taRightJustify
      Caption = 'Cabinets Cost'
    end
    object Label1: TLabel
      Left = 58
      Top = 146
      Width = 77
      Height = 15
      Alignment = taRightJustify
      Caption = 'Upgrades Cost'
    end
    object Label5: TLabel
      Left = 55
      Top = 175
      Width = 80
      Height = 15
      Alignment = taRightJustify
      Caption = 'Pre-Finish Cost'
    end
    object Label4: TLabel
      Left = 66
      Top = 204
      Width = 69
      Height = 15
      Alignment = taRightJustify
      Caption = 'Delivery Cost'
    end
    object Label2: TLabel
      Left = 77
      Top = 233
      Width = 58
      Height = 15
      Alignment = taRightJustify
      Caption = 'Install Cost'
    end
    object Label3: TLabel
      Left = 55
      Top = 262
      Width = 80
      Height = 15
      Alignment = taRightJustify
      Caption = 'Touch-Up Cost'
    end
    object Label11: TLabel
      Left = 68
      Top = 291
      Width = 67
      Height = 15
      Alignment = taRightJustify
      Caption = 'Referral Cost'
    end
    object Label7: TLabel
      Left = 82
      Top = 351
      Width = 53
      Height = 15
      Alignment = taRightJustify
      Caption = 'Total Cost'
    end
    object Label8: TLabel
      Left = 10
      Top = 380
      Width = 125
      Height = 15
      Alignment = taRightJustify
      Caption = 'Gross Finalized Amount'
    end
    object Label9: TLabel
      Left = 74
      Top = 409
      Width = 61
      Height = 15
      Alignment = taRightJustify
      Caption = 'Gross Profit'
    end
    object Label10: TLabel
      Left = 73
      Top = 438
      Width = 62
      Height = 15
      Caption = 'Job Markup'
    end
    object Label14: TLabel
      Left = 60
      Top = 30
      Width = 75
      Height = 15
      Alignment = taRightJustify
      Caption = 'Material Costs'
    end
    object Label15: TLabel
      Left = 53
      Top = 59
      Width = 82
      Height = 15
      Alignment = taRightJustify
      Caption = 'Mfg Labor Cost'
    end
    object Label16: TLabel
      Left = 55
      Top = 88
      Width = 80
      Height = 15
      Alignment = taRightJustify
      Caption = 'OS Labor Costs'
    end
    object GroupBox1: TGroupBox
      Left = 265
      Top = 84
      Width = 712
      Height = 335
      Caption = 'Job Totals'
      TabOrder = 0
      object Label20: TLabel
        Left = 39
        Top = 27
        Width = 75
        Height = 15
        Caption = 'Total Finalized'
      end
      object Label12: TLabel
        Left = 427
        Top = 27
        Width = 91
        Height = 15
        Caption = 'Total Job Markup'
      end
      object Label13: TLabel
        Left = 214
        Top = 27
        Width = 114
        Height = 15
        Caption = 'Total Cabinet Markup'
      end
      object grdCost: TcxGrid
        Left = 2
        Top = 60
        Width = 708
        Height = 273
        Align = alBottom
        TabOrder = 0
        object tvCost: TcxGridDBTableView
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
          DataController.DataSource = dsJobCost
          DataController.KeyFieldNames = 'ID'
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = '0.0'
              Kind = skAverage
              Position = spFooter
              Column = tvCostJobMargin
            end
            item
              Format = '0.0'
              Kind = skAverage
              Position = spFooter
              Column = tvCostFactor
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvCostJobNum
            end
            item
              Format = '$,0;($,0)'
              Kind = skSum
              Column = tvCostSales_Amount
            end
            item
              Format = '$,0;($,0)'
              Kind = skSum
              Column = tvCostFinalized_Sales_Amount
            end
            item
              Format = '0.00'
              Kind = skAverage
              Column = tvCostJobMargin
            end
            item
              Format = '0.00'
              Kind = skAverage
              Column = tvCostFactor
            end
            item
              Format = '$,0;($,0)'
              Kind = skSum
              Column = tvCostCabinetCost
            end
            item
              Format = '$,0;($,0)'
              Kind = skSum
              Column = tvCostComputerCost
            end
            item
              Format = '$,0;($,0)'
              Kind = skSum
              Column = tvCostTotalCost
            end
            item
              Format = '$,0;($,0)'
              Kind = skSum
              Column = tvCostFinalized_Sales_Amount_Gross
            end>
          DataController.Summary.OnAfterSummary = tvCostDataControllerSummaryAfterSummary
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
          Styles.ContentOdd = dmFinalizeCabinetJobs.styOddRow
          object tvCostID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvCostJobNum: TcxGridDBColumn
            Caption = 'Job #'
            DataBinding.FieldName = 'JobNum'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCostPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 35
          end
          object tvCostSales_Amount: TcxGridDBColumn
            Caption = 'Sales Amount'
            DataBinding.FieldName = 'Sales_Amount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '$,0;($,0)'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvCostFinalized_Sales: TcxGridDBColumn
            Caption = 'Finalized Sales Date'
            DataBinding.FieldName = 'Finalized_Sales'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvCostFinalized_Sales_Amount: TcxGridDBColumn
            Caption = 'Finalized Sales Amount'
            DataBinding.FieldName = 'Finalized_Sales_Amount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvCostFinalized_Sales_Amount_Gross: TcxGridDBColumn
            Caption = 'Gross Finalized Sales Amount'
            DataBinding.FieldName = 'Finalized_Sales_Amount_Gross'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvCostTotalCost: TcxGridDBColumn
            Caption = 'Total Cost'
            DataBinding.FieldName = 'TotalCost'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvCostCabinetCost: TcxGridDBColumn
            Caption = 'Cabinet Cost'
            DataBinding.FieldName = 'CabinetCost'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvCostComputerCost: TcxGridDBColumn
            Caption = 'Computer Cost'
            DataBinding.FieldName = 'ComputerCost'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taRightJustify
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvCostJobMargin: TcxGridDBColumn
            Caption = 'Job Markup'
            DataBinding.FieldName = 'JobMargin'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '0.00;(0.00)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvCostFactor: TcxGridDBColumn
            Caption = 'Cabinet Markup'
            DataBinding.FieldName = 'Factor'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '0.00;(0.00)'
            FooterAlignmentHorz = taRightJustify
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
        end
        object lvCost: TcxGridLevel
          GridView = tvCost
        end
      end
      object edtTotalFinalized: TcxCurrencyEdit
        Left = 119
        Top = 24
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 80
      end
      object edtTotalJobMarkup: TcxCurrencyEdit
        Left = 523
        Top = 24
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 80
      end
      object edtTotalCabMarkup: TcxCurrencyEdit
        Left = 333
        Top = 24
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '0.00'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 80
      end
    end
    object edtCabinetsCost: TcxDBCurrencyEdit
      Left = 141
      Top = 113
      DataBinding.DataField = 'CabinetsCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object edtOptionsCost: TcxDBCurrencyEdit
      Left = 141
      Top = 142
      DataBinding.DataField = 'OptionsCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object edtFinishCost: TcxDBCurrencyEdit
      Left = 141
      Top = 171
      DataBinding.DataField = 'FinishCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object edtDeliveryCost: TcxDBCurrencyEdit
      Left = 141
      Top = 200
      DataBinding.DataField = 'DeliveryCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object edtInstallCost: TcxDBCurrencyEdit
      Left = 141
      Top = 229
      DataBinding.DataField = 'InstallCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object edtTouchupCost: TcxDBCurrencyEdit
      Left = 141
      Top = 258
      DataBinding.DataField = 'TouchUpCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object edtReferralCost: TcxDBCurrencyEdit
      Left = 141
      Top = 287
      DataBinding.DataField = 'ReferralCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object btnCalculate2: TButton
      Left = 141
      Top = 316
      Width = 100
      Height = 25
      Caption = 'Calculate'
      TabOrder = 11
      OnClick = btnCalculate2Click
    end
    object edtTotalCost: TcxDBCurrencyEdit
      Left = 141
      Top = 347
      DataBinding.DataField = 'TotalCost'
      DataBinding.DataSource = dsCosting
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 100
    end
    object edtFinalizedAmount: TcxCurrencyEdit
      Left = 141
      Top = 376
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      Width = 100
    end
    object edtGrossProfit: TcxDBCurrencyEdit
      Left = 141
      Top = 405
      DataBinding.DataField = 'ActualGrossProfit'
      DataBinding.DataSource = dsCosting
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 100
    end
    object edtJobMargin: TcxDBMaskEdit
      Left = 141
      Top = 434
      DataBinding.DataField = 'JobMargin'
      DataBinding.DataSource = dsCosting
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+?.?\d?\d?'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 15
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object edtMaterialCost: TcxDBCurrencyEdit
      Left = 141
      Top = 26
      DataBinding.DataField = 'MaterialCost'
      DataBinding.DataSource = dsJobCost
      TabOrder = 1
      Width = 103
    end
    object edtMfgLaborCost: TcxDBCurrencyEdit
      Left = 141
      Top = 55
      DataBinding.DataField = 'MfgLaborCost'
      DataBinding.DataSource = dsCosting
      TabOrder = 2
      Width = 103
    end
    object edtOSLaborCost: TcxDBCurrencyEdit
      Left = 141
      Top = 84
      DataBinding.DataField = 'OSLaborCost'
      DataBinding.DataSource = dsCosting
      TabOrder = 3
      Width = 103
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 1003
    Height = 236
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Margin Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object lblAdjustedLF: TcxLabel
      Left = 70
      Top = 24
      Caption = 'Adj. Total LF'
      TabOrder = 0
    end
    object lblCabinetCost: TcxLabel
      Left = 12
      Top = 53
      Caption = 'Resulting Cabinet Price'
      TabOrder = 1
    end
    object lblComputerCost: TcxLabel
      Left = 53
      Top = 82
      Caption = 'Computer Cost'
      TabOrder = 2
    end
    object lblGrossProfit: TcxLabel
      Left = 73
      Top = 144
      Caption = 'Gross Profit'
      TabOrder = 3
    end
    object lblGrossProfitPerLF: TcxLabel
      Left = 50
      Top = 173
      Caption = 'Gross Profit / LF'
      TabOrder = 4
    end
    object lblFactor: TcxLabel
      Left = 49
      Top = 202
      Caption = 'Cabinet Markup'
      TabOrder = 5
    end
    object edtAdjustedLF: TcxDBMaskEdit
      Left = 144
      Top = 23
      BeepOnEnter = False
      DataBinding.DataField = 'AdjustedLF'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '[-0-9]+'
      Properties.MaxLength = 0
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 6
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object edtCabinetCost: TcxDBCurrencyEdit
      Left = 144
      Top = 52
      BeepOnEnter = False
      DataBinding.DataField = 'CabinetCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.EditFormat = '$,0;($,0)'
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 7
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object edtComputerCost: TcxDBCurrencyEdit
      Left = 144
      Top = 81
      BeepOnEnter = False
      DataBinding.DataField = 'ComputerCost'
      DataBinding.DataSource = dsCosting
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.EditFormat = '$,0;($,0)'
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 8
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
    object btnCalculate1: TButton
      Left = 144
      Top = 111
      Width = 100
      Height = 25
      Caption = 'Calculate'
      TabOrder = 9
      OnClick = btnCalculate1Click
    end
    object edtMarginGrossProfit: TcxDBCurrencyEdit
      Left = 144
      Top = 143
      DataBinding.DataField = 'GrossProfit'
      DataBinding.DataSource = dsCosting
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.EditFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 10
      Width = 100
    end
    object edtGrossProfitPerLF: TcxDBCurrencyEdit
      Left = 144
      Top = 172
      DataBinding.DataField = 'GrossProfitPerLF'
      DataBinding.DataSource = dsCosting
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.EditFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 11
      Width = 100
    end
    object edtSalesMargin: TcxDBMaskEdit
      Left = 144
      Top = 201
      DataBinding.DataField = 'Factor'
      DataBinding.DataSource = dsCosting
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+?.?\d?\d?'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 12
      OnKeyDown = edtAdjustedLFKeyDown
      Width = 100
    end
  end
  object datCosting: TFDQuery
    BeforePost = datCostingBeforePost
    OnNewRecord = datCostingNewRecord
    Connection = dmFinalizeCabinetJobs.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM JobCosting'
      'WHERE ExternalID = :JobID'
      ''
      '')
    Left = 488
    Top = 135
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCosting: TDataSource
    DataSet = datCosting
    Left = 488
    Top = 191
  end
  object ActionList1: TActionList
    Images = dmFinalizeCabinetJobs.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 344
    Top = 95
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object qryJobCost: TFDQuery
    Connection = dmFinalizeCabinetJobs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM INT = :JobNum'
      'DECLARE @ADDONPART VARCHAR(10) = :AddonPart'
      ''
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Amount'
      #9',JD.Finalized_Sales'
      #9',JD.Finalized_Sales_Amount'
      #9',JD.Finalized_Sales_Amount_Gross'
      #9',JC.TotalCost'
      #9',JC.CabinetCost'
      #9',JC.ComputerCost'
      #9',JC.JobMargin'
      #9',JC.Factor'
      'FROM PCjobData JD'
      #9'LEFT OUTER JOIN dbo.JobCosting JC ON JC.ExternalID = JD.ID'
      
        'WHERE JD.JobNum = @JOBNUM AND ISNULL(JD.AddOnPart,'#39#39') = ISNULL(@' +
        'ADDONPART,'#39#39')')
    Left = 656
    Top = 151
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 60215
      end
      item
        Name = 'ADDONPART'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobCost: TDataSource
    DataSet = qryJobCost
    Left = 656
    Top = 207
  end
  object updJobByID: TFDCommand
    Connection = dmFinalizeCabinetJobs.conMPCS
    CommandText.Strings = (
      'UPDATE PCJobData '
      #9'SET Finalized_Sales_Amount_Gross = :FinalizedAmount'
      #9#9',LF_Size_Final_Gross = :GrossLF'
      'WHERE ID = :JobID')
    ParamData = <
      item
        Name = 'FINALIZEDAMOUNT'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'GROSSLF'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 752
    Top = 127
  end
  object updJobByJobNum: TFDCommand
    Connection = dmFinalizeCabinetJobs.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @JOBNUM INT'
      ''
      'SET @JOBNUM = (SELECT JobNum FROM PCJObData WHERE ID = @JOBID)'
      ''
      'UPDATE PCJobData '
      #9'SET pd_TotalFinalized = :TotalFinalized'
      #9#9',pd_TotalJobMarkup = :TotalJobMarkup'
      #9#9',pd_TotalCabMarkup = :TotalCabMarkup'
      'WHERE JobNum = @JOBID')
    ParamData = <
      item
        Name = 'JOBID'
        ParamType = ptInput
      end
      item
        Name = 'TOTALFINALIZED'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TOTALJOBMARKUP'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TOTALCABMARKUP'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end>
    Left = 752
    Top = 183
  end
end
