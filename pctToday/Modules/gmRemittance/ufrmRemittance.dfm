inherited frmRemittance: TfrmRemittance
  Left = 2104
  Top = 53
  Caption = 'Remittance Payments'
  ClientHeight = 748
  ClientWidth = 1802
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitLeft = -30
  ExplicitWidth = 1820
  ExplicitHeight = 789
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 729
    Width = 1802
    ExplicitTop = 729
    ExplicitWidth = 1802
  end
  object JvCaptionPanel1: TJvCaptionPanel [1]
    Left = 0
    Top = 0
    Width = 1802
    Height = 113
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Remittance Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object pnlToolBar: TPanel
      Left = 1
      Top = 24
      Width = 1794
      Height = 41
      Align = alTop
      TabOrder = 0
      object ToolBar1: TToolBar
        Left = 1
        Top = 1
        Width = 86
        Height = 39
        Align = alLeft
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        Images = dmRemittance.ButtonImageList
        TabOrder = 0
        object ToolButton2: TToolButton
          Left = 0
          Top = 0
          Action = acSavePayment
        end
        object ToolButton3: TToolButton
          Left = 39
          Top = 0
          Action = acCancelPayment
        end
      end
      object btnFindRemittance: TcxButton
        Left = 109
        Top = 9
        Width = 130
        Height = 25
        Caption = 'Find Remittance'
        TabOrder = 1
        OnClick = btnFindRemittanceClick
      end
      object btnNewRemittance: TcxButton
        Left = 356
        Top = 9
        Width = 130
        Height = 25
        Action = acNewRemittance
        TabOrder = 2
        OnClick = btnNewRemittanceClick
      end
    end
    object cxLabel1: TcxLabel
      Left = 7
      Top = 76
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 63
    end
    object cbBuilderID: TcxDBLookupComboBox
      Left = 69
      Top = 75
      DataBinding.DataField = 'BuilderID'
      DataBinding.DataSource = dsPayment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBuilders
      Properties.OnChange = cbBuilderIDPropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object cxLabel2: TcxLabel
      Left = 288
      Top = 76
      Caption = 'Payment #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 345
    end
    object cxLabel3: TcxLabel
      Left = 432
      Top = 76
      Caption = 'Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 473
    end
    object edtAmount: TcxDBCurrencyEdit
      Left = 479
      Top = 75
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPayment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 106
    end
    object cxLabel4: TcxLabel
      Left = 800
      Top = 76
      Caption = 'Payment Method'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 885
    end
    object cbMethodID: TcxDBLookupComboBox
      Left = 891
      Top = 75
      DataBinding.DataField = 'MethodID'
      DataBinding.DataSource = dsPayment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Method'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMehtods
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 200
    end
    object cxLabel5: TcxLabel
      Left = 1113
      Top = 76
      Caption = 'Reference'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 1167
    end
    object edtReference: TcxDBTextEdit
      Left = 1173
      Top = 75
      DataBinding.DataField = 'Reference'
      DataBinding.DataSource = dsPayment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 200
    end
    object cxLabel6: TcxLabel
      Left = 1580
      Top = 76
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 1596
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 1602
      Top = 75
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsPayment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 95
    end
    object cxLabel7: TcxLabel
      Left = 1400
      Top = 76
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 1465
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 1471
      Top = 75
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsPayment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 95
    end
    object cxLabel8: TcxLabel
      Left = 605
      Top = 76
      Caption = 'Received Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 679
    end
    object edtReceivedDate: TcxDBDateEdit
      Left = 685
      Top = 75
      DataBinding.DataField = 'Received'
      DataBinding.DataSource = dsPayment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 95
    end
    object edtPaymentID: TcxTextEdit
      Left = 351
      Top = 75
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 65
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [2]
    Left = 0
    Top = 113
    Width = 1802
    Height = 616
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Payment Allocations'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdLots: TcxGrid
      Left = 1
      Top = 68
      Width = 1794
      Height = 541
      Align = alClient
      TabOrder = 0
      ExplicitTop = 66
      object tvLots: TcxGridDBTableView
        OnEditing = tvLotsEditing
        DataController.DataSource = dsLotPayments
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLotsContractor
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvLotsAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLotsContractor
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvLotsAmount
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmRemittance.styOddRow
        OnCustomDrawColumnHeader = tvLotsCustomDrawColumnHeader
        object tvLotsJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 65
        end
        object tvLotsContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 190
        end
        object tvLotsProjectName: TcxGridDBColumn
          Caption = 'Project Name'
          DataBinding.FieldName = 'ProjectName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 190
        end
        object tvLotsOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 190
        end
        object tvLotsJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 65
        end
        object tvLotsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 45
        end
        object tvLotsLotNumber: TcxGridDBColumn
          Caption = 'Lot #'
          DataBinding.FieldName = 'LotNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 70
        end
        object tvLotsPlan: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 70
        end
        object tvLotsBuildingNumber: TcxGridDBColumn
          Caption = 'Building #'
          DataBinding.FieldName = 'BuildingNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 70
        end
        object tvLotsReleaseNumber: TcxGridDBColumn
          Caption = 'Release #'
          DataBinding.FieldName = 'ReleaseNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 70
        end
        object tvLotsStreetNumber: TcxGridDBColumn
          Caption = 'Street #'
          DataBinding.FieldName = 'StreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 65
        end
        object tvLotsStreetName: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'StreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 190
        end
        object tvLotsCity: TcxGridDBColumn
          DataBinding.FieldName = 'City'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 100
        end
        object tvLotsGrossFinalizedAmount: TcxGridDBColumn
          Caption = 'Gross Finalized Amount'
          DataBinding.FieldName = 'GrossFinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 100
        end
        object tvLotsBalance: TcxGridDBColumn
          Caption = 'Remaining Balance'
          DataBinding.ValueType = 'Float'
          DataBinding.Expression = #1'[Gross Finalized Amount]-[Amount]'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Focusing = False
          Width = 90
        end
        object tvLotsAmount: TcxGridDBColumn
          DataBinding.FieldName = 'Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmRemittance.styEntry
          Width = 100
        end
        object tvLotsApplicationID: TcxGridDBColumn
          Caption = 'Application'
          DataBinding.FieldName = 'ApplicationID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Application'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsAppliacations
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmRemittance.styEntry
          Width = 150
        end
        object tvLotsPaymentID: TcxGridDBColumn
          DataBinding.FieldName = 'PaymentID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLotsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLotsLocked: TcxGridDBColumn
          DataBinding.FieldName = 'Locked'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
      end
      object lvLots: TcxGridLevel
        GridView = tvLots
      end
    end
    object Panel1: TPanel
      Left = 1
      Top = 24
      Width = 1794
      Height = 44
      Align = alTop
      TabOrder = 1
      object GroupBox1: TGroupBox
        Left = 119
        Top = 1
        Width = 938
        Height = 37
        Caption = 'Search by'
        TabOrder = 0
        object cxLabel9: TcxLabel
          Left = 257
          Top = 13
          Caption = 'Owner'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 293
        end
        object cbOwners: TcxLookupComboBox
          Left = 299
          Top = 11
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'Owner'
          Properties.ListColumns = <
            item
              FieldName = 'Owner'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsOwners
          Properties.OnChange = cbOwnersPropertiesChange
          TabOrder = 3
          Width = 145
        end
        object cxLabel10: TcxLabel
          Left = 477
          Top = 13
          Caption = 'City'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 4
          AnchorX = 500
        end
        object cbCities: TcxLookupComboBox
          Left = 514
          Top = 11
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'Job_Location'
          Properties.ListColumns = <
            item
              FieldName = 'Job_Location'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCities
          Properties.OnChange = cbOwnersPropertiesChange
          TabOrder = 5
          Width = 145
        end
        object cxLabel11: TcxLabel
          Left = 5
          Top = 13
          Caption = 'Project Name'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 73
        end
        object cbProjects: TcxLookupComboBox
          Left = 79
          Top = 11
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'ProjectName'
          Properties.ListColumns = <
            item
              FieldName = 'ProjectName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsProjects
          Properties.OnChange = cbOwnersPropertiesChange
          TabOrder = 1
          Width = 145
        end
        object cxLabel12: TcxLabel
          Left = 697
          Top = 13
          Caption = 'Builder Project ID'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 6
          AnchorX = 784
        end
        object cbBuilderProjectID: TcxLookupComboBox
          Left = 790
          Top = 12
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'BuilderProjectID'
          Properties.ListColumns = <
            item
              FieldName = 'BuilderProjectID'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBuilderProjectIDs
          Properties.OnChange = cbOwnersPropertiesChange
          TabOrder = 7
          Width = 145
        end
      end
      object ToolBar2: TToolBar
        Left = 1
        Top = 1
        Width = 78
        Height = 42
        Align = alLeft
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar2'
        Images = dmRemittance.ButtonImageList
        TabOrder = 1
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Action = acSavePayments
        end
        object ToolButton4: TToolButton
          Left = 39
          Top = 0
          Action = acCancelPayments
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 1240
    Top = 17
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 1275
    Top = 17
  end
  inherited tmrCheckUpdate: TTimer
    Left = 1206
    Top = 17
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 1309
    Top = 17
  end
  object dsPayment: TDataSource
    DataSet = datPayment
    OnStateChange = dsPaymentStateChange
    Left = 144
    Top = 296
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 1448
    Top = 17
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 1344
    Top = 17
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45287.601956111110000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 1378
    Top = 17
  end
  object datPayment: TFDQuery
    AfterOpen = datPaymentAfterOpen
    AfterClose = datPaymentAfterClose
    BeforePost = datPaymentBeforePost
    OnNewRecord = datPaymentNewRecord
    Connection = dmRemittance.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM CustomerPayment'
      'WHERE ID = :PaymentID')
    Left = 112
    Top = 296
    ParamData = <
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 1413
    Top = 17
  end
  object ActionList1: TActionList
    Images = dmRemittance.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 568
    Top = 32
    object acSavePayment: TAction
      Caption = 'Save Payment'
      Hint = 'Save Payment'
      ImageIndex = 0
      OnExecute = acSavePaymentExecute
    end
    object acCancelPayment: TAction
      Caption = 'Cancel Payment'
      Hint = 'Cancel Payment'
      ImageIndex = 1
      OnExecute = acCancelPaymentExecute
    end
    object acNewRemittance: TAction
      Caption = 'New Remittance'
      Hint = 'New Remittance'
      OnExecute = acNewRemittanceExecute
    end
  end
  object qryBuilders: TFDQuery
    Connection = dmRemittance.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT C.ID, C.Name'
      'FROM Contractor C'
      
        '    INNER JOIN ContractorOpenClosedReason CL ON CL.ID = C.OpenCl' +
        'osedID'
      'WHERE Cl.Status LIKE '#39'%open%'#39
      'ORDER BY C.Name')
    Left = 272
    Top = 224
  end
  object dsBuilders: TDataSource
    DataSet = qryBuilders
    Left = 304
    Top = 224
  end
  object qryMethods: TFDQuery
    Connection = dmRemittance.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CustomerPaymentMethod'
      'ORDER BY Method')
    Left = 272
    Top = 280
  end
  object dsMehtods: TDataSource
    DataSet = qryMethods
    Left = 304
    Top = 280
  end
  object qryApplications: TFDQuery
    Connection = dmRemittance.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CustomerPaymentApplication'
      '')
    Left = 272
    Top = 336
  end
  object dsAppliacations: TDataSource
    DataSet = qryApplications
    Left = 304
    Top = 336
  end
  object datLotPayments: TFDQuery
    CachedUpdates = True
    Connection = dmRemittance.conMPCS
    SQL.Strings = (
      'DECLARE @CONTRACTOR VARCHAR (250) = :Contractor'
      'DECLARE @OWNER VARCHAR(250) = :Owner'
      'DECLARE @CITY VARCHAR(250) = :City'
      'DECLARE @PROJECTNAME VARCHAR(250) = :ProjectName'
      'DECLARE @BUILDERPROJECTID VARCHAR(250) = :BuilderProjectID'
      ''
      'DECLARE @PAYMENTID INT = :PaymentID'
      ''
      'SELECT JD.ID AS JobID'
      #9',C.Name AS Contractor'
      #9',P.ProjectName'
      #9',JD.Owner'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Lot_Num AS LotNumber'
      #9',PP.[Plan]'
      #9',PD.BuildingNumber'
      #9',JD.pd_Release AS ReleaseNumber'
      #9',CTL.Street_Num AS StreetNumber'
      #9',CTL.Street_Name AS StreetName'
      #9',JD.Job_Location AS City'
      #9',JD.Finalized_Sales_Amount_Gross AS GrossFinalizedAmount'
      #9',CPS.ID '
      #9',CPS.PaymentID'
      #9',CPS.ProductID'
      #9',CPS.Amount'
      #9',CPS.ApplicationID'
      
        #9',CASE WHEN ISNULL(JD.Finalized_Sales_Amount_Gross,0) - ISNULL(C' +
        'PS.Amount,0) = 0 THEN '#39'Locked'#39' ELSE '#39#39' END Locked'
      'FROM PCJobData JD'
      #9'INNER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'INNER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      
        #9'LEFT OUTER JOIN CustomerPayments CPS ON CPS.PaymentID = @PAYMEN' +
        'TID AND CPS.ProductLineID = 1 AND CPS.ProductID = JD.ID'
      'WHERE'
      
        #9'(@CONTRACTOR IS NULL OR @CONTRACTOR = '#39#39' OR C.Name LIKE '#39'%'#39' + @' +
        'CONTRACTOR + '#39'%'#39')'
      
        #9'AND (@OWNER IS NULL OR @OWNER = '#39#39' OR JD.Owner LIKE '#39'%'#39' + @OWNE' +
        'R + '#39'%'#39')'
      
        #9'AND (@CITY IS NULL OR @CITY = '#39#39' OR JD.Job_Location LIKE '#39'%'#39' + ' +
        '@CITY + '#39'%'#39')'
      
        #9'AND (@PROJECTNAME IS NULL OR @PROJECTNAME = '#39#39' OR P.ProjectName' +
        ' LIKE '#39'%'#39' + @PROJECTNAME + '#39'%'#39')'
      
        #9'AND (@BUILDERPROJECTID IS NULL OR @BUILDERPROJECTID = '#39#39' OR P.B' +
        'uilderProjectID LIKE '#39'%'#39' + @BUILDERPROJECTID + '#39'%'#39')'
      
        #9'AND NOT(@CONTRACTOR = '#39#39' AND @OWNER = '#39#39' AND @CITY = '#39#39' AND @PR' +
        'OJECTNAME = '#39#39' AND @BUILDERPROJECTID = '#39#39')')
    Left = 120
    Top = 409
    ParamData = <
      item
        Name = 'CONTRACTOR'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OWNER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CITY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BUILDERPROJECTID'
        ParamType = ptInput
      end
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsLotPayments: TDataSource
    DataSet = datLotPayments
    Left = 152
    Top = 409
  end
  object qryOwners: TFDQuery
    Connection = dmRemittance.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Owner'
      'FROM PCJobData'
      'WHERE ContractorID = :ContractorID'
      'ORDER BY Owner')
    Left = 288
    Top = 417
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCities: TFDQuery
    Connection = dmRemittance.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT Job_Location'
      'FROM PCJobData'
      'WHERE ContractorID = :ContractorID'
      'ORDER BY Job_Location')
    Left = 288
    Top = 449
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryProjects: TFDQuery
    Connection = dmRemittance.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT P.ProjectName'
      'FROM PCJobData JD'
      #9'INNER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      'WHERE JD.ContractorID = :ContractorID'
      'ORDER BY P.ProjectName'
      '')
    Left = 288
    Top = 481
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsOwners: TDataSource
    DataSet = qryOwners
    Left = 320
    Top = 417
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 320
    Top = 449
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 320
    Top = 481
  end
  object ActionList2: TActionList
    Images = dmRemittance.ButtonImageList
    OnUpdate = ActionList2Update
    Left = 480
    Top = 305
    object acSavePayments: TAction
      Caption = 'Save Payments'
      Hint = 'Save Payments'
      ImageIndex = 0
      OnExecute = acSavePaymentsExecute
    end
    object acCancelPayments: TAction
      Caption = 'Cancel Payments'
      Hint = 'Cancel Payments'
      ImageIndex = 1
      OnExecute = acCancelPaymentsExecute
    end
  end
  object qryGetPaymentID: TFDQuery
    AfterPost = qryGetPaymentIDAfterPost
    Connection = dmRemittance.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT MAX(ID) + 1 AS PaymentID '
      'FROM CustomerPayment')
    Left = 760
    Top = 377
  end
  object dsGetPaymentID: TDataSource
    DataSet = qryGetPaymentID
    Left = 760
    Top = 417
  end
  object updPayments: TFDCommand
    Connection = dmRemittance.conMPCS
    CommandText.Strings = (
      'DECLARE @PAYMENTSID INT = :PaymentsID'
      'DECLARE @PAYMENTID INT = :PaymentID'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @APPLICATIONID INT = :ApplicationID'
      'DECLARE @AMOUNT MONEY = :Amount'
      'DECLARE @USERID VARCHAR(50) = :UserID;'
      ''
      'WITH periodsales AS ('
      #9'SELECT @PAYMENTSID AS PaymentsID'
      #9#9',@PAYMENTID AS PaymentID'
      #9#9',@PRODUCTLINEID AS ProductLineID'
      #9#9',@PRODUCTID AS ProductID'
      #9#9',@APPLICATIONID AS ApplicationID'
      #9#9',@AMOUNT AS Amount'
      #9#9',@USERID AS UserID'
      #9')'
      ''
      ' MERGE CustomerPayments su'
      ' USING periodsales sa'
      #9'ON su.ID = sa.PaymentsID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE'
      #9#9'SET '
      #9#9#9' su.ProductID = sa.ProductID'
      #9#9#9',su.ApplicationID = sa.ApplicationID'
      #9#9#9',su.Amount = sa.Amount'
      #9#9#9',su.LoggedBy = sa.UserID'
      #9#9#9',su.LoggedDate = GETDATE()'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (PaymentID, ProductLineID, ProductID, ApplicationID, Amo' +
        'unt, LoggedBy, LoggedDate)'
      
        #9'VALUES (sa.PaymentID, 1, sa.ProductID, sa.ApplicationID, sa.Amo' +
        'unt, sa.UserID, GETDATE());'
      '')
    ParamData = <
      item
        Name = 'PAYMENTSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        ParamType = ptInput
      end
      item
        Name = 'PRODUCTID'
        ParamType = ptInput
      end
      item
        Name = 'APPLICATIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AMOUNT'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 112
    Top = 513
  end
  object qryBuilderProjectIDs: TFDQuery
    Connection = dmRemittance.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT P.BuilderProjectID'
      'FROM ProductProjects P '
      'WHERE P.BuilderID = :ContractorID'
      'ORDER BY P.BuilderProjectID'
      '')
    Left = 288
    Top = 529
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsBuilderProjectIDs: TDataSource
    DataSet = qryBuilderProjectIDs
    Left = 320
    Top = 529
  end
end
