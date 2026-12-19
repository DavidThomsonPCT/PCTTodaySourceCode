inherited frmErrorsList: TfrmErrorsList
  Left = 247
  Top = 112
  Caption = 'Company Errors for Job #'
  ClientHeight = 782
  ClientWidth = 1262
  ExplicitWidth = 1280
  ExplicitHeight = 822
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 763
    Width = 1262
    ExplicitTop = 763
    ExplicitWidth = 1262
  end
  object tbButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1262
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 44
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmJobDataEntry.ButtonImageList
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 8
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTCollapseAll1: TPCTCollapseAll
      Left = 52
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'PCTCollapseAll1'
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object PCTExpandAll1: TPCTExpandAll
      Left = 96
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'PCTExpandAll1'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object ToolButton1: TToolButton
      Left = 140
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 19
      Style = tbsSeparator
    end
  end
  object gbJobInfo: TcxGroupBox [2]
    Left = 0
    Top = 39
    Align = alTop
    Caption = '[ Job Information ]'
    ParentBackground = False
    ParentColor = False
    Style.Color = clBtnFace
    TabOrder = 2
    Height = 72
    Width = 1262
    object lblContractor: TcxLabel
      Left = 34
      Top = 18
      Caption = 'Contractor'
    end
    object lblSalesRep: TcxLabel
      Left = 52
      Top = 41
      Caption = 'Owner'
    end
    object edContractor: TcxTextEdit
      Left = 97
      Top = 17
      TabStop = False
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Text = 'edContractor'
      Width = 217
    end
    object edOwner: TcxTextEdit
      Left = 97
      Top = 39
      TabStop = False
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 3
      Text = 'edOwner'
      Width = 217
    end
  end
  object gbErrorInfo: TcxGroupBox [3]
    Left = 0
    Top = 111
    Align = alClient
    Caption = '[ Error Information ]'
    ParentBackground = False
    ParentColor = False
    Style.Color = clBtnFace
    TabOrder = 3
    Height = 652
    Width = 1262
    object cxGrid1: TcxGrid
      Left = 2
      Top = 18
      Width = 1258
      Height = 632
      Align = alClient
      TabOrder = 0
      object gvWOErrors: TcxGridDBTableView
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
        OnCanFocusRecord = gvWOErrorsCanFocusRecord
        OnEditing = gvWOErrorsEditing
        OnEditKeyDown = gvWOErrorsEditKeyDown
        DataController.DataModeController.SmartRefresh = True
        DataController.DataSource = dmJobDataEntry.dsErrorJobList
        DataController.KeyFieldNames = 'ErrorID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = '$,0;(-$,0)'
            Kind = skSum
            Column = gvWOErrorsErrorCost
          end
          item
            Format = ',0'
            Kind = skCount
            Column = gvWOErrorsjobnum
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;(-$,0)'
            Kind = skSum
            Column = gvWOErrorsErrorCost
          end
          item
            Format = ',0'
            Kind = skCount
            Column = gvWOErrorsID
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.Grouping = dtgByDate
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
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        OnCustomDrawColumnHeader = gvWOErrorsCustomDrawColumnHeader
        object gvWOErrorsID: TcxGridDBColumn
          Caption = 'Error #'
          DataBinding.FieldName = 'ErrorID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvWOErrorsjobnum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'jobnum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvWOErrorsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 45
        end
        object gvWOErrorswonum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'wonum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvWOErrorsContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvWOErrorsOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvWOErrorsSales_Initial: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 54
        end
        object gvWOErrorsJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 128
        end
        object gvWOErrorsJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 102
        end
        object gvWOErrorsMainDept: TcxGridDBColumn
          Caption = 'Main Department'
          DataBinding.FieldName = 'MainDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvWOErrorsSubDept: TcxGridDBColumn
          Caption = 'Sub-Dept'
          DataBinding.FieldName = 'SubDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvWOErrorsMainItem: TcxGridDBColumn
          Caption = 'Main Item'
          DataBinding.FieldName = 'MainItem'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvWOErrorsSpecificItem: TcxGridDBColumn
          Caption = 'Specific Item'
          DataBinding.FieldName = 'SpecificItem'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvWOErrorsMainError: TcxGridDBColumn
          Caption = 'Main Error'
          DataBinding.FieldName = 'MainError'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvWOErrorsSpecificError: TcxGridDBColumn
          Caption = 'Specific Error'
          DataBinding.FieldName = 'SpecificError'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvWOErrorsCommonCause: TcxGridDBColumn
          Caption = 'Common Cause'
          DataBinding.FieldName = 'CauseOfError'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvWOErrorsRoomNum: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'RoomNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object gvWOErrorsCabinetNum: TcxGridDBColumn
          Caption = 'Cabinet #'
          DataBinding.FieldName = 'CabinetNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object gvWOErrorsErrorCost: TcxGridDBColumn
          Caption = 'Error Cost'
          DataBinding.FieldName = 'ErrorCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;(-$,0)'
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvWOErrorsLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvWOErrorsErrorComments: TcxGridDBColumn
          Caption = 'Error Comments'
          DataBinding.FieldName = 'ErrorComments'
          PropertiesClassName = 'TcxMemoProperties'
          Properties.MaxLength = 500
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 193
        end
        object gvWOErrorsDeptComments: TcxGridDBColumn
          Caption = 'Dept Comments'
          DataBinding.FieldName = 'DeptComments'
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object gvWOErrorsRptdByDept: TcxGridDBColumn
          Caption = 'Reported By Dept'
          DataBinding.FieldName = 'RptdByDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvWOErrorsRptdBySubDept: TcxGridDBColumn
          Caption = 'Reported By Sub-Dept'
          DataBinding.FieldName = 'RptdBySubDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
        object gvWOErrorsErrorDocLink: TcxGridDBColumn
          Caption = 'Error Related Documents'
          DataBinding.FieldName = 'ErrorDocLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          Visible = False
          OnGetDisplayText = gvWOErrorsErrorDocLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvWOErrorsWorkorderDocLink: TcxGridDBColumn
          Caption = 'Workorder Related Documents'
          DataBinding.FieldName = 'WorkorderDocLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          Visible = False
          OnGetDisplayText = gvWOErrorsErrorDocLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvWOErrorsGreenFolderDocLink: TcxGridDBColumn
          Caption = 'Green Folder Related Documents'
          DataBinding.FieldName = 'GreenFolderDocLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          Visible = False
          OnGetDisplayText = gvWOErrorsErrorDocLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvWOErrorsJobsDocLink: TcxGridDBColumn
          Caption = 'Job Related Documents'
          DataBinding.FieldName = 'JobsDocLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvWOErrorsErrorEntryCompleteDate: TcxGridDBColumn
          Caption = 'Error Entry Complete Date'
          DataBinding.FieldName = 'ErrorEntryCompleteDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvWOErrorsReviewCompleteDate: TcxGridDBColumn
          Caption = 'Review Complete Date'
          DataBinding.FieldName = 'ReviewCompleteDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvWOErrorsLoginBy: TcxGridDBColumn
          Caption = 'Login By'
          DataBinding.FieldName = 'LoginBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvWOErrorsLastChangeDate: TcxGridDBColumn
          Caption = 'Last Change Date'
          DataBinding.FieldName = 'LastChangeDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvWOErrorsLastChangeBy: TcxGridDBColumn
          Caption = 'Last Change By'
          DataBinding.FieldName = 'LastChangeBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvWOErrorsQuantity: TcxGridDBColumn
          DataBinding.FieldName = 'Quantity'
          Visible = False
        end
        object gvWOErrorsUnitOfMeasure: TcxGridDBColumn
          DataBinding.FieldName = 'UnitOfMeasure'
          Visible = False
        end
        object gvWOErrorsActionTaken: TcxGridDBColumn
          DataBinding.FieldName = 'ActionTaken'
          Visible = False
        end
        object gvWOErrorspcJobDataID: TcxGridDBColumn
          DataBinding.FieldName = 'pcJobDataID'
          Visible = False
        end
        object gvWOErrorswologgedin: TcxGridDBColumn
          DataBinding.FieldName = 'wologgedin'
          Visible = False
        end
        object gvWOErrorsRootCauseComments: TcxGridDBColumn
          DataBinding.FieldName = 'RootCauseComments'
          Visible = False
        end
        object gvWOErrorsErrorEntryCompletedBy: TcxGridDBColumn
          DataBinding.FieldName = 'ErrorEntryCompletedBy'
          Visible = False
        end
        object gvWOErrorsSubDeptCompleteDate: TcxGridDBColumn
          DataBinding.FieldName = 'SubDeptCompleteDate'
          Visible = False
        end
        object gvWOErrorsReviewCompletedBy: TcxGridDBColumn
          DataBinding.FieldName = 'ReviewCompletedBy'
          Visible = False
        end
        object gvWOErrorsErrorCompleteDate: TcxGridDBColumn
          DataBinding.FieldName = 'ErrorCompleteDate'
          Visible = False
        end
        object gvWOErrorsErrorCompletedBy: TcxGridDBColumn
          DataBinding.FieldName = 'ErrorCompletedBy'
          Visible = False
        end
        object gvWOErrorsErrorCompleted: TcxGridDBColumn
          DataBinding.FieldName = 'ErrorCompleted'
          Visible = False
        end
        object gvWOErrorsTheStoryComments: TcxGridDBColumn
          DataBinding.FieldName = 'TheStoryComments'
          Visible = False
        end
        object gvWOErrorsSolutionsAcceptedBy: TcxGridDBColumn
          DataBinding.FieldName = 'SolutionsAcceptedBy'
          Visible = False
        end
        object gvWOErrorsSolutionsAcceptedDate: TcxGridDBColumn
          DataBinding.FieldName = 'SolutionsAcceptedDate'
          Visible = False
        end
        object gvWOErrorsDateErrorOccurred: TcxGridDBColumn
          DataBinding.FieldName = 'DateErrorOccurred'
          Visible = False
        end
        object gvWOErrorsPolicyChangeID: TcxGridDBColumn
          DataBinding.FieldName = 'PolicyChangeID'
          Visible = False
        end
        object gvWOErrorsIndividualSuggestion: TcxGridDBColumn
          DataBinding.FieldName = 'IndividualSuggestion'
          Visible = False
        end
        object gvWOErrorsTeamSuggestion: TcxGridDBColumn
          DataBinding.FieldName = 'TeamSuggestion'
          Visible = False
        end
        object gvWOErrorsIndividualInformDate: TcxGridDBColumn
          DataBinding.FieldName = 'IndividualInformDate'
          Visible = False
        end
        object gvWOErrorsTeamInformDate: TcxGridDBColumn
          DataBinding.FieldName = 'TeamInformDate'
          Visible = False
        end
        object gvWOErrorsAwarenessCompleteby: TcxGridDBColumn
          DataBinding.FieldName = 'AwarenessCompleteby'
          Visible = False
        end
        object gvWOErrorsAwarnessCompleteDate: TcxGridDBColumn
          DataBinding.FieldName = 'AwarnessCompleteDate'
          Visible = False
        end
        object gvWOErrorsDeleteDate: TcxGridDBColumn
          DataBinding.FieldName = 'DeleteDate'
          Visible = False
        end
        object gvWOErrorsDeletedBy: TcxGridDBColumn
          DataBinding.FieldName = 'DeletedBy'
          Visible = False
        end
        object gvWOErrorsDeleteComments: TcxGridDBColumn
          DataBinding.FieldName = 'DeleteComments'
          Visible = False
        end
        object gvWOErrorswoRegion: TcxGridDBColumn
          DataBinding.FieldName = 'woRegion'
          Visible = False
        end
        object gvWOErrorsShopIncomplete: TcxGridDBColumn
          DataBinding.FieldName = 'ShopIncomplete'
          Visible = False
        end
        object gvWOErrorsShippedIncomplete: TcxGridDBColumn
          DataBinding.FieldName = 'ShippedIncomplete'
          Visible = False
        end
        object gvWOErrorsCloseDate: TcxGridDBColumn
          DataBinding.FieldName = 'CloseDate'
          Visible = False
        end
        object gvWOErrorsCloseBy: TcxGridDBColumn
          DataBinding.FieldName = 'CloseBy'
          Visible = False
        end
        object gvWOErrorsCloseComments: TcxGridDBColumn
          DataBinding.FieldName = 'CloseComments'
          Visible = False
        end
        object gvWOErrorsVendorName: TcxGridDBColumn
          DataBinding.FieldName = 'VendorName'
          Visible = False
        end
        object gvWOErrorsVendorCommonCause: TcxGridDBColumn
          DataBinding.FieldName = 'VendorCommonCause'
          Visible = False
        end
        object gvWOErrorsIdentByEmployee: TcxGridDBColumn
          DataBinding.FieldName = 'IdentByEmployee'
          Visible = False
        end
        object gvWOErrorsIDByEmployeePosition: TcxGridDBColumn
          DataBinding.FieldName = 'IDByEmployeePosition'
          Visible = False
        end
        object gvWOErrorsEmployeeID: TcxGridDBColumn
          DataBinding.FieldName = 'EmployeeID'
          Visible = False
        end
        object gvWOErrorsEmployeePositionID: TcxGridDBColumn
          DataBinding.FieldName = 'EmployeePositionID'
          Visible = False
        end
        object gvWOErrorsDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          Visible = False
        end
        object gvWOErrorsTaskName: TcxGridDBColumn
          DataBinding.FieldName = 'TaskName'
          Visible = False
        end
        object gvWOErrorsFinalized_Sales: TcxGridDBColumn
          DataBinding.FieldName = 'Finalized_Sales'
          Visible = False
        end
        object gvWOErrorsFinalized_Sales_Amount: TcxGridDBColumn
          DataBinding.FieldName = 'Finalized_Sales_Amount'
          Visible = False
        end
        object gvWOErrorsShipped: TcxGridDBColumn
          DataBinding.FieldName = 'Shipped'
          Visible = False
        end
        object gvWOErrorsMfg_Start: TcxGridDBColumn
          DataBinding.FieldName = 'Mfg_Start'
          Visible = False
        end
      end
      object Level1: TcxGridLevel
        GridView = gvWOErrors
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Workorder Error Data Entry'
    Version = 0
    Left = 266
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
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
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object popGrdWoErrorsPopUp: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 574
    Top = 6
  end
end
