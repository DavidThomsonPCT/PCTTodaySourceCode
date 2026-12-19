object frmProjectOverview: TfrmProjectOverview
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Project Overview'
  ClientHeight = 749
  ClientWidth = 1000
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1000
    Height = 85
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Project Info'
    CaptionColor = 10213059
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 50
      Top = 24
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 111
    end
    object edtContractor: TcxDBTextEdit
      Left = 117
      Top = 23
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 250
    end
    object cxLabel2: TcxLabel
      Left = 54
      Top = 53
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 111
    end
    object edtJob_Name: TcxDBTextEdit
      Left = 117
      Top = 52
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 250
    end
    object cxLabel3: TcxLabel
      Left = 491
      Top = 25
      Caption = 'Job Location'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 562
    end
    object edtJob_Location: TcxDBTextEdit
      Left = 568
      Top = 24
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 126
    Width = 500
    Height = 623
    Align = alLeft
    AutoDrag = False
    Buttons = []
    Caption = 'Project Overview'
    CaptionColor = 10213059
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 583
    object cxLabel4: TcxLabel
      Left = 83
      Top = 24
      Caption = 'Project Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      AnchorX = 151
    end
    object cbProjectTypeID: TcxDBLookupComboBox
      Left = 157
      Top = 23
      DataBinding.DataField = 'ProjectTypeID'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.RowSelect = False
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjectTypes
      TabOrder = 0
      Width = 250
    end
    object cxLabel6: TcxLabel
      Left = 59
      Top = 285
      Caption = 'Foundation Start'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 151
    end
    object edtFoundationStartDate: TcxDBDateEdit
      Left = 157
      Top = 284
      DataBinding.DataField = 'FoundationStartDate'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 140
    end
    object cxLabel8: TcxLabel
      Left = 96
      Top = 169
      Caption = '# of Units'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 151
    end
    object edtNumberOfUnits: TcxDBCurrencyEdit
      Left = 157
      Top = 168
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 6
      Width = 111
    end
    object cxLabel9: TcxLabel
      Left = 95
      Top = 198
      Caption = '# of Plans'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 16
      AnchorX = 151
    end
    object edtNumOfPlans: TcxDBCurrencyEdit
      Left = 157
      Top = 197
      DataBinding.DataField = 'NumOfPlans'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 7
      Width = 111
    end
    object cxLabel10: TcxLabel
      Left = 84
      Top = 227
      Caption = '# of Models'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 151
    end
    object edtNumOfModels: TcxDBCurrencyEdit
      Left = 157
      Top = 226
      DataBinding.DataField = 'NumOfModels'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 8
      Width = 111
    end
    object cxLabel12: TcxLabel
      Left = 50
      Top = 314
      Caption = 'Model Home Start'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 18
      AnchorX = 151
    end
    object edtModelHomeStart: TcxDBDateEdit
      Left = 157
      Top = 313
      DataBinding.DataField = 'ModelHomeStart'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      Width = 140
    end
    object cxLabel13: TcxLabel
      Left = 35
      Top = 53
      Caption = 'Est. Sales Price Range'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 19
      AnchorX = 151
    end
    object cxLabel14: TcxLabel
      Left = 93
      Top = 256
      Caption = '# of BMRs'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 151
    end
    object edtNumOfBMRs: TcxDBCurrencyEdit
      Left = 157
      Top = 255
      DataBinding.DataField = 'NumOfBMRs'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 9
      Width = 111
    end
    object edtSalesPriceRangeFrom: TcxDBCurrencyEdit
      Left = 157
      Top = 52
      DataBinding.DataField = 'SalesPriceRangeFrom'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 1
      Width = 111
    end
    object edtSalesPriceRangeTo: TcxDBCurrencyEdit
      Left = 304
      Top = 52
      DataBinding.DataField = 'SalesPriceRangeTo'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Visible = False
      Width = 111
    end
    object grdCompetitor: TcxGrid
      Left = 35
      Top = 345
      Width = 387
      Height = 264
      TabOrder = 12
      object tvCompetitor: TcxGridDBTableView
        DataController.DataSource = dsProjectCompetitors
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ProjectID;CompetitorID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvCompetitorCompetitorID
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Competitor'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        object tvCompetitorProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvCompetitorCompetitorID: TcxGridDBColumn
          Caption = 'Competitor'
          DataBinding.FieldName = 'CompetitorID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCompetitorList
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 265
        end
        object tvCompetitorBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 83
        end
      end
      object lvCompetitor: TcxGridLevel
        GridView = tvCompetitor
      end
    end
    object edtAverageHomeSqFt: TcxDBCurrencyEdit
      Left = 157
      Top = 110
      DataBinding.DataField = 'AverageHomeSqFt'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      Properties.MaxLength = 5
      TabOrder = 4
      Width = 111
    end
    object cxLabel16: TcxLabel
      Left = 44
      Top = 111
      Caption = 'Average Home Sqft'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 21
      AnchorX = 151
    end
    object cxLabel17: TcxLabel
      Left = 14
      Top = 140
      Caption = 'Average Home Sqft Price'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      AnchorX = 150
    end
    object edtAverageHomeSqFtPrice: TcxDBCurrencyEdit
      Left = 157
      Top = 139
      DataBinding.DataField = 'AverageHomeSqFtPrice'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;(,$,0'
      TabOrder = 5
      Width = 111
    end
    object cxLabel21: TcxLabel
      Left = 23
      Top = 82
      Caption = 'Estimated Project Value'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 23
      AnchorX = 150
    end
    object edtEstimatedProjectValue: TcxDBCurrencyEdit
      Left = 157
      Top = 81
      DataBinding.DataField = 'EstimatedProjectValue'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 3
      Width = 111
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1000
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProjectPlansAmendments.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 500
    Top = 126
    Width = 500
    Height = 623
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Upgrade Opportunity'
    CaptionColor = 10213059
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitHeight = 583
    object cxLabel5: TcxLabel
      Left = 57
      Top = 25
      Caption = 'OCIP Deduction'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 146
    end
    object cbOCIPDeduction: TcxDBImageComboBox
      Left = 152
      Top = 23
      DataBinding.DataField = 'OCIPDeduction'
      DataBinding.DataSource = dsOverview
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
      TabOrder = 1
      Width = 121
    end
    object cxLabel15: TcxLabel
      Left = 50
      Top = 53
      Caption = 'Builders Mark-Up'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 146
    end
    object edtBuildersMarkUp: TcxDBCurrencyEdit
      Left = 152
      Top = 52
      DataBinding.DataField = 'BuildersMarkUp'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00%;(,0.00%)'
      TabOrder = 3
      Width = 121
    end
    object cxLabel7: TcxLabel
      Left = 43
      Top = 82
      Caption = 'Upgrades Program'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 146
    end
    object cbUpgradesProgramID: TcxDBLookupComboBox
      Left = 152
      Top = 81
      DataBinding.DataField = 'UpgradesProgramID'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.RowSelect = False
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsUpgradesProgram
      TabOrder = 5
      Width = 250
    end
    object cxLabel11: TcxLabel
      Left = 29
      Top = 111
      Caption = 'Merch. Opportunities'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 146
    end
    object cbMerchOpportunitiesID: TcxDBLookupComboBox
      Left = 152
      Top = 110
      DataBinding.DataField = 'MerchOpportunitiesID'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.RowSelect = False
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMerchs
      TabOrder = 7
      Width = 145
    end
    object cxLabel18: TcxLabel
      Left = 58
      Top = 140
      Caption = 'Appliance Spec.'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 146
    end
    object cbApplianceSpec: TcxDBComboBox
      Left = 152
      Top = 139
      DataBinding.DataField = 'ApplianceSpec'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'High'
        'Medium'
        'Low')
      TabOrder = 9
      Width = 145
    end
    object cxLabel19: TcxLabel
      Left = 68
      Top = 169
      Caption = 'Viability Score'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 146
    end
    object edtViabilityScore: TcxDBCurrencyEdit
      Left = 152
      Top = 168
      DataBinding.DataField = 'ViabilityScore'
      DataBinding.DataSource = dsOverview
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      Properties.MaxValue = 10.000000000000000000
      Properties.MinValue = 1.000000000000000000
      TabOrder = 11
      Width = 121
    end
    object cxLabel20: TcxLabel
      Left = 71
      Top = 198
      Caption = 'Project Notes'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 146
    end
    object mProjectNotes: TcxDBMemo
      Left = 152
      Top = 197
      DataBinding.DataField = 'ProjectNotes'
      DataBinding.DataSource = dsOverview
      TabOrder = 13
      Height = 205
      Width = 305
    end
    object GroupBox1: TGroupBox
      Left = 63
      Top = 408
      Width = 370
      Height = 137
      Caption = 'Services Offered'
      TabOrder = 14
      object ckApps: TcxDBCheckBox
        Left = 46
        Top = 52
        Caption = 'Appliances'
        DataBinding.DataField = 'AppliancesOffered'
        DataBinding.DataSource = dsOverview
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 1
      end
      object ckSS: TcxDBCheckBox
        Left = 46
        Top = 76
        Caption = 'Solid Surfaces'
        DataBinding.DataField = 'SolidSurfacesOffered'
        DataBinding.DataSource = dsOverview
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 2
      end
      object ckTL: TcxDBCheckBox
        Left = 46
        Top = 99
        Caption = 'Tile'
        DataBinding.DataField = 'TileOffered'
        DataBinding.DataSource = dsOverview
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 3
      end
      object ckWD: TcxDBCheckBox
        Left = 198
        Top = 20
        Caption = 'Wood'
        DataBinding.DataField = 'WoodOffered'
        DataBinding.DataSource = dsOverview
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 4
      end
      object ckCP: TcxDBCheckBox
        Left = 198
        Top = 44
        Caption = 'Carpet'
        DataBinding.DataField = 'CarpetOffered'
        DataBinding.DataSource = dsOverview
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 5
      end
      object ckDS: TcxDBCheckBox
        Left = 198
        Top = 69
        Caption = 'Design Services '
        DataBinding.DataField = 'DesignServicesOffered'
        DataBinding.DataSource = dsOverview
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 6
      end
      object ckCabs: TcxDBCheckBox
        Left = 46
        Top = 27
        Caption = 'Cabinets'
        DataBinding.DataField = 'CabinetsOffered'
        DataBinding.DataSource = dsOverview
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 0
      end
    end
  end
  object alDB: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 384
    Top = 88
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
  object qryProjectInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID AS JobID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',' +
      'JD.Job_Location'#13#10#9',JD.ProjectID'#13#10#9',CASE WHEN ISNULL(P.OCIPRequir' +
      'ed,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS OCIPRequired'#13#10#9',P.OCIPNote' +
      's'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD' +
      '.ContractorID'#13#10#9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.P' +
      'rojectID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 320
    Top = 217
  end
  object datOverview: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    OnCalcFields = datOverviewCalcFields
    CommandText = 
      'SELECT PP.JobID'#13#10#9',PP.NumOfPlans '#13#10#9',PP.NumOfModels'#13#10#9',PP.HomeSq' +
      'FtRange'#13#10#9',PP.HomeSqFtRangeFrom'#13#10#9',PP.HomeSqFtRangeTo'#13#10#9',PP.Sale' +
      'sPriceRange'#13#10#9',PP.SalesPriceRangeFrom'#13#10#9',PP.SalesPriceRangeTo'#13#10#9 +
      ',PP.ModelHomeStart'#13#10#9',PP.ProjectTypeID'#13#10#9',PP.EstimatedProjectVal' +
      'ue'#13#10#9',PP.FoundationStartDate'#13#10#9',PP.UpgradesProgramID'#13#10#9',CTL.Numb' +
      'er_Of_Units'#13#10#9',PP.CabinetsOffered'#13#10#9',PP.AppliancesOffered'#13#10#9',PP.' +
      'SolidSurfacesOffered'#13#10#9',PP.TileOffered'#13#10#9',PP.WoodOffered'#13#10#9',PP.C' +
      'arpetOffered'#13#10#9',PP.WindowCoveringsOffered'#13#10#9',PP.DesignServicesOf' +
      'fered'#13#10#9',PP.NumOfBMRs'#13#10#9',PP.BuildersMarkUp'#13#10#9',PP.MerchOpportunit' +
      'iesID'#13#10#9',PP.OCIPDeduction'#13#10#9',PP.ApplianceSpec'#13#10#9',PP.ViabilitySco' +
      're'#13#10#9',PP.ProjectNotes'#13#10#9',PP.AverageHomeSqFt'#13#10#9',PP.AverageHomeSqF' +
      'tPrice'#13#10'FROM Production_Process PP'#13#10#9'INNER JOIN customteamlog CT' +
      'L ON CTL.jobnum = PP.JobID'#13#10'WHERE PP.JobID = :JobID'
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
    Left = 336
    Top = 305
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 400
    Top = 217
  end
  object dsOverview: TDataSource
    DataSet = datOverview
    Left = 392
    Top = 305
  end
  object qryProjectTypes: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProjectTypes'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 336
    Top = 361
  end
  object dsProjectTypes: TDataSource
    DataSet = qryProjectTypes
    Left = 392
    Top = 361
  end
  object qryUpgradesProgram: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM UpgradesProgram'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 336
    Top = 417
  end
  object dsUpgradesProgram: TDataSource
    DataSet = qryUpgradesProgram
    Left = 392
    Top = 417
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 192
    Top = 32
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
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Project Overview')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object datProjectCompetitors: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datProjectCompetitorsNewRecord
    CommandText = 'SELECT *'#13#10'FROM ProjectCompetitors'#13#10'WHERE ProjectID = :ProjectID'
    Parameters = <
      item
        Name = 'ProjectID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 105
    Top = 545
  end
  object dsProjectCompetitors: TDataSource
    DataSet = datProjectCompetitors
    Left = 105
    Top = 601
  end
  object qryCompetitorList: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',CompanyName'#13#10'FROM Competitors.dbo.Competitors'#13#10'WHER' +
      'E ISNULL(Production ,0) = 1'#13#10'ORDER BY CompanyName'
    Parameters = <>
    Left = 185
    Top = 545
  end
  object dsCompetitorList: TDataSource
    DataSet = qryCompetitorList
    Left = 185
    Top = 601
  end
  object qryMerchs: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM MerchandizingOpportunities'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 464
    Top = 313
  end
  object dsMerchs: TDataSource
    DataSet = qryMerchs
    Left = 472
    Top = 369
  end
end
