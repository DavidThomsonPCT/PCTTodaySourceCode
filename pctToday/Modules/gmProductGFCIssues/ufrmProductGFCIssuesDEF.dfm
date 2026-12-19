object frmProductGFCIssuesDEF: TfrmProductGFCIssuesDEF
  Left = 2122
  Top = 34
  Caption = 'GFC Issues Data Entry'
  ClientHeight = 950
  ClientWidth = 1215
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 1215
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clMenuBar
    DrawingStyle = dsGradient
    Images = dmProductGFCIssues.imgList
    ParentColor = False
    TabOrder = 0
    ExplicitWidth = 1211
    object ToolButton7: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton7'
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
      GridLink = grdIssues
    end
    object PCTResetGrid1: TPCTResetGrid
      Left = 139
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'PCTResetGrid1'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = grdIssues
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
      GridLink = grdIssues
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 360
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdIssues
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 1215
    Height = 88
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1211
    object lblJobnum: TcxLabel
      Left = 138
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtJobnum: TcxDBTextEdit
      Left = 176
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
      Left = 243
      Top = 25
      Caption = 'Part'
    end
    object lblSalesRep: TcxLabel
      Left = 316
      Top = 25
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 369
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
    object edtContractor: TcxDBTextEdit
      Left = 176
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
      Left = 475
      Top = 25
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtJobName: TcxDBTextEdit
      Left = 538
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
      Left = 459
      Top = 52
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 538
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
      Left = 114
      Top = 52
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edtPart: TcxDBTextEdit
      Left = 270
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
      TabOrder = 11
      Width = 40
    end
  end
  object pnlProductGFCIssues: TJvCaptionPanel
    Left = 0
    Top = 127
    Width = 1215
    Height = 616
    Align = alTop
    Buttons = []
    Caption = 'Sales Issues'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 1211
    object grdIssues: TcxGrid
      Left = 1
      Top = 24
      Width = 1207
      Height = 585
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 1203
      object tvIssues: TcxGridDBTableView
        OnKeyDown = tvIssuesKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvIssuesCanFocusRecord
        OnEditing = tvIssuesEditing
        OnEditKeyDown = tvIssuesEditKeyDown
        DataController.DataSource = dsGFCIssues
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            FieldName = 'IssueLoggedInDate'
            Column = tvIssuesIssueLoggedInDate
          end
          item
            Kind = skCount
            Position = spFooter
            FieldName = 'SolutionLoggedInDate'
            Column = tvIssuesSolutionLoggedInDate
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            FieldName = 'IssueLoggedInDate'
            Column = tvIssuesIssueLoggedInDate
          end
          item
            Kind = skCount
            FieldName = 'SolutionLoggedInDate'
            Column = tvIssuesSolutionLoggedInDate
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new GFC Issue.'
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
        Styles.ContentOdd = dmProductGFCIssues.styOddRow
        OnColumnHeaderClick = tvIssuesColumnHeaderClick
        OnCustomDrawColumnHeader = tvIssuesCustomDrawColumnHeader
        object tvIssuesID: TcxGridDBColumn
          Caption = 'Issue ID'
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvIssuesJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvIssuesIssueLoggedInDate: TcxGridDBColumn
          Caption = 'Issue Logged In Date'
          DataBinding.FieldName = 'IssueLoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvIssuesIssueLoggedInBy: TcxGridDBColumn
          Caption = 'Issue Logged In By'
          DataBinding.FieldName = 'IssueLoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvIssuesRoomNum: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'RoomNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvIssuesRoomName: TcxGridDBColumn
          Caption = 'Room Name'
          DataBinding.FieldName = 'RoomName'
          DataBinding.IsNullValueType = True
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
        object tvIssuesProductLineID: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLineID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'ProductLine'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsProductLine
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvIssuesProductLineIDStylesGetContentStyle
        end
        object tvIssuesIssueType: TcxGridDBColumn
          Caption = 'Type'
          DataBinding.FieldName = 'TypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownWidth = 150
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsGFCTypes
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvIssuesIssueCategory: TcxGridDBColumn
          Caption = 'Category'
          DataBinding.FieldName = 'CategoryID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsGFCCategories
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvIssuesDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvIssuesSolution: TcxGridDBColumn
          DataBinding.FieldName = 'Solution'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          Properties.OnValidate = tvIssuesSolutionPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvIssuesSolutionLoggedInDate: TcxGridDBColumn
          Caption = 'Solution Logged In Date'
          DataBinding.FieldName = 'SolutionLoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnNow]
          Properties.Kind = ckDateTime
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvIssuesSolutionLoggedInBy: TcxGridDBColumn
          Caption = 'Solution Logged In By'
          DataBinding.FieldName = 'SolutionLoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvIssuesSolutionImplementedDate: TcxGridDBColumn
          Caption = 'Solution Implemented Date'
          DataBinding.FieldName = 'SolutionImplementedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Kind = ckDateTime
          HeaderAlignmentHorz = taCenter
          Width = 77
        end
        object tvIssuesSolutionImplementedBy: TcxGridDBColumn
          Caption = 'Solution Implemented By'
          DataBinding.FieldName = 'SolutionImplementedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvIssuesSolutionNotes: TcxGridDBColumn
          Caption = 'Solution Comments/Notes'
          DataBinding.FieldName = 'SolutionNotes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
      end
      object lvIssues: TcxGridLevel
        GridView = tvIssues
      end
    end
  end
  object pnlBidFollowUp: TJvCaptionPanel
    Left = 0
    Top = 743
    Width = 1215
    Height = 207
    Align = alClient
    Buttons = []
    Caption = 'Follow-Up Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1211
    ExplicitHeight = 206
    object grdFollowUps: TcxGrid
      Left = 1
      Top = 24
      Width = 1207
      Height = 176
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1203
      ExplicitHeight = 175
      object tvFollowUps: TcxGridDBTableView
        OnKeyDown = tvFollowUpsKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvFollowUpsCanFocusRecord
        OnEditing = tvFollowUpsEditing
        OnEditKeyDown = tvFollowUpsEditKeyDown
        DataController.DataSource = dsFollowUp
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            FieldName = 'LoggedInDate'
            Column = tvFollowUpsLogin_Date
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            FieldName = 'LoggedInDate'
            Column = tvFollowUpsLogin_Date
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Follow Up.'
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
        Styles.ContentOdd = dmProductGFCIssues.styOddRow
        OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
        OnCustomDrawColumnHeader = tvIssuesCustomDrawColumnHeader
        object tvFollowUpsLogin_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 130
        end
        object tvFollowUpsUser_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 95
        end
        object tvFollowUpsContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvFollowUpsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 818
        end
      end
      object lvFollowUps: TcxGridLevel
        GridView = tvFollowUps
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 652
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdIssues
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
      ReportDocument.CreationDate = 45070.436189398150000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 696
    Top = 71
  end
  object dsGFCIssues: TDataSource
    DataSet = datGFCIssues
    Left = 184
    Top = 439
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUps
    Left = 648
    Top = 631
  end
  object ActionList1: TActionList
    Images = dmProductGFCIssues.imgList
    OnUpdate = ActionList1Update
    Left = 184
    Top = 295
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
  object qryGFCTypes: TFDQuery
    Connection = dmProductGFCIssues.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProductGFCIssueTypes'
      'WHERE ProductLineID = :ProductLineID')
    Left = 728
    Top = 319
    ParamData = <
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryGFCCategories: TFDQuery
    Connection = dmProductGFCIssues.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductGFCIssueCategories'
      'WHERE ProductLineID = :ProductLineID')
    Left = 760
    Top = 319
    ParamData = <
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsGFCTypes: TDataSource
    DataSet = qryGFCTypes
    Left = 728
    Top = 359
  end
  object dsGFCCategories: TDataSource
    DataSet = qryGFCCategories
    Left = 760
    Top = 359
  end
  object datGFCIssues: TFDQuery
    BeforePost = datGFCIssuesBeforePost
    OnNewRecord = datGFCIssuesNewRecord
    Connection = dmProductGFCIssues.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductGFCIssues'
      'WHERE ProductID = :ProductID'
      ' AND ProductLineID = :ProductLineID')
    Left = 184
    Top = 367
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 347960
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object datFollowUps: TFDQuery
    OnNewRecord = datFollowUpsNewRecord
    Connection = dmProductGFCIssues.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ChangeLog_GFCIssues'
      'WHERE ProductID = :ProductID'
      ' AND ProductLineID = :ProductLineID'
      '')
    Left = 648
    Top = 575
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmProductGFCIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Initial'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      'FROM PCJobData JD'
      'WHERE JD.ID = :JobID')
    Left = 664
    Top = 71
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 347960
      end>
  end
  object qryProductLine: TFDQuery
    Connection = dmProductGFCIssues.conMPCS
    SQL.Strings = (
      'SELECT * FROM ProductLine')
    Left = 696
    Top = 319
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 696
    Top = 359
  end
  object MainMenu1: TMainMenu
    Left = 352
    Top = 391
    object Modules1: TMenuItem
      Caption = 'Modules'
      object IssueTypes1: TMenuItem
        Caption = 'Issue Types'
        OnClick = IssueTypes1Click
      end
      object IssueCategories1: TMenuItem
        Caption = 'Issue Categories'
        OnClick = IssueCategories1Click
      end
    end
  end
  object qrySalesOperations: TFDQuery
    Connection = dmProductMeasureIssues.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(AllowOperations,0) AS AllowOperations'
      #9',ISNULL(AllowSales,0) AS AllowSales'
      'FROM gasBinder.dbo.Users'
      'WHERE UserID = :UserID')
    Left = 80
    Top = 327
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
