object frmSampleDoor: TfrmSampleDoor
  Left = 2104
  Top = 53
  Caption = 'New Sample Door'
  ClientHeight = 685
  ClientWidth = 904
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 904
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 46
    ExplicitTop = -6
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 144
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmSampleDoors.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 94
        Top = 0
        Hint = 'Print Sample'
        Caption = 'Print'
        ImageIndex = 7
      end
    end
  end
  object pnlSampleDoorsGridFD: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 904
    Height = 200
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Sample Door '
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 83
      Top = 27
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object cxLabel2: TcxLabel
      Left = 91
      Top = 54
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object cxLabel3: TcxLabel
      Left = 64
      Top = 81
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object cxLabel4: TcxLabel
      Left = 45
      Top = 108
      Caption = 'Lead Provider'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object cxLabel6: TcxLabel
      Left = 11
      Top = 162
      Caption = 'Target Delivery Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object cxLabel7: TcxLabel
      Left = 265
      Top = 27
      Caption = 'Cab. Sales Rep'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 342
    end
    object cxLabel8: TcxLabel
      Left = 290
      Top = 55
      Caption = '# of Units'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 342
    end
    object cxLabel9: TcxLabel
      Left = 278
      Top = 81
      Caption = 'Job Location'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 342
    end
    object cxLabel10: TcxLabel
      Left = 277
      Top = 108
      Caption = 'Project Type'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 342
    end
    object cxLabel11: TcxLabel
      Left = 286
      Top = 135
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 342
    end
    object edtJobNum: TcxDBTextEdit
      Left = 121
      Top = 26
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 110
    end
    object edtJobName: TcxDBTextEdit
      Left = 121
      Top = 80
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      TabOrder = 12
      Width = 110
    end
    object edtPart: TcxDBTextEdit
      Left = 121
      Top = 53
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 110
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 348
      Top = 26
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 110
    end
    object edtNumberOfUnits: TcxDBTextEdit
      Left = 348
      Top = 53
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 110
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 348
      Top = 80
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 110
    end
    object edtBidType: TcxDBTextEdit
      Left = 348
      Top = 107
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 110
    end
    object edtContractor: TcxDBTextEdit
      Left = 348
      Top = 134
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 110
    end
    object edtLeadProvider: TcxDBTextEdit
      Left = 121
      Top = 107
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      Width = 110
    end
    object edtCustomerExpectedDelivery: TcxDBDateEdit
      Left = 121
      Top = 161
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 14
      Width = 110
    end
    object cxLabel12: TcxLabel
      Left = 506
      Top = 27
      Caption = 'Log In Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 566
    end
    object cxLabel13: TcxLabel
      Left = 687
      Top = 27
      Caption = 'Log In Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 747
    end
    object edtLoggedIn: TcxDBDateEdit
      Left = 572
      Top = 26
      DataBinding.DataField = 'loggedin'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Width = 93
    end
    object edtLoggedInBy: TcxDBTextEdit
      Left = 753
      Top = 26
      DataBinding.DataField = 'LoggedInBy'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 72
    end
    object cxLabel18: TcxLabel
      Left = 33
      Top = 135
      Caption = 'Custom Finish #'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 114
    end
    object edtFinishType: TcxDBTextEdit
      Left = 121
      Top = 134
      DataBinding.DataField = 'Finish_Type'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      TabOrder = 25
      Width = 110
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 241
    Width = 904
    Height = 62
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Sample Sales Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel14: TcxLabel
      Left = 1
      Top = 27
      Caption = 'Green Folder Complete'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object edtGreenFolderCompleted: TcxDBDateEdit
      Left = 121
      Top = 26
      DataBinding.DataField = 'Green_Folder_Completed'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 1
      Width = 110
    end
    object cxLabel15: TcxLabel
      Left = 281
      Top = 27
      Caption = 'Department'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 342
    end
    object edtDepartment: TcxDBTextEdit
      Left = 348
      Top = 26
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 110
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 303
    Width = 904
    Height = 142
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Sample Finalized Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object cxLabel5: TcxLabel
      Left = 261
      Top = 27
      Caption = 'Custom Finish #'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 342
    end
    object edtFinishTypeAgain: TcxDBTextEdit
      Left = 348
      Top = 26
      DataBinding.DataField = 'Finish_Type'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 110
    end
    object cxLabel16: TcxLabel
      Left = 49
      Top = 27
      Caption = 'Deposit Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object edtDepositReceived: TcxDBDateEdit
      Left = 121
      Top = 26
      DataBinding.DataField = 'Deposit_Received'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 3
      Width = 110
    end
    object cxLabel17: TcxLabel
      Left = 44
      Top = 54
      Caption = 'Finalized Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object edtFinalizedSales: TcxDBDateEdit
      Left = 121
      Top = 53
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 5
      Width = 110
    end
    object cxLabel19: TcxLabel
      Left = 258
      Top = 54
      Caption = 'Wood Type Final'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 342
    end
    object edtWoodTypeFinal: TcxDBTextEdit
      Left = 348
      Top = 53
      DataBinding.DataField = 'Wood_Type_Final'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 110
    end
    object cxLabel20: TcxLabel
      Left = 30
      Top = 81
      Caption = 'Finalized Amount'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object edtFinalizedSalesAmount: TcxDBCurrencyEdit
      Left = 121
      Top = 80
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 110
    end
    object cxLabel21: TcxLabel
      Left = 298
      Top = 81
      Caption = 'Services'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 342
    end
    object edtServices: TcxDBTextEdit
      Left = 348
      Top = 80
      DataBinding.DataField = 'Services'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 110
    end
    object cxLabel22: TcxLabel
      Left = 100
      Top = 108
      Caption = 'LF'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object edtLFSizeFinal: TcxDBCurrencyEdit
      Left = 121
      Top = 107
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 110
    end
    object cxLabel23: TcxLabel
      Left = 250
      Top = 108
      Caption = 'Construction Type'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 342
    end
    object edtConstructionType: TcxDBTextEdit
      Left = 348
      Top = 107
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 110
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 445
    Width = 904
    Height = 240
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Manufacturing Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitTop = 440
    ExplicitHeight = 349
    object cxLabel24: TcxLabel
      Left = 59
      Top = 27
      Caption = 'Site Ready'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object edtSiteReadyDate: TcxDBDateEdit
      Left = 121
      Top = 26
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 110
    end
    object cxLabel25: TcxLabel
      Left = 66
      Top = 54
      Caption = 'Mfg Start'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object edtMfg_Start: TcxDBDateEdit
      Left = 121
      Top = 53
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 110
    end
    object cxLabel26: TcxLabel
      Left = 18
      Top = 81
      Caption = 'Committed Delivery'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object edtCommittedDeliveryDate: TcxDBDateEdit
      Left = 121
      Top = 80
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 110
    end
    object cxLabel27: TcxLabel
      Left = 43
      Top = 207
      Caption = 'Closed by Mfg'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 115
    end
    object edtClosedbyMfg: TcxDBDateEdit
      Left = 121
      Top = 206
      DataBinding.DataField = 'Closed_by_Mfg'
      DataBinding.DataSource = dsPCJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 110
    end
    object pnlParts: TPanel
      Left = 312
      Top = 24
      Width = 585
      Height = 209
      Align = alRight
      TabOrder = 8
      ExplicitHeight = 318
      object grdPartsQty: TcxGrid
        Left = 1
        Top = 1
        Width = 583
        Height = 207
        Align = alClient
        TabOrder = 0
        RootLevelOptions.DetailTabsPosition = dtpTop
        ExplicitTop = 42
        ExplicitWidth = 894
        ExplicitHeight = 189
        object tvPartsQty: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsPartsQty
          DataController.KeyFieldNames = 'PartsQtyID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvPartsQtyPartID
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvPartsQtyTotalPartQty
            end>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a Part'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmJobDataEntry.styOddRow
          Styles.Header = dmJobDataEntry.styBold
          object tvPartsQtyPartsQtyID: TcxGridDBColumn
            DataBinding.FieldName = 'PartsQtyID'
            DataBinding.IsNullValueType = True
            Visible = False
            Width = 71
          end
          object tvPartsQtyJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            DataBinding.IsNullValueType = True
            Visible = False
            Width = 74
          end
          object tvPartsQtyPartID: TcxGridDBColumn
            Caption = 'Part'
            DataBinding.FieldName = 'PartID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'PartID'
            Properties.ListColumns = <
              item
                FieldName = 'Part'
              end>
            Properties.ListSource = dsEngineeringParts
            Width = 224
          end
          object tvPartsQtyTotalPartQty: TcxGridDBColumn
            Caption = 'Qty'
            DataBinding.FieldName = 'TotalPartQty'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
            Width = 102
          end
          object tvPartsQtyComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxMemoProperties'
            Width = 654
          end
        end
        object tvTasks: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsqryTasksQty
          DataController.KeyFieldNames = 'ManufID'
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Kind = skCount
              Position = spFooter
              Column = tvTasksDepartment
            end
            item
              Format = '0 Hrs'
              Kind = skSum
              Position = spFooter
              Column = tvTasksTotalBaselineHours
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvTasksDepartment
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvTasksTotalBaselineHours
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmJobDataEntry.styOddRow
          Styles.Header = dmJobDataEntry.styBold
          object tvTasksJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            DataBinding.IsNullValueType = True
            Visible = False
          end
          object tvTasksPartID: TcxGridDBColumn
            DataBinding.FieldName = 'PartID'
            DataBinding.IsNullValueType = True
            Visible = False
          end
          object tvTasksLaborID: TcxGridDBColumn
            DataBinding.FieldName = 'LaborID'
            DataBinding.IsNullValueType = True
            Visible = False
          end
          object tvTasksDepartment: TcxGridDBColumn
            DataBinding.FieldName = 'Department'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksWorkCell: TcxGridDBColumn
            Caption = 'Work Cell'
            DataBinding.FieldName = 'WorkCell'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvTasksTask_Group: TcxGridDBColumn
            DataBinding.FieldName = 'Task_Group'
            DataBinding.IsNullValueType = True
            Visible = False
            Width = 100
          end
          object tvTasksTask_Type: TcxGridDBColumn
            Caption = 'Task'
            DataBinding.FieldName = 'Task_Type'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksTotalTaskQty: TcxGridDBColumn
            Caption = 'Task Qty'
            DataBinding.FieldName = 'TotalTaskQty'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksCompletedTaskQty: TcxGridDBColumn
            Caption = 'Completed Qty'
            DataBinding.FieldName = 'CompletedTaskQty'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksRemainingTaskQty: TcxGridDBColumn
            Caption = 'Remaining Qty'
            DataBinding.FieldName = 'RemainingTaskQty'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksPercentComplete: TcxGridDBColumn
            Caption = '% Complete'
            DataBinding.FieldName = 'PercentComplete'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksTotalBaselineHours: TcxGridDBColumn
            Caption = 'Total Baseline Hours'
            DataBinding.FieldName = 'TotalBaselineHours'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            DataBinding.IsNullValueType = True
            Visible = False
            Width = 110
          end
          object tvTasksPartType: TcxGridDBColumn
            DataBinding.FieldName = 'PartType'
            DataBinding.IsNullValueType = True
            Visible = False
            Width = 100
          end
          object tvTasksSort_Dept: TcxGridDBColumn
            DataBinding.FieldName = 'Sort_Dept'
            DataBinding.IsNullValueType = True
            Visible = False
            Width = 95
          end
          object tvTasksWorkStation: TcxGridDBColumn
            DataBinding.FieldName = 'WorkStation'
            DataBinding.IsNullValueType = True
            Visible = False
            Width = 100
          end
        end
        object lvPartsQty: TcxGridLevel
          Caption = 'Parts'
          GridView = tvPartsQty
        end
        object lvTasks: TcxGridLevel
          Caption = 'Tasks'
          GridView = tvTasks
        end
      end
    end
    object btnPostMfg: TButton
      Left = 275
      Top = 25
      Width = 37
      Height = 34
      Hint = 'Post Mfg Part Quantities'
      ImageIndex = 0
      Images = dmJobDataEntry.ButtonImageList
      TabOrder = 9
      OnClick = btnPostMfgClick
    end
  end
  object alDB: TActionList
    Images = dmSampleDoors.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 272
    Top = 6
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsPCJobData: TDataSource
    DataSet = datPCJobData
    Left = 248
    Top = 128
  end
  object datPCJobData: TFDQuery
    AfterOpen = datPCJobDataAfterOpen
    Connection = dmSampleDoors.conMPCS
    SQL.Strings = (
      ' SELECT '
      #9'ID'
      #9',JobNum'
      #9',Part'
      #9',Job_Name'
      #9',Finish_Type'
      #9',Customer_Expected_Delivery'
      #9',Sales_Initial'
      #9',ContractorID'
      #9',Contractor'
      #9',Job_Location'
      #9',Green_Folder_Completed'
      #9',Department'
      #9',Deposit_Received'
      #9',Finalized_Sales'
      #9',Finalized_Sales_Amount'
      #9',LF_Size_Final'
      #9',Wood_Type_Final'
      #9',Services'
      #9',Construction_Type'
      #9',Site_Ready_Date'
      #9',Mfg_Start'
      #9',Committed_Delivery_Date'
      ' '#9',Closed_by_Mfg'
      'FROM PCJobData JD'
      'WHERE JD.ID = :JobID')
    Left = 248
    Top = 97
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datCustomTeamLog: TFDQuery
    BeforePost = datCustomTeamLogBeforePost
    Connection = dmSampleDoors.conMPCS
    SQL.Strings = (
      ' SELECT '
      #9'jobnum'
      #9',Lead_Provider'
      #9',bidtype -- '#39'Samples'#39
      #9',Number_Of_Units -- 1'
      #9',loggedin'
      #9',LoggedInBy'
      'FROM customteamlog '
      'WHERE ID = -1')
    Left = 280
    Top = 97
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 280
    Top = 128
  end
  object qryPartsTasks: TFDQuery
    Connection = dmSampleDoors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PartsTasksID'
      #9',PartID'
      #9',LaborID'
      #9',Multiplier'
      #9',ConstructionType'
      #9',Part'
      #9',Sort_Dept'
      #9',Department'
      #9',WorkCell'
      #9',Workstation'
      #9',Task_Type'
      'FROM _vMfgPartsTasks'
      'WHERE PartID = :PartID')
    Left = 545
    Top = 341
    ParamData = <
      item
        Name = 'PARTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryEngineeringParts: TFDQuery
    Connection = dmSampleDoors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ConstructionTypeID'
      #9',ConstructionType'
      #9',PartID'
      #9',Part'
      #9',PartTypeID'
      #9',PartType'
      'FROM _vMfgEngineeringParts'
      'ORDER BY Part')
    Left = 577
    Top = 341
  end
  object qryTasksQty: TFDQuery
    Connection = dmSampleDoors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TQ.ManufID'
      #9',TQ.JobID'
      #9',TQ.PartID'
      #9',TQ.Task_ID AS LaborID'
      #9',TQ.TotalQty AS TotalTaskQty'
      #9',TQ.RemainingQty AS RemainingTaskQty'
      #9',TQ.PercentComplete'
      #9',TQ.CompletedQty AS CompletedTaskQty'
      #9',CP.Part'
      #9',CP.PartType'
      #9',MT.Sort_Dept'
      #9',MT.WorkStation'
      #9',MT.Task_Type'
      #9',MT.WorkCell'
      #9',MT.Task_Group'
      #9',MT.Department'
      #9',TQ.TotalQty / MT.Baseline_UnitsPerHour AS TotalBaselineHours'
      'FROM Manuf_Task_Quantities  TQ'
      
        #9'LEFT OUTER JOIN _vMfgConstructionParts CP ON CP.PartID = TQ.Par' +
        'tID'
      #9'INNER JOIN _vMfgTasks MT ON MT.LaborID = TQ.Task_ID'
      'WHERE JobID  = :JobID')
    Left = 609
    Top = 341
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datTasksQty: TFDQuery
    OnNewRecord = datTasksQtyNewRecord
    CachedUpdates = True
    IndexFieldNames = 'JobID;PartID'
    MasterSource = dsPartsQty
    MasterFields = 'JobID;PartID'
    Connection = dmSampleDoors.conMPCS
    SQL.Strings = (
      'SELECT ManufID'
      '      ,JobID'
      '      ,Task_ID'
      '      ,TotalQty'
      '      ,Group_Comments'
      '      ,PartID'
      '      ,PartsQtyID'
      'FROM Manuf_Task_Quantities'
      'WHERE JobID = :JobID')
    Left = 641
    Top = 341
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datPartsQty: TFDQuery
    OnNewRecord = datTasksQtyNewRecord
    IndexFieldNames = 'JobID'
    Connection = dmSampleDoors.conMPCS
    SQL.Strings = (
      'SELECT PQ.PartsQtyID'
      #9',PQ.JobID'
      #9',PQ.PartID'
      #9',PQ.TotalPartQty'
      #9',PQ.Comments'
      #9',CP.PartTypeID'
      'FROM _MfgPartsQty AS PQ'
      'INNER JOIN _vMfgConstructionParts AS CP ON PQ.PartID = CP.PartID'
      'WHERE (CP.PartTypeID = 7)'
      #9'AND (PQ.JobID = :JobID)'
      '')
    Left = 673
    Top = 341
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPartsQty: TDataSource
    DataSet = datPartsQty
    Left = 672
    Top = 376
  end
  object dsTasksQty: TDataSource
    DataSet = datTasksQty
    Left = 640
    Top = 376
  end
  object dsqryTasksQty: TDataSource
    DataSet = qryTasksQty
    Left = 608
    Top = 376
  end
  object dsEngineeringParts: TDataSource
    DataSet = qryEngineeringParts
    Left = 576
    Top = 376
  end
  object dsPartsTasks: TDataSource
    DataSet = qryPartsTasks
    Left = 544
    Top = 376
  end
  object cmdCreateManufJobQuantities: TFDCommand
    Connection = dmSampleDoors.conMPCS
    CommandText.Strings = (
      'INSERT INTO Manuf_Job_Quantities (JobID)'
      'SELECT MTQ.JobID'
      'FROM Manuf_Task_Quantities MTQ'
      #9'INNER JOIN PCJobData JD ON JD.ID = MTQ.JobID'
      
        #9'LEFT OUTER JOIN Manuf_Job_Quantities MJQ ON MJQ.JobID = MTQ.Job' +
        'ID'
      'WHERE MTQ.JobID = :JobID AND  MJQ.JobID IS NULL'
      'GROUP BY JD.JobNum, JD.Part, MTQ.JobID'
      'ORDER BY  COUNT(Task_ID)')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 792
    Top = 347
  end
end
