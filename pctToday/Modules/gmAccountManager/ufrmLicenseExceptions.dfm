object frmLicenseExceptions: TfrmLicenseExceptions
  Left = 0
  Top = 0
  Caption = 'License Exceptions'
  ClientHeight = 810
  ClientWidth = 1373
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1373
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmAccountManager.imgLstNavButtons
      TabOrder = 0
      Transparent = False
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refreash Grid'
        EnableDropdown = True
        ImageIndex = 1
        Indeterminate = True
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetUp: TPCTPageSetup
        Left = 125
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 164
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object Separator2: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'Separator2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdExceptions
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 39
        Style = tbsSeparator
      end
      object btnWebSite: TToolButton
        Left = 297
        Top = 0
        Hint = 'State License WebSite'
        Caption = 'State License WebSite'
        ImageIndex = 43
        ParentShowHint = False
        ShowHint = True
        OnClick = btnWebSiteClick
      end
      object ToolButton1: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 44
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 344
        Top = 0
        Hint = 'Extract to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 44
        OnClick = btnExcelClick
      end
    end
  end
  object grdExceptions: TcxGrid
    Left = 0
    Top = 41
    Width = 1373
    Height = 769
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 1
    ExplicitTop = 17
    object tvExceptions: TcxGridDBTableView
      OnDblClick = tvExceptionsDblClick
      OnMouseDown = tvExceptionsMouseDown
      OnEditing = tvExceptionsEditing
      DataController.DataSource = dsExceptions
      DataController.KeyFieldNames = 'ContractorID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvExceptionsLicenseNumber
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvExceptionsLicenseNumber
        end>
      DataController.OnCompare = tvExceptionsDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAccountManager.styOddRow
      OnCustomDrawColumnHeader = tvExceptionsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvExceptionsCustomDrawGroupCell
      object tvExceptionsContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
      object tvExceptionsLicenseNumber: TcxGridDBColumn
        Caption = 'Contr. License#'
        DataBinding.FieldName = 'LicenseNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvExceptionsLicenseNo: TcxGridDBColumn
        Caption = 'State License #'
        DataBinding.FieldName = 'LicenseNo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvExceptionsBClassLicense: TcxGridDBColumn
        Caption = 'B Class'
        DataBinding.FieldName = 'BClassLicense'
        PropertiesClassName = 'TcxImageComboBoxProperties'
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
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvExceptionsLicenseActive: TcxGridDBColumn
        Caption = 'License Active'
        DataBinding.FieldName = 'LicenseActive'
        PropertiesClassName = 'TcxImageComboBoxProperties'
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
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvExceptionsName: TcxGridDBColumn
        Caption = 'Business Name'
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvExceptionsStreet_Number: TcxGridDBColumn
        Caption = 'Str. #'
        DataBinding.FieldName = 'Street_Number'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvExceptionsStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 145
      end
      object tvExceptionsAddress2: TcxGridDBColumn
        Caption = 'PO Box / Suite'
        DataBinding.FieldName = 'Address2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 131
      end
      object tvExceptionsCity: TcxGridDBColumn
        DataBinding.FieldName = 'City'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object tvExceptionsState: TcxGridDBColumn
        Caption = 'St'
        DataBinding.FieldName = 'State'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 27
      end
      object tvExceptionsZip: TcxGridDBColumn
        DataBinding.FieldName = 'Zip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvExceptionsPhone: TcxGridDBColumn
        DataBinding.FieldName = 'Phone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvExceptionsOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 108
      end
      object tvExceptionsAcctStatus: TcxGridDBColumn
        Caption = 'Acct. Status'
        DataBinding.FieldName = 'ContractorStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvExceptionsAcctStage: TcxGridDBColumn
        Caption = 'Acct. Stage'
        DataBinding.FieldName = 'ContractorStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvExceptionsCustomer_Type: TcxGridDBColumn
        Caption = 'Customer Type'
        DataBinding.FieldName = 'Customer_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvExceptionsBusinessType: TcxGridDBColumn
        Caption = 'Business Type'
        DataBinding.FieldName = 'BusinessType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvExceptionsLogInDate: TcxGridDBColumn
        Caption = 'Log In Date'
        DataBinding.FieldName = 'LogInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvExceptionsLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvExceptionsClassifications: TcxGridDBColumn
        Caption = 'State Class.'
        DataBinding.FieldName = 'Classifications'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 118
      end
      object tvExceptionsLicenseException: TcxGridDBColumn
        Caption = 'License Exception'
        DataBinding.FieldName = 'LicenseException'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvExceptionsActiveBidAmount: TcxGridDBColumn
        Caption = 'Active Bid Amount'
        DataBinding.FieldName = 'Active_Bid_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExceptionsActiveSalesAmount: TcxGridDBColumn
        Caption = 'Last 24 Month Finalized'
        DataBinding.FieldName = 'Active_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExceptionsLast36MoFinalizedSales: TcxGridDBColumn
        Caption = 'Last 36 Month Finalized'
        DataBinding.FieldName = 'Last_36_Mo_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvExceptionsLicenseComments: TcxGridDBColumn
        Caption = 'License Comments'
        DataBinding.FieldName = 'LicenseComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object lvExceptions: TcxGridLevel
      GridView = tvExceptions
    end
  end
  object dsExceptions: TDataSource
    DataSet = qryExceptions
    Left = 432
    Top = 232
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 272
    Top = 119
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdExceptions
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
        'Contractor License Exceptions')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45432.519931331020000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object pmPeriod: TPopupMenu
    Images = dmAccountManager.imgLstSortGlyphs
    Left = 122
    Top = 197
    object GroupThisColumnByDay1: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = GroupThisColumnByDay1Click
    end
    object GroupThisColumnByWeek1: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = GroupThisColumnByWeek1Click
    end
    object GroupThisColumnByMonth1: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = GroupThisColumnByMonth1Click
    end
    object GroupByQuarter1: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = GroupByQuarter1Click
    end
    object GroupThisColumnByYear1: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = GroupThisColumnByYear1Click
    end
  end
  object SaveDialog1: TSaveDialog
    Left = 233
    Top = 230
  end
  object qryExceptions: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'C.ID AS ContractorID'
      #9',C.Name'
      #9',C.Street_Number'
      #9',C.Street_Name'
      #9',C.Address2'
      #9',C.City'
      #9',C.State'
      #9',C.Zip'
      #9',C.Phone'
      #9',C.Owner'
      #9',CSS.ContractorStatus'
      #9',CSS.ContractorStage'
      #9',C.Customer_Type'
      #9',C.BusinessTypeID'
      #9',B.Description AS BusinessType'
      #9',C.LogInDate'
      #9',C.LoggedInBy'
      #9',C.LicenseNumber'
      #9',ML.LicenseNo'
      #9',C.BClassLicense '
      #9',ML.[Classifications(s)] AS Classifications'
      #9',C.LicenseActive'
      #9',C.Active_Bid_Amount'
      #9',C.Active_Sales_Amount'
      #9',C.Last_36_Mo_Finalized_Sales'
      #9',CASE '
      #9#9'WHEN (LEN(C.LicenseNumber) > 0) '
      #9#9#9'AND (ML.LicenseNo IS NOT NULL) '
      
        #9#9#9'AND (CASE WHEN CHARINDEX('#39'B'#39',ML.[Classifications(s)]) > 0 THE' +
        'N 1 ELSE 0 END = 0) THEN '#39'Not B Class'#39' '
      #9#9'WHEN (LEN(C.LicenseNumber) > 0) '
      #9#9#9'AND (ML.LicenseNo IS NULL) THEN '#39'License possibly Expired'#39
      
        #9#9'WHEN (LEN(C.LicenseNumber) = 0) OR (C.LicenseNumber IS NULL) T' +
        'HEN '#39'No License Number'#39
      #9#9'WHEN C.LicenseNumber = ML.LicenseNo THEN '#39'License Good'#39
      #9' END AS LicenseException'
      #9',C.LicenseComments'
      'FROM Contractor C'
      
        #9'LEFT OUTER JOIN JobLeads.dbo.MasterLicenseData ML ON ML.License' +
        'No = C.LicenseNumber'
      
        #9'LEFT OUTER JOIN vContractorStatusStage CSS ON CSS.ContractorID ' +
        '= C.ID'
      #9'LEFT OUTER JOIN BusinessType B ON B.ID = C.BusinessTypeID')
    Left = 432
    Top = 176
  end
  object qryCSLB: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Value'
      'FROM SystemValues'
      'WHERE Name = '#39'LicenseSite'#39)
    Left = 296
    Top = 264
  end
end
