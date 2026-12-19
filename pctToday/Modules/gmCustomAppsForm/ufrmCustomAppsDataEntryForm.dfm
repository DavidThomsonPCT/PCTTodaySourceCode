inherited frmCustomAppsDataEntryForm: TfrmCustomAppsDataEntryForm
  Left = 747
  Top = 1
  Caption = 'Custom Applications Data Entry Form'
  ClientHeight = 1005
  ClientWidth = 635
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 653
  ExplicitHeight = 1046
  TextHeight = 13
  object Label23: TLabel [0]
    Left = 12
    Top = 22
    Width = 116
    Height = 13
    Caption = 'Appliance Type/Model #'
  end
  object Label27: TLabel [1]
    Left = 31
    Top = 28
    Width = 70
    Height = 13
    Caption = 'Main Category'
  end
  object Label36: TLabel [2]
    Left = 67
    Top = 100
    Width = 84
    Height = 13
    Caption = 'Finish Color/Code'
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 986
    Width = 635
    ExplicitTop = 986
    ExplicitWidth = 635
  end
  object pnlToolBar: TPanel [4]
    Left = 0
    Top = 0
    Width = 635
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 229
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCustomAppsForm.imgList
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
        Caption = 'btnPost'
        Enabled = False
        ImageIndex = 11
        OnClick = btnPostClick
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Caption = 'btnCancel'
        Enabled = False
        ImageIndex = 12
        OnClick = btnCancelClick
      end
      object ToolButton4: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 98
        Top = 0
        Caption = 'btnPrint'
        ImageIndex = 3
        OnClick = btnPrintClick
      end
      object ToolButton2: TToolButton
        Left = 139
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnAdminMode: TToolButton
        Left = 147
        Top = 0
        Caption = 'btnAdminMode'
        ImageIndex = 18
        Style = tbsCheck
        Visible = False
        OnClick = btnAdminModeClick
      end
      object btnCAChangelog: TToolButton
        Left = 188
        Top = 0
        Hint = 'Revision History'
        Caption = 'Revision History'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCAChangelogClick
      end
    end
    object btnReAssign: TButton
      Left = 519
      Top = 8
      Width = 99
      Height = 25
      Caption = 'Reassign to Job#'
      TabOrder = 1
      OnClick = btnReAssignClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel [5]
    Left = 0
    Top = 41
    Width = 635
    Height = 150
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object lblPlannedInstall: TLabel
      Left = 9
      Top = 76
      Width = 70
      Height = 13
      Caption = 'Planned Install'
    end
    object lblBidLF: TLabel
      Left = 38
      Top = 92
      Width = 41
      Height = 26
      Alignment = taRightJustify
      Caption = 'Planned Delivery'
      WordWrap = True
    end
    object lblFinalDate: TLabel
      Left = 443
      Top = 76
      Width = 67
      Height = 13
      Caption = 'Finalized Date'
    end
    object lblFinalAmount: TLabel
      Left = 429
      Top = 100
      Width = 81
      Height = 13
      Caption = 'Finalized Amount'
    end
    object lblFinalLF: TLabel
      Left = 455
      Top = 123
      Width = 55
      Height = 13
      Caption = 'Finalized LF'
    end
    object lblJobnum: TcxLabel
      Left = 47
      Top = 23
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 158
      Top = 23
      Caption = 'Part'
      TabOrder = 1
    end
    object lblSalesRep: TcxLabel
      Left = 243
      Top = 23
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 2
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 298
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 37
    end
    object lblContractor: TcxLabel
      Left = 23
      Top = 49
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 4
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 85
      Top = 48
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
    object lblJobName: TcxLabel
      Left = 360
      Top = 23
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 6
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 417
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object edFinalizedDate: TcxDBDateEdit
      Left = 516
      Top = 73
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 100
    end
    object edFinalizedAmount: TcxDBCurrencyEdit
      Left = 516
      Top = 97
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 100
    end
    object lblJobLocation: TcxLabel
      Left = 344
      Top = 49
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 10
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 417
      Top = 48
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 200
    end
    object edFinalizedLF: TcxDBTextEdit
      Left = 516
      Top = 121
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 100
    end
    object edPlannedInstall: TcxDBDateEdit
      Left = 85
      Top = 73
      TabStop = False
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 100
    end
    object edPlannedDelivery: TcxDBDateEdit
      Left = 85
      Top = 97
      TabStop = False
      DataBinding.DataField = 'Planned_Shipped_Date'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 100
    end
    object edJobNum: TcxDBTextEdit
      Left = 85
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 67
    end
    object cbPart: TcxComboBox
      Left = 185
      Top = 22
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      OnEnter = cbPartEnter
      OnExit = cbPartExit
      OnKeyDown = cbPartKeyDown
      Width = 52
    end
  end
  object pnlRequestInfo: TJvCaptionPanel [6]
    Left = 0
    Top = 626
    Width = 635
    Height = 158
    Align = alTop
    Buttons = []
    Caption = 'Stage 2 - Processing'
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
    object lblStatusDate: TLabel
      Left = 456
      Top = 73
      Width = 57
      Height = 13
      Caption = 'Status Date'
    end
    object lblStatusReason: TLabel
      Left = 443
      Top = 100
      Width = 70
      Height = 13
      Caption = 'Status Reason'
    end
    object lblStatusBy: TLabel
      Left = 33
      Top = 132
      Width = 46
      Height = 13
      Caption = 'Status By'
    end
    object lblStage2CompleteBy: TLabel
      Left = 413
      Top = 131
      Width = 100
      Height = 13
      Caption = 'Stage 2 Complete By'
    end
    object lblStage2Complete: TLabel
      Left = 205
      Top = 131
      Width = 85
      Height = 13
      Caption = 'Stage 2 Complete'
    end
    object lblReturnedToSales: TLabel
      Left = 16
      Top = 22
      Width = 63
      Height = 26
      Alignment = taCenter
      Caption = 'Returned To Sales'
      WordWrap = True
    end
    object lblReceivedFromSales: TLabel
      Left = 442
      Top = 22
      Width = 71
      Height = 26
      Alignment = taCenter
      Caption = 'Received From Sales'
      WordWrap = True
    end
    object lblReturnedReason: TLabel
      Left = 196
      Top = 22
      Width = 48
      Height = 26
      Alignment = taCenter
      Caption = 'Returned Reason'
      WordWrap = True
    end
    object Label44: TLabel
      Left = 28
      Top = 73
      Width = 51
      Height = 13
      Caption = 'Revision #'
    end
    object edStatusDate: TcxDBDateEdit
      Left = 519
      Top = 70
      DataBinding.DataField = 'StatusDate'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edStatusDatePropertiesEditValueChanged
      TabOrder = 0
      Width = 100
    end
    object cbStatusReason: TcxDBLookupComboBox
      Left = 519
      Top = 97
      DataBinding.DataField = 'StatusReason'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.DropDownRows = 12
      Properties.DropDownWidth = 150
      Properties.KeyFieldNames = 'Reason'
      Properties.ListColumns = <
        item
          FieldName = 'Reason'
        end>
      Properties.ListSource = dmCustomAppsForm.dsStatusReason
      Properties.OnEditValueChanged = cbStatusReasonPropertiesEditValueChanged
      TabOrder = 1
      Width = 100
    end
    object edStatusBy: TcxDBTextEdit
      Left = 85
      Top = 128
      DataBinding.DataField = 'StatusBy'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
    object edStage2CompleteBy: TcxDBTextEdit
      Left = 519
      Top = 128
      DataBinding.DataField = 'Stage2CompleteBy'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 100
    end
    object edStage2Complete: TcxDBDateEdit
      Left = 296
      Top = 128
      DataBinding.DataField = 'Stage2Complete'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edStage2CompletePropertiesEditValueChanged
      TabOrder = 4
      Width = 100
    end
    object cxGrid1: TcxGrid
      Left = 194
      Top = 73
      Width = 242
      Height = 45
      TabOrder = 5
      object gvCustomAppHours: TcxGridDBTableView
        FilterBox.Visible = fvNever
        DataController.DataSource = dmCustomAppsForm.dsCustomApp
        DataController.KeyFieldNames = 'CAID'
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.Inactive = dmCustomAppsForm.cxStyle1
        object gvCustomAppHoursCAID: TcxGridDBColumn
          DataBinding.FieldName = 'CAID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvCustomAppHoursEst_Bid_Hours: TcxGridDBColumn
          Caption = 'Bid Hrs'
          DataBinding.FieldName = 'Est_Bid_Hours'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvCustomAppHoursEst_Final_Hours: TcxGridDBColumn
          Caption = 'Final Hrs'
          DataBinding.FieldName = 'Est_Final_Hours'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvCustomAppHoursEst_Eng_Hours: TcxGridDBColumn
          Caption = 'Eng Hrs'
          DataBinding.FieldName = 'Est_Eng_Hours'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvCustomAppHoursEst_Shop_Hours: TcxGridDBColumn
          Caption = 'Mfg Hrs'
          DataBinding.FieldName = 'Est_Shop_Hours'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvCustomAppHours
      end
    end
    object edReturnedToSales: TcxDBDateEdit
      Left = 85
      Top = 24
      DataBinding.DataField = 'ReturnedToSales'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edReturnedToSalesPropertiesEditValueChanged
      TabOrder = 6
      Width = 100
    end
    object edReceivedFromSales: TcxDBDateEdit
      Left = 519
      Top = 24
      DataBinding.DataField = 'ReceivedFromSales'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edReturnedToSalesPropertiesEditValueChanged
      TabOrder = 7
      Width = 100
    end
    object memReturnedReason: TcxDBMemo
      Left = 250
      Top = 24
      DataBinding.DataField = 'ReturnedReason'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = edReturnedToSalesPropertiesEditValueChanged
      TabOrder = 8
      Height = 45
      Width = 186
    end
    object edRevNum: TcxDBTextEdit
      Left = 85
      Top = 70
      DataBinding.DataField = 'Revision_Num'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 65
    end
  end
  object pnlDetails: TJvCaptionPanel [7]
    Left = 0
    Top = 784
    Width = 635
    Height = 76
    Align = alTop
    Buttons = []
    Caption = 'Stage 3 - Manufacturing'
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
    object lblMfgStart: TLabel
      Left = 34
      Top = 24
      Width = 45
      Height = 13
      Caption = 'Mfg Start'
    end
    object lblMfgComplete: TLabel
      Left = 444
      Top = 24
      Width = 66
      Height = 13
      Caption = 'Mfg Complete'
    end
    object lblDaysInMfg: TLabel
      Left = 234
      Top = 24
      Width = 56
      Height = 13
      Caption = 'Days in Mfg'
    end
    object lblStage3CompleteBy: TLabel
      Left = 410
      Top = 51
      Width = 100
      Height = 13
      Caption = 'Stage 3 Complete By'
    end
    object lblStage3Complete: TLabel
      Left = 205
      Top = 50
      Width = 85
      Height = 13
      Caption = 'Stage 3 Complete'
    end
    object edMfgStart: TcxDBDateEdit
      Left = 85
      Top = 21
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edStatusDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object edMfgComplete: TcxDBDateEdit
      Left = 516
      Top = 21
      DataBinding.DataField = 'Mfg_Complete'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edStatusDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 100
    end
    object edDaysInMfg: TcxDBTextEdit
      Left = 296
      Top = 21
      DataBinding.DataField = 'Mfg_Days'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
    object edStage3CompleteBy: TcxDBTextEdit
      Left = 516
      Top = 47
      DataBinding.DataField = 'Stage3CompleteBy'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 100
    end
    object edStage3Complete: TcxDBDateEdit
      Left = 296
      Top = 47
      DataBinding.DataField = 'Stage3Complete'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edStatusDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 100
    end
  end
  object pnlPricing: TJvCaptionPanel [8]
    Left = 0
    Top = 860
    Width = 635
    Height = 77
    Align = alTop
    Buttons = []
    Caption = 'Stage 4 - Delivery & Installation'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    object lblShipped: TLabel
      Left = 34
      Top = 24
      Width = 38
      Height = 13
      Caption = 'Shipped'
    end
    object lblInstalled: TLabel
      Left = 245
      Top = 24
      Width = 41
      Height = 13
      Caption = 'Installed'
    end
    object lblStage4Complete: TLabel
      Left = 205
      Top = 50
      Width = 85
      Height = 13
      Caption = 'Stage 4 Complete'
    end
    object lblStage4CompleteBy: TLabel
      Left = 410
      Top = 50
      Width = 100
      Height = 13
      Caption = 'Stage 4 Complete By'
    end
    object edShipped: TcxDBDateEdit
      Left = 85
      Top = 21
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edStatusDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object edInstalled: TcxDBDateEdit
      Left = 296
      Top = 21
      DataBinding.DataField = 'New_1'
      DataBinding.DataSource = dmCustomAppsForm.dsJobInfo
      Enabled = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edStatusDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 100
    end
    object edStage4Complete: TcxDBDateEdit
      Left = 296
      Top = 47
      DataBinding.DataField = 'Stage4Complete'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edStatusDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
    object edStage4CompleteBy: TcxDBTextEdit
      Left = 516
      Top = 47
      DataBinding.DataField = 'Stage4CompleteBy'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 100
    end
  end
  object pnlStatus: TJvCaptionPanel [9]
    Left = 0
    Top = 937
    Width = 635
    Height = 49
    Align = alClient
    Buttons = []
    Caption = 'Stage 5 - Final Documentation'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 6
    object lblStage5Complete: TLabel
      Left = 201
      Top = 25
      Width = 85
      Height = 13
      Caption = 'Stage 5 Complete'
    end
    object lblStage5CompleteBy: TLabel
      Left = 410
      Top = 25
      Width = 100
      Height = 13
      Caption = 'Stage 5 Complete By'
    end
    object edStage5Complete: TcxDBDateEdit
      Left = 292
      Top = 22
      DataBinding.DataField = 'Stage5Complete'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edStatusDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object edStage5CompleteBy: TcxDBTextEdit
      Left = 516
      Top = 22
      DataBinding.DataField = 'Stage5CompleteBy'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 100
    end
  end
  object pnlRequest: TJvCaptionPanel [10]
    Left = 0
    Top = 191
    Width = 635
    Height = 435
    Align = alTop
    Buttons = []
    Caption = 'Stage 1 - Customer Request'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 7
    object lblTask: TLabel
      Left = 5
      Top = 26
      Width = 70
      Height = 13
      Caption = 'Main Category'
    end
    object Label1: TLabel
      Left = 8
      Top = 51
      Width = 67
      Height = 13
      Caption = 'Sub-Category'
    end
    object lblRequestComments: TLabel
      Left = 240
      Top = 22
      Width = 50
      Height = 26
      Alignment = taRightJustify
      Caption = 'Request Comments'
      WordWrap = True
    end
    object lblLoggedInDate: TLabel
      Left = 216
      Top = 74
      Width = 74
      Height = 13
      Caption = 'Logged In Date'
    end
    object lblLoggedInBy: TLabel
      Left = 447
      Top = 74
      Width = 63
      Height = 13
      Caption = 'Logged In By'
    end
    object lblPrice: TLabel
      Left = 56
      Top = 360
      Width = 23
      Height = 13
      Caption = 'Price'
    end
    object lblPriceNotes: TLabel
      Left = 25
      Top = 384
      Width = 54
      Height = 13
      Caption = 'Price Notes'
    end
    object lblDescription: TLabel
      Left = 257
      Top = 304
      Width = 61
      Height = 26
      Alignment = taRightJustify
      Caption = 'Custom App Description'
      WordWrap = True
    end
    object Label6: TLabel
      Left = 263
      Top = 384
      Width = 55
      Height = 13
      Caption = 'Priced Date'
    end
    object Label5: TLabel
      Left = 466
      Top = 383
      Width = 44
      Height = 13
      Caption = 'Priced By'
    end
    object lblStage1CompleteBy: TLabel
      Left = 450
      Top = 400
      Width = 60
      Height = 26
      Alignment = taRightJustify
      Caption = 'Stage 1 Complete By'
      WordWrap = True
    end
    object lblStage1Complete: TLabel
      Left = 233
      Top = 410
      Width = 85
      Height = 13
      Caption = 'Stage 1 Complete'
    end
    object Label20: TLabel
      Left = 22
      Top = 307
      Width = 57
      Height = 13
      Caption = 'Room Name'
    end
    object Label21: TLabel
      Left = 41
      Top = 333
      Width = 38
      Height = 13
      Caption = 'Room #'
    end
    object Label41: TLabel
      Left = 519
      Top = 33
      Width = 24
      Height = 13
      Caption = 'Sort:'
    end
    object Label42: TLabel
      Left = 444
      Top = 352
      Width = 66
      Height = 26
      Alignment = taRightJustify
      Caption = 'Pending Required Info'
      WordWrap = True
    end
    object Label43: TLabel
      Left = 247
      Top = 360
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Received Date'
    end
    object gbCustomApp: TGroupBox
      Left = 647
      Top = 26
      Width = 610
      Height = 106
      Caption = 'Custom App'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 5
      object lblCACabinetConstruction: TLabel
        Left = 10
        Top = 19
        Width = 128
        Height = 13
        Caption = 'Cabinet Construction Style'
      end
      object lblCAMaterial: TLabel
        Left = 10
        Top = 59
        Width = 38
        Height = 13
        Caption = 'Material'
      end
      object lblCAFinish: TLabel
        Left = 328
        Top = 19
        Width = 27
        Height = 13
        Caption = 'Finish'
      end
      object lblCAInstall: TLabel
        Left = 330
        Top = 77
        Width = 29
        Height = 13
        Caption = 'Install'
      end
      object cbCAYes: TcxDBCheckBox
        Left = 368
        Top = 74
        Caption = 'Yes'
        DataBinding.DataField = 'CAYes'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'X'
        Properties.ValueUnchecked = ' '
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 0
      end
      object cbCANo: TcxDBCheckBox
        Left = 420
        Top = 74
        Caption = 'No'
        DataBinding.DataField = 'CANo'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'X'
        Properties.ValueUnchecked = ' '
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 1
      end
      object edCACabinetConstruction: TcxDBTextEdit
        Left = 10
        Top = 35
        DataBinding.DataField = 'CACabinetConstruction'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 2
        Width = 277
      end
      object edCAMaterial: TcxDBTextEdit
        Left = 10
        Top = 75
        DataBinding.DataField = 'CAMaterial'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 3
        Width = 277
      end
      object edCAFinish: TcxDBTextEdit
        Left = 328
        Top = 35
        DataBinding.DataField = 'CAFinish'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 4
        Width = 277
      end
    end
    object cbMainCategory: TcxDBLookupComboBox
      Left = 85
      Top = 23
      DataBinding.DataField = 'CAMainCat'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.DropDownRows = 9
      Properties.DropDownWidth = 500
      Properties.KeyFieldNames = 'MainCatName'
      Properties.ListColumns = <
        item
          Caption = 'Name:'
          MinWidth = 125
          Width = 125
          FieldName = 'MainCatName'
        end
        item
          Caption = 'Non Standard PCT Offerings:'
          MinWidth = 350
          Width = 350
          FieldName = 'MainCatDesc'
        end>
      Properties.ListSource = dmCustomAppsForm.dsMainCat
      Properties.OnCloseUp = cbMainCategoryPropertiesCloseUp
      Properties.OnEditValueChanged = cbMainCategoryPropertiesEditValueChanged
      TabOrder = 0
      OnExit = cbMainCategoryExit
      Width = 125
    end
    object cbSubCategory: TcxDBLookupComboBox
      Left = 85
      Top = 48
      DataBinding.DataField = 'CASubCat'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.DropDownRows = 12
      Properties.DropDownWidth = 150
      Properties.KeyFieldNames = 'SubCatName'
      Properties.ListColumns = <
        item
          FieldName = 'SubCatName'
        end>
      Properties.ListSource = dmCustomAppsForm.dsSubCat
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      TabOrder = 1
      OnEnter = cbSubCategoryEnter
      Width = 125
    end
    object memComments: TcxDBMemo
      Left = 296
      Top = 23
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      TabOrder = 2
      Height = 45
      Width = 214
    end
    object edLoggedInDate: TcxDBDateEdit
      Left = 296
      Top = 71
      DataBinding.DataField = 'LoggedInDate'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 100
    end
    object edLoggedInBy: TcxDBTextEdit
      Left = 516
      Top = 71
      DataBinding.DataField = 'LoggedInBy'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 100
    end
    object gbAppliancePanel: TGroupBox
      Left = 1266
      Top = 26
      Width = 609
      Height = 186
      Caption = 'Appliance Panel'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 6
      object Label2: TLabel
        Left = 12
        Top = 66
        Width = 128
        Height = 13
        Caption = 'Cabinet Construction Style'
      end
      object Label3: TLabel
        Left = 234
        Top = 66
        Width = 38
        Height = 13
        Caption = 'Material'
      end
      object Label4: TLabel
        Left = 234
        Top = 113
        Width = 27
        Height = 13
        Caption = 'Finish'
      end
      object Label7: TLabel
        Left = 453
        Top = 130
        Width = 29
        Height = 13
        Caption = 'Install'
      end
      object Label8: TLabel
        Left = 12
        Top = 22
        Width = 24
        Height = 13
        Caption = 'Type'
      end
      object Label9: TLabel
        Left = 12
        Top = 111
        Width = 133
        Height = 13
        Caption = 'Door/Drawer Style/Group #'
      end
      object Label10: TLabel
        Left = 12
        Top = 160
        Width = 57
        Height = 13
        Caption = 'Panel Style:'
      end
      object Label22: TLabel
        Left = 234
        Top = 22
        Width = 60
        Height = 13
        Caption = 'Mfg/Supplier'
      end
      object Label24: TLabel
        Left = 451
        Top = 22
        Width = 39
        Height = 13
        Caption = 'Model #'
      end
      object edAPCabinetConstruction: TcxDBTextEdit
        Left = 12
        Top = 82
        DataBinding.DataField = 'APCabinetConstruction'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 1
        Width = 200
      end
      object edAPMaterial: TcxDBTextEdit
        Left = 234
        Top = 82
        DataBinding.DataField = 'APMaterial'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 3
        Width = 200
      end
      object edAPFinish: TcxDBTextEdit
        Left = 234
        Top = 127
        DataBinding.DataField = 'APFinish'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 4
        Width = 200
      end
      object cbAPYes: TcxDBCheckBox
        Left = 488
        Top = 127
        Caption = 'Yes'
        DataBinding.DataField = 'APYes'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'X'
        Properties.ValueUnchecked = ' '
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 5
      end
      object cbAPNo: TcxDBCheckBox
        Left = 528
        Top = 127
        Caption = 'No'
        DataBinding.DataField = 'APNo'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'X'
        Properties.ValueUnchecked = ' '
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 6
      end
      object edAPApplianceType: TcxDBTextEdit
        Left = 12
        Top = 39
        DataBinding.DataField = 'APApplianceType'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 0
        Width = 200
      end
      object edAPDoorDrawer: TcxDBTextEdit
        Left = 12
        Top = 127
        DataBinding.DataField = 'APDoorDrawer'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 2
        Width = 200
      end
      object edAPApplianceMfg: TcxDBTextEdit
        Left = 234
        Top = 39
        DataBinding.DataField = 'APApplianceMfg'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 7
        Width = 200
      end
      object edAPApplianceModel: TcxDBTextEdit
        Left = 451
        Top = 39
        DataBinding.DataField = 'APApplianceModel'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 8
        Width = 150
      end
      object cbMfgSpec: TcxDBCheckBox
        Left = 92
        Top = 157
        Caption = 'Manufacturer Spec'
        DataBinding.DataField = 'APMfgSpecs'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'X'
        Properties.ValueUnchecked = ' '
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 9
      end
      object cbCustomFit: TcxDBCheckBox
        Left = 233
        Top = 157
        Caption = 'Custom Fit'
        DataBinding.DataField = 'APCustomFit'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'X'
        Properties.ValueUnchecked = ' '
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 10
      end
    end
    object edPrice: TcxDBTextEdit
      Left = 85
      Top = 357
      DataBinding.DataField = 'Price'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 125
    end
    object memPriceNotes: TcxDBMemo
      Left = 85
      Top = 381
      DataBinding.DataField = 'PriceNotes'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Height = 46
      Width = 125
    end
    object memDescription: TcxDBMemo
      Left = 324
      Top = 304
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Height = 46
      Width = 292
    end
    object edPricedDate: TcxDBDateEdit
      Left = 324
      Top = 381
      DataBinding.DataField = 'PricedDate'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edPricedDatePropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 100
    end
    object edPricedBy: TcxDBTextEdit
      Left = 516
      Top = 381
      DataBinding.DataField = 'PricedBy'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 100
    end
    object edStage1CompleteBy: TcxDBTextEdit
      Left = 516
      Top = 406
      DataBinding.DataField = 'Stage1CompleteBy'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Enabled = False
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 100
    end
    object edStage1Complete: TcxDBDateEdit
      Left = 324
      Top = 406
      DataBinding.DataField = 'Stage1Complete'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edStage1CompletePropertiesEditValueChanged
      TabOrder = 13
      Width = 100
    end
    object edRoomName: TcxDBTextEdit
      Left = 85
      Top = 303
      DataBinding.DataField = 'RoomName'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      TabOrder = 14
      Width = 125
    end
    object edRoomNum: TcxDBTextEdit
      Left = 85
      Top = 330
      DataBinding.DataField = 'RoomNum'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
      TabOrder = 15
      Width = 125
    end
    object gbFinish: TGroupBox
      Left = 1266
      Top = 222
      Width = 610
      Height = 207
      Caption = 'Finish'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 16
      object Label25: TLabel
        Left = 339
        Top = 16
        Width = 55
        Height = 13
        Caption = 'Wood Type'
      end
      object Label26: TLabel
        Left = 51
        Top = 62
        Width = 50
        Height = 13
        Caption = 'Door Style'
      end
      object Label28: TLabel
        Left = 47
        Top = 39
        Width = 54
        Height = 13
        Caption = 'Finish Type'
      end
      object Label29: TLabel
        Left = 328
        Top = 41
        Width = 66
        Height = 13
        Caption = 'Sub Category'
      end
      object Label30: TLabel
        Left = 83
        Top = 131
        Width = 68
        Height = 13
        Caption = 'Door Quantity'
      end
      object Label31: TLabel
        Left = 102
        Top = 108
        Width = 49
        Height = 13
        Caption = 'Approx LF'
      end
      object Label32: TLabel
        Left = 18
        Top = 159
        Width = 57
        Height = 13
        Caption = 'Glaze Type:'
      end
      object Label33: TLabel
        Left = 258
        Top = 159
        Width = 69
        Height = 13
        Caption = 'Distress Type:'
      end
      object Label34: TLabel
        Left = 339
        Top = 63
        Width = 55
        Height = 13
        Caption = 'Finish Color'
        WordWrap = True
      end
      object Label35: TLabel
        Left = 356
        Top = 85
        Width = 38
        Height = 13
        Caption = 'Supplier'
      end
      object Label37: TLabel
        Left = 340
        Top = 108
        Width = 54
        Height = 13
        Caption = 'Glaze Color'
      end
      object Label38: TLabel
        Left = 40
        Top = 16
        Width = 61
        Height = 13
        Caption = 'Construction'
      end
      object Label39: TLabel
        Left = 89
        Top = 85
        Width = 62
        Height = 13
        Caption = 'EdgeBanding'
      end
      object Label40: TLabel
        Left = 319
        Top = 132
        Width = 75
        Height = 13
        Caption = 'Custom Color #'
      end
      object cbMaterial: TcxDBLookupComboBox
        Left = 400
        Top = 13
        DataBinding.DataField = 'Material'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.DropDownListStyle = lsEditList
        Properties.DropDownRows = 9
        Properties.DropDownWidth = 200
        Properties.KeyFieldNames = 'Terminology'
        Properties.ListColumns = <
          item
            FieldName = 'Terminology'
          end>
        Properties.ListSource = dmCustomAppsForm.dsMaterialLookup
        Properties.OnEditValueChanged = cbMaterialPropertiesEditValueChanged
        Style.Color = 13027071
        TabOrder = 0
        Width = 150
      end
      object cbDoorStyle: TcxDBLookupComboBox
        Left = 107
        Top = 59
        DataBinding.DataField = 'DoorStyle'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.DropDownRows = 9
        Properties.DropDownWidth = 200
        Properties.KeyFieldNames = 'Terminology'
        Properties.ListColumns = <
          item
            FieldName = 'Terminology'
          end>
        Properties.ListSource = dmCustomAppsForm.dsDoorStyleLookup
        Properties.OnEditValueChanged = cbMaterialPropertiesEditValueChanged
        Style.Color = 13027071
        TabOrder = 1
        Width = 150
      end
      object edQuantity: TcxDBTextEdit
        Left = 157
        Top = 128
        DataBinding.DataField = 'Quantity'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.OnEditValueChanged = cbMaterialPropertiesEditValueChanged
        Properties.OnValidate = edQuantityPropertiesValidate
        Style.Color = 13027071
        TabOrder = 9
        Width = 100
      end
      object edApproxLF: TcxDBTextEdit
        Left = 157
        Top = 105
        DataBinding.DataField = 'Approx_LF'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Style.Color = 13027071
        TabOrder = 8
        Width = 100
      end
      object cbAccented: TcxDBCheckBox
        Left = 80
        Top = 157
        Caption = 'Accented'
        DataBinding.DataField = 'Glaze_Accented'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'True'
        Properties.ValueUnchecked = 'False'
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 10
      end
      object cbFull: TcxDBCheckBox
        Left = 161
        Top = 157
        Caption = 'Full'
        DataBinding.DataField = 'Glaze_Full'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'True'
        Properties.ValueUnchecked = 'False'
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 11
      end
      object cbWormHole: TcxDBCheckBox
        Left = 333
        Top = 157
        Caption = 'Worm Hole'
        DataBinding.DataField = 'Distress_WormHole'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'True'
        Properties.ValueUnchecked = 'False'
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 12
      end
      object cbGouge: TcxDBCheckBox
        Left = 408
        Top = 157
        Caption = 'Gouge'
        DataBinding.DataField = 'Distress_Gouge'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'True'
        Properties.ValueUnchecked = 'False'
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 13
      end
      object cbDent: TcxDBCheckBox
        Left = 472
        Top = 157
        Caption = 'Dent'
        DataBinding.DataField = 'Distress_Dent'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'True'
        Properties.ValueUnchecked = 'False'
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 14
      end
      object cbRub: TcxDBCheckBox
        Left = 533
        Top = 156
        Caption = 'Rub'
        DataBinding.DataField = 'Distress_Rub'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.Alignment = taLeftJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'True'
        Properties.ValueUnchecked = 'False'
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 15
      end
      object cbGlazeColor: TcxDBTextEdit
        Left = 400
        Top = 105
        DataBinding.DataField = 'Glaze_Color'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.OnEditValueChanged = cbMaterialPropertiesEditValueChanged
        TabOrder = 7
        Width = 150
      end
      object cbMainCat: TcxDBComboBox
        Left = 107
        Top = 36
        DataBinding.DataField = 'MainCat'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.Items.Strings = (
          'Paint'
          'Stain')
        Properties.OnEditValueChanged = cbMaterialPropertiesEditValueChanged
        Properties.OnValidate = cbMainCatPropertiesValidate
        Style.Color = 13027071
        TabOrder = 2
        Width = 150
      end
      object cbSubCat: TcxDBComboBox
        Left = 400
        Top = 36
        DataBinding.DataField = 'SubCat'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.Items.Strings = (
          ''
          '')
        Properties.OnValidate = cbSubCatPropertiesValidate
        Style.Color = 13027071
        TabOrder = 3
        OnEditing = cbSubCatEditing
        OnExit = cbSubCatExit
        Width = 150
      end
      object cbSupplier: TcxDBLookupComboBox
        Left = 400
        Top = 82
        DataBinding.DataField = 'Supplier'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.DropDownRows = 9
        Properties.DropDownWidth = 200
        Properties.KeyFieldNames = 'Supplier_Name'
        Properties.ListColumns = <
          item
            FieldName = 'Supplier_Name'
          end>
        Properties.ListSource = dmCustomAppsForm.dsSupplier
        TabOrder = 5
        Width = 150
      end
      object cbFinishColorCode: TcxDBComboBox
        Left = 400
        Top = 59
        DataBinding.DataField = 'Finish_Color'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.Items.Strings = (
          'Standard'
          'Custom'
          '')
        Style.Color = 13027071
        TabOrder = 4
        OnEditing = cbFinishColorCodeEditing
        Width = 150
      end
      object edEdgeBanding: TcxDBTextEdit
        Left = 157
        Top = 82
        DataBinding.DataField = 'EdgeBanding'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        TabOrder = 6
        Width = 100
      end
      object cbConstruction: TcxDBLookupComboBox
        Left = 107
        Top = 13
        DataBinding.DataField = 'Construction'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.DropDownRows = 9
        Properties.DropDownWidth = 200
        Properties.KeyFieldNames = 'Terminology'
        Properties.ListColumns = <
          item
            FieldName = 'Terminology'
          end>
        Properties.ListSource = dmCustomAppsForm.dsConstruction
        Properties.OnEditValueChanged = cbMaterialPropertiesEditValueChanged
        Style.Color = 13027071
        TabOrder = 16
        OnExit = cbConstructionExit
        Width = 150
      end
      object edCustomColor: TcxDBTextEdit
        Left = 400
        Top = 129
        DataBinding.DataField = 'Int_CustomColor'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        Properties.Alignment.Horz = taLeftJustify
        Properties.OnEditValueChanged = cbMaterialPropertiesEditValueChanged
        TabOrder = 17
        Width = 150
      end
      object cbRequestSampleDoor: TcxDBCheckBox
        Left = 424
        Top = 180
        Caption = 'Request Sample Door'
        DataBinding.DataField = 'RequestSampleDoorCheck'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        ParentFont = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'True'
        Properties.ValueUnchecked = 'False'
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 18
      end
    end
    object gbHardware: TGroupBox
      Left = 646
      Top = 325
      Width = 611
      Height = 91
      Caption = 'Hardware'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 17
      object Label17: TLabel
        Left = 10
        Top = 14
        Width = 180
        Height = 13
        Caption = 'Type of Hardware or Decorative Item'
      end
      object Label18: TLabel
        Left = 314
        Top = 12
        Width = 75
        Height = 13
        Caption = 'Model or Part #'
      end
      object Label19: TLabel
        Left = 9
        Top = 50
        Width = 119
        Height = 13
        Caption = 'Manufacturer or Supplier'
      end
      object edType: TcxDBTextEdit
        Left = 5
        Top = 27
        DataBinding.DataField = 'Type'
        DataBinding.DataSource = dmCustomAppsForm.dsHardware
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 0
        Width = 277
      end
      object edModel: TcxDBTextEdit
        Left = 314
        Top = 27
        DataBinding.DataField = 'Model'
        DataBinding.DataSource = dmCustomAppsForm.dsHardware
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 1
        Width = 277
      end
      object edManufacturer: TcxDBTextEdit
        Left = 5
        Top = 63
        DataBinding.DataField = 'Manufacturer'
        DataBinding.DataSource = dmCustomAppsForm.dsHardware
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 2
        Width = 277
      end
    end
    object gbConstruction: TGroupBox
      Left = 647
      Top = 269
      Width = 610
      Height = 56
      Caption = 'Construction'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 18
      object cbDetailedPricing: TcxDBCheckBox
        Left = 387
        Top = 22
        Caption = 'Detailed Pricing'
        DataBinding.DataField = 'DetailedPricing'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'X'
        Properties.ValueUnchecked = ' '
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 0
      end
      object cbResubmit: TcxDBCheckBox
        Left = 30
        Top = 22
        Caption = 'Resubmittal for Detail Pricing'
        DataBinding.DataField = 'Resubmittal'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'X'
        Properties.ValueUnchecked = ' '
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 1
      end
      object cbAllowance: TcxDBCheckBox
        Left = 240
        Top = 22
        Caption = 'Allowance Only'
        DataBinding.DataField = 'AllowanceOnly'
        DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'X'
        Properties.ValueUnchecked = ' '
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 2
      end
    end
    object gbDoors: TGroupBox
      Left = 650
      Top = 156
      Width = 610
      Height = 91
      Caption = 'Doors'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 19
      object Label11: TLabel
        Left = 33
        Top = 14
        Width = 37
        Height = 26
        Alignment = taRightJustify
        Caption = 'Outside Edge'
        WordWrap = True
      end
      object Label13: TLabel
        Left = 182
        Top = 45
        Width = 35
        Height = 26
        Alignment = taRightJustify
        Caption = 'If Yes, Detail'
        WordWrap = True
      end
      object Label12: TLabel
        Left = 185
        Top = 15
        Width = 32
        Height = 26
        Alignment = taRightJustify
        Caption = 'Inside Edge'
        WordWrap = True
      end
      object Label14: TLabel
        Left = 339
        Top = 21
        Width = 56
        Height = 13
        Alignment = taRightJustify
        Caption = 'Panel Detail'
        WordWrap = True
      end
      object Label15: TLabel
        Left = 33
        Top = 45
        Width = 36
        Height = 39
        BiDiMode = bdRightToLeft
        Caption = 'Applied Molding'
        ParentBiDiMode = False
        WordWrap = True
      end
      object Label16: TLabel
        Left = 331
        Top = 45
        Width = 64
        Height = 26
        Alignment = taRightJustify
        Caption = 'Drawer Front Description'
        WordWrap = True
      end
      object edOutsideEdge: TcxDBTextEdit
        Left = 77
        Top = 17
        DataBinding.DataField = 'OutsideEdge'
        DataBinding.DataSource = dmCustomAppsForm.dsDoors
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 0
        Width = 90
      end
      object edInsideEdge: TcxDBTextEdit
        Left = 223
        Top = 17
        DataBinding.DataField = 'InsideEdge'
        DataBinding.DataSource = dmCustomAppsForm.dsDoors
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 1
        Width = 90
      end
      object edMoldingDetail: TcxDBTextEdit
        Left = 223
        Top = 48
        DataBinding.DataField = 'MoldingDetail'
        DataBinding.DataSource = dmCustomAppsForm.dsDoors
        Enabled = False
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 2
        Width = 90
      end
      object edPanelDetail: TcxDBTextEdit
        Left = 401
        Top = 17
        DataBinding.DataField = 'PanelDetail'
        DataBinding.DataSource = dmCustomAppsForm.dsDoors
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 3
        Width = 198
      end
      object edDrawerDescription: TcxDBTextEdit
        Left = 401
        Top = 48
        DataBinding.DataField = 'DrawerDescription'
        DataBinding.DataSource = dmCustomAppsForm.dsDoors
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        TabOrder = 4
        Width = 198
      end
      object cbMoldingYes: TcxRadioButton
        Left = 77
        Top = 50
        Width = 36
        Height = 17
        Caption = 'Yes'
        TabOrder = 5
        OnClick = cbMoldingYesClick
      end
      object cbMoldingNo: TcxRadioButton
        Left = 126
        Top = 50
        Width = 36
        Height = 17
        Caption = 'No'
        TabOrder = 6
        OnClick = cbMoldingNoClick
      end
      object cbRequestSampleDoor2: TcxDBCheckBox
        Left = 439
        Top = 70
        Caption = 'Request Sample Door'
        DataBinding.DataField = 'RequestSampleDoorCheck'
        DataBinding.DataSource = dmCustomAppsForm.dsFinish
        ParentFont = False
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = 'True'
        Properties.ValueUnchecked = 'False'
        Properties.OnEditValueChanged = cbSubCategoryPropertiesEditValueChanged
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        TabOrder = 7
      end
    end
    object cbSort: TcxDBComboBox
      Left = 516
      Top = 47
      DataBinding.DataField = 'Sort'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.Items.Strings = (
        'Finish'
        'Custom '
        'Non Standard'
        'Other')
      Properties.OnEditValueChanged = cbMaterialPropertiesEditValueChanged
      TabOrder = 20
      Width = 99
    end
    object edPendingInfo: TcxDBDateEdit
      Left = 516
      Top = 357
      DataBinding.DataField = 'PendingInfo'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnEditValueChanged = edPricedDatePropertiesEditValueChanged
      TabOrder = 21
      Width = 100
    end
    object edReceivedDate: TcxDBDateEdit
      Left = 324
      Top = 357
      DataBinding.DataField = 'ReceivedDate'
      DataBinding.DataSource = dmCustomAppsForm.dsCustomApp
      Properties.DateButtons = [btnClear, btnToday]
      Properties.InputKind = ikStandard
      Properties.Kind = ckDateTime
      Properties.OnEditValueChanged = edPricedDatePropertiesEditValueChanged
      TabOrder = 22
      Width = 100
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Top = 114
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 384
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 316
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 200
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 200
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Custom Apps')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45355.374496076390000000
      ShrinkToPageWidth = True
      OptionsTransparent.Graphics = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        7063745365637572655374617475734261720D0A546F6F6C426172310D0A546F
        6F6C427574746F6E310D0A546F6F6C427574746F6E340D0A}
      AggregatedReportLinks = {}
    end
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmCustomAppsForm.dbMPCS
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Prepared = True
    Left = 64
    Top = 333
  end
  object qryAllowReassign: TADODataSet
    Connection = dmCustomAppsForm.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT AllowReassignCustomApps'#13#10'FROM gasBinder.dbo.Users'#13#10'WHERE ' +
      'UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 344
    Top = 367
  end
end
