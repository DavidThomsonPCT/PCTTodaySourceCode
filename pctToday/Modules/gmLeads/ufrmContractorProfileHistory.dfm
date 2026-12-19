object frmContractorProfileHistory: TfrmContractorProfileHistory
  Left = 0
  Top = 0
  Caption = 'Contractor Profile History'
  ClientHeight = 652
  ClientWidth = 1823
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1823
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 344
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmLeads.imgLstNavButtons
      TabOrder = 0
      Transparent = False
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refreash Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHistory
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHistory
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrintGrid: TToolButton
        Left = 86
        Top = 0
        Hint = 'Print Grid'
        Caption = 'Print Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object btnPrintPreview: TToolButton
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object btnPageSetup: TToolButton
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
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
        GridLink = grdHistory
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHistory
      end
      object Separator3: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'Separator3'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 297
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 35
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 38
        Style = tbsSeparator
      end
    end
  end
  object pnlContractorInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1823
    Height = 88
    Align = alTop
    Buttons = []
    Caption = 'Contractor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label5: TLabel
      Left = 7
      Top = 27
      Width = 82
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor Name'
    end
    object Label10: TLabel
      Left = 27
      Top = 54
      Width = 62
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contact/Title'
    end
    object Label8: TLabel
      Left = 326
      Top = 27
      Width = 39
      Height = 13
      Alignment = taRightJustify
      Caption = 'Address'
    end
    object Label13: TLabel
      Left = 328
      Top = 54
      Width = 39
      Height = 13
      Alignment = taRightJustify
      Caption = 'Website'
    end
    object Label12: TLabel
      Left = 604
      Top = 27
      Width = 46
      Height = 13
      Alignment = taRightJustify
      Caption = 'License #'
    end
    object Label15: TLabel
      Left = 621
      Top = 54
      Width = 30
      Height = 13
      Alignment = taRightJustify
      Caption = 'Phone'
    end
    object edContractorName: TcxDBTextEdit
      Left = 95
      Top = 24
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 205
    end
    object edContactTitle: TcxDBTextEdit
      Left = 95
      Top = 51
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 205
    end
    object edAddress: TcxDBTextEdit
      Left = 373
      Top = 24
      DataBinding.DataField = 'Address'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 205
    end
    object edWebsite: TcxDBTextEdit
      Left = 373
      Top = 51
      DataBinding.DataField = 'web_site'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 205
    end
    object edLicenseNum: TcxDBTextEdit
      Left = 657
      Top = 24
      DataBinding.DataField = 'LicenseNumber'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 125
    end
    object edPhone: TcxDBTextEdit
      Left = 657
      Top = 51
      DataBinding.DataField = 'Phone'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 125
    end
  end
  object pnlHistory: TJvCaptionPanel
    Left = 0
    Top = 129
    Width = 1823
    Height = 523
    Align = alClient
    Buttons = []
    Caption = 'Profile History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdHistory: TcxGrid
      Left = 1
      Top = 24
      Width = 1815
      Height = 492
      Align = alClient
      TabOrder = 0
      object tvHistory: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvHistoryEditing
        DataController.DataSource = dsHistory
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvHistoryPrimaryConstructionType
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvHistoryPrimaryConstructionType
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.HideFocusRectOnExit = False
        OptionsSelection.HideSelection = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        Styles.OnGetContentStyle = tvHistoryStylesGetContentStyle
        OnCustomDrawColumnHeader = tvHistoryCustomDrawColumnHeader
        object tvHistoryID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 36
        end
        object tvHistoryContractorID: TcxGridDBColumn
          Caption = 'Contractor ID'
          DataBinding.FieldName = 'ContractorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvHistoryPrimaryConstructionType: TcxGridDBColumn
          Caption = 'Primary Construction Type'
          DataBinding.FieldName = 'PrimaryConstructionType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvHistoryUsesCabs: TcxGridDBColumn
          Caption = 'Uses Cabinets'
          DataBinding.FieldName = 'UsesCabs'
          DataBinding.IsNullValueType = True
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
          Width = 75
        end
        object tvHistoryUsesAppliances: TcxGridDBColumn
          Caption = 'Uses Appliances'
          DataBinding.FieldName = 'UsesAppliances'
          DataBinding.IsNullValueType = True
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
          Width = 75
        end
        object tvHistoryUsesCounters: TcxGridDBColumn
          Caption = 'Uses Solid Surfaces'
          DataBinding.FieldName = 'UsesCounters'
          DataBinding.IsNullValueType = True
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
          Width = 75
        end
        object tvHistoryUsesFlooring: TcxGridDBColumn
          Caption = 'Uses Flooring'
          DataBinding.FieldName = 'UsesFlooring'
          DataBinding.IsNullValueType = True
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
          Width = 75
        end
        object tvHistoryUsesDesignServies: TcxGridDBColumn
          Caption = 'Uses Design Servies'
          DataBinding.FieldName = 'UsesDesignServies'
          DataBinding.IsNullValueType = True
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
          Width = 75
        end
        object tvHistoryUsesWindowCovers: TcxGridDBColumn
          Caption = 'Uses Window Covers'
          DataBinding.FieldName = 'UsesWindowCovers'
          DataBinding.IsNullValueType = True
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
          Width = 75
        end
        object tvHistorySubmitProposalTo: TcxGridDBColumn
          Caption = 'Submit Proposal To'
          DataBinding.FieldName = 'SubmitProposalTo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvHistoryYearsInBusiness: TcxGridDBColumn
          Caption = 'Years In Business'
          DataBinding.FieldName = 'YearsInBusiness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 82
        end
        object tvHistoryUsesDesigner: TcxGridDBColumn
          Caption = 'Uses Designer'
          DataBinding.FieldName = 'UsesDesigner'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvHistoryCompanyFit: TcxGridDBColumn
          Caption = 'Company Fit'
          DataBinding.FieldName = 'CompanyFit'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object tvHistoryAreas: TcxGridDBColumn
          DataBinding.FieldName = 'Areas'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvHistoryProjectValues: TcxGridDBColumn
          Caption = 'Project Values'
          DataBinding.FieldName = 'ProjectValues'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvHistoryAvgCabCost: TcxGridDBColumn
          Caption = 'Avg Cab. Cost'
          DataBinding.FieldName = 'AvgCabCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvHistoryProjectsPerYear: TcxGridDBColumn
          Caption = 'Projects Per Year'
          DataBinding.FieldName = 'ProjectsPerYear'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 73
        end
        object tvHistoryPreviousCabinetSuppliers: TcxGridDBColumn
          Caption = 'Previous Cabinet Suppliers'
          DataBinding.FieldName = 'PreviousCabinetSuppliers'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvHistoryBuyingProfileComments: TcxGridDBColumn
          Caption = 'Buying Profile Comments'
          DataBinding.FieldName = 'BuyingProfileComments'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvHistoryServiceComments: TcxGridDBColumn
          Caption = 'Service Comments'
          DataBinding.FieldName = 'ServiceComments'
          DataBinding.IsNullValueType = True
          Width = 225
        end
        object tvHistorySpokeTo: TcxGridDBColumn
          Caption = 'Spoke To'
          DataBinding.FieldName = 'SpokeTo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvHistoryLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvHistoryLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvHistory: TcxGridLevel
        GridView = tvHistory
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 498
    Top = 87
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PageNumberFormat = pnfNumeral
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
        'Contractor Profile History')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44775.365760312500000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object qryContractorInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT C.ID'#13#10#9',C.Areas'#13#10#9',C.ProjectValues'#13#10#9',C.ProjectsPerYear'#13#10 +
      #9',C.UsesDesigner'#13#10#9',C.CompanyFit'#13#10#9',C.Name'#13#10#9',C.Street_Number + ' +
      #39' '#39' + C.Street_Name + '#39' ,'#39' + C.City AS Address'#13#10#9',C.LicenseNumbe' +
      'r'#13#10#9',C.Phone'#13#10#9',C.Fax'#13#10#9',C.BuyingProfile_Comments'#13#10#9',C.Primary_C' +
      'onst_Type'#13#10#9',C.PrimaryContactID'#13#10#9',ISNULL(LC.Name,'#39#39') + '#39'\'#39'+ISNU' +
      'LL(LC.Title,'#39#39') AS ContactNameTitle'#13#10#9',LC.Email'#13#10#9',C.web_site'#13#10#9 +
      ',C.Submit_Proposal_To'#13#10#9',C.Previous_Cabinet_Suppliers'#13#10#9',C.Years' +
      'InBusiness'#13#10#9',C.ShowroomVisit'#13#10#9',C.AvgCabCost'#13#10'FROM Contractor C' +
      #13#10#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = C.PrimaryContact' +
      'ID'#13#10'WHERE C.ID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 96080000c
      end>
    Left = 313
    Top = 298
  end
  object dsContractorInfo: TDataSource
    DataSet = qryContractorInfo
    Left = 313
    Top = 330
  end
  object qryHistory: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM ContractorProfile'#13#10'WHERE ContractorID = :Contract' +
      'orID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 6387
      end>
    Left = 265
    Top = 298
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 265
    Top = 330
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 576
    Top = 369
    PixelsPerInch = 96
    object styYellow: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
  end
end
