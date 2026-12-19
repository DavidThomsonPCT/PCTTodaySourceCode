object frmSampleDoorDEF: TfrmSampleDoorDEF
  Left = 2104
  Top = 53
  Caption = 'New Sample Door'
  ClientHeight = 686
  ClientWidth = 907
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
    Width = 907
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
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
    end
    object btnPrintDoor: TcxButton
      Left = 312
      Top = 8
      Width = 161
      Height = 25
      Caption = 'Print Door Sample Request'
      TabOrder = 1
      OnClick = btnPrintDoorClick
    end
  end
  object pnlSampleDoorsGridFD: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 907
    Height = 168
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
      TabOrder = 0
      AnchorX = 115
    end
    object cxLabel2: TcxLabel
      Left = 91
      Top = 54
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 115
    end
    object cxLabel3: TcxLabel
      Left = 64
      Top = 81
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 115
    end
    object cxLabel4: TcxLabel
      Left = 45
      Top = 108
      Caption = 'Lead Provider'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 115
    end
    object cxLabel6: TcxLabel
      Left = 11
      Top = 135
      Caption = 'Target Delivery Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 115
    end
    object cxLabel7: TcxLabel
      Left = 265
      Top = 27
      Caption = 'Cab. Sales Rep'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 342
    end
    object cxLabel8: TcxLabel
      Left = 290
      Top = 55
      Caption = '# of Units'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 342
    end
    object cxLabel9: TcxLabel
      Left = 278
      Top = 81
      Caption = 'Job Location'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 342
    end
    object cxLabel10: TcxLabel
      Left = 277
      Top = 108
      Caption = 'Project Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 342
    end
    object cxLabel11: TcxLabel
      Left = 286
      Top = 135
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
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
      Top = 134
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 14
      Width = 110
    end
    object cxLabel12: TcxLabel
      Left = 506
      Top = 27
      Caption = 'Log In Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 566
    end
    object cxLabel13: TcxLabel
      Left = 698
      Top = 27
      Caption = 'Log In By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 21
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
      Left = 512
      Top = 54
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 24
      AnchorX = 566
    end
    object mComments: TcxDBMemo
      Left = 572
      Top = 53
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsPCJobData
      TabOrder = 25
      Height = 102
      Width = 253
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 209
    Width = 907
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
      TabOrder = 0
      AnchorX = 115
    end
    object edtGreenFolderCompleted: TcxDBDateEdit
      Left = 121
      Top = 26
      DataBinding.DataField = 'Green_Folder_Completed'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 1
      Width = 110
    end
    object cxLabel15: TcxLabel
      Left = 281
      Top = 27
      Caption = 'Department'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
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
    Top = 271
    Width = 907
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
      Left = 284
      Top = 27
      Caption = 'Finish Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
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
      TabOrder = 2
      AnchorX = 115
    end
    object edtDepositReceived: TcxDBDateEdit
      Left = 121
      Top = 26
      DataBinding.DataField = 'Deposit_Received'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 3
      Width = 110
    end
    object cxLabel17: TcxLabel
      Left = 44
      Top = 54
      Caption = 'Finalized Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 115
    end
    object edtFinalizedSales: TcxDBDateEdit
      Left = 121
      Top = 53
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 5
      Width = 110
    end
    object cxLabel19: TcxLabel
      Left = 258
      Top = 54
      Caption = 'Wood Type Final'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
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
      TabOrder = 8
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
      TabOrder = 10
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
      TabOrder = 12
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
      TabOrder = 14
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
    Top = 413
    Width = 907
    Height = 273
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
    object cxLabel24: TcxLabel
      Left = 59
      Top = 27
      Caption = 'Site Ready'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 115
    end
    object edtSiteReadyDate: TcxDBDateEdit
      Left = 121
      Top = 26
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnEnter = edtSiteReadyDateEnter
      Width = 110
    end
    object cxLabel25: TcxLabel
      Left = 66
      Top = 54
      Caption = 'Mfg Start'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 115
    end
    object edtMfg_Start: TcxDBDateEdit
      Left = 121
      Top = 53
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      OnEnter = edtSiteReadyDateEnter
      Width = 110
    end
    object cxLabel26: TcxLabel
      Left = 18
      Top = 81
      Caption = 'Committed Delivery'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 115
    end
    object edtCommittedDeliveryDate: TcxDBDateEdit
      Left = 121
      Top = 80
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      OnEnter = edtSiteReadyDateEnter
      Width = 110
    end
    object cxLabel27: TcxLabel
      Left = 43
      Top = 207
      Caption = 'Closed by Mfg'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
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
      Left = 315
      Top = 24
      Width = 585
      Height = 242
      Align = alRight
      TabOrder = 8
      object grdPartsQty: TcxGrid
        Left = 1
        Top = 1
        Width = 583
        Height = 240
        Align = alClient
        TabOrder = 0
        RootLevelOptions.DetailTabsPosition = dtpTop
        object tvPartsQty: TcxGridDBTableView
          DataController.DataSource = dsPartsQty
          DataController.KeyFieldNames = 'PartsQtyID'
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
          NewItemRow.InfoText = 'Click here to add a Part'
          NewItemRow.Visible = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmSampleDoors.styOddRow
          Styles.Header = dmSampleDoors.styBold
          object tvPartsQtyPartsQtyID: TcxGridDBColumn
            DataBinding.FieldName = 'PartsQtyID'
            Visible = False
            Width = 71
          end
          object tvPartsQtyJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            Visible = False
            Width = 74
          end
          object tvPartsQtyPartID: TcxGridDBColumn
            Caption = 'Part'
            DataBinding.FieldName = 'PartID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'PartID'
            Properties.ListColumns = <
              item
                FieldName = 'Part'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsEngineeringParts
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            Width = 224
          end
          object tvPartsQtyTotalPartQty: TcxGridDBColumn
            Caption = 'Qty'
            DataBinding.FieldName = 'TotalPartQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 102
          end
          object tvPartsQtyComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxMemoProperties'
            Width = 654
          end
        end
        object tvTasks: TcxGridDBTableView
          DataController.DataSource = dsqryTasksQty
          DataController.KeyFieldNames = 'ManufID'
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Kind = skCount
              Position = spFooter
              Column = tvTasksWorkCell
            end
            item
              Format = '0 Hrs'
              Kind = skSum
              Position = spFooter
              Column = tvTasksTotalBaselineHours
            end
            item
              Format = ',0'
              Kind = skSum
              Position = spFooter
              Column = tvTasksTotalTaskQty
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvTasksWorkCell
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvTasksTotalBaselineHours
            end
            item
              Format = ',0'
              Kind = skSum
              Column = tvTasksTotalTaskQty
            end>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.ColumnAutoWidth = True
          OptionsView.Footer = True
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmSampleDoors.styOddRow
          Styles.Header = dmSampleDoors.styBold
          object tvTasksJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            Visible = False
          end
          object tvTasksPartID: TcxGridDBColumn
            DataBinding.FieldName = 'PartID'
            Visible = False
          end
          object tvTasksLaborID: TcxGridDBColumn
            DataBinding.FieldName = 'LaborID'
            Visible = False
          end
          object tvTasksDepartment: TcxGridDBColumn
            DataBinding.FieldName = 'Department'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksWorkCell: TcxGridDBColumn
            Caption = 'Work Cell'
            DataBinding.FieldName = 'WorkCell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvTasksTask_Group: TcxGridDBColumn
            DataBinding.FieldName = 'Task_Group'
            Visible = False
            Width = 100
          end
          object tvTasksTask_Type: TcxGridDBColumn
            Caption = 'Task'
            DataBinding.FieldName = 'Task_Type'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvTasksTotalTaskQty: TcxGridDBColumn
            Caption = 'Task Qty'
            DataBinding.FieldName = 'TotalTaskQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksCompletedTaskQty: TcxGridDBColumn
            Caption = 'Completed Qty'
            DataBinding.FieldName = 'CompletedTaskQty'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksRemainingTaskQty: TcxGridDBColumn
            Caption = 'Remaining Qty'
            DataBinding.FieldName = 'RemainingTaskQty'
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
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksTotalBaselineHours: TcxGridDBColumn
            Caption = 'Total Baseline Hours'
            DataBinding.FieldName = 'TotalBaselineHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00;(,0.00)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
          end
          object tvTasksPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            Visible = False
            Width = 110
          end
          object tvTasksPartType: TcxGridDBColumn
            DataBinding.FieldName = 'PartType'
            Visible = False
            Width = 100
          end
          object tvTasksSort_Dept: TcxGridDBColumn
            DataBinding.FieldName = 'Sort_Dept'
            Visible = False
            Width = 95
          end
          object tvTasksWorkStation: TcxGridDBColumn
            DataBinding.FieldName = 'WorkStation'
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
      Images = dmSampleDoors.ButtonImageList
      TabOrder = 9
      OnClick = btnPostMfgClick
    end
    object cxLabel28: TcxLabel
      Left = 72
      Top = 180
      Caption = 'Shipped'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 114
    end
    object edtShipped: TcxDBDateEdit
      Left = 121
      Top = 179
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = dsPCJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 110
    end
  end
  object alDB: TActionList
    Images = dmSampleDoors.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 256
    Top = 206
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
    BeforePost = datPCJobDataBeforePost
    AfterPost = datPCJobDataAfterPost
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
      ' '#9',Shipped'
      ' '#9',Comments'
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
      'WHERE jobnum = :JobID')
    Left = 280
    Top = 97
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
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
      '      ,Department'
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
  object qryDoorSample: TFDQuery
    Connection = dmSampleDoors.conMPCS
    SQL.Strings = (
      '--SELECT TOP 1 SJD.ID AS SampleJobID'
      '--'#9',CV.Submitted_Date AS RequestDate'
      
        '--'#9',CASE WHEN LEN(SJD.Part) = 0 THEN CAST(SJD.JobNum AS VARCHAR(' +
        '10)) ELSE CAST(SJD.JobNum AS VARCHAR(10))+'#39'-'#39'+SJD.Part END AS Sa' +
        'mpleJobNumPart'
      '--'#9',CV.DoorStyleOPID'
      '--'#9',OP.Terminology AS DoorStyle'
      '--'#9',CV.WoodTypeID'
      '--'#9',CV.Description AS WoodType'
      '--'#9',CV.PCT_CC_Num AS CustomColorNumber'
      '--'#9',CV.DoorQty'
      '--'#9',CV.Color_Description'
      '--'#9',P.Profile'
      
        '--'#9',CASE WHEN CV.DoorStyle LIKE '#39'%Aries%'#39' THEN '#39'Make Door From S' +
        'eparate Sheets'#39' ELSE NULL END AS SpecialNotes'
      '--FROM PCJobData SJD'
      '--'#9'INNER JOIN CC_Finishes_Job_View CV ON CV.SampleJobID = SJD.ID'
      
        '--'#9'LEFT OUTER JOIN OptionsPricing OP ON OP.OPID = CV.DoorStyleOP' +
        'ID'
      
        '--'#9'LEFT OUTER JOIN CustomFinishesDoorsProfiles P ON P.CabwareDoo' +
        'rNumberID = OP.DoorLinkValue'
      '--WHERE SJD.ID = :SampleJobID'
      '--ORDER BY CV.CA_ID DESC'
      ''
      ''
      'DECLARE @SAMPLEJOBID INT = :SampleJobID'
      'DECLARE @OPID INT = :OPID'
      ''
      'DECLARE @DOORSTYLE VARCHAR(250) '
      'DECLARE @PROFILE VARBINARY(MAX)'
      ''
      'SELECT @DOORSTYLE = OP.Terminology '
      #9',@PROFILE = P.Profile'
      'FROM OptionsPricing OP'
      
        #9'LEFT OUTER JOIN CustomFinishesDoorsProfiles P ON P.CabwareDoorN' +
        'umberID = OP.DoorLinkValue'
      'WHERE OP.OPID = @OPID '
      ''
      ''
      'SELECT TOP 1 SJD.ID AS SampleJobID'
      
        #9',CASE WHEN LEN(SJD.Part) = 0 THEN CAST(SJD.JobNum AS VARCHAR(10' +
        ')) ELSE CAST(SJD.JobNum AS VARCHAR(10))+'#39'-'#39'+SJD.Part END AS Samp' +
        'leJobNumPart'
      #9',SJD.Wood_Type_Final AS WoodType'
      #9',SJD.Finish_Type AS CustomColorNumber'
      #9',PQ.TotalPartQty AS DoorQty'
      #9',NULL AS Color_Description'
      #9',@DOORSTYLE AS DoorStyle'
      #9',@PROFILE AS [Profile]'
      
        #9',CASE WHEN @DOORSTYLE LIKE '#39'%Aries%'#39' THEN '#39'Make Door From Separ' +
        'ate Sheets'#39' ELSE NULL END AS SpecialNotes'
      'FROM PCJobData SJD'
      #9'LEFT OUTER JOIN _MfgPartsQty PQ ON PQ.JobID = SJD.ID'
      'WHERE SJD.ID = @SAMPLEJOBID'
      '')
    Left = 528
    Top = 8
    ParamData = <
      item
        Name = 'SAMPLEJOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 422077
      end
      item
        Name = 'OPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object frxSampleDoor: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection, pbWatermarks]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 46204.656557002300000000
    ReportOptions.LastChange = 46254.306001400470000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 520
    Top = 129
    Datasets = <
      item
        DataSet = frxDBSampleDoor
        DataSetName = 'frxDBSampleDoor'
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
      LeftMargin = 5.080000000000000000
      RightMargin = 5.080000000000000000
      TopMargin = 5.080000000000000000
      BottomMargin = 5.080000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Shape15: TfrxShapeView
        AllowVectorExport = True
        Top = -52.000000000000000000
        Width = 777.600000000000000000
        Height = 101.744960000000000000
        Frame.Typ = []
      end
      object Shape19: TfrxShapeView
        AllowVectorExport = True
        Top = 1.000000000000000000
        Width = 777.600000000000000000
        Height = 48.000000000000000000
        Fill.BackColor = 49407
        Frame.Typ = [ftLeft, ftRight, ftTop]
      end
      object Memo83: TfrxMemoView
        AllowVectorExport = True
        Left = 4.000000000000000000
        Top = 4.000000000000000000
        Width = 767.848980000000000000
        Height = 38.400000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -29
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 49407
        HAlign = haCenter
        Memo.UTF8W = (
          'Door Sample Request Form')
        ParentFont = False
        VAlign = vaCenter
      end
      object Shape16: TfrxShapeView
        AllowVectorExport = True
        Top = 49.400000000000000000
        Width = 777.600000000000000000
        Height = 153.600000000000000000
        Frame.Typ = []
      end
      object Memo63: TfrxMemoView
        AllowVectorExport = True
        Left = 9.600000000000000000
        Top = 51.938590000000000000
        Width = 172.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Sample Information')
        ParentFont = False
      end
      object Line14: TfrxLineView
        AllowVectorExport = True
        Top = 76.974830000000000000
        Width = 777.600000000000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Memo64: TfrxMemoView
        AllowVectorExport = True
        Left = 16.327520000000000000
        Top = 87.313420000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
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
          'Door Style:')
        ParentFont = False
      end
      object Memo65: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 94.048000010000000000
        Top = 87.313420000000000000
        Width = 187.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSetName = 'frxDBCustomFinishes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          '[frxDBSampleDoor."DoorStyle"]')
        ParentFont = False
      end
      object Memo66: TfrxMemoView
        AllowVectorExport = True
        Left = 538.552237010000000000
        Top = 89.211678940000000000
        Width = 126.538590000000000000
        Height = 19.200000000000000000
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
          'Color Description:')
        ParentFont = False
      end
      object Memo67: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 414.648217010000000000
        Top = 143.990904470000000000
        Width = 104.466141730000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSetName = 'frxDBCustomFinishes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          '[frxDBSampleDoor."DoorQty"]')
        ParentFont = False
      end
      object Memo68: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 414.648217010000000000
        Top = 87.313420000000000000
        Width = 104.466141730000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSetName = 'frxDBCustomFinishes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          '[frxDBSampleDoor."WoodType"]')
        ParentFont = False
      end
      object Memo69: TfrxMemoView
        AllowVectorExport = True
        Left = 321.531767010000000000
        Top = 86.913420000000000000
        Width = 93.959060000000000000
        Height = 19.200000000000000000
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
          'Wood Type:')
        ParentFont = False
      end
      object Memo82: TfrxMemoView
        AllowVectorExport = True
        Left = 350.634117010000000000
        Top = 144.289163410000000000
        Width = 64.856710000000000000
        Height = 19.200000000000000000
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
          'Door Qty:')
        ParentFont = False
      end
      object Memo85: TfrxMemoView
        AllowVectorExport = True
        Left = 19.275510000000000000
        Top = 118.190904470000000000
        Width = 73.852010000000000000
        Height = 19.200000000000000000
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
          'Door Size:')
        ParentFont = False
      end
      object Memo1: TfrxMemoView
        AllowVectorExport = True
        Left = 94.048000010000000000
        Top = 115.800000000000000000
        Width = 187.200000000000000000
        Height = 19.200012210000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          '12" x 16"')
        ParentFont = False
      end
      object Memo2: TfrxMemoView
        AllowVectorExport = True
        Left = -2.872480000000000000
        Top = 145.200000000000000000
        Width = 96.000000000000000000
        Height = 19.200000000000000000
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
          'Sample Job#:')
        ParentFont = False
      end
      object Memo3: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 94.048000010000000000
        Top = 145.200000000000000000
        Width = 187.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSetName = 'frxDBCustomFinishes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          '[frxDBSampleDoor."SampleJobNumPart"]')
        ParentFont = False
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Left = 308.152237010000000000
        Top = 115.800000000000000000
        Width = 107.338590000000000000
        Height = 19.200000000000000000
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
          'Custom Color #:')
        ParentFont = False
      end
      object Memo5: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 414.648217010000000000
        Top = 115.979225530000000000
        Width = 104.466141730000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSetName = 'frxDBCustomFinishes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          '[frxDBSampleDoor."CustomColorNumber"]')
        ParentFont = False
      end
      object Memo6: TfrxMemoView
        AllowVectorExport = True
        Left = 537.599975590000000000
        Top = 115.800003050000000000
        Width = 230.400000000000000000
        Height = 47.999996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Memo.UTF8W = (
          '[frxDBSampleDoor."Color_Description"]')
      end
      object Memo7: TfrxMemoView
        AllowVectorExport = True
        Left = 316.800000000000000000
        Top = 173.400000000000000000
        Width = 96.000000000000000000
        Height = 19.200000000000000000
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
          'Special Notes:')
        ParentFont = False
      end
      object Memo8: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 413.720480010000000000
        Top = 173.400000000000000000
        Width = 355.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSetName = 'frxDBCustomFinishes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          '[frxDBSampleDoor."SpecialNotes"]')
        ParentFont = False
      end
      object Shape1: TfrxShapeView
        AllowVectorExport = True
        Top = 229.200000000000000000
        Width = 777.600000000000000000
        Height = 387.099320000000000000
        Frame.Typ = []
      end
      object Memo9: TfrxMemoView
        AllowVectorExport = True
        Left = 9.600000000000000000
        Top = 205.200000000000000000
        Width = 172.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Door Style Image')
        ParentFont = False
      end
      object Line1: TfrxLineView
        AllowVectorExport = True
        Top = 229.236240000000000000
        Width = 777.600000000000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Picture1: TfrxPictureView
        AllowVectorExport = True
        Left = 153.599996950000000000
        Top = 290.800012210000000000
        Width = 489.600000000000000000
        Height = 201.599981690000000000
        DataField = 'Profile'
        DataSet = frxDBSampleDoor
        DataSetName = 'frxDBSampleDoor'
        Frame.Typ = []
        HightQuality = False
        Transparent = False
        TransparentColor = clWhite
      end
    end
  end
  object frxDBSampleDoor: TfrxDBDataset
    UserName = 'frxDBSampleDoor'
    CloseDataSource = False
    DataSet = qryDoorSample
    BCDToCurrency = False
    DataSetOptions = []
    Left = 624
    Top = 129
    FieldDefs = <
      item
        FieldName = 'SampleJobID'
      end
      item
        FieldName = 'SampleJobNumPart'
        FieldType = fftString
        Size = 21
      end
      item
        FieldName = 'WoodType'
        FieldType = fftString
        Size = 100
      end
      item
        FieldName = 'CustomColorNumber'
        FieldType = fftString
        Size = 100
      end
      item
        FieldName = 'DoorQty'
      end
      item
        FieldName = 'Color_Description'
      end
      item
        FieldName = 'DoorStyle'
        FieldType = fftString
        Size = 250
      end
      item
        FieldName = 'Profile'
        Size = 2147483647
      end
      item
        FieldName = 'SpecialNotes'
        FieldType = fftString
        Size = 30
      end>
  end
  object qryGetCustomInfo: TFDQuery
    Connection = dmSampleDoors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TOP 1 CV.CC_ID AS CCID'
      #9',CV.CA_ID AS CAID'
      'FROM PCJobData SJD'
      #9'INNER JOIN CC_Finishes_Job_View CV ON CV.SampleJobID = SJD.ID'
      #9'INNER JOIN '
      #9#9'(SELECT JD.ID AS MainJobID'
      #9#9#9',JD.JobNum'
      #9#9#9',JD.Part'
      #9#9#9',JD.Job_Name'
      #9#9#9',JD.Sales_Initial'
      #9#9#9',C.Name AS Contractor'
      #9#9'FROM PCJobData JD'
      
        #9#9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID) MJD O' +
        'N MJD.MainJobID = CV.JobID'
      'WHERE SJD.ID = :JobID'
      'ORDER BY CV.CA_ID DESC')
    Left = 640
    Top = 8
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    PDFColorSpace = csDeviceRGB
    Left = 520
    Top = 185
  end
  object qrySampleCount: TFDQuery
    Connection = dmSampleDoors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(SJD.ID) AS SampleCount'
      'FROM PCJobData SJD'
      #9'INNER JOIN CC_Finishes_Job_View CV ON CV.SampleJobID = SJD.ID'
      'WHERE SJD.ID = :SampleJobID'
      ''
      '')
    Left = 184
    Top = 16
    ParamData = <
      item
        Name = 'SAMPLEJOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
