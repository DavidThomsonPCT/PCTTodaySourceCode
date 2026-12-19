inherited frmNewEmployeeRequest: TfrmNewEmployeeRequest
  Left = 2104
  Top = 53
  Caption = 'New Employee Request'
  ClientHeight = 554
  ClientWidth = 1351
  Color = clBtnFace
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1369
  ExplicitHeight = 595
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 535
    Width = 1351
    ExplicitTop = 535
    ExplicitWidth = 1351
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1351
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 898
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clMenuBar
      GradientEndColor = clLime
      Images = dmNewEmployeeRequest.ButtonImageList
      ParentColor = False
      TabOrder = 0
      Transparent = False
      object btnCollapseAll: TPCTCollapseAll
        Left = 0
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequests
      end
      object btnExpandAll: TPCTExpandAll
        Left = 39
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequests
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 7
        Style = tbsSeparator
      end
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 86
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequests
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 125
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdRequests
      end
      object ToolButton1: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 172
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 211
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 250
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
  end
  object grdRequests: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1351
    Height = 494
    Align = alClient
    TabOrder = 2
    object tvRequests: TcxGridDBTableView
      OnDblClick = tvRequestsDblClick
      OnEditing = tvRequestsEditing
      DataController.DataSource = dsNewRequests
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'EmployeeID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmNewEmployeeRequest.styOddRow
      Styles.Header = dmNewEmployeeRequest.styBold
      OnCustomDrawColumnHeader = tvRequestsCustomDrawColumnHeader
      object tvRequestsEmployeeID: TcxGridDBColumn
        DataBinding.FieldName = 'EmployeeID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsManagerID: TcxGridDBColumn
        Caption = 'Manager ID'
        DataBinding.FieldName = 'ManagerID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvRequestsFirstName: TcxGridDBColumn
        Caption = 'First Name'
        DataBinding.FieldName = 'FirstName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRequestsLastName: TcxGridDBColumn
        Caption = 'Last Name'
        DataBinding.FieldName = 'LastName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRequestsFullName: TcxGridDBColumn
        Caption = 'Name'
        DataBinding.FieldName = 'FullName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRequestsJobTitle: TcxGridDBColumn
        Caption = 'Job Title'
        DataBinding.FieldName = 'JobTitle'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRequestsDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvRequestsOffice: TcxGridDBColumn
        DataBinding.FieldName = 'Office'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsTargetStartDate: TcxGridDBColumn
        Caption = 'Target Start Date'
        DataBinding.FieldName = 'TargetStartDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsDepartmentID: TcxGridDBColumn
        Caption = 'Department ID'
        DataBinding.FieldName = 'DepartmentID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsLocationID: TcxGridDBColumn
        Caption = 'Location ID'
        DataBinding.FieldName = 'LocationID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsSeating: TcxGridDBColumn
        DataBinding.FieldName = 'Seating'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvRequestsDeskPhone: TcxGridDBColumn
        Caption = 'Desk Phone'
        DataBinding.FieldName = 'DeskPhone'
        RepositoryItem = cxEditRepository1ImageComboBoxItem1
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsCellPhone: TcxGridDBColumn
        Caption = 'Cell Phone'
        DataBinding.FieldName = 'CellPhone'
        RepositoryItem = cxEditRepository1ImageComboBoxItem1
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsWebCamHeadSet: TcxGridDBColumn
        Caption = 'WebCam / HeadSet'
        DataBinding.FieldName = 'WebCamHeadSet'
        RepositoryItem = cxEditRepository1ImageComboBoxItem1
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsStandardDesktop: TcxGridDBColumn
        Caption = 'Standard Desktop'
        DataBinding.FieldName = 'StandardDesktop'
        RepositoryItem = cxEditRepository1ImageComboBoxItem1
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsLaptop: TcxGridDBColumn
        DataBinding.FieldName = 'Laptop'
        RepositoryItem = cxEditRepository1ImageComboBoxItem1
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsStandardApplication: TcxGridDBColumn
        Caption = 'Standard Apps'
        DataBinding.FieldName = 'StandardApplication'
        RepositoryItem = cxEditRepository1ImageComboBoxItem1
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsAdobePDFCreator: TcxGridDBColumn
        Caption = 'Adobe PDF Creator'
        DataBinding.FieldName = 'AdobePDFCreator'
        RepositoryItem = cxEditRepository1ImageComboBoxItem1
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsCabVision: TcxGridDBColumn
        Caption = 'Cabnetware / Cabinet Vision'
        DataBinding.FieldName = 'CabVision'
        RepositoryItem = cxEditRepository1ImageComboBoxItem1
        Visible = False
        HeaderAlignmentHorz = taCenter
        Styles.Header = dmNewEmployeeRequest.stySmallFontBold
        Width = 70
      end
      object tvRequestsAcceliCAD: TcxGridDBColumn
        Caption = 'Acceli CAD'
        DataBinding.FieldName = 'AcceliCAD'
        RepositoryItem = cxEditRepository1ImageComboBoxItem1
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsDropBox: TcxGridDBColumn
        DataBinding.FieldName = 'DropBox'
        RepositoryItem = cxEditRepository1ImageComboBoxItem1
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestspctTodayMimicID: TcxGridDBColumn
        Caption = 'pctToday Mimic ID'
        DataBinding.FieldName = 'pctTodayMimicID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsFolderMimicID: TcxGridDBColumn
        Caption = 'Folder Mimic ID'
        DataBinding.FieldName = 'FolderMimicID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsSoftwareNotes: TcxGridDBColumn
        Caption = 'Software Notes'
        DataBinding.FieldName = 'SoftwareNotes'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvRequestsNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvRequestsManager: TcxGridDBColumn
        DataBinding.FieldName = 'Manager'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvRequestsMimicPctToday: TcxGridDBColumn
        Caption = 'pctToday setup Like'
        DataBinding.FieldName = 'MimicPctToday'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvRequestsMimicFolderAccess: TcxGridDBColumn
        Caption = 'Folder Access setup Like'
        DataBinding.FieldName = 'MimicFolderAccess'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvRequestsCreatedDate: TcxGridDBColumn
        Caption = 'Emp. Created Date'
        DataBinding.FieldName = 'CreatedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsCreatedBy: TcxGridDBColumn
        Caption = 'Emp. Created By'
        DataBinding.FieldName = 'CreatedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRequestsSubmittedtoManagerDate: TcxGridDBColumn
        Caption = 'Subm. to Mgr. Date'
        DataBinding.FieldName = 'SubmittedtoManagerDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsSubmittedtoManagerBy: TcxGridDBColumn
        Caption = 'Subm. to Mgr. By'
        DataBinding.FieldName = 'SubmittedtoManagerBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRequestsSubmittedtoITDate: TcxGridDBColumn
        Caption = 'Subm. to IT Date'
        DataBinding.FieldName = 'SubmittedtoITDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsSubmittedtoITBy: TcxGridDBColumn
        Caption = 'Subm to IT By'
        DataBinding.FieldName = 'SubmittedtoITBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvRequestsCompleteDate: TcxGridDBColumn
        Caption = 'Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvRequestsCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvRequests: TcxGridLevel
      GridView = tvRequests
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 448
    Top = 184
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 480
    Top = 184
  end
  inherited tmrCheckUpdate: TTimer
    Left = 416
    Top = 184
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 512
    Top = 184
  end
  object dsNewRequests: TDataSource
    DataSet = qryNewRequests
    Left = 152
    Top = 152
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 384
    Top = 184
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 544
    Top = 184
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdRequests
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 292
      PrinterPage.GrayShading = True
      PrinterPage.Header = 292
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'New Employee Request')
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
  object qryNewRequests: TFDQuery
    Connection = dmNewEmployeeRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT NER.EmployeeID'
      #9',E.ManagerID'
      #9',E.FirstName'
      #9',E.LastName'
      #9',E.FullName'
      #9',E.JobTitleID'
      #9',E.TargetStartDate'
      #9',E.DepartmentID'
      #9',E.LocationID'
      #9',NER.Seating'
      #9',NER.DeskPhone'
      #9',NER.CellPhone'
      #9',NER.WebCamHeadSet'
      #9',NER.StandardDesktop'
      #9',NER.Laptop'
      #9',NER.StandardApplication'
      #9',NER.AdobePDFCreator'
      #9',NER.CabVision'
      #9',NER.AcceliCAD'
      #9',NER.DropBox'
      #9',NER.pctTodayMimicID'
      #9',NER.FolderMimicID'
      #9',NER.SoftwareNotes'
      #9',NER.Notes'
      #9',E.CreatedDate'
      #9',E.CreatedBy'
      #9',NER.SubmittedtoManagerDate'
      #9',NER.SubmittedtoManagerBy'
      #9',NER.SubmittedtoITDate'
      #9',NER.SubmittedtoITBy'
      #9',NER.CompleteDate'
      #9',NER.CompleteBy'
      #9',CASE '
      #9#9'WHEN NER.CompleteDate IS NOT NULL THEN '#39'Completed'#39
      #9#9'WHEN NER.SubmittedtoITDate IS NOT NULL THEN '#39'Submitted to IT'#39
      
        #9#9'WHEN NER.SubmittedtoManagerDate IS NOT NULL THEN '#39'Submitted to' +
        ' Manager'#39
      #9#9'ELSE '#39'Pending...'#39
      #9' END AS Stage'
      #9',E.Manager'
      #9',E.Department'
      #9',E.Location AS Office'
      #9',PCT.FullName AS MimicPctToday'
      #9',FA.FullName AS MimicFolderAccess'
      #9',E.JobTitle'
      #9',M.PCTUserID'
      'FROM HR.dbo.NewEmployeeRequests NER'
      #9'LEFT OUTER JOIN HR.dbo.vEmployeeList E ON E.ID = NER.EmployeeID'
      
        #9'LEFT OUTER JOIN HR.dbo.vEmployeeList PCT ON PCT.ID = NER.pctTod' +
        'ayMimicID'
      
        #9'LEFT OUTER JOIN HR.dbo.vEmployeeList FA ON FA.ID = NER.FolderMi' +
        'micID'
      #9'LEFT OUTER JOIN HR.dbo.vEmployeeList M ON M.ID = E.ManagerID'
      'WHERE M.PCTUserID = :UserID'
      ''
      '')
    Left = 72
    Top = 152
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object cxEditRepository1: TcxEditRepository
    Left = 688
    Top = 192
    PixelsPerInch = 96
    object cxEditRepository1ImageComboBoxItem1: TcxEditRepositoryImageComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end>
    end
  end
end
