object frmSampleDoorNewDEF: TfrmSampleDoorNewDEF
  Left = 2104
  Top = 53
  Caption = 'New Sample Door (New)'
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
      Images = dmCustomFinishes.imgList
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
  end
  object pnlSampleDoorsGridFD: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 907
    Height = 163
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
      Top = 24
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 115
    end
    object cxLabel2: TcxLabel
      Left = 91
      Top = 51
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 115
    end
    object cxLabel3: TcxLabel
      Left = 64
      Top = 78
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 115
    end
    object cxLabel4: TcxLabel
      Left = 45
      Top = 105
      Caption = 'Lead Provider'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 115
    end
    object cxLabel6: TcxLabel
      Left = 11
      Top = 132
      Caption = 'Target Delivery Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 115
    end
    object cxLabel7: TcxLabel
      Left = 286
      Top = 24
      Caption = 'Cab. Sales Rep'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 363
    end
    object cxLabel8: TcxLabel
      Left = 311
      Top = 51
      Caption = '# of Units'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 363
    end
    object cxLabel9: TcxLabel
      Left = 299
      Top = 78
      Caption = 'Job Location'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 363
    end
    object cxLabel10: TcxLabel
      Left = 298
      Top = 105
      Caption = 'Project Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 363
    end
    object cxLabel11: TcxLabel
      Left = 307
      Top = 132
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 363
    end
    object edtJobNum: TcxDBTextEdit
      Left = 121
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsSampleJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 110
    end
    object edtJobName: TcxDBTextEdit
      Left = 121
      Top = 77
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      TabOrder = 12
      Width = 150
    end
    object edtPart: TcxDBTextEdit
      Left = 121
      Top = 50
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsSampleJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 65
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 369
      Top = 23
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsSampleJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 110
    end
    object edtNumberOfUnits: TcxDBTextEdit
      Left = 369
      Top = 50
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dsSampleCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 110
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 369
      Top = 77
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsSampleJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 110
    end
    object edtBidType: TcxDBTextEdit
      Left = 369
      Top = 104
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dsSampleCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 110
    end
    object edtCustomerExpectedDelivery: TcxDBDateEdit
      Left = 121
      Top = 131
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 13
      Width = 110
    end
    object cxLabel12: TcxLabel
      Left = 549
      Top = 24
      Caption = 'Log In Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 18
      AnchorX = 609
    end
    object cxLabel13: TcxLabel
      Left = 741
      Top = 24
      Caption = 'Log In By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 19
      AnchorX = 790
    end
    object cxLabel18: TcxLabel
      Left = 555
      Top = 51
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 609
    end
    object mComments: TcxDBMemo
      Left = 615
      Top = 50
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsSampleJobData
      TabOrder = 21
      Height = 102
      Width = 253
    end
    object edtLeadProvider: TcxTextEdit
      Left = 121
      Top = 104
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Text = 'edtLeadProvider'
      Width = 110
    end
    object edtLogInBy: TcxTextEdit
      Left = 796
      Top = 23
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Text = 'Log In By'
      Width = 72
    end
    object edtLogInDate: TcxTextEdit
      Left = 615
      Top = 23
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 24
      Text = 'Log in Date'
      Width = 77
    end
    object cbContractorID: TcxDBLookupComboBox
      Left = 369
      Top = 131
      DataBinding.DataField = 'ContractorID'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsContractors
      TabOrder = 25
      Width = 200
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 204
    Width = 907
    Height = 54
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
      Top = 24
      Caption = 'Green Folder Complete'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 115
    end
    object edtGreenFolderCompleted: TcxDBDateEdit
      Left = 121
      Top = 23
      DataBinding.DataField = 'Green_Folder_Completed'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ValidationOptions = [evoShowErrorIcon]
      Properties.OnValidate = edtGreenFolderCompletedPropertiesValidate
      TabOrder = 1
      Width = 110
    end
    object cxLabel15: TcxLabel
      Left = 302
      Top = 24
      Caption = 'Department'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 363
    end
    object edtDepartment: TcxDBTextEdit
      Left = 369
      Top = 24
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsSampleJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 110
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 258
    Width = 907
    Height = 136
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
      Left = 305
      Top = 24
      Caption = 'Finish Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 363
    end
    object edtFinishTypeAgain: TcxDBTextEdit
      Left = 369
      Top = 23
      DataBinding.DataField = 'Finish_Type'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 110
    end
    object cxLabel16: TcxLabel
      Left = 49
      Top = 24
      Caption = 'Deposit Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 115
    end
    object edtDepositReceived: TcxDBDateEdit
      Left = 121
      Top = 23
      DataBinding.DataField = 'Deposit_Received'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ValidationOptions = [evoShowErrorIcon]
      Properties.OnValidate = edtGreenFolderCompletedPropertiesValidate
      TabOrder = 1
      Width = 110
    end
    object cxLabel17: TcxLabel
      Left = 44
      Top = 51
      Caption = 'Finalized Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 115
    end
    object edtFinalizedSales: TcxDBDateEdit
      Left = 121
      Top = 50
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ValidationOptions = [evoShowErrorIcon]
      Properties.OnValidate = edtGreenFolderCompletedPropertiesValidate
      TabOrder = 3
      Width = 110
    end
    object cxLabel19: TcxLabel
      Left = 279
      Top = 51
      Caption = 'Wood Type Final'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 363
    end
    object edtWoodTypeFinal: TcxDBTextEdit
      Left = 369
      Top = 50
      DataBinding.DataField = 'Wood_Type_Final'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      Width = 110
    end
    object cxLabel20: TcxLabel
      Left = 30
      Top = 78
      Caption = 'Finalized Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 115
    end
    object edtFinalizedSalesAmount: TcxDBCurrencyEdit
      Left = 121
      Top = 77
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsSampleJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 110
    end
    object cxLabel21: TcxLabel
      Left = 319
      Top = 78
      Caption = 'Services'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 363
    end
    object edtServices: TcxDBTextEdit
      Left = 369
      Top = 77
      DataBinding.DataField = 'Services'
      DataBinding.DataSource = dsSampleJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 110
    end
    object cxLabel22: TcxLabel
      Left = 100
      Top = 105
      Caption = 'LF'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 115
    end
    object edtLFSizeFinal: TcxDBCurrencyEdit
      Left = 121
      Top = 104
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsSampleJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 110
    end
    object cxLabel23: TcxLabel
      Left = 271
      Top = 105
      Caption = 'Construction Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 363
    end
    object edtConstructionType: TcxDBTextEdit
      Left = 369
      Top = 104
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dsSampleJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 110
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 394
    Width = 907
    Height = 292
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
      Top = 24
      Caption = 'Site Ready'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 115
    end
    object edtSiteReadyDate: TcxDBDateEdit
      Left = 121
      Top = 23
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 110
    end
    object cxLabel25: TcxLabel
      Left = 66
      Top = 51
      Caption = 'Mfg Start'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 115
    end
    object edtMfg_Start: TcxDBDateEdit
      Left = 121
      Top = 50
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 110
    end
    object cxLabel26: TcxLabel
      Left = 18
      Top = 78
      Caption = 'Committed Delivery'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 115
    end
    object edtCommittedDeliveryDate: TcxDBDateEdit
      Left = 121
      Top = 77
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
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
      TabOrder = 6
      AnchorX = 115
    end
    object edtClosedbyMfg: TcxDBDateEdit
      Left = 121
      Top = 206
      DataBinding.DataField = 'Closed_by_Mfg'
      DataBinding.DataSource = dsSampleJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 110
    end
    object pnlParts: TPanel
      Left = 315
      Top = 24
      Width = 585
      Height = 261
      Align = alRight
      TabOrder = 8
      object grdPartsQty: TcxGrid
        Left = 1
        Top = 1
        Width = 583
        Height = 259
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
          Styles.ContentOdd = dmCustomFinishes.styOddRow
          Styles.Header = dmCustomFinishes.styBold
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
          Styles.ContentOdd = dmCustomFinishes.styOddRow
          Styles.Header = dmCustomFinishes.styBold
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
      ImageIndex = 11
      Images = dmCustomFinishes.imgList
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
      DataBinding.DataSource = dsSampleJobData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 110
    end
  end
  object alDB: TActionList
    Images = dmCustomFinishes.imgList
    OnUpdate = alDBUpdate
    Left = 272
    Top = 6
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsSampleJobData: TDataSource
    DataSet = datSampleJobData
    Left = 616
    Top = 160
  end
  object datSampleJobData: TFDQuery
    AfterPost = datSampleJobDataAfterPost
    OnNewRecord = datSampleJobDataNewRecord
    Connection = dmCustomFinishes.conMPCS
    SQL.Strings = (
      ' SELECT '
      #9'ID'
      #9',JobNum'
      #9',Part'
      #9',AddOnPart'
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
    Left = 616
    Top = 113
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datSampleCustomTeamLog: TFDQuery
    Connection = dmCustomFinishes.conMPCS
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
    Left = 752
    Top = 113
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSampleCustomTeamLog: TDataSource
    DataSet = datSampleCustomTeamLog
    Left = 752
    Top = 160
  end
  object qryPartsTasks: TFDQuery
    Connection = dmCustomFinishes.conMPCS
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
    Connection = dmCustomFinishes.conMPCS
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
    Connection = dmCustomFinishes.conMPCS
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
    Connection = dmCustomFinishes.conMPCS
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
    OnNewRecord = datPartsQtyNewRecord
    CachedUpdates = True
    IndexFieldNames = 'JobID'
    Connection = dmCustomFinishes.conMPCS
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
    Connection = dmCustomFinishes.conMPCS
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
  object qryJobInfo: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',JobNum'
      #9',Part'
      
        #9',CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE ' +
        'CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part END AS JobNumPart'
      #9',Sales_Initial'
      #9',Green_Folder_Completed'
      #9',Finalized_Sales'
      #9',Customer_Expected_Delivery'
      #9',ContractorID'
      #9',Contractor'
      'FROM PCJobData'
      'WHERE ID = :JobID')
    Left = 496
    Top = 137
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryRequestInfo: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT CC.CC_ID'
      #9',CC.LoggedDate'
      #9',WT.Description AS WoodType'
      #9',CC.PCT_CC_Num'
      ' '#9',CC.CustomMaterialName'
      'FROM CC_Main CC'
      
        #9'LEFT OUTER JOIN _MfgWoodType WT ON WT.WoodTypeID = CC.WoodTypeI' +
        'D'
      'WHERE CC_ID = :CCID')
    Left = 488
    Top = 193
    ParamData = <
      item
        Name = 'CCID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGetDate: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @DATE DATETIME = :Date'
      'DECLARE @DAYS INT = :Days'
      ''
      ';WITH Dates (CalendarDays, ID) AS'
      
        #9'(SELECT CalendarDays ,ROW_NUMBER() OVER(ORDER BY CalendarDays) ' +
        'AS ID '
      #9' FROM Calendar'
      #9' WHERE CAST(CalendarDays AS DATE) >= CAST(@DATE AS DATE) '
      #9#9'AND WorkorderDays = '#39'Workday'#39')'
      ''
      'SELECT CalendarDays'
      'FROM Dates'
      'WHERE ID = @DAYS'
      '')
    Left = 640
    Top = 241
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46190d
      end
      item
        Name = 'DAYS'
        DataType = ftInteger
        ParamType = ptInput
        Value = 14
      end>
  end
  object qryGetNextPart: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TOP 1 AddOnPart '
      'FROM PCJobData '
      'WHERE JobNum = 999 '
      #9'AND ISNUMERIC(AddOnPart) = 1 '
      'ORDER BY CAST(AddOnPart AS INT) DESC')
    Left = 472
    Top = 14
  end
  object qryContractors: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    SQL.Strings = (
      'SELECT ID, Name'
      'FROM Contractor'
      'ORDER BY Name')
    Left = 488
    Top = 271
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 536
    Top = 271
  end
end
