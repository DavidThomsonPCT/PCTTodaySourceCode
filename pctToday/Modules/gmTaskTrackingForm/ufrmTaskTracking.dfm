object frmTaskTracking: TfrmTaskTracking
  Left = 2095
  Top = 218
  Caption = 'Task Information Form'
  ClientHeight = 750
  ClientWidth = 922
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 922
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clMenuBar
    DrawingStyle = dsGradient
    Images = dmTaskTracking.imgList
    ParentColor = False
    TabOrder = 0
    object ToolButton6: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Action = acCancel
    end
    object ToolButton1: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTRefreshButton1: TPCTRefreshButton
      Left = 98
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'PCTRefreshButton1'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = grdSchedule
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 139
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdSchedule
    end
    object ToolButton2: TToolButton
      Left = 180
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 188
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 229
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 270
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton3: TToolButton
      Left = 311
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 319
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = grdSchedule
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 360
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdSchedule
    end
    object ToolButton4: TToolButton
      Left = 401
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 922
    Height = 174
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object lblBidDate: TLabel
      Left = 75
      Top = 81
      Width = 40
      Height = 13
      Caption = 'Bid Date'
    end
    object lblBidAmount: TLabel
      Left = 61
      Top = 108
      Width = 54
      Height = 13
      Caption = 'Bid Amount'
    end
    object lblBidLF: TLabel
      Left = 87
      Top = 135
      Width = 28
      Height = 13
      Caption = 'Bid LF'
    end
    object lblSalesDate: TLabel
      Left = 350
      Top = 81
      Width = 51
      Height = 13
      Caption = 'Sales Date'
    end
    object lblSalesAmount: TLabel
      Left = 336
      Top = 108
      Width = 65
      Height = 13
      Caption = 'Sales Amount'
    end
    object lblSalesLF: TLabel
      Left = 362
      Top = 135
      Width = 39
      Height = 13
      Caption = 'Sales LF'
    end
    object lblFinalDate: TLabel
      Left = 621
      Top = 81
      Width = 67
      Height = 13
      Caption = 'Finalized Date'
    end
    object lblFinalAmount: TLabel
      Left = 607
      Top = 108
      Width = 81
      Height = 13
      Caption = 'Finalized Amount'
    end
    object lblFinalLF: TLabel
      Left = 631
      Top = 135
      Width = 55
      Height = 13
      Caption = 'Finalized LF'
    end
    object lblJobnum: TcxLabel
      Left = 83
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 202
      Top = 25
      Caption = 'Part'
      TabOrder = 1
    end
    object lblSalesRep: TcxLabel
      Left = 298
      Top = 20
      Caption = 'Cab Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 2
      Transparent = True
      Width = 26
      AnchorX = 324
    end
    object edSalesRep: TcxDBTextEdit
      Left = 330
      Top = 24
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 40
    end
    object lblContractor: TcxLabel
      Left = 59
      Top = 52
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 4
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 121
      Top = 51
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
    object lblJobName: TcxLabel
      Left = 536
      Top = 25
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 6
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 593
      Top = 24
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 250
    end
    object edBidAmount: TcxDBCurrencyEdit
      Left = 121
      Top = 105
      TabStop = False
      DataBinding.DataField = 'bidamount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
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
      TabOrder = 8
      Width = 150
    end
    object edBidDate: TcxDBDateEdit
      Left = 121
      Top = 78
      TabStop = False
      DataBinding.DataField = 'bidsubmitted'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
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
      Width = 150
    end
    object edSalesDate: TcxDBDateEdit
      Left = 407
      Top = 78
      TabStop = False
      DataBinding.DataField = 'Approved_Sales'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 150
    end
    object edSalesAmount: TcxDBCurrencyEdit
      Left = 407
      Top = 105
      TabStop = False
      DataBinding.DataField = 'Sales_Amount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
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
      TabOrder = 11
      Width = 150
    end
    object edBidLF: TcxDBTextEdit
      Left = 121
      Top = 132
      TabStop = False
      DataBinding.DataField = 'LFbid'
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 150
    end
    object edFinalizedDate: TcxDBDateEdit
      Left = 693
      Top = 78
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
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
      Width = 150
    end
    object edFinalizedAmount: TcxDBCurrencyEdit
      Left = 693
      Top = 105
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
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
      TabOrder = 14
      Width = 150
    end
    object edSalesLF: TcxDBTextEdit
      Left = 407
      Top = 132
      TabStop = False
      DataBinding.DataField = 'LF_SIZE'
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 150
    end
    object lblJobLocation: TcxLabel
      Left = 520
      Top = 52
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 16
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 593
      Top = 51
      TabStop = False
      DataBinding.DataField = 'Job_Location'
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 250
    end
    object edFinalizedLF: TcxDBTextEdit
      Left = 693
      Top = 132
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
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
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 150
    end
    object edtJobNum: TcxTextEdit
      Left = 121
      Top = 24
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      OnEnter = edtJobNumEnter
      OnExit = edtJobNumExit
      OnKeyDown = edtJobNumKeyDown
      Width = 70
    end
    object edtPart: TcxDBTextEdit
      Left = 232
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 55
    end
    object cbPart: TcxComboBox
      Left = 232
      Top = 24
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = cbPartPropertiesCloseUp
      Properties.OnCloseUp = cbPartPropertiesCloseUp
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Text = 'cbPart'
      OnEnter = cbPartPropertiesCloseUp
      Width = 55
    end
  end
  object pnlTaskInform: TJvCaptionPanel
    Left = 0
    Top = 213
    Width = 922
    Height = 537
    Align = alClient
    Buttons = []
    Caption = 'Task Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdSchedule: TcxGrid
      Left = 1
      Top = 24
      Width = 914
      Height = 506
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvSchedule: TcxGridDBTableView
        OnDblClick = tvScheduleDblClick
        FilterBox.Visible = fvAlways
        OnCanFocusRecord = tvScheduleCanFocusRecord
        OnEditing = tvScheduleEditing
        OnEditKeyDown = tvScheduleEditKeyDown
        DataController.DataSource = dsSchedule
        DataController.KeyFieldNames = 'ScheduleID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvScheduleTaskID
          end
          item
            Format = '0.00'
            Kind = skSum
            Position = spFooter
            Column = tvScheduleEst_TimeOnTask
          end
          item
            Format = '0.00'
            Kind = skSum
            Position = spFooter
            Column = tvScheduleTotalTimeOnTask
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'JobNum'
            Column = tvScheduleTaskID
          end
          item
            Format = '0.00'
            Kind = skSum
            Column = tvScheduleEst_TimeOnTask
          end
          item
            Format = '0.00'
            Kind = skSum
            Column = tvScheduleTotalTimeOnTask
          end>
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.UseLongDateFormat = False
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmTaskTracking.styOddRow
        OnColumnHeaderClick = tvScheduleColumnHeaderClick
        OnCustomDrawColumnHeader = tvScheduleCustomDrawColumnHeader
        object tvScheduleScheduleID: TcxGridDBColumn
          Caption = 'Schedule ID'
          DataBinding.FieldName = 'ScheduleID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 40
        end
        object tvSchedulePart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 30
        end
        object tvSchedulebidsubmitted: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'bidsubmitted'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSchedulebidamount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'bidamount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleLFbid: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'LFbid'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleApproved_Sales: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'Approved_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleSales_Amount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleLF_SIZE: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'LF_SIZE'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleFinalized_Sales: TcxGridDBColumn
          Caption = 'Finalized Sales Date'
          DataBinding.FieldName = 'Finalized_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleFinalized_Sales_Amount: TcxGridDBColumn
          Caption = 'Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleLF_Size_Final: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'LF_Size_Final'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvSchedulebidresultdate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'bidresultdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSchedulebidresult: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'bidresult'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleLost_Sales_Date: TcxGridDBColumn
          Caption = 'Lost Sales Date'
          DataBinding.FieldName = 'Lost_Sales_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleTaskPriority: TcxGridDBColumn
          Caption = 'Task Priority'
          DataBinding.FieldName = 'TaskPriority'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleDepartmentID: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'DepartmentID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Department'
            end>
          Properties.ListSource = dsDepartments
          Properties.OnEditValueChanged = tvScheduleDepartmentPropertiesEditValueChanged
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 190
        end
        object tvScheduleTaskID: TcxGridDBColumn
          Caption = 'Task'
          DataBinding.FieldName = 'TaskID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'TaskID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTasks
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 190
        end
        object tvScheduleSchedulePriority: TcxGridDBColumn
          Caption = 'Priority'
          DataBinding.FieldName = 'SchedulePriority'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 60
        end
        object tvScheduleRequest_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'Request_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvScheduleRequest_By: TcxGridDBColumn
          Caption = 'Logged In By (User)'
          DataBinding.FieldName = 'Request_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvScheduleGroupName: TcxGridDBColumn
          Caption = 'Logged In By (Department)'
          DataBinding.FieldName = 'GroupName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleEst_TimeOnTask: TcxGridDBColumn
          Caption = 'Est. Time On Task'
          DataBinding.FieldName = 'Est_TimeOnTask'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Properties.OnValidate = tvScheduleEst_TimeOnTaskPropertiesValidate
          OnGetDisplayText = tvScheduleEst_TimeOnTaskGetDisplayText
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleTotalTimeOnTask: TcxGridDBColumn
          Caption = 'Total Time On Task'
          DataBinding.FieldName = 'TotalTimeOnTask'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvScheduleAssigned_Eng: TcxGridDBColumn
          Caption = 'Assigned Engineer'
          DataBinding.FieldName = 'Assigned_Eng'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownWidth = 120
          Properties.KeyFieldNames = 'UserID'
          Properties.ListColumns = <
            item
              FieldName = 'UserID'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsEngineers
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvScheduleNeeded_Date: TcxGridDBColumn
          Caption = 'Needed Date'
          DataBinding.FieldName = 'Needed_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 65
        end
        object tvScheduleRequest_Comments: TcxGridDBColumn
          Caption = 'Task Comments'
          DataBinding.FieldName = 'Request_Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 182
        end
        object tvScheduleActual_Start_Date: TcxGridDBColumn
          Caption = 'Start Date'
          DataBinding.FieldName = 'Actual_Start_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvScheduleActual_Complete_Date: TcxGridDBColumn
          Caption = 'Complete Date'
          DataBinding.FieldName = 'Actual_Complete_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvScheduleTask_Cancelled_Date: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'Task_Cancelled_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleCloseReason: TcxGridDBColumn
          Caption = 'Close Reason'
          DataBinding.FieldName = 'CloseReason'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownWidth = 200
          Properties.KeyFieldNames = 'CancelReason'
          Properties.ListColumns = <
            item
              FieldName = 'CancelReason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCancelReasons
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentVert = vaTop
          Width = 123
        end
        object tvScheduleRework_Hours: TcxGridDBColumn
          Caption = 'Est. Rework Hours'
          DataBinding.FieldName = 'Rework_Hours'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleRework_Comments: TcxGridDBColumn
          Caption = 'Rework Comments'
          DataBinding.FieldName = 'Rework_Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvSchedule: TcxGridLevel
        GridView = tvSchedule
      end
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSchedule
    PopupMenus = <>
    Left = 684
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Design Engineer Schedule'
    Version = 0
    Left = 787
    Top = 8
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSchedule
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Task Tracking')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Work In Process Report'
      ReportDocument.CreationDate = 45113.424419710650000000
      ReportDocument.Creator = 'PCT'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmTaskTracking.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Lo' +
      'cation'#13#10#9',C.Name AS Contractor'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.bidamo' +
      'unt'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Sales_Amount'#13#10#9',JD.LF_SIZE'#13#10#9',JD.' +
      'Finalized_Sales'#13#10#9',JD.Finalized_Sales_Amount'#13#10#9',JD.LF_Size_Final' +
      #13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFolderLink'#13#10#9',CASE WHEN LEN(JD.Par' +
      't) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum A' +
      'S VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10'FROM PCJobData JD'#13 +
      #10#9'INNER JOIN CustomTeamLog CTL ON CTL.JobNum = JD.ID'#13#10#9'LEFT OUTE' +
      'R JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'WHERE JD.ID = :Jo' +
      'bID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4031970000c
      end>
    Left = 448
    Top = 369
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 488
    Top = 369
  end
  object alDB: TActionList
    Images = dmTaskTracking.imgList
    OnUpdate = alDBUpdate
    Left = 248
    Top = 392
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
  object datSchedule: TADODataSet
    Connection = dmTaskTracking.dbMPCS
    CursorType = ctStatic
    BeforePost = datScheduleBeforePost
    OnNewRecord = datScheduleNewRecord
    CommandText = 'SELECT *'#13#10'FROM DesEngSchedule'#13#10'WHERE JobID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 402386
      end>
    Left = 88
    Top = 345
  end
  object dsSchedule: TDataSource
    DataSet = datSchedule
    Left = 120
    Top = 345
  end
  object qryDepartments: TADODataSet
    Connection = dmTaskTracking.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Department'#13#10'FROM DesEngDepartments'#13#10'WHERE ID = :Depar' +
      'tmentID'
    Parameters = <
      item
        Name = 'DepartmentID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 70000c
      end>
    Left = 112
    Top = 433
  end
  object qryTasks: TADODataSet
    Connection = dmTaskTracking.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TaskID'#13#10#9',TaskNum'#13#10#9',DepartmentID'#13#10#9',Dept'#13#10#9',Name'#13#10#9',Desc' +
      'ription'#13#10#9',Priority'#13#10#9',Avg_TimeOnTask'#13#10#9',TaskActive'#13#10'FROM DesEng' +
      'Tasks'#13#10'WHERE DepartmentID = :ID '#13#10#9'AND TaskActive = 1'
    DataSource = dsDepartments
    IndexFieldNames = 'DepartmentID'
    MasterFields = 'ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 10
        Value = 70000c
      end>
    Left = 144
    Top = 433
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 112
    Top = 465
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 144
    Top = 465
  end
  object qryEngineers: TADODataSet
    Connection = dmTaskTracking.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'DE.DepartmentID'#13#10#9',DE.EmployeeID'#13#10#9',E.FullName'#13#10' '#9',E.P' +
      'CTUserID AS UserID'#13#10'FROM DesEngDeptEmployees DE'#13#10#9'INNER JOIN HR.' +
      'dbo.vEmployeeList E ON E.ID = DE.EmployeeID'#13#10'WHERE DE.Department' +
      'ID = :DepartmentID'#13#10'ORDER BY E.FullName '
    Parameters = <
      item
        Name = 'DepartmentID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 80
    Top = 433
  end
  object dsEngineers: TDataSource
    DataSet = qryEngineers
    Left = 80
    Top = 465
  end
  object qryCancelReasons: TADODataSet
    Connection = dmTaskTracking.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, CancelReason'#13#10'FROM DesEngCancelReasons'#13#10'ORDER BY Canc' +
      'elReason'
    Parameters = <>
    Left = 328
    Top = 413
  end
  object dsCancelReasons: TDataSource
    DataSet = qryCancelReasons
    Left = 328
    Top = 445
  end
  object qryJobNum: TADODataSet
    Connection = dmTaskTracking.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBNUMPART VARCHAR(20) = :JobNum '#13#10'DECLARE @JOBNUM VARC' +
      'HAR(10)'#13#10'DECLARE @PART VARCHAR(10) '#13#10#13#10'IF CHARINDEX('#39'-'#39',@JOBNUMP' +
      'ART) = 0 '#13#10'BEGIN'#13#10#9'SET @JOBNUM = @JOBNUMPART'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10 +
      #9'SET @JOBNUM = LEFT(@JOBNUMPART, CHARINDEX('#39'-'#39',@JOBNUMPART)-1)'#13#10 +
      #9'SET @PART = REVERSE(LEFT(REVERSE(@JOBNUMPART), CHARINDEX('#39'-'#39',RE' +
      'VERSE(@JOBNUMPART))-1))'#13#10'END'#13#10#13#10'IF CHARINDEX('#39'-'#39',@JOBNUMPART) > ' +
      '0 '#13#10'BEGIN'#13#10#9'SELECT '#39'A'#39','#13#10#9#9'ID'#13#10#9#9',JobNum'#13#10#9#9',Part'#13#10#9#9',CASE WHEN ' +
      'LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE CAST(JobNum ' +
      'AS VARCHAR(10))+'#39'-'#39'+Part END AS JobNumPart'#13#10#9#9',Job_name'#13#10#9'FROM P' +
      'CJobData'#13#10#9'WHERE JobNum = @JOBNUM AND Part = @PART'#13#10#9'ORDER BY Pa' +
      'rt'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SELECT '#39'B'#39','#13#10#9#9'ID'#13#10#9#9',JobNum'#13#10#9#9',Part'#13#10#9#9 +
      ',CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE C' +
      'AST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part END AS JobNumPart'#13#10#9#9',Job_na' +
      'me'#13#10#9'FROM PCJobData'#13#10#9'WHERE JobNum = @JOBNUM'#13#10#9'ORDER BY Part'#13#10'EN' +
      'D'#13#10
    Parameters = <
      item
        Name = 'JobNum'
        DataType = ftString
        Size = 20
        Value = Null
      end>
    Left = 664
    Top = 440
  end
end
