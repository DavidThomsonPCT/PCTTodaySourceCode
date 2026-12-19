object frmChangeOrderDEF: TfrmChangeOrderDEF
  Left = 0
  Top = 0
  Caption = 'Change Order Entry'
  ClientHeight = 815
  ClientWidth = 708
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 708
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      708
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
    object btnCancelChangeOrder: TcxButton
      Left = 591
      Top = 9
      Width = 100
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelChangeOrderClick
    end
    object btnAddBaseHouse: TcxButton
      Left = 272
      Top = 9
      Width = 100
      Height = 25
      Caption = 'Base House'
      Enabled = False
      TabOrder = 2
      OnClick = btnAddBaseHouseClick
    end
    object btnPlans: TcxButton
      Left = 134
      Top = 9
      Width = 100
      Height = 25
      Caption = 'Plans'
      TabOrder = 3
      OnClick = btnPlansClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 708
    Height = 528
    Align = alTop
    TabOrder = 1
    DesignSize = (
      708
      528)
    object cxLabel2: TcxLabel
      Left = 29
      Top = 43
      Caption = 'Builder Initials'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      AnchorX = 107
    end
    object cxLabel4: TcxLabel
      Left = 79
      Top = 132
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 107
    end
    object cxLabel5: TcxLabel
      Left = 81
      Top = 220
      Caption = 'Link'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 107
    end
    object edtBuilderInitials: TcxTextEdit
      Left = 113
      Top = 42
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 80
    end
    object edtDocumentDate: TcxDBDateEdit
      Left = 113
      Top = 131
      DataBinding.DataField = 'DocumentDate'
      DataBinding.DataSource = dsChangeOrder
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 6
      Width = 121
    end
    object hlLinkToDocument: TcxDBHyperLinkEdit
      Left = 113
      Top = 219
      DataBinding.DataField = 'LinkToDocument'
      DataBinding.DataSource = dsChangeOrder
      Properties.Alignment.Horz = taLeftJustify
      Properties.UsePrefix = upNever
      TabOrder = 10
      Width = 438
    end
    object cxLabel6: TcxLabel
      Left = 50
      Top = 190
      Caption = 'File Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 16
      AnchorX = 107
    end
    object edtFileName: TcxDBTextEdit
      Left = 113
      Top = 189
      DataBinding.DataField = 'FileName'
      DataBinding.DataSource = dsChangeOrder
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 390
    end
    object mComments: TcxDBMemo
      Left = 9
      Top = 268
      Anchors = [akLeft, akTop, akRight]
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsChangeOrder
      Properties.ScrollBars = ssVertical
      TabOrder = 11
      Height = 110
      Width = 691
    end
    object cxLabel7: TcxLabel
      Left = 9
      Top = 249
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 72
    end
    object cxLabel8: TcxLabel
      Left = 29
      Top = 74
      Caption = 'Project Initials'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 18
      AnchorX = 107
    end
    object edtProjectAbbr: TcxTextEdit
      Left = 113
      Top = 73
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 80
    end
    object btnCopy: TcxButton
      Left = 509
      Top = 188
      Width = 42
      Height = 25
      Hint = 'Copy File Name to ClipBoard'
      OptionsImage.ImageIndex = 41
      OptionsImage.Images = dmProdSchedule.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 9
      OnClick = btnCopyClick
    end
    object cxLabel1: TcxLabel
      Left = 76
      Top = 14
      Caption = 'CO #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 19
      AnchorX = 107
    end
    object edtVersion: TcxDBCurrencyEdit
      Left = 113
      Top = 13
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsChangeOrder
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 80
    end
    object cxLabel3: TcxLabel
      Left = 9
      Top = 388
      Caption = 'Applied Lots Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 141
    end
    object mAppliedLotsComments: TcxDBMemo
      Left = 9
      Top = 407
      Anchors = [akLeft, akTop, akRight]
      DataBinding.DataField = 'AppliedLotsComments'
      DataBinding.DataSource = dsChangeOrder
      Properties.ScrollBars = ssVertical
      TabOrder = 12
      Height = 110
      Width = 691
    end
    object cxLabel9: TcxLabel
      Left = 39
      Top = 161
      Caption = 'Bid Revision'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 21
      AnchorX = 107
    end
    object cbBidRevisionID: TcxDBLookupComboBox
      Left = 113
      Top = 160
      DataBinding.DataField = 'BidRevisionID'
      DataBinding.DataSource = dsChangeOrder
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FileName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBidRevision
      Properties.OnChange = cbBidRevisionIDPropertiesChange
      TabOrder = 7
      Width = 438
    end
    object cxLabel10: TcxLabel
      Left = 74
      Top = 103
      Caption = 'Stage'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      AnchorX = 107
    end
    object cbStage: TcxDBComboBox
      Left = 113
      Top = 102
      DataBinding.DataField = 'Stage'
      DataBinding.DataSource = dsChangeOrder
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Proposal Sent'
        'Received'
        'Approved')
      Properties.OnChange = cbStagePropertiesChange
      Properties.OnCloseUp = cbStagePropertiesCloseUp
      TabOrder = 3
      Width = 121
    end
    object edtStageChangedDate: TcxDBDateEdit
      Left = 272
      Top = 102
      DataBinding.DataField = 'StageChangedDate'
      DataBinding.DataSource = dsChangeOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 121
    end
    object edtStageChangedBy: TcxDBTextEdit
      Left = 446
      Top = 102
      DataBinding.DataField = 'StageChangedBy'
      DataBinding.DataSource = dsChangeOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 105
    end
    object cxLabel11: TcxLabel
      Left = 423
      Top = 103
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 23
      AnchorX = 440
    end
    object cxLabel12: TcxLabel
      Left = 399
      Top = 14
      Caption = 'Cancelled Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 24
      AnchorX = 482
    end
    object edtCancelledDate: TcxDBDateEdit
      Left = 488
      Top = 13
      DataBinding.DataField = 'CancelledDate'
      DataBinding.DataSource = dsChangeOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 25
      Width = 121
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 569
    Width = 708
    Height = 246
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Plan / Project Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdPlans: TcxGrid
      Left = 1
      Top = 24
      Width = 700
      Height = 215
      Align = alClient
      TabOrder = 0
      object btvPlans: TcxGridDBBandedTableView
        OnEditing = btvPlansEditing
        DataController.DataSource = dsPlanBids
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'PlanID;BidRevisionID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = btvPlansPlanID
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = btvPlansNumberOfUnits
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = btvPlansTotalLF
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = btvPlansTotalPrice
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = btvPlansAnotherLFPrice
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Position = spFooter
            Column = btvPlansSqFtCost
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = btvPlansTotalSqFt
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = btvPlansHomeSqft
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = btvPlansPlanID
          end
          item
            Format = ',0'
            Kind = skSum
            Column = btvPlansNumberOfUnits
          end
          item
            Format = ',0'
            Kind = skSum
            Column = btvPlansTotalLF
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = btvPlansTotalPrice
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = btvPlansAnotherLFPrice
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = btvPlansSqFtCost
          end
          item
            Format = ',0'
            Kind = skSum
            Column = btvPlansTotalSqFt
          end
          item
            Format = ',0'
            Kind = skSum
            Column = btvPlansHomeSqft
          end>
        DataController.Summary.OnAfterSummary = btvPlansDataControllerSummaryAfterSummary
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnCustomDrawColumnHeader = btvPlansCustomDrawColumnHeader
        Bands = <
          item
            Caption = 'Plan Information'
          end
          item
            Caption = 'Project Information'
            Width = 266
          end>
        object btvPlansBidRevisionID: TcxGridDBBandedColumn
          Caption = 'Bid Revision ID'
          DataBinding.FieldName = 'BidRevisionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvPlansPlanID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvPlansCabinetLF: TcxGridDBBandedColumn
          Caption = 'Cab LF'
          DataBinding.FieldName = 'CabinetLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.styBuilderApproved
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvPlansLFPrice: TcxGridDBBandedColumn
          Caption = 'LF Price'
          DataBinding.ValueType = 'Currency'
          DataBinding.Expression = #1'[Unit Price]/[Cab LF]'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object btvPlansUnitPrice: TcxGridDBBandedColumn
          Caption = 'Unit Price'
          DataBinding.FieldName = 'UnitPrice'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmProdSchedule.styBuilderApproved
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object btvPlansHomeSqft: TcxGridDBBandedColumn
          Caption = 'Home SqFt'
          DataBinding.FieldName = 'SQFT'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object btvPlansNumberOfUnits: TcxGridDBBandedColumn
          Caption = '# of Units'
          DataBinding.FieldName = 'PlanUsedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 6
          Position.RowIndex = 0
        end
        object btvPlansTotalLF: TcxGridDBBandedColumn
          Caption = 'Total LF'
          DataBinding.ValueType = 'Integer'
          DataBinding.Expression = #1'[Cab LF]*[# of Units]'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvPlansTotalPrice: TcxGridDBBandedColumn
          Caption = 'Total Price'
          DataBinding.ValueType = 'Currency'
          DataBinding.Expression = #1'[# of Units]*[Unit Price]'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 1
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvPlansAnotherLFPrice: TcxGridDBBandedColumn
          Caption = 'LF Price'
          DataBinding.ValueType = 'Currency'
          DataBinding.Expression = #1'[LF Price]'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 1
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvPlansSqFtCost: TcxGridDBBandedColumn
          Caption = 'SqFt Cost'
          DataBinding.ValueType = 'Currency'
          DataBinding.Expression = #1'[Unit Price]/[Home SqFt]'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0.00;($,0.00)'
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 1
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object btvPlansTotalSqFt: TcxGridDBBandedColumn
          Caption = 'Total SqFt'
          DataBinding.ValueType = 'Integer'
          DataBinding.Expression = #1'[Home SqFt]*[# of Units]'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 1
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
      end
      object lvPlans: TcxGridLevel
        GridView = btvPlans
      end
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 220
    Top = 48
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datChangeOrder: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datChangeOrderAfterOpen
    BeforePost = datChangeOrderBeforePost
    AfterPost = datChangeOrderAfterPost
    OnNewRecord = datChangeOrderNewRecord
    CommandText = 'SELECT *'#13#10'FROM ChangeOrders'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 296
    Top = 72
  end
  object dsChangeOrder: TDataSource
    DataSet = datChangeOrder
    Left = 328
    Top = 72
  end
  object qryNextVersion: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10'DECLARE @NEXTVERSION INT'#13#10#13#10'SELEC' +
      'T @NEXTVERSION = MAX([Version])'#13#10'FROM ChangeOrders'#13#10'WHERE JobID ' +
      '= @JOBID'#13#10#13#10'SELECT ISNULL(@NEXTVERSION,0) + 1 AS NextVersion'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 488
    Top = 88
  end
  object qryBidRevisions: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProjectBidRevisions'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 280
    Top = 345
  end
  object dsBidRevision: TDataSource
    DataSet = qryBidRevisions
    Left = 344
    Top = 345
  end
  object qryJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT ProjectID'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 64
    Top = 345
  end
  object qryPlanCount: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ID) AS PlanCount'#13#10'FROM ProjectPlans'#13#10'WHERE ProjectI' +
      'D = :ProjectID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 168
    Top = 345
  end
  object qryBaseHouseCount: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS BaseHouseCount'#13#10'FROM ProjectContractAddendum'#13 +
      #10'WHERE ProjectID = :ProjectID'#13#10#9
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 168
    Top = 401
  end
  object qryBuilderProjectInitials: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    AfterOpen = qryBuilderProjectInitialsAfterOpen
    CommandText = 
      'SELECT PD.JobID'#13#10#9',PD.ProjectAbbr'#13#10#9',C.BuilderInitials'#13#10'FROM PCP' +
      'rojectData PD'#13#10#9'INNER JOIN (SELECT ID, ContractorID FROM PCJobDa' +
      'ta) JD ON JD.ID = PD.JobID'#13#10#9'LEFT OUTER JOIN (SELECT ID, Builder' +
      'Initials FROM Contractor) C ON C.ID = JD.ContractorID'#13#10'WHERE Job' +
      'ID = :JobID'
    Parameters = <
      item
        Name = 'JoBID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 504
    Top = 321
  end
  object qryPlanBids: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT B.*'#13#10#9',P.[Plan]'#13#10#9',P.SQFT'#13#10#9',P.PlanUsedCount'#13#10'FROM Projec' +
      'tPlanBidRevisions B'#13#10#9'INNER JOIN ProjectPlans P ON P.ID = B.Plan' +
      'ID'#13#10'WHERE B.BidRevisionID = :BidRevisionID'
    Parameters = <
      item
        Name = 'BidRevisionID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 67
      end>
    Left = 201
    Top = 504
  end
  object dsPlanBids: TDataSource
    DataSet = qryPlanBids
    Left = 264
    Top = 504
  end
end
