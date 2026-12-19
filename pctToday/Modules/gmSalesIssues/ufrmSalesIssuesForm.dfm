inherited frmSalesIssuesForm: TfrmSalesIssuesForm
  Left = 2122
  Top = 34
  Caption = 'Sales Issues Data Entry Form'
  ClientHeight = 950
  ClientWidth = 1416
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1434
  ExplicitHeight = 991
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 931
    Width = 1416
    ExplicitTop = 931
    ExplicitWidth = 1416
  end
  object pnlJobInfo: TJvCaptionPanel [1]
    Left = 0
    Top = 41
    Width = 1416
    Height = 198
    Align = alTop
    AutoDrag = False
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
    TabOrder = 1
    object lblJobnum: TcxLabel
      Left = 41
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 60
    end
    object lblPart: TcxLabel
      Left = 146
      Top = 25
      Caption = 'Part'
      TabOrder = 2
    end
    object lblSalesRep: TcxLabel
      Left = 219
      Top = 25
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 272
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 40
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 233
    end
    object lblJobName: TcxLabel
      Left = 353
      Top = 25
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 6
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 410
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object lblJobLocation: TcxLabel
      Left = 337
      Top = 52
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 8
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 410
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 200
    end
    object lblContractor: TcxLabel
      Left = 17
      Top = 52
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 10
      Transparent = True
    end
    object cbSalesIssuesCompleted: TcxDBDateEdit
      Left = 212
      Top = 132
      DataBinding.DataField = 'Sales_Issues_Completed'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 100
    end
    object cbSalesIssuesImplemented: TcxDBDateEdit
      Left = 212
      Top = 105
      DataBinding.DataField = 'Implement_Sales_Issues'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 100
    end
    object cbSalesIssuesAnswered: TcxDBDateEdit
      Left = 145
      Top = 78
      DataBinding.DataField = 'SalesIssuesAnsw'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnNow, btnToday]
      Properties.Kind = ckDateTime
      Properties.ShowTime = False
      Properties.OnEditValueChanged = cbSalesIssuesAnsweredPropertiesEditValueChanged
      TabOrder = 13
      Width = 167
    end
    object cxLabel1: TcxLabel
      Left = 28
      Top = 79
      Caption = 'Sales Issues Returned'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 14
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Left = 78
      Top = 106
      Caption = 'Sales Issues Implemented'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 15
      Transparent = True
    end
    object cxLabel3: TcxLabel
      Left = 89
      Top = 133
      Caption = 'Sales Issues Completed'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 16
      Transparent = True
    end
    object edPart: TcxDBTextEdit
      Left = 173
      Top = 24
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
      TabOrder = 17
      Width = 40
    end
    object cxLabel9: TcxLabel
      Left = 656
      Top = 25
      Caption = 'Non Sales Issues'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 18
      AnchorX = 741
    end
    object mIssuesList: TcxDBMemo
      Left = 656
      Top = 48
      DataBinding.DataField = 'IssuesList'
      DataBinding.DataSource = dsIssuesList
      Properties.ReadOnly = True
      Properties.ScrollBars = ssBoth
      Style.Color = clBtnFace
      TabOrder = 19
      Height = 137
      Width = 688
    end
  end
  object pnlSalesIssues: TJvCaptionPanel [2]
    Left = 0
    Top = 239
    Width = 1416
    Height = 527
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Sales Issues'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxGrid1: TcxGrid
      Left = 1
      Top = 24
      Width = 1408
      Height = 496
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvSalesIssues: TcxGridDBTableView
        OnKeyDown = gvSalesIssuesKeyDown
        OnCanFocusRecord = gvSalesIssuesCanFocusRecord
        OnEditing = gvSalesIssuesEditing
        OnEditKeyDown = gvSalesIssuesEditKeyDown
        DataController.DataSource = dsSalesIssues
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            FieldName = 'IssueLoggedInDate'
            Column = gvSalesIssuesIssueLoggedInDate
          end
          item
            Kind = skCount
            Position = spFooter
            FieldName = 'SolutionLoggedInDate'
            Column = gvSalesIssuesSolutionLoggedInDate
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            FieldName = 'IssueLoggedInDate'
            Column = gvSalesIssuesIssueLoggedInDate
          end
          item
            Kind = skCount
            FieldName = 'SolutionLoggedInDate'
            Column = gvSalesIssuesSolutionLoggedInDate
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Sales Issue...'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmSalesIssues.styOddRow
        OnColumnHeaderClick = gvSalesIssuesColumnHeaderClick
        OnCustomDrawColumnHeader = gvSalesIssuesCustomDrawColumnHeader
        object gvSalesIssuesID: TcxGridDBColumn
          Caption = 'Issue ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object gvSalesIssuesJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvSalesIssuesIssueLoggedInDate: TcxGridDBColumn
          Caption = 'Issue Logged In Date'
          DataBinding.FieldName = 'IssueLoggedInDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvSalesIssuesIssueLoggedInBy: TcxGridDBColumn
          Caption = 'Issue Logged In By'
          DataBinding.FieldName = 'IssueLoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvSalesIssuesRoomNum: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'RoomNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvSalesIssuesRoomName: TcxGridDBColumn
          Caption = 'Room Name'
          DataBinding.FieldName = 'RoomName'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Bath'
            'Bath 1'
            'Bath 2'
            'Bath 3'
            'Butlers Pantry'
            'Closet'
            'Family'
            'Hall Linen'
            'Kitchen'
            'Laundry'
            'Library'
            'Master Bath'
            'Mud Room'
            'Office'
            'Powder'
            'Study')
          Properties.Sorted = True
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvSalesIssuesIssueType: TcxGridDBColumn
          Caption = 'Type'
          DataBinding.FieldName = 'IssueType'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Items.Strings = (
            'Contract Issues'
            'Design Issues'
            'Resign'
            'Verification')
          Properties.Sorted = True
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvSalesIssuesIssueCategory: TcxGridDBColumn
          Caption = 'Category'
          DataBinding.FieldName = 'IssueCategory'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.DropDownRows = 10
          Properties.Items.Strings = (
            '01 - Green Folder Issues'
            '02 - Contract Pricing Issues'
            '03 - Final Site Measure Issues'
            '04 - Appliance Issues'
            '05 - Cabinet Upgrade Functional Issues'
            '06 - Notation & Terminology Issues'
            '07 - Custom Application Issues'
            '08 - Design Standards Issues'
            '09 - Approved Drawing Issues'
            '10 - For Engineering Only Issues')
          Properties.Sorted = True
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object gvSalesIssuesDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object gvSalesIssuesSolution: TcxGridDBColumn
          DataBinding.FieldName = 'Solution'
          PropertiesClassName = 'TcxMemoProperties'
          Properties.OnValidate = gvSalesIssuesSolutionPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object gvSalesIssuesSolutionLoggedInDate: TcxGridDBColumn
          Caption = 'Solution Logged In Date'
          DataBinding.FieldName = 'SolutionLoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnNow]
          Properties.Kind = ckDateTime
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvSalesIssuesSolutionLoggedInBy: TcxGridDBColumn
          Caption = 'Solution Logged In By'
          DataBinding.FieldName = 'SolutionLoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvSalesIssuesSolutionImplementedDate: TcxGridDBColumn
          Caption = 'Solution Implemented Date'
          DataBinding.FieldName = 'SolutionImplementedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Kind = ckDateTime
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvSalesIssuesSolutionImplementedBy: TcxGridDBColumn
          Caption = 'Solution Implemented By'
          DataBinding.FieldName = 'SolutionImplementedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvSalesIssuesSolutionNotes: TcxGridDBColumn
          Caption = 'Solution Comments/Notes'
          DataBinding.FieldName = 'SolutionNotes'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object gvSalesIssuesSalesIssuePurged: TcxGridDBColumn
          Caption = 'Sales Issue Purged'
          DataBinding.FieldName = 'SalesIssuePurged'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Kind = ckDateTime
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvSalesIssuesTaskID: TcxGridDBColumn
          Caption = 'Task Where Issue Occurred'
          DataBinding.FieldName = 'TaskID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'TaskName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTasks
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvSalesIssues
      end
    end
  end
  object pnlBidFollowUp: TJvCaptionPanel [3]
    Left = 0
    Top = 766
    Width = 1416
    Height = 165
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Follow-Up Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 24
      Width = 1408
      Height = 134
      Align = alClient
      TabOrder = 0
      object gvFollowup: TcxGridDBTableView
        OnKeyDown = gvFollowupKeyDown
        OnCanFocusRecord = gvFollowupCanFocusRecord
        OnEditing = gvFollowupEditing
        OnEditKeyDown = gvFollowupEditKeyDown
        DataController.DataSource = dsFollowUp
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            FieldName = 'LoggedInDate'
            Column = gvFollowupLogin_Date
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            FieldName = 'LoggedInDate'
            Column = gvFollowupLogin_Date
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmSalesIssues.styOddRow
        OnColumnHeaderClick = gvFollowupColumnHeaderClick
        OnCustomDrawColumnHeader = gvSalesIssuesCustomDrawColumnHeader
        object gvFollowupLogin_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object gvFollowupUser_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object gvFollowupContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvFollowupComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 798
        end
        object gvFollowupTotalIssues: TcxGridDBColumn
          Caption = 'Total Issues'
          DataBinding.FieldName = 'TotalIssues'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvFollowupPendingIssues: TcxGridDBColumn
          Caption = 'Unresolved Issues'
          DataBinding.FieldName = 'PendingIssues'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object grdFollowUpLevel1: TcxGridLevel
        GridView = gvFollowup
      end
    end
  end
  object pnlToolBar: TPanel [4]
    Left = 0
    Top = 0
    Width = 1416
    Height = 41
    Align = alTop
    TabOrder = 4
    DesignSize = (
      1416
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 499
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clMenuBar
      DrawingStyle = dsGradient
      Images = dmSalesIssues.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton5: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 0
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
      object ToolButton3: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 2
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
        GridLink = cxGrid1
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 139
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton1: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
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
      object ToolButton2: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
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
        GridLink = cxGrid1
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 360
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton4: TToolButton
        Left = 401
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnNotifySalesRep: TToolButton
        Left = 409
        Top = 0
        Hint = 'Notify Sales Team...'
        Caption = 'Notify Sales Team'
        Enabled = False
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNotifySalesRepClick
      end
      object btnNotifyCustomApps: TToolButton
        Left = 450
        Top = 0
        Hint = 'Notify Custom Apps...'
        Caption = 'btnNotifyCustomApps'
        Enabled = False
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNotifyCustomAppsClick
      end
      object ToolButton6: TToolButton
        Left = 491
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object btnProjectSalesIssues: TcxButton
      Left = 1249
      Top = 9
      Width = 150
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'View Project Sales Issues'
      TabOrder = 1
      OnClick = btnProjectSalesIssuesClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 784
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 816
  end
  inherited tmrCheckUpdate: TTimer
    Left = 848
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 652
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45427.642810266200000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmSalesIssues.dbMPCS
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
    Left = 96
    Top = 279
  end
  object datJobInfo: TADODataSet
    Connection = dmSalesIssues.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',JD.C' +
      'ontractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.SalesEngReview' +
      #13#10#9',CTL.SalesIssuesAnsw'#13#10#9',JD.Implement_Sales_Issues'#13#10#9',JD.Sales' +
      '_Issues_Completed'#13#10#9',JD.ProjectID'#13#10'FROM PCJobData JD'#13#10#9'INNER JOI' +
      'N customteamlog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE JD.ID =  :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 72
    Top = 383
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 72
    Top = 439
  end
  object datSalesIssues: TADODataSet
    Connection = dmSalesIssues.dbMPCS
    CursorType = ctStatic
    BeforePost = datSalesIssuesBeforePost
    OnNewRecord = datSalesIssuesNewRecord
    CommandText = 'SELECT * '#13#10'FROM Sales_Issues'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 184
    Top = 383
  end
  object dsSalesIssues: TDataSource
    DataSet = datSalesIssues
    Left = 184
    Top = 439
  end
  object datFollowUp: TADODataSet
    Connection = dmSalesIssues.dbMPCS
    OnNewRecord = datFollowUpNewRecord
    CommandText = 'SELECT * '#13#10'FROM ChangeLog_SalesIssues'#13#10'WHERE JobID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 296
    Top = 383
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 296
    Top = 439
  end
  object ActionList1: TActionList
    Images = dmSalesIssues.imgList
    OnUpdate = ActionList1Update
    Left = 280
    Top = 279
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object cmdUpdatePCJobData: TADOCommand
    Connection = dmSalesIssues.dbMPCS
    Parameters = <>
    Left = 528
    Top = 375
  end
  object ADOQuery1: TADOQuery
    Connection = dmSalesIssues.dbMPCS
    LockType = ltReadOnly
    Parameters = <>
    Left = 80
    Top = 527
  end
  object qryCounts: TADODataSet
    Connection = dmSalesIssues.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10'SELECT '#13#10#9'(COUNT(ID)) AS TotalCou' +
      'nt '#13#10#9',COUNT(CASE WHEN SolutionImplementedDate IS NULL THEN ID E' +
      'ND) AS PendingCount '#13#10'FROM Sales_Issues '#13#10'WHERE JobID = @JOBID A' +
      'ND'#13#10#9'SalesIssuePurged IS NULL'
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end>
    Left = 408
    Top = 559
  end
  object qryTasks: TADODataSet
    Connection = dmSalesIssues.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT T.TaskID AS ID, T.Name AS TaskName'#13#10'FROM DesEngTasks T'#13#10#9 +
      'LEFT OUTER JOIN DesEngDepartments D ON D.ID = T.DepartmentID'#13#10'WH' +
      'ERE D.Department IN ('#39'Production PM'#39','#39'M. File Setup'#39') AND ISNULL' +
      '(T.TaskActive,0) = 1'#13#10'ORDER BY T.Name'
    Parameters = <>
    Left = 736
    Top = 463
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 736
    Top = 519
  end
  object dsIssuesList: TDataSource
    DataSet = qryIssuesList
    Left = 952
    Top = 466
  end
  object qryIssuesList: TADODataSet
    Connection = dmSalesIssues.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @LIST VARCHAR(8000)'#13#10#13#10'SELECT @LIST = '#39#39#13#10'SELECT @LIST =' +
      ' '#13#10'        CASE @LIST'#13#10'                WHEN '#39#39' THEN ISNULL(C.Des' +
      'cription, '#39#39')'#13#10'        ELSE @LIST + CHAR(10) + ISNULL(C.Descript' +
      'ion, '#39#39')'#13#10'        END'#13#10'FROM ProjectNoIssueTypes NC'#13#10#9'INNER JOIN ' +
      'NoIssues C ON C.ID = NC.NoIssueID'#13#10'WHERE NC.ProjectID = :Project' +
      'ID'#13#10'   '#13#10'SELECT @LIST AS IssuesList'
    Parameters = <
      item
        Name = 'ProjectID'
        Size = -1
        Value = Null
      end>
    Left = 880
    Top = 439
  end
end
