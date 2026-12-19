inherited frmHoursForm: TfrmHoursForm
  Left = 1068
  Top = 124
  Caption = 'Estimate vs Actual Install Hours'
  ClientHeight = 858
  ClientWidth = 646
  ExplicitWidth = 664
  ExplicitHeight = 898
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 839
    Width = 646
    ExplicitTop = 429
    ExplicitWidth = 717
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 646
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmJobInstallHours.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 8
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = pnlOS
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 47
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = pnlOS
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
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 133
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 172
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton5: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 219
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = pnlOS
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 258
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = pnlOS
    end
    object ToolButton6: TToolButton
      Left = 297
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 646
    Height = 122
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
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
    object edContractor: TcxDBTextEdit
      Left = 83
      Top = 53
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmJobInstallHours.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 0
      Width = 214
    end
    object lblJobnum: TcxLabel
      Left = 45
      Top = 27
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 83
      Top = 26
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmJobInstallHours.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 2
      Width = 54
    end
    object lblPart: TcxLabel
      Left = 145
      Top = 27
      Caption = 'Part'
    end
    object edPart: TcxDBTextEdit
      Left = 169
      Top = 26
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmJobInstallHours.dsInstall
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
      Width = 36
    end
    object lblSalesRep: TcxLabel
      Left = 216
      Top = 27
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 21
      Top = 54
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 26
      Top = 81
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 83
      Top = 80
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmJobInstallHours.dsInstall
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
      Width = 214
    end
    object edSalesRep: TcxDBTextEdit
      Left = 267
      Top = 26
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dmJobInstallHours.dsInstall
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
      Width = 30
    end
    object lblPlannedShipDate: TcxLabel
      Left = 426
      Top = 54
      Caption = 'Committed Delivery'
      Style.TextColor = clDefault
      Transparent = True
    end
    object edPlannedShipDate: TcxDBDateEdit
      Left = 529
      Top = 53
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dmJobInstallHours.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      Width = 100
    end
    object lblPlannedInstallDate: TcxLabel
      Left = 423
      Top = 81
      Caption = 'Planned Install Date'
      Style.TextColor = clDefault
      Transparent = True
    end
    object edPlannedInstallDate: TcxDBDateEdit
      Left = 529
      Top = 80
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = dmJobInstallHours.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      Width = 100
    end
    object edConstructionType: TcxDBTextEdit
      Left = 436
      Top = 26
      TabStop = False
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dmJobInstallHours.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 14
      Width = 193
    end
    object cxLabel5: TcxLabel
      Left = 338
      Top = 27
      Caption = 'Construction Type'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
  end
  object pnlOS: TJvCaptionPanel [3]
    Left = 0
    Top = 161
    Width = 646
    Height = 256
    Align = alTop
    Buttons = []
    Caption = 'Estimated Install Hours'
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
    object cxGrid2: TcxGrid
      Left = 1
      Top = 20
      Width = 638
      Height = 229
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 249
      object gvEstHours: TcxGridDBTableView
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
        DataController.DataSource = dmJobInstallHours.dsHours
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Position = spFooter
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderHeight = 30
        OptionsView.Indicator = True
        Styles.ContentOdd = dmInstallHours.styOddRow
        OnCustomDrawColumnHeader = gvHoursFormCustomDrawColumnHeader
        object gvEstHoursID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvEstHoursJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvEstHoursJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvEstHoursPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object gvEstHoursEnvironment: TcxGridDBColumn
          DataBinding.FieldName = 'Environment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvEstHoursTotal_Install_Hours: TcxGridDBColumn
          Caption = 'Total'
          DataBinding.FieldName = 'Total_Install_Hours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.0;(,0.0)'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvEstHoursConst_Hours: TcxGridDBColumn
          Caption = 'Construction'
          DataBinding.FieldName = 'Const_Hours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.0;(,0.0)'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object gvEstHoursTrim_Hours: TcxGridDBColumn
          Caption = 'Trim'
          DataBinding.FieldName = 'Trim_Hours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.0;(,0.0)'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvEstHoursScribe_Hours: TcxGridDBColumn
          Caption = 'Scribe'
          DataBinding.FieldName = 'Scribe_Hours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.0;(,0.0)'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvEstHoursWoodTop_Hours: TcxGridDBColumn
          Caption = 'Wood Top'
          DataBinding.FieldName = 'WoodTop_Hours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.0;(,0.0)'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvEstHoursMisc_Hours: TcxGridDBColumn
          Caption = 'Misc'
          DataBinding.FieldName = 'Misc_Hours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.0;(,0.0)'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object cxGridDBTableView2: TcxGridDBTableView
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
        DataController.DataSource = dmInstallHours.dsExceptions
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = cxGridDBColumn10
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Position = spFooter
            Column = cxGridDBColumn13
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = cxGridDBColumn10
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Column = cxGridDBColumn13
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderHeight = 30
        OptionsView.Indicator = True
        Styles.ContentOdd = dmInstallHours.styOddRow
        object cxGridDBColumn8: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
        end
        object cxGridDBColumn9: TcxGridDBColumn
          Caption = 'Employee Department'
          DataBinding.FieldName = 'EmpDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object cxGridDBColumn10: TcxGridDBColumn
          Caption = 'Employee Name'
          DataBinding.FieldName = 'Trainee'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object cxGridDBColumn11: TcxGridDBColumn
          DataBinding.FieldName = 'Position'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object cxGridDBColumn12: TcxGridDBColumn
          Caption = 'Training Date'
          DataBinding.FieldName = 'TrainingDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object cxGridDBColumn13: TcxGridDBColumn
          Caption = 'Total Hours'
          DataBinding.FieldName = 'TotalHours'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvEstHours
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [4]
    Left = 0
    Top = 417
    Width = 646
    Height = 422
    Align = alClient
    Buttons = []
    Caption = 'Actual Install Hours'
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
    ExplicitTop = 437
    ExplicitHeight = 402
    object ToolBar2: TToolBar
      Left = 1
      Top = 20
      Width = 638
      Height = 39
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmJobInstallHours.imgList
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTRefreshButton2: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object PCTResetGrid2: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint2: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPrintPreview2: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPageSetup2: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton7: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll2: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object PCTExpandAll2: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton8: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
    object cxGrid1: TcxGrid
      Left = 1
      Top = 59
      Width = 638
      Height = 356
      Align = alClient
      TabOrder = 1
      ExplicitHeight = 336
      object gvHoursForm: TcxGridDBTableView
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
        DataController.DataSource = dmJobInstallHours.dsEstHours
        DataController.KeyFieldNames = 'JobNum'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = gvHoursFormTrainee
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = gvHoursFormTaskName
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Position = spFooter
            Column = gvHoursFormHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = gvHoursFormTrainee
          end
          item
            Format = ',0'
            Kind = skCount
            Column = gvHoursFormTaskName
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Column = gvHoursFormHours
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderHeight = 30
        OptionsView.Indicator = True
        Styles.ContentOdd = dmInstallHours.styOddRow
        OnCustomDrawColumnHeader = gvHoursFormCustomDrawColumnHeader
        object gvHoursFormID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          Width = 50
        end
        object gvHoursFormJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvHoursFormPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object gvHoursFormTrainee: TcxGridDBColumn
          Caption = 'Employee Name'
          DataBinding.FieldName = 'EmployeeName'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object gvHoursFormTaskName: TcxGridDBColumn
          Caption = 'Task Name'
          DataBinding.FieldName = 'TaskName'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvHoursFormHours: TcxGridDBColumn
          Caption = 'Task Hours'
          DataBinding.FieldName = 'Hours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvHoursFormDate: TcxGridDBColumn
          Caption = 'Task Date'
          DataBinding.FieldName = 'TrainingDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 75
        end
      end
      object gvExceptions: TcxGridDBTableView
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
        DataController.DataSource = dmInstallHours.dsExceptions
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = gvExceptionsTrainee
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Position = spFooter
            Column = gvExceptionsTotalHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = gvExceptionsTrainee
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Column = gvExceptionsTotalHours
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderHeight = 30
        OptionsView.Indicator = True
        Styles.ContentOdd = dmInstallHours.styOddRow
        object gvExceptionsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
        end
        object gvExceptionsEmpDepartment: TcxGridDBColumn
          Caption = 'Employee Department'
          DataBinding.FieldName = 'EmpDepartment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object gvExceptionsTrainee: TcxGridDBColumn
          Caption = 'Employee Name'
          DataBinding.FieldName = 'Trainee'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object gvExceptionsPosition: TcxGridDBColumn
          DataBinding.FieldName = 'Position'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvExceptionsTrainingDate: TcxGridDBColumn
          Caption = 'Training Date'
          DataBinding.FieldName = 'TrainingDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object gvExceptionsTotalHours: TcxGridDBColumn
          Caption = 'Total Hours'
          DataBinding.FieldName = 'TotalHours'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvHoursForm
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 440
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 482
  end
  inherited tmrCheckUpdate: TTimer
    Left = 542
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 342
    Top = 3
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]'
        '')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Install Task Hours by Job')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 42285.557945567130000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
