inherited frmProductReworks: TfrmProductReworks
  Left = 2104
  Top = 53
  Caption = 'Product Process Improvement'
  ClientHeight = 820
  ClientWidth = 1816
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1834
  ExplicitHeight = 881
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 801
    Width = 1816
    ExplicitTop = 801
    ExplicitWidth = 1816
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1816
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 352
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductReworks.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReworks
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReworks
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReworks
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReworks
      end
      object ToolButton4: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object ToolButton5: TToolButton
        Left = 297
        Top = 0
        Caption = 'ToolButton5'
        ImageIndex = 11
        OnClick = ToolButton5Click
      end
    end
    object gbJobSearch: TGroupBox
      Left = 364
      Top = 2
      Width = 200
      Height = 39
      Caption = 'Job Search / Add '
      TabOrder = 1
      object edtJobSearch: TEdit
        Left = 6
        Top = 13
        Width = 187
        Height = 21
        Hint = 'Enter Job# or part of the Job Name'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        TextHint = 'Enter Job # or Job Name'
        OnKeyDown = edtJobSearchKeyDown
      end
    end
  end
  object grdReworks: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1816
    Height = 760
    Align = alClient
    TabOrder = 2
    object tvReworks: TcxGridDBTableView
      OnDblClick = tvReworksDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvReworksEditing
      DataController.DataSource = dsReworks
      DataController.KeyFieldNames = 'ReworkID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReworksReworkID
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReworksAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReworksTotalError
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReworksReworkID
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReworksAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReworksTotalError
        end>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductReworks.styOddRow
      OnCustomDrawColumnHeader = tvReworksCustomDrawColumnHeader
      object tvReworksReworkID: TcxGridDBColumn
        Caption = 'Process Improve#'
        DataBinding.FieldName = 'ReworkID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksReworkDescription: TcxGridDBColumn
        Caption = 'Process Improvement Description'
        DataBinding.FieldName = 'ReworkDescription'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.Alignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvReworksReworkLoginBy: TcxGridDBColumn
        Caption = 'Process Improve. Login By'
        DataBinding.FieldName = 'ReworkLoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksReworkLoginDate: TcxGridDBColumn
        Caption = 'Process Improve. Login Date'
        DataBinding.FieldName = 'ReworkLoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReworksMainDepartment: TcxGridDBColumn
        Caption = 'Main Dept.'
        DataBinding.FieldName = 'MainDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReworksSubDepartment: TcxGridDBColumn
        Caption = 'Sub Dept.'
        DataBinding.FieldName = 'SubDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReworksStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReworksDaysInStage: TcxGridDBColumn
        Caption = 'Days In Stage'
        DataBinding.FieldName = 'DaysInStage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksFailureIdentifiedBy: TcxGridDBColumn
        Caption = 'Failure Identified By'
        DataBinding.FieldName = 'FailureIdentifiedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksFailureIdentifiedDate: TcxGridDBColumn
        Caption = 'Failure Identified Date'
        DataBinding.FieldName = 'FailureIdentifiedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReworksFailureIdentified: TcxGridDBColumn
        Caption = 'Failure Identified'
        DataBinding.FieldName = 'FailureIdentified'
        PropertiesClassName = 'TcxBlobEditProperties'
        Properties.BlobEditKind = bekMemo
        Properties.BlobPaintStyle = bpsText
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReworksFailureAddressedBy: TcxGridDBColumn
        Caption = 'Failure Addressed By'
        DataBinding.FieldName = 'FailureAddressedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksFailureAddressedDate: TcxGridDBColumn
        Caption = 'Failure Addressed Date'
        DataBinding.FieldName = 'FailureAddressedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReworksFailureAddressed: TcxGridDBColumn
        Caption = 'Failure Addressed'
        DataBinding.FieldName = 'FailureAddressed'
        PropertiesClassName = 'TcxBlobEditProperties'
        Properties.BlobEditKind = bekMemo
        Properties.BlobPaintStyle = bpsText
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReworksJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvReworksPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReworksProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvReworksProductLineStylesGetContentStyle
        Width = 90
      end
      object tvReworksContractor: TcxGridDBColumn
        Caption = 'Builder'
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvReworksJobName: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 158
      end
      object tvReworksID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReworksWOType: TcxGridDBColumn
        Caption = 'WO Type'
        DataBinding.FieldName = 'WOType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReworksWOStageDate: TcxGridDBColumn
        Caption = 'WO Stage Date'
        DataBinding.FieldName = 'WOStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReworksWOStage: TcxGridDBColumn
        Caption = 'WO Stage'
        DataBinding.FieldName = 'WOStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReworksWODaysInStage: TcxGridDBColumn
        Caption = 'WO Days in Stage'
        DataBinding.FieldName = 'WODaysInStage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 228
      end
      object tvReworksBillable: TcxGridDBColumn
        DataBinding.FieldName = 'Billable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReworksAmount: TcxGridDBColumn
        Caption = 'WO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReworksTotalError: TcxGridDBColumn
        Caption = 'Error Total'
        DataBinding.FieldName = 'TotalError'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReworksLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReworksLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReworksTypeID: TcxGridDBColumn
        Caption = 'Type ID'
        DataBinding.FieldName = 'TypeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksAssignedToID: TcxGridDBColumn
        Caption = 'Assigned To ID'
        DataBinding.FieldName = 'AssignedToID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksAssignedTo: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'AssignedTo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReworksComments: TcxGridDBColumn
        Caption = 'WO Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 285
      end
      object tvReworksProductDescription: TcxGridDBColumn
        Caption = 'Product Job Description'
        DataBinding.FieldName = 'ProductDescription'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 338
      end
      object tvReworksProcessedDate: TcxGridDBColumn
        Caption = 'Processed Date'
        DataBinding.FieldName = 'ProcessedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReworksProcessedBy: TcxGridDBColumn
        Caption = 'Processed By'
        DataBinding.FieldName = 'ProcessedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksReadyToScheduleDate: TcxGridDBColumn
        Caption = 'Ready To Schedule Date'
        DataBinding.FieldName = 'ReadyToScheduleDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReworksReadyToScheduleBy: TcxGridDBColumn
        Caption = 'Ready To Schedule By'
        DataBinding.FieldName = 'ReadyToScheduleBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksStartDate: TcxGridDBColumn
        Caption = 'Start Date'
        DataBinding.FieldName = 'StartDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReworksStartBy: TcxGridDBColumn
        Caption = 'Start By'
        DataBinding.FieldName = 'StartBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReworksCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReworksCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvReworksWOPOCount: TcxGridDBColumn
        Caption = '# of PO'#39's'
        DataBinding.FieldName = 'WOPOCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksNextFollowUpDate: TcxGridDBColumn
        Caption = 'Next Follow Up Date'
        DataBinding.FieldName = 'FollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvReworksFollowUpNotes: TcxGridDBColumn
        Caption = 'Follow Up Notes'
        DataBinding.FieldName = 'FollowUpNotes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReworksReworkCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'ReworkCancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReworksReworkCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'ReworkCancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvReworks: TcxGridLevel
      GridView = tvReworks
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 697
    Top = 0
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 733
    Top = 0
  end
  inherited tmrCheckUpdate: TTimer
    Left = 662
    Top = 0
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 768
    Top = 0
  end
  object dsReworks: TDataSource
    DataSet = qryReworks
    Left = 96
    Top = 320
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 840
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 804
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReworks
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Product Rework')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45706.510025694440000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryReworks: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' RW.ID AS ReworkID'
      #9',RW.JobID'
      #9',RW.WOID'
      #9',RW.ProductLineID'
      #9',RW.Description AS ReworkDescription'
      #9',RW.LoginBy AS ReworkLoginBy'
      #9',RW.LoginDate AS ReworkLoginDate'
      #9',RW.MainDepartmentID'
      #9',RW.SubDepartmentID'
      #9',RW.MainErrorID'
      #9',RW.Stage'
      #9',CASE '
      
        #9#9'WHEN LEFT(RW.Stage,1) = 1 THEN  DATEDIFF(dd, RW.LoginDate, ISN' +
        'ULL(RW.MainDeptDate,GETDATE()))'
      
        #9#9'WHEN LEFT(RW.Stage,1) = 2 THEN  DATEDIFF(dd, RW.MainDeptDate, ' +
        'ISNULL(RW.SubDeptDate,GETDATE()))'
      
        #9#9'WHEN LEFT(RW.Stage,1) = 3 THEN  DATEDIFF(dd, RW.SubDeptDate, I' +
        'SNULL(RW.FailureIdentifiedDate,GETDATE()))'
      
        #9#9'WHEN LEFT(RW.Stage,1) = 4 THEN  DATEDIFF(dd, RW.FailureIdentif' +
        'iedDate, ISNULL(RW.FailureAddressedDate,GETDATE()))'
      
        #9#9'WHEN LEFT(RW.Stage,1) = 5 THEN  DATEDIFF(dd, RW.FailureAddress' +
        'edDate, GETDATE()) '
      #9' END AS DaysInStage'
      #9',RW.FailureIdentifiedBy'
      #9',RW.FailureIdentifiedDate'
      #9',RW.FailureIdentified'
      #9',RW.FailureAddressedBy'
      #9',RW.FailureAddressedDate'
      #9',RW.FailureAddressed'
      #9',RW.CancelledBy AS ReworkCancelledBy'
      #9',RW.CancelledDate AS ReworkCancelledDate'
      '    ,ISNULL(VendorMaterialCost,0)+'
      '     ISNULL(VendorLaborCost,0)+'
      '      ISNULL(OfficeAdminCost,0)+'
      '       ISNULL(DeliveryCost,0)+'
      '        ISNULL(OnSiteLaborCost,0) AS TotalError'
      ''
      #9',WO.ID'
      #9',WO.ProductID'
      #9',WO.TypeID'
      #9',WO.AssignedToID'
      #9',WO.Description'
      #9',WO.Comments'
      #9',WO.Billable'
      #9',WO.Amount'
      #9',WO.LoginBy'
      #9',WO.LoginDate'
      #9',WO.ProcessedBy'
      #9',WO.ProcessedDate'
      #9',WO.ReadyToScheduleBy'
      #9',WO.ReadyToScheduleDate'
      #9',WO.StartBy'
      #9',WO.StartDate'
      #9',WO.CompleteBy'
      #9',WO.CompleteDate'
      #9',WO.ClosedBy'
      #9',WO.ClosedDate'
      #9',WO.Stage AS WOStage'
      #9',WO.StageDate AS WOStageDate'
      #9',WO.MiscChargeSent'
      #9',WO.PaidDate'
      #9',WO.OrderedDate'
      #9',WO.CancelledBy'
      #9',WO.CancelledDate'
      #9',WO.CancelledReasonID'
      #9',WO.CancelledReason'
      #9',WO.CostsCompleteBy'
      #9',WO.CostsCompleteDate'
      #9',WO.InvoiceNumber'
      #9',WO.BuilderPO'
      ''
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.ContractorID'
      ''
      #9',P.ProductDescription'
      #9',P.ProductID'
      #9',P.Stage AS ProductStage'
      #9',P.StageDate AS ProductStageDate'
      ''
      #9',PO.LaborCost'
      #9',PO.LaborCount'
      #9',PO.MaterialCost'
      #9',PO.MaterialCount'
      #9',PO.TotalPOCost'
      #9',PL.ProductLine'
      #9',PAA.Description AS AssignedTo'
      #9',PAT.Description AS WOType'
      #9',C.Name AS Contractor'
      #9',WPO.WOPOCount'
      #9',CASE '
      
        #9#9'WHEN LEFT(WO.Stage,1) = 1 THEN  DATEDIFF(dd, WO.LoginDate, ISN' +
        'ULL(WO.ProcessedDate,GETDATE()))'
      
        #9#9'WHEN LEFT(WO.Stage,1) = 2 THEN  DATEDIFF(dd, WO.ProcessedDate,' +
        ' ISNULL(WO.ReadyToScheduleDate,GETDATE()))'
      
        #9#9'WHEN LEFT(WO.Stage,1) = 3 THEN  DATEDIFF(dd, WO.ReadyToSchedul' +
        'eDate, ISNULL(WO.StartDate,GETDATE()))'
      
        #9#9'WHEN LEFT(WO.Stage,1) = 4 THEN  DATEDIFF(dd, WO.StartDate, ISN' +
        'ULL(WO.CompleteDate,GETDATE()))'
      
        #9#9'WHEN LEFT(WO.Stage,1) = 5 THEN  DATEDIFF(dd, WO.CompleteDate, ' +
        'ISNULL(WO.ClosedDate,GETDATE()))'
      
        #9#9'WHEN LEFT(WO.Stage,1) = 6 THEN  DATEDIFF(dd, WO.ClosedDate, GE' +
        'TDATE()) '
      #9' END AS WODaysInStage'
      #9',NF.FollowUpDate'
      #9',NF.FollowUpNotes'
      #9',ED.MainDepartment'
      #9',SD.SubDepartment'
      'FROM ProductReWorks RW'
      
        #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = RW.WOID AND WO.' +
        'ProductLineID = RW.ProductLineID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'J.ID AS ProductID'
      #9#9#9',J.JobID'
      #9#9#9',J.Description As ProductDescription'
      #9#9#9',S.ApplianceStage AS Stage'
      #9#9#9',S.ApplianceStageDate AS StageDate'
      #9#9#9',2 AS ProductLineID'
      #9#9'FROM Appliance_Jobs J'
      #9#9#9'INNER JOIN vApplianceStage S ON S.ID = J.ID'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'J.ID AS ProductID'
      #9#9#9',J.JobID'
      #9#9#9',J.Description As ProductDescription'
      #9#9#9',S.CounterTopStage AS Stage'
      #9#9#9',S.CounterTopStageDate AS StageDate'
      #9#9#9',3 AS ProductLineID'
      #9#9'FROM CounterTop_Jobs J'
      #9#9#9'INNER JOIN vCounterTopStage S ON S.ID = J.ID'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'J.ID AS ProductID'
      #9#9#9',J.JobID'
      #9#9#9',J.Description As ProductDescription'
      #9#9#9',S.TileStage AS Stage'
      #9#9#9',S.TileStageDate AS StageDate'
      #9#9#9',5 AS ProductLineID'
      #9#9'FROM Tile_Jobs J'
      #9#9#9'INNER JOIN vTileStage S ON S.ID = J.ID'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'J.ID AS ProductID'
      #9#9#9',J.JobID'
      #9#9#9',J.Description As ProductDescription'
      #9#9#9',S.WoodStage AS Stage'
      #9#9#9',S.WoodStageDate AS StageDate'
      #9#9#9',6 AS ProductLineID'
      #9#9'FROM Wood_Jobs J'
      #9#9#9'INNER JOIN vWoodStage S ON S.ID = J.ID'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'J.ID AS ProductID'
      #9#9#9',J.JobID'
      #9#9#9',J.Description As ProductDescription'
      #9#9#9',S.CarpetStage AS Stage'
      #9#9#9',S.CarpetStageDate AS StageDate'
      #9#9#9',7 AS ProductLineID'
      #9#9'FROM Carpet_Jobs J'
      #9#9#9'INNER JOIN vCarpetStage S ON S.ID = J.ID'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'J.ID AS ProductID'
      #9#9#9',J.JobID'
      #9#9#9',J.Description As ProductDescription'
      #9#9#9',S.WindowStage AS Stage'
      #9#9#9',S.WindowStageDate AS StageDate'
      #9#9#9',8 AS ProductLineID'
      #9#9'FROM Window_Jobs J'
      
        #9#9#9'INNER JOIN vWindowStage S ON S.ID = J.ID) P ON P.JobID = WO.J' +
        'obID AND P.ProductID = WO.ProductID AND P.ProductLineID =  WO.Pr' +
        'oductLineID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT JobID, ProductLineID'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END) AS ' +
        'LaborCount'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS ' +
        'MaterialCount'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount ELSE 0 END' +
        ') AS LaborCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END' +
        ') AS MaterialCost'
      #9#9#9',SUM(Amount) AS TotalPOCost'
      #9#9'FROM _MTO_PurchaseOrders'
      
        #9#9'GROUP BY JobID, ProductLineID) PO ON PO.JobID = WO.JobID AND P' +
        'O.ProductLineID = WO.ProductLineID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Job_Name, ContractorID FRO' +
        'M PCJobData) JD ON JD.ID = RW.JobID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = RW.ProductLineID'
      
        #9'LEFT OUTER JOIN ProductWOAssignedTo PAA ON PAA.ID = WO.Assigned' +
        'ToID'
      #9'LEFT OUTER JOIN ProductWOType PAT ON PAT.ID = WO.TypeID'
      
        #9'LEFT OUTER JOIN (SELECT WOID, COUNT(*) WOPOCount FROM _MTO_Purc' +
        'haseOrders GROUP BY WOID) WPO ON WPO.WOID = WO.ID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9#9',JobID'
      #9#9#9',ProductLineID'
      #9#9#9',FollowUpDate'
      #9#9#9',FollowUpNotes'
      #9#9'FROM dbo.Operations_FollowUp AS CL1'
      #9#9'WHERE (ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM dbo.Operations_FollowUp AS CL2'
      #9#9#9#9#9'WHERE (CL1.JobID = CL2.JobID)'
      #9#9#9#9#9#9'AND (CL1.ProductLineID = CL2.ProductLineID)'
      #9#9#9#9#9'GROUP BY JobID, ProductLineID))'
      
        #9#9') AS NF ON JD.ID = NF.JobID AND NF.ProductLineID = WO.ProductL' +
        'ineID'
      
        #9'LEFT OUTER JOIN ProductPIMainDepartments ED ON ED.ID = RW.MainD' +
        'epartmentID'
      
        #9'LEFT OUTER JOIN ProductPISubDepartments SD ON SD.ID = RW.SubDep' +
        'artmentID')
    Left = 96
    Top = 264
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 408
    Top = 200
  end
  object MainMenu1: TMainMenu
    Left = 200
    Top = 216
    object Modules1: TMenuItem
      Caption = 'Modules'
      object PDSMainErrors1: TMenuItem
        Caption = 'PDS Main Errors'
        OnClick = PDSMainErrors1Click
      end
    end
    object Reports1: TMenuItem
      Caption = 'Reports'
      object ProductProcessImprovementReport1: TMenuItem
        Caption = 'Product Process Improvement Report'
        OnClick = ProductProcessImprovementReport1Click
      end
    end
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 200
    Top = 160
  end
end
