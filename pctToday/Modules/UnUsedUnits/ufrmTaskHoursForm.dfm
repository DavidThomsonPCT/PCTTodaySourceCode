object frmTaskHoursForm: TfrmTaskHoursForm
  Left = 3081
  Top = 10
  Caption = 'Estimated Install Hours Form'
  ClientHeight = 962
  ClientWidth = 648
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 648
    Height = 47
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
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 47
    Width = 648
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
    TabOrder = 1
    object edContractor: TcxDBTextEdit
      Left = 83
      Top = 53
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
      Width = 214
    end
    object edSalesRep: TcxDBTextEdit
      Left = 267
      Top = 26
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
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
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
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
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 100
    end
    object edConstructionType: TcxDBTextEdit
      Left = 436
      Top = 26
      TabStop = False
      DataBinding.DataField = 'Construction_Type'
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
  object pnlOS: TJvCaptionPanel
    Left = 0
    Top = 169
    Width = 648
    Height = 232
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
    object lblOSMaterialCost: TcxLabel
      Left = 167
      Top = 110
      Caption = 'Trim'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edTrim: TcxDBCurrencyEdit
      Left = 197
      Top = 109
      DataBinding.DataField = 'Trim_Hours'
      DataBinding.DataSource = dsTaskHours
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 3
      OnExit = edConstExit
      Width = 50
    end
    object lblOSShopLaborCost: TcxLabel
      Left = 145
      Top = 84
      Caption = 'Cabinets'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edScribeFitHours: TcxDBCurrencyEdit
      Left = 197
      Top = 83
      DataBinding.DataField = 'Scribe_Hours'
      DataBinding.DataSource = dsTaskHours
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 2
      OnExit = edConstExit
      Width = 50
    end
    object lblOSFinishCost: TcxLabel
      Left = 133
      Top = 137
      Caption = 'Wood Tops'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edWoodTopHours: TcxDBCurrencyEdit
      Left = 197
      Top = 136
      DataBinding.DataField = 'WoodTop_Hours'
      DataBinding.DataSource = dsTaskHours
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 4
      OnExit = edConstExit
      Width = 50
    end
    object lblOSDeliveryCost: TcxLabel
      Left = 137
      Top = 164
      Caption = 'Misc Tasks'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMiscTaskHours: TcxDBCurrencyEdit
      Left = 197
      Top = 163
      DataBinding.DataField = 'Misc_Hours'
      DataBinding.DataSource = dsTaskHours
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 5
      OnExit = edConstExit
      Width = 50
    end
    object lblOSInstallCost: TcxLabel
      Left = 349
      Top = 56
      Caption = '2nd Install'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object ed2ndInstallHours: TcxDBCurrencyEdit
      Left = 409
      Top = 55
      DataBinding.DataField = 'Install2_Hours'
      DataBinding.DataSource = dsTaskHours
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 6
      OnExit = ed2ndInstallHoursExit
      Width = 50
    end
    object lblOSSubTotal: TcxLabel
      Left = 83
      Top = 191
      Caption = 'Total Install Hours'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.TextStyle = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
    object edTotalInstallHours: TcxDBCurrencyEdit
      Left = 197
      Top = 190
      TabStop = False
      DataBinding.DataField = 'Total_Install_Hours'
      DataBinding.DataSource = dsTaskHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 50
    end
    object cbEnvironment: TcxDBComboBox
      Left = 122
      Top = 28
      DataBinding.DataField = 'Environment'
      DataBinding.DataSource = dsTaskHours
      Properties.Items.Strings = (
        'New Construction'
        'Remodel'
        'Finished Floor In'
        'Lived In Home')
      TabOrder = 0
      Width = 125
    end
    object cxLabel1: TcxLabel
      Left = 52
      Top = 28
      Caption = 'Environment'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Left = 99
      Top = 56
      Caption = 'Construction Type'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edConst: TcxDBCurrencyEdit
      Left = 197
      Top = 55
      DataBinding.DataField = 'Const_Hours'
      DataBinding.DataSource = dsTaskHours
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 1
      OnExit = edConstExit
      Width = 50
    end
    object cxLabel3: TcxLabel
      Left = 320
      Top = 84
      Caption = 'Touchup && Detail'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edTUD: TcxDBCurrencyEdit
      Left = 409
      Top = 83
      DataBinding.DataField = 'TUD_Hours'
      DataBinding.DataSource = dsTaskHours
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 7
      OnExit = ed2ndInstallHoursExit
      Width = 50
    end
    object cxLabel4: TcxLabel
      Left = 285
      Top = 110
      Caption = 'Total Services Hours'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.TextStyle = [fsBold]
      Style.IsFontAssigned = True
      Transparent = True
    end
    object edTotalServices: TcxDBCurrencyEdit
      Left = 409
      Top = 109
      TabStop = False
      DataBinding.DataField = 'Total_Services_Hours'
      DataBinding.DataSource = dsTaskHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 50
    end
    object cxLabel6: TcxLabel
      Left = 420
      Top = 164
      Caption = 'Logged In By'
    end
    object cbLoggedInDate: TcxDBDateEdit
      Left = 493
      Top = 190
      DataBinding.DataField = 'Logged_In_Date'
      DataBinding.DataSource = dsTaskHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 136
    end
    object Logged_In_Date: TcxLabel
      Left = 409
      Top = 191
      Caption = 'Logged In Date'
    end
    object edLoggedInBy: TcxDBTextEdit
      Left = 493
      Top = 163
      DataBinding.DataField = 'Logged_In_By'
      DataBinding.DataSource = dsTaskHours
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 136
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 401
    Width = 648
    Height = 561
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
    TabOrder = 2
    object ToolBar2: TToolBar
      Left = 1
      Top = 24
      Width = 640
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
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstallHours
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstallHours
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
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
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
        GridLink = grdInstallHours
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstallHours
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
    object grdInstallHours: TcxGrid
      Left = 1
      Top = 63
      Width = 640
      Height = 491
      Align = alClient
      TabOrder = 1
      object tvInstallHours: TcxGridDBTableView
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
        DataController.DataSource = dsInstallHours
        DataController.KeyFieldNames = 'JobNum'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvInstallHoursTrainee
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvInstallHoursTaskName
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Position = spFooter
            Column = tvInstallHoursHours
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvInstallHoursTrainee
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvInstallHoursTaskName
          end
          item
            Format = '0.00 Hrs'
            Kind = skSum
            Column = tvInstallHoursHours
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
        OnCustomDrawColumnHeader = tvInstallHoursCustomDrawColumnHeader
        object tvInstallHoursID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          Width = 50
        end
        object tvInstallHoursJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvInstallHoursPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvInstallHoursTrainee: TcxGridDBColumn
          Caption = 'Employee Name'
          DataBinding.FieldName = 'EmployeeName'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvInstallHoursTaskName: TcxGridDBColumn
          Caption = 'Task Name'
          DataBinding.FieldName = 'TaskName'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvInstallHoursHours: TcxGridDBColumn
          Caption = 'Task Hours'
          DataBinding.FieldName = 'Hours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvInstallHoursDate: TcxGridDBColumn
          Caption = 'Task Date'
          DataBinding.FieldName = 'TrainingDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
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
        ScrollbarAnnotations.CustomAnnotations = <>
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
      object lvInstallHours: TcxGridLevel
        GridView = tvInstallHours
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 272
    Top = 577
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdInstallHours
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]'
        '')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Install Hours')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44491.604398032410000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Sales_Initial'#13#10#9',Contractor'#13#10#9',Jo' +
      'b_Name'#13#10#9',Construction_Type'#13#10#9',Committed_Delivery_Date'#13#10#9',Planne' +
      'd_Install_Date'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3927270000c
      end>
    Left = 328
    Top = 103
  end
  object datTaskHours: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    OnNewRecord = datTaskHoursNewRecord
    CommandText = 'SELECT * '#13#10'FROM Install_Task_Hours'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '392727'
      end>
    Left = 32
    Top = 225
  end
  object qryInstallHours: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TaskName, EmployeeName, [Hours], TrainingDate, JobNum, Pa' +
      'rt, TaskDepartment = '#39'01 - Install'#39' '#13#10'FROM '#13#10#9'(SELECT ID, Instal' +
      'l, Punchlist, Prewalk, Travel, Safety, Absent, Other AS Other_In' +
      'stall, EmployeeName, TrainingDate, JobNum, Part, TaskDepartment ' +
      #13#10#9' FROM Install_Hours ) AS E '#13#10#9#9'UNPIVOT ([Hours] FOR TaskName ' +
      'IN (Install, Punchlist, Prewalk, Travel, Safety, Absent, Other_I' +
      'nstall )) AS U '#13#10'WHERE JobNum = :JobNum'#13#10'ORDER BY TrainingDate'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 128
    Top = 569
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 384
    Top = 103
  end
  object dsTaskHours: TDataSource
    DataSet = datTaskHours
    Left = 32
    Top = 281
  end
  object dsInstallHours: TDataSource
    DataSet = qryInstallHours
    Left = 128
    Top = 625
  end
  object ActionList1: TActionList
    Images = dmInstallSchedule.Images
    OnUpdate = ActionList1Update
    Left = 416
    Top = 593
    object acSave: TAction
      Category = 'Database'
      Caption = 'Save'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'Database'
      Caption = 'Cancel'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
end
