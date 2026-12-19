object frmTaskScheduleInfo: TfrmTaskScheduleInfo
  Left = 2095
  Top = 218
  Caption = 'Job Task List'
  ClientHeight = 750
  ClientWidth = 1111
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  TextHeight = 13
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1111
    Height = 174
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1107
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
      Left = 446
      Top = 81
      Width = 51
      Height = 13
      Caption = 'Sales Date'
    end
    object lblSalesAmount: TLabel
      Left = 432
      Top = 108
      Width = 65
      Height = 13
      Caption = 'Sales Amount'
    end
    object lblSalesLF: TLabel
      Left = 458
      Top = 135
      Width = 39
      Height = 13
      Caption = 'Sales LF'
    end
    object lblFinalDate: TLabel
      Left = 813
      Top = 80
      Width = 67
      Height = 13
      Caption = 'Finalized Date'
    end
    object lblFinalAmount: TLabel
      Left = 799
      Top = 106
      Width = 81
      Height = 13
      Caption = 'Finalized Amount'
    end
    object lblFinalLF: TLabel
      Left = 823
      Top = 134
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
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 202
      Top = 25
      Caption = 'Part'
    end
    object lblSalesRep: TcxLabel
      Left = 298
      Top = 20
      Caption = 'Cab Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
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
      Left = 446
      Top = 25
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 503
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
      Left = 503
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
      Left = 503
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
      Left = 885
      Top = 77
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
      Left = 885
      Top = 103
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
      Left = 503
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
      Left = 430
      Top = 52
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 503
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
      Left = 885
      Top = 131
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
  object pnlTaskInfo: TJvCaptionPanel
    Left = 0
    Top = 215
    Width = 1111
    Height = 535
    Align = alClient
    Buttons = []
    Caption = 'Task Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 1107
    ExplicitHeight = 534
    object grdSchedule: TcxGrid
      Left = 1
      Top = 24
      Width = 1103
      Height = 504
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 1099
      ExplicitHeight = 313
      object tvSchedule: TcxGridDBTableView
        OnDblClick = tvScheduleDblClick
        Navigator.Buttons.CustomButtons = <>
        FilterBox.Visible = fvAlways
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvScheduleEditing
        DataController.DataSource = dsSchedule
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ScheduleID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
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
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.UseLongDateFormat = False
        Filtering.ColumnFilteredItemsList = True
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
        Styles.ContentOdd = dmTaskSchedule.styOddRow
        OnCustomDrawColumnHeader = tvScheduleCustomDrawColumnHeader
        object tvScheduleScheduleID: TcxGridDBColumn
          Caption = 'Schedule ID'
          DataBinding.FieldName = 'ScheduleID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 40
        end
        object tvSchedulePart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSchedulebidamount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'bidamount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleLFbid: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'LFbid'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleApproved_Sales: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'Approved_Sales'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleSales_Amount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'Sales_Amount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleLF_SIZE: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'LF_SIZE'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleFinalized_Sales: TcxGridDBColumn
          Caption = 'Finalized Sales Date'
          DataBinding.FieldName = 'Finalized_Sales'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleFinalized_Sales_Amount: TcxGridDBColumn
          Caption = 'Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Sales_Amount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleLF_Size_Final: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'LF_Size_Final'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvSchedulebidresultdate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'bidresultdate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSchedulebidresult: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'bidresult'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleLost_Sales_Date: TcxGridDBColumn
          Caption = 'Lost Sales Date'
          DataBinding.FieldName = 'Lost_Sales_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleTaskPriority: TcxGridDBColumn
          Caption = 'Task Priority'
          DataBinding.FieldName = 'TaskPriority'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleDepartmentID: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'DepartmentID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'DepartmentID'
          Properties.ListColumns = <
            item
              FieldName = 'Department'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDepartments
          Properties.OnEditValueChanged = tvScheduleDepartmentPropertiesEditValueChanged
          HeaderAlignmentHorz = taCenter
          Width = 190
        end
        object tvScheduleTaskID: TcxGridDBColumn
          Caption = 'Task'
          DataBinding.FieldName = 'TaskID'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvScheduleGroupName: TcxGridDBColumn
          Caption = 'Logged In By (Department)'
          DataBinding.FieldName = 'GroupName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleEst_TimeOnTask: TcxGridDBColumn
          Caption = 'Est. Time On Task'
          DataBinding.FieldName = 'Est_TimeOnTask'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownWidth = 120
          Properties.GridMode = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 182
        end
        object tvScheduleActual_Start_Date: TcxGridDBColumn
          Caption = 'Start Date'
          DataBinding.FieldName = 'Actual_Start_Date'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvScheduleCloseReason: TcxGridDBColumn
          Caption = 'Close Reason'
          DataBinding.FieldName = 'CloseReason'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvScheduleRework_Comments: TcxGridDBColumn
          Caption = 'Rework Comments'
          DataBinding.FieldName = 'Rework_Comments'
          DataBinding.IsNullValueType = True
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1111
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1107
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 409
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clMenuBar
      DrawingStyle = dsGradient
      Images = dmTaskSchedule.ButtonImageList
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
        Visible = False
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
        Visible = False
      end
      object ToolButton1: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
        Visible = False
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 98
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSchedule
      end
      object btnResetGrid: TPCTResetGrid
        Left = 139
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 4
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
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 229
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 270
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 9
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
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSchedule
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 360
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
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
    object Button1: TButton
      Left = 480
      Top = 8
      Width = 97
      Height = 25
      Caption = 'Add New Task'
      TabOrder = 1
      OnClick = Button1Click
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
      ReportDocument.CreationDate = 45114.444662546300000000
      ReportDocument.Creator = 'PCT'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 528
    Top = 369
  end
  object alDB: TActionList
    Images = dmTaskSchedule.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 248
    Top = 392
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
  object dsSchedule: TDataSource
    DataSet = datSchedule
    Left = 128
    Top = 345
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 48
    Top = 441
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 176
    Top = 449
  end
  object dsEngineers: TDataSource
    DataSet = qryEngineers
    Left = 120
    Top = 561
  end
  object dsCancelReasons: TDataSource
    DataSet = qryCancelReasons
    Left = 312
    Top = 509
  end
  object qryJobNum: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUMPART VARCHAR(20) = :JobNum '
      'DECLARE @JOBNUM VARCHAR(10)'
      'DECLARE @PART VARCHAR(10) '
      ''
      'IF CHARINDEX('#39'-'#39',@JOBNUMPART) = 0 '
      'BEGIN'
      #9'SET @JOBNUM = @JOBNUMPART'
      'END'
      'ELSE'
      'BEGIN'
      #9'SET @JOBNUM = LEFT(@JOBNUMPART, CHARINDEX('#39'-'#39',@JOBNUMPART)-1)'
      
        #9'SET @PART = REVERSE(LEFT(REVERSE(@JOBNUMPART), CHARINDEX('#39'-'#39',RE' +
        'VERSE(@JOBNUMPART))-1))'
      'END'
      ''
      'IF CHARINDEX('#39'-'#39',@JOBNUMPART) > 0 '
      'BEGIN'
      #9'SELECT '#39'A'#39','
      #9#9'ID'
      #9#9',JobNum'
      #9#9',Part'
      
        #9#9',CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE' +
        ' CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part END AS JobNumPart'
      #9#9',Job_name'
      #9'FROM PCJobData'
      #9'WHERE JobNum = @JOBNUM AND Part = @PART'
      #9'ORDER BY Part'
      'END'
      'ELSE'
      'BEGIN'
      #9'SELECT '#39'B'#39','
      #9#9'ID'
      #9#9',JobNum'
      #9#9',Part'
      
        #9#9',CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE' +
        ' CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part END AS JobNumPart'
      #9#9',Job_name'
      #9'FROM PCJobData'
      #9'WHERE JobNum = @JOBNUM'
      #9'ORDER BY Part'
      'END'
      '')
    Left = 744
    Top = 453
    ParamData = <
      item
        Name = 'JOBNUM'
        ParamType = ptInput
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Contractor'
      #9',CTL.bidsubmitted'
      #9',CTL.bidamount'
      #9',JD.Approved_Sales'
      #9',JD.Sales_Amount'
      #9',JD.LF_SIZE'
      #9',JD.Finalized_Sales'
      #9',JD.Finalized_Sales_Amount'
      #9',JD.LF_Size_Final'
      #9',JD.Sales_Initial'
      #9',JD.JobFolderLink'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      'FROM PCJobData JD'
      #9'INNER JOIN CustomTeamLog CTL ON CTL.JobNum = JD.ID'
      'WHERE JD.ID = :JobID')
    Left = 488
    Top = 369
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCancelReasons: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, CancelReason'
      'FROM DesEngCancelReasons'
      'ORDER BY CancelReason')
    Left = 312
    Top = 461
  end
  object qryTasks: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TaskID'
      #9',TaskNum'
      #9',DepartmentID'
      #9',Dept'
      #9',Name'
      #9',Description'
      #9',Priority'
      #9',Avg_TimeOnTask'
      #9',TaskActive'
      'FROM DesEngTasks'
      '')
    Left = 176
    Top = 405
  end
  object qryDepartments: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID AS DepartmentID, Department'
      'FROM DesEngDepartments'
      '')
    Left = 48
    Top = 405
  end
  object qryEngineers: TFDQuery
    MasterSource = dsDepartments
    MasterFields = 'DepartmentID'
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'DE.DepartmentID'
      #9',DE.EmployeeID'
      #9',E.FullName'
      ' '#9',E.PCTUserID AS UserID'
      'FROM DesEngDeptEmployees DE'
      #9'INNER JOIN HR.dbo.vEmployeeList E ON E.ID = DE.EmployeeID'
      'WHERE DE.DepartmentID = :DepartmentID'
      'ORDER BY E.FullName ')
    Left = 120
    Top = 525
    ParamData = <
      item
        Name = 'DEPARTMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 12
      end>
  end
  object datSchedule: TFDQuery
    BeforePost = datScheduleBeforePost
    OnNewRecord = datScheduleNewRecord
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM DesEngSchedule'
      'WHERE DepartmentID In (2,11,12) AND JobID = :JobID'
      '')
    Left = 88
    Top = 345
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
