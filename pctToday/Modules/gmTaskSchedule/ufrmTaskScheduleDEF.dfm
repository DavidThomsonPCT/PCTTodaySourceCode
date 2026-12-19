object frmTaskScheduleDEF: TfrmTaskScheduleDEF
  Left = 1032
  Top = 16
  Caption = 'Task Tracking Data Entry Form'
  ClientHeight = 801
  ClientWidth = 645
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
    Width = 645
    Height = 167
    Align = alTop
    AutoDrag = False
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
    TabOrder = 0
    object lblBidDate: TLabel
      Left = 33
      Top = 84
      Width = 40
      Height = 13
      Caption = 'Bid Date'
    end
    object lblBidAmount: TLabel
      Left = 19
      Top = 111
      Width = 54
      Height = 13
      Caption = 'Bid Amount'
    end
    object lblBidLF: TLabel
      Left = 45
      Top = 138
      Width = 28
      Height = 13
      Caption = 'Bid LF'
    end
    object lblSalesDate: TLabel
      Left = 245
      Top = 84
      Width = 51
      Height = 13
      Caption = 'Sales Date'
    end
    object lblSalesAmount: TLabel
      Left = 231
      Top = 111
      Width = 65
      Height = 13
      Caption = 'Sales Amount'
    end
    object lblSalesLF: TLabel
      Left = 257
      Top = 138
      Width = 39
      Height = 13
      Caption = 'Sales LF'
    end
    object lblFinalDate: TLabel
      Left = 453
      Top = 84
      Width = 67
      Height = 13
      Caption = 'Finalized Date'
    end
    object lblFinalAmount: TLabel
      Left = 439
      Top = 111
      Width = 81
      Height = 13
      Caption = 'Finalized Amount'
    end
    object lblFinalLF: TLabel
      Left = 465
      Top = 138
      Width = 55
      Height = 13
      Caption = 'Finalized LF'
    end
    object lblJobnum: TcxLabel
      Left = 41
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 1
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 79
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 70
    end
    object lblPart: TcxLabel
      Left = 152
      Top = 25
      Caption = 'Part'
      TabOrder = 2
    end
    object lblSalesRep: TcxLabel
      Left = 236
      Top = 25
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 293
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
      TabOrder = 4
      Width = 36
    end
    object lblContractor: TcxLabel
      Left = 17
      Top = 52
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 5
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 79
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
      TabOrder = 6
      Width = 250
    end
    object lblJobName: TcxLabel
      Left = 369
      Top = 25
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 7
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 426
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
      TabOrder = 8
      Width = 200
    end
    object edBidAmount: TcxDBCurrencyEdit
      Left = 79
      Top = 108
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
      TabOrder = 9
      Width = 100
    end
    object edBidDate: TcxDBDateEdit
      Left = 79
      Top = 81
      TabStop = False
      DataBinding.DataField = 'bidsubmitted'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.AssignedValues.DisplayFormat = True
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Properties.ShowTime = False
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 100
    end
    object edSalesDate: TcxDBDateEdit
      Left = 302
      Top = 81
      TabStop = False
      DataBinding.DataField = 'Approved_Sales'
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
      TabOrder = 11
      Width = 100
    end
    object edSalesAmount: TcxDBCurrencyEdit
      Left = 302
      Top = 108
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
      TabOrder = 12
      Width = 100
    end
    object edBidLF: TcxDBTextEdit
      Left = 79
      Top = 135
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
      TabOrder = 13
      Width = 100
    end
    object edFinalizedDate: TcxDBDateEdit
      Left = 526
      Top = 81
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales'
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
      TabOrder = 14
      Width = 100
    end
    object edFinalizedAmount: TcxDBCurrencyEdit
      Left = 526
      Top = 108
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
      TabOrder = 15
      Width = 100
    end
    object edSalesLF: TcxDBTextEdit
      Left = 302
      Top = 135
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
      TabOrder = 16
      Width = 100
    end
    object lblJobLocation: TcxLabel
      Left = 353
      Top = 51
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 17
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 426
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
      TabOrder = 18
      Width = 200
    end
    object edFinalizedLF: TcxDBTextEdit
      Left = 526
      Top = 135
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
      TabOrder = 19
      Width = 100
    end
    object edPart: TcxDBTextEdit
      Left = 182
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 47
    end
  end
  object pnlSalesRequest: TJvCaptionPanel
    Left = 0
    Top = 208
    Width = 645
    Height = 139
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Sales Request'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblTask: TLabel
      Left = 280
      Top = 28
      Width = 22
      Height = 13
      Caption = 'Task'
    end
    object lblDateNeeded: TLabel
      Left = 10
      Top = 55
      Width = 63
      Height = 13
      Caption = 'Date Needed'
    end
    object lblRequestComments: TLabel
      Left = 252
      Top = 48
      Width = 50
      Height = 26
      Alignment = taRightJustify
      Caption = 'Task Comments'
      WordWrap = True
    end
    object lblRequestedBy: TLabel
      Left = 252
      Top = 109
      Width = 50
      Height = 13
      Caption = 'Logged By'
    end
    object lblRequestedDate: TLabel
      Left = 460
      Top = 109
      Width = 61
      Height = 13
      Caption = 'Logged Date'
    end
    object lblEngineer: TLabel
      Left = 15
      Top = 109
      Width = 58
      Height = 13
      Caption = 'Assigned To'
    end
    object Label1: TLabel
      Left = 16
      Top = 28
      Width = 57
      Height = 13
      Caption = 'Department'
    end
    object Label2: TLabel
      Left = 27
      Top = 74
      Width = 44
      Height = 26
      Caption = 'Est. Time On Task'
      WordWrap = True
    end
    object cbDepartment: TcxDBLookupComboBox
      Left = 79
      Top = 25
      DataBinding.DataField = 'DepartmentID'
      DataBinding.DataSource = dsSchedule
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'DepartmentID'
      Properties.ListColumns = <
        item
          FieldName = 'Department'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDepartments
      Properties.OnChange = cbDepartmentPropertiesChange
      Style.Color = 11777023
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 155
    end
    object edDateNeeded: TcxDBDateEdit
      Left = 79
      Top = 52
      DataBinding.DataField = 'Needed_Date'
      DataBinding.DataSource = dsSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 1
      Width = 100
    end
    object edEstTimeOnTask: TcxDBTextEdit
      Left = 79
      Top = 79
      DataBinding.DataField = 'Est_TimeOnTask'
      DataBinding.DataSource = dsSchedule
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 100
    end
    object cbAssignedEng: TcxDBLookupComboBox
      Left = 79
      Top = 106
      DataBinding.DataField = 'Assigned_Eng'
      DataBinding.DataSource = dsSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'PCTUserID'
      Properties.ListColumns = <
        item
          FieldName = 'PCTUserID'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsEngineers
      TabOrder = 3
      Width = 100
    end
    object cbTasks: TcxDBLookupComboBox
      Left = 309
      Top = 25
      DataBinding.DataField = 'TaskID'
      DataBinding.DataSource = dsSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DropDownAutoSize = True
      Properties.GridMode = True
      Properties.KeyFieldNames = 'TaskID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTasks
      Properties.OnChange = cbDepartmentPropertiesChange
      Style.Color = 11777023
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 318
    end
    object memRequestComments: TcxDBMemo
      Left = 309
      Top = 52
      DataBinding.DataField = 'Request_Comments'
      DataBinding.DataSource = dsSchedule
      Properties.ScrollBars = ssVertical
      TabOrder = 5
      Height = 48
      Width = 318
    end
    object edRequestedBy: TcxDBTextEdit
      Left = 308
      Top = 106
      DataBinding.DataField = 'Request_By'
      DataBinding.DataSource = dsSchedule
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 100
    end
    object edRequestedDate: TcxDBDateEdit
      Left = 527
      Top = 106
      DataBinding.DataField = 'Request_Date'
      DataBinding.DataSource = dsSchedule
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 100
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 645
    Height = 41
    Align = alTop
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 147
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmTaskSchedule.ButtonImageList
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
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnAdminMode: TToolButton
        Left = 98
        Top = 0
        Hint = 'Admin Mode'
        Caption = 'btnAdminMode'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnAdminModeClick
      end
      object ToolButton3: TToolButton
        Left = 139
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 18
        Style = tbsSeparator
      end
    end
    object btnJobFolderLink: TButton
      Left = 537
      Top = 8
      Width = 100
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 1
      OnClick = btnJobFolderLinkClick
    end
    object btnJobTaskList: TButton
      Left = 291
      Top = 8
      Width = 100
      Height = 25
      Caption = 'Job Task List'
      TabOrder = 2
      OnClick = btnJobTaskListClick
    end
    object btnTaskRequirements: TButton
      Left = 414
      Top = 8
      Width = 100
      Height = 25
      Caption = 'Task Requirements'
      TabOrder = 3
      OnClick = btnTaskRequirementsClick
    end
  end
  object pnlWIP: TPanel
    Left = 0
    Top = 347
    Width = 645
    Height = 454
    Align = alClient
    TabOrder = 2
    object pnlEngineer: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 643
      Height = 112
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Engineer Work In Progress'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object lblStartDate: TLabel
        Left = 23
        Top = 28
        Width = 50
        Height = 13
        Caption = 'Start Date'
      end
      object lblCompleteDate: TLabel
        Left = 21
        Top = 55
        Width = 52
        Height = 13
        Caption = 'Close Date'
      end
      object lblTotalTime: TLabel
        Left = 465
        Top = 28
        Width = 55
        Height = 13
        Caption = 'Total Hours'
      end
      object lblCancelReason: TLabel
        Left = 8
        Top = 82
        Width = 65
        Height = 13
        Caption = 'Close Reason'
      end
      object lblReworkHours: TLabel
        Left = 213
        Top = 28
        Width = 89
        Height = 13
        Caption = 'Est. Rework Hours'
      end
      object lblReworkComments: TLabel
        Left = 213
        Top = 55
        Width = 89
        Height = 13
        Caption = 'Rework Comments'
      end
      object edStartDate: TcxDBDateEdit
        Left = 79
        Top = 25
        DataBinding.DataField = 'Actual_Start_Date'
        DataBinding.DataSource = dsSchedule
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.ShowTime = False
        TabOrder = 0
        Width = 100
      end
      object edCompleteDate: TcxDBDateEdit
        Left = 79
        Top = 52
        DataBinding.DataField = 'Actual_Complete_Date'
        DataBinding.DataSource = dsSchedule
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.ShowTime = False
        TabOrder = 1
        Width = 100
      end
      object edTotalTime: TcxDBCurrencyEdit
        Left = 526
        Top = 25
        TabStop = False
        DataBinding.DataField = 'TotalTimeOnTask'
        DataBinding.DataSource = dsSchedule
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Properties.DecimalPlaces = 2
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        TabOrder = 5
        Width = 100
      end
      object edEstReworkHours: TcxDBTextEdit
        Left = 308
        Top = 25
        DataBinding.DataField = 'Rework_Hours'
        DataBinding.DataSource = dsSchedule
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 100
      end
      object memReworkComments: TcxDBMemo
        Left = 308
        Top = 52
        DataBinding.DataField = 'Rework_Comments'
        DataBinding.DataSource = dsSchedule
        Properties.ScrollBars = ssVertical
        TabOrder = 4
        Height = 48
        Width = 318
      end
      object cbCancelReason: TcxDBLookupComboBox
        Left = 79
        Top = 79
        DataBinding.DataField = 'CloseReason'
        DataBinding.DataSource = dsSchedule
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
        TabOrder = 2
        OnEditing = cbCancelReasonEditing
        Width = 150
      end
    end
    object grdTime: TcxGrid
      Left = 1
      Top = 113
      Width = 643
      Height = 340
      Align = alClient
      TabOrder = 1
      object tvTime: TcxGridDBTableView
        OnKeyDown = tvTimeKeyDown
        OnCanFocusRecord = tvTimeCanFocusRecord
        OnEditing = tvTimeEditing
        OnEditKeyDown = tvTimeEditKeyDown
        DataController.DataSource = dsTaskTime
        DataController.DetailKeyFieldNames = 'ScheduleID'
        DataController.KeyFieldNames = 'TimeID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmTaskSchedule.styOddRow
        OnColumnHeaderClick = tvTimeColumnHeaderClick
        object tvTimeTimeID: TcxGridDBColumn
          DataBinding.FieldName = 'TimeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvTimeScheduleID: TcxGridDBColumn
          DataBinding.FieldName = 'ScheduleID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvTimeTaskID: TcxGridDBColumn
          DataBinding.FieldName = 'TaskID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvTimeLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 80
        end
        object tvTimeLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Focusing = False
          Width = 90
        end
        object tvTimeTimeOnTask: TcxGridDBColumn
          Caption = 'Hours on Task'
          DataBinding.FieldName = 'TimeOnTask'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 86
        end
        object tvTimePercentComplete: TcxGridDBColumn
          Caption = '% Comp.'
          DataBinding.FieldName = 'PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0 %'
          HeaderAlignmentHorz = taCenter
        end
        object tvTimeComments: TcxGridDBColumn
          Caption = 'Hours on Task Comments'
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 294
        end
        object tvTimePercentCompleteDiff: TcxGridDBColumn
          Caption = 'Added % Comp'
          DataBinding.FieldName = 'PercentCompleteDiff'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0 %'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvTime: TcxGridLevel
        GridView = tvTime
      end
    end
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 88
    Top = 691
  end
  object alDB: TActionList
    Images = dmTaskSchedule.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 120
    Top = 520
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
    Left = 440
    Top = 547
  end
  object dsTaskTime: TDataSource
    DataSet = datTaskTime
    Left = 440
    Top = 603
  end
  object dsEngineers: TDataSource
    DataSet = qryEngineers
    Left = 289
    Top = 687
  end
  object dsCancelReasons: TDataSource
    DataSet = qryCancelReasons
    Left = 56
    Top = 691
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 184
    Top = 691
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 258
    Top = 691
  end
  object qryIsAdmin: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID, ISNULL(AllowTimeEst ,0) AS AllowTimeEst'
      'FROM gasBinder.dbo.Users '
      'WHERE AllowTimeEst  = 1 '
      #9'AND Status = '#39'enabled'#39
      #9'AND UserID = :UserID')
    Left = 232
    Top = 256
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object datSchedule: TFDQuery
    BeforePost = datScheduleBeforePost
    AfterPost = datScheduleAfterPost
    OnNewRecord = datScheduleNewRecord
    Connection = dmTaskSchedule.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM DesEngSchedule'
      'WHERE ScheduleID = :ScheduleID'
      '')
    Left = 408
    Top = 547
    ParamData = <
      item
        Name = 'SCHEDULEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datTaskTime: TFDQuery
    BeforePost = datTaskTimeBeforePost
    OnNewRecord = datTaskTimeNewRecord
    Connection = dmTaskSchedule.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM DesEngTime'
      'WHERE ScheduleID = :ScheduleID'
      ''
      '')
    Left = 408
    Top = 603
    ParamData = <
      item
        Name = 'SCHEDULEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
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
      'WHERE ID IN (2,11,12)')
    Left = 184
    Top = 656
  end
  object qryTasks: TFDQuery
    AfterOpen = qryTasksAfterOpen
    MasterSource = dsDepartments
    MasterFields = 'DepartmentID'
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
      #9',DocumentLink'
      'FROM DesEngTasks'
      'WHERE DepartmentID = :DepartmentID '
      #9'AND TaskActive = 1')
    Left = 256
    Top = 656
    ParamData = <
      item
        Name = 'DEPARTMENTID'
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
      'SELECT *'
      'FROM DesEngCancelReasons'
      'ORDER BY CancelReason'
      '')
    Left = 56
    Top = 656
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
      #9',C.Name AS Contractor'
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
      'FROM PCJobData JD'
      #9'INNER JOIN CustomTeamLog CTL ON CTL.JobNum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE JD.ID = :JobID')
    Left = 88
    Top = 656
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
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
      ' '#9',E.PCTUserID'
      'FROM DesEngDeptEmployees DE'
      #9'INNER JOIN HR.dbo.vEmployeeList E ON E.ID = DE.EmployeeID'
      
        'WHERE DE.DepartmentID = :DepartmentID AND E.EmployeeStatus = '#39'Ac' +
        'tive'#39
      'ORDER BY E.FullName ')
    Left = 288
    Top = 656
    ParamData = <
      item
        Name = 'DEPARTMENTID'
        DataType = ftString
        ParamType = ptInput
        Value = '5'
      end>
  end
  object updCompleteDate: TFDCommand
    Connection = dmTaskSchedule.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @COMPLETEDATE DATETIME = :CompleteDate'
      'DECLARE @TASKNAME VARCHAR(75) = :TaskName'
      'DECLARE @COMPLETEBY VARCHAR(50) = :UserID'
      ''
      'IF @TASKNAME = '#39'02 - CAD drawings'#39
      'BEGIN'
      #9'UPDATE PCJobData '
      #9#9'SET CAD = @COMPLETEDATE'
      #9'WHERE ID = @JOBID'
      'END'
      ''
      'IF @TASKNAME = '#39'03 - Design and construction engineering'#39
      'BEGIN'
      #9'UPDATE PCJobData '
      #9#9'SET  Const_Design_Eng = @COMPLETEDATE'
      #9#9#9',MTO_Started_Date = @COMPLETEDATE'
      #9'WHERE ID = @JOBID'
      #9
      #9'UPDATE MTO'
      #9#9'SET  MTO_Complete_Date = @COMPLETEDATE'
      #9#9#9',MTO_Complete_By = @COMPLETEBY'
      #9'WHERE JobID = @JOBID'
      'END'
      ''
      'IF @TASKNAME = '#39'06 - Pre engineering'#39
      'BEGIN'
      #9'UPDATE PCJobData '
      #9#9'SET  PreEngineered = @COMPLETEDATE'
      #9#9#9',SalesEngReview = @COMPLETEDATE'
      #9'WHERE ID = @JOBID'
      'END'
      ''
      'IF @TASKNAME = '#39'08 - Sales issue implementation'#39
      'BEGIN'
      #9'UPDATE PCJobData '
      #9#9'SET Implement_Sales_Issues = @COMPLETEDATE'
      #9'WHERE ID = @JOBID'
      'END'
      ''
      'IF @TASKNAME = '#39'11 - Prep for Shop Engineering'#39
      'BEGIN'
      #9'UPDATE PCJobData '
      #9#9'SET PrepareJobForShopEng = @COMPLETEDATE'
      #9'WHERE ID = @JOBID'
      'END'
      '')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMPLETEDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TASKNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 56
    Top = 555
  end
  object cmd: TFDCommand
    Connection = dmTaskSchedule.conMPCS
    Left = 208
    Top = 539
  end
end
