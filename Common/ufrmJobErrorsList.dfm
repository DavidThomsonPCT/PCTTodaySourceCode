inherited frmJobErrorsList: TfrmJobErrorsList
  Left = 2088
  Top = 127
  Caption = 'Company Errors for Job #'
  ClientHeight = 775
  ClientWidth = 1517
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1535
  ExplicitHeight = 816
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 756
    Width = 1517
    ExplicitTop = 756
    ExplicitWidth = 1517
  end
  object tbButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1517
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 44
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmErrors.imgLstButtonGlyphs
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object btnNewError: TToolButton
      Left = 0
      Top = 0
      Hint = 'Enter a new error'
      Caption = 'New'
      ImageIndex = 16
      ParentShowHint = False
      ShowHint = True
      OnClick = btnNewErrorClick
    end
    object btnEditError: TToolButton
      Left = 44
      Top = 0
      Hint = 'Edit selected error...'
      Caption = 'btnEditError'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnEditErrorClick
    end
    object Separator1: TToolButton
      Left = 88
      Top = 0
      Width = 10
      ImageIndex = 2
      Style = tbsSeparator
    end
    object btnPrint: TToolButton
      Left = 98
      Top = 0
      Hint = 'Print the page'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPrintClick
    end
    object Separator2: TToolButton
      Left = 142
      Top = 0
      Width = 10
      ImageIndex = 4
      Style = tbsSeparator
    end
    object btnCollapseAll: TPCTCollapseAll
      Left = 152
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'Collapse All'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = grdErrors
    end
    object btnExpandAll: TPCTExpandAll
      Left = 196
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'Expand All'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = grdErrors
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
    Width = 1517
    object Label1: TLabel
      Left = 565
      Top = 18
      Width = 29
      Height = 13
      Alignment = taRightJustify
      Caption = 'WO #'
    end
    object lblWonum: TcxLabel
      Left = 8
      Top = 42
      AutoSize = False
      Caption = 'Job Location'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      Height = 17
      Width = 84
      AnchorX = 92
    end
    object lblJobnum: TcxLabel
      Left = 60
      Top = 16
      AutoSize = False
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      Height = 17
      Width = 32
      AnchorX = 92
    end
    object lblContractor: TcxLabel
      Left = 234
      Top = 16
      Caption = 'Contractor'
      TabOrder = 2
    end
    object lblSalesRep: TcxLabel
      Left = 239
      Top = 42
      Caption = 'Sales Rep'
      TabOrder = 3
    end
    object edWoNum: TcxDBTextEdit
      Left = 98
      Top = 41
      TabStop = False
      AutoSize = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 4
      Height = 21
      Width = 121
    end
    object edJobNum: TcxDBTextEdit
      Left = 98
      Top = 14
      TabStop = False
      AutoSize = False
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 5
      Height = 21
      Width = 121
    end
    object edContractor: TcxDBTextEdit
      Left = 295
      Top = 15
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 6
      Width = 217
    end
    object edSalesRep: TcxDBTextEdit
      Left = 295
      Top = 41
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 7
      Width = 217
    end
    object edtWONum: TcxTextEdit
      Left = 600
      Top = 15
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Text = 'edtWONum'
      Width = 121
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
    Height = 645
    Width = 1517
    object grdErrors: TcxGrid
      Left = 2
      Top = 18
      Width = 1513
      Height = 625
      Align = alClient
      TabOrder = 0
      object tvErrors: TcxGridDBTableView
        OnDblClick = tvErrorsDblClick
        OnKeyUp = tvErrorsKeyUp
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
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvErrorsCanFocusRecord
        OnEditing = tvErrorsEditing
        OnEditKeyDown = tvErrorsEditKeyDown
        DataController.DataModeController.SmartRefresh = True
        DataController.DataSource = dmErrors.dsErrorJobList
        DataController.KeyFieldNames = 'ErrorID'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = '$,0;(-$,0)'
            Kind = skSum
            Position = spFooter
            Column = tvErrorsErrorCost
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvErrorsjobnum
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;(-$,0)'
            Kind = skSum
            Column = tvErrorsErrorCost
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvErrorsID
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.Grouping = dtgByDate
        Filtering.ColumnFilteredItemsList = True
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
        Styles.ContentOdd = dmErrors.styOddRow
        Styles.Selection = dmErrors.stySelected
        OnColumnHeaderClick = tvErrorsColumnHeaderClick
        OnCustomDrawColumnHeader = tvErrorsCustomDrawColumnHeader
        object tvErrorspcJobDataID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'pcJobDataID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvErrorsjobnum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'jobnum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvErrorsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 45
        end
        object tvErrorswonum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'wonum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 51
        end
        object tvErrorsID: TcxGridDBColumn
          Caption = 'Error #'
          DataBinding.FieldName = 'ErrorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvErrorsContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 183
        end
        object tvErrorsSales_Initial: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 54
        end
        object tvErrorsJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 128
        end
        object tvErrorswoRegion: TcxGridDBColumn
          Caption = 'WO Region'
          DataBinding.FieldName = 'woRegion'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvErrorsJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 102
        end
        object tvErrorsMfg_Start: TcxGridDBColumn
          Caption = 'Mfg Start'
          DataBinding.FieldName = 'Mfg_Start'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          Width = 75
        end
        object tvErrorsCommitted_Delivery_Date: TcxGridDBColumn
          Caption = 'Committed Delivery Date'
          DataBinding.FieldName = 'Committed_Delivery_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          Width = 75
        end
        object tvErrorsMainDept: TcxGridDBColumn
          Caption = 'Main Department'
          DataBinding.FieldName = 'MainDept'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvErrorsSubDept: TcxGridDBColumn
          Caption = 'Sub-Dept'
          DataBinding.FieldName = 'SubDept'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvErrorsMainItem: TcxGridDBColumn
          Caption = 'Main Item'
          DataBinding.FieldName = 'MainItem'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvErrorsSpecificItem: TcxGridDBColumn
          Caption = 'Specific Item'
          DataBinding.FieldName = 'SpecificItem'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvErrorsMainError: TcxGridDBColumn
          Caption = 'Main Error'
          DataBinding.FieldName = 'MainError'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvErrorsRoomNum: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'RoomNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvErrorsCabinetNum: TcxGridDBColumn
          Caption = 'Cabinet #'
          DataBinding.FieldName = 'CabinetNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvErrorsErrorCost: TcxGridDBColumn
          Caption = 'Error Cost'
          DataBinding.FieldName = 'ErrorCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;(-$,0)'
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvErrorsErrorComments: TcxGridDBColumn
          Caption = 'Error Comments'
          DataBinding.FieldName = 'ErrorComments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          Properties.MaxLength = 500
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvErrorsActionTaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTaken'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvErrorsDeptComments: TcxGridDBColumn
          Caption = 'Dept Comments'
          DataBinding.FieldName = 'DeptComments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvErrorsRptdByDept: TcxGridDBColumn
          Caption = 'Reported By Dept'
          DataBinding.FieldName = 'RptdByDept'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvErrorsRptdBySubDept: TcxGridDBColumn
          Caption = 'Reported By Sub-Dept'
          DataBinding.FieldName = 'RptdBySubDept'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
        object tvErrorsLoginDate: TcxGridDBColumn
          Caption = 'Date Reported'
          DataBinding.FieldName = 'LoginDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvErrorsErrorDocLink: TcxGridDBColumn
          Caption = 'Error Related Documents'
          DataBinding.FieldName = 'ErrorDocLink'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.OnStartClick = tvErrorsErrorDocLinkPropertiesStartClick
          Properties.Prefix = ''
          Visible = False
          OnGetDisplayText = tvErrorsErrorDocLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvErrorsWorkorderDocLink: TcxGridDBColumn
          Caption = 'Workorder Related Documents'
          DataBinding.FieldName = 'WorkorderDocLink'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          Visible = False
          OnGetDisplayText = tvErrorsErrorDocLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvErrorsGreenFolderDocLink: TcxGridDBColumn
          Caption = 'Green Folder Related Documents'
          DataBinding.FieldName = 'GreenFolderDocLink'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          Visible = False
          OnGetDisplayText = tvErrorsErrorDocLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvErrorsJobsDocLink: TcxGridDBColumn
          Caption = 'Job Related Documents'
          DataBinding.FieldName = 'JobsDocLink'
          DataBinding.IsNullValueType = True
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
        object tvErrorsErrorEntryCompleteDate: TcxGridDBColumn
          Caption = 'Error Entry Complete Date'
          DataBinding.FieldName = 'ErrorEntryCompleteDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsReviewCompleteDate: TcxGridDBColumn
          Caption = 'Review Complete Date'
          DataBinding.FieldName = 'ReviewCompleteDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvErrorsLoginBy: TcxGridDBColumn
          Caption = 'Login By'
          DataBinding.FieldName = 'LoginBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvErrorsLastChangeDate: TcxGridDBColumn
          Caption = 'Last Change Date'
          DataBinding.FieldName = 'LastChangeDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvErrorsLastChangeBy: TcxGridDBColumn
          Caption = 'Last Change By'
          DataBinding.FieldName = 'LastChangeBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvErrorsPunchList: TcxGridDBColumn
          Caption = 'Punch List'
          DataBinding.FieldName = 'PunchList'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvErrorsErrorStage: TcxGridDBColumn
          Caption = 'Error Stage'
          DataBinding.FieldName = 'ErrorStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvErrors: TcxGridLevel
        GridView = tvErrors
      end
    end
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 100
    Top = 290
  end
  inherited tmrCheckUpdate: TTimer
    Left = 100
    Top = 234
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Workorder Error Data Entry'
    Version = 0
    Left = 266
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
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
      ReportDocument.Caption = 'Workorder Error Data Entry'
      ReportDocument.CreationDate = 45610.613312245370000000
      ReportTitle.Text = 'Internal Errors List for Job #'
      ShrinkToPageWidth = True
      OptionsTransparent.Containers = False
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        7462427574746F6E730D0A536570617261746F72310D0A62746E5072696E740D
        0A536570617261746F72320D0A7063745365637572655374617475734261720D
        0A}
      AggregatedReportLinks = {}
    end
  end
  object popGrdWoErrorsPopUp: TcxGridPopupMenu
    Grid = grdErrors
    PopupMenus = <>
    Left = 102
    Top = 342
  end
  object qryJobInfo: TADODataSet
    Connection = dmErrors.dbErrors
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JD.ID'#13#10#9',JD.JobNum '#13#10#9',JD.Part'#13#10#9',C.Name AS Contractor' +
      #13#10#9',JD.Sales_Initial'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',CASE W' +
      'HEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CA' +
      'ST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10'FROM' +
      ' PCJobData JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.Contra' +
      'ctorID'#13#10'WHERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 504
    Top = 319
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 504
    Top = 383
  end
end
