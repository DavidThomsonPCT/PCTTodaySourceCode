object frmProjectBidRevisionDEF: TfrmProjectBidRevisionDEF
  Left = 0
  Top = 0
  Caption = 'Project Proposal Revision'
  ClientHeight = 822
  ClientWidth = 765
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 765
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 705
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 151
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
      object ToolButton2: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
    object btnBidIncrement: TcxButton
      Left = 170
      Top = 9
      Width = 120
      Height = 25
      Action = acIncrement
      Caption = 'Copy to New Rev'
      TabOrder = 1
      Visible = False
    end
    object btnPlans: TcxButton
      Left = 572
      Top = 9
      Width = 120
      Height = 25
      Action = acPlans
      TabOrder = 2
    end
    object btnBaseInfo: TcxButton
      Left = 335
      Top = 9
      Width = 120
      Height = 25
      Caption = 'Project Base Details'
      TabOrder = 3
      OnClick = btnBaseInfoClick
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 514
    Width = 765
    Height = 308
    Align = alBottom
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
    TabOrder = 1
    ExplicitWidth = 705
    object grdPlans: TcxGrid
      Left = 1
      Top = 24
      Width = 757
      Height = 277
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 697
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
        Bands = <
          item
            Caption = 'Plan Information'
          end
          item
            Caption = 'Project Information'
            Width = 324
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
          Caption = 'Plan'
          DataBinding.FieldName = 'PlanID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Plan'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPlans
          Properties.ReadOnly = True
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
          Width = 56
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
          Width = 72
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
          Width = 52
          Position.BandIndex = 1
          Position.ColIndex = 2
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
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 56
          Position.BandIndex = 1
          Position.ColIndex = 3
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
          Width = 64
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
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 765
    Height = 473
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Bid Revision'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 705
    object lbRevisionType: TcxLabel
      Left = 45
      Top = 53
      Caption = 'Proposal Rev'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 117
    end
    object edtBidRevision: TcxDBCurrencyEdit
      Left = 123
      Top = 52
      DataBinding.DataField = 'BidRevision'
      DataBinding.DataSource = dsRevision
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 1
      Properties.DisplayFormat = '0.0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object cxLabel2: TcxLabel
      Left = 40
      Top = 82
      Caption = 'Proposal Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 117
    end
    object edtBidDate: TcxDBDateEdit
      Left = 123
      Top = 81
      DataBinding.DataField = 'BidDate'
      DataBinding.DataSource = dsRevision
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 5
      Width = 121
    end
    object cxLabel13: TcxLabel
      Left = 25
      Top = 111
      Caption = 'Proposal Sent By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 117
    end
    object cbBidSentBy: TcxDBLookupComboBox
      Left = 123
      Top = 110
      DataBinding.DataField = 'BidSentBy'
      DataBinding.DataSource = dsRevision
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'EmployeeID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSentBy
      TabOrder = 7
      Width = 121
    end
    object cxLabel3: TcxLabel
      Left = 20
      Top = 140
      Caption = 'Proposal Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 117
    end
    object edtBidAmount: TcxDBCurrencyEdit
      Left = 123
      Top = 139
      DataBinding.DataField = 'BidAmount'
      DataBinding.DataSource = dsRevision
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      TabOrder = 9
      Width = 121
    end
    object cxLabel11: TcxLabel
      Left = 344
      Top = 136
      Caption = 'Builder Initials'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 422
    end
    object edtBuilderInitials: TcxTextEdit
      Left = 428
      Top = 135
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 80
    end
    object cxLabel4: TcxLabel
      Left = 52
      Top = 169
      Caption = 'Proposal LF'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 117
    end
    object edtBidLF: TcxDBCurrencyEdit
      Left = 123
      Top = 168
      DataBinding.DataField = 'BidLF'
      DataBinding.DataSource = dsRevision
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 13
      Width = 121
    end
    object cxLabel12: TcxLabel
      Left = 342
      Top = 165
      Caption = 'Project Initials'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 420
    end
    object edtProjectAbbr: TcxTextEdit
      Left = 428
      Top = 164
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 80
    end
    object cxLabel10: TcxLabel
      Left = 32
      Top = 198
      Caption = 'Proposal Status'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 16
      AnchorX = 117
    end
    object cbStatus: TcxDBComboBox
      Left = 123
      Top = 197
      DataBinding.DataField = 'Status'
      DataBinding.DataSource = dsRevision
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Active'
        'Approved'
        'Declined')
      TabOrder = 17
      Width = 121
    end
    object cxLabel5: TcxLabel
      Left = 19
      Top = 227
      Caption = 'Architectural Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 18
      AnchorX = 117
    end
    object cbArchitectDesignerPlansID: TcxDBLookupComboBox
      Left = 123
      Top = 226
      DataBinding.DataField = 'ArchitectDesignerPlansID'
      DataBinding.DataSource = dsRevision
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FileName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsArchitectDesignerPlans
      TabOrder = 19
      Width = 385
    end
    object cxLabel6: TcxLabel
      Left = 50
      Top = 256
      Caption = 'Take Off Set'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 117
    end
    object edtTakeOffSet: TDBEdit
      Left = 123
      Top = 255
      Width = 537
      Height = 23
      DataField = 'TakeOffSet'
      DataSource = dsRevision
      TabOrder = 21
      OnDblClick = edtTakeOffSetDblClick
      OnMouseEnter = edtTakeOffSetMouseEnter
      OnMouseLeave = edtTakeOffSetMouseLeave
    end
    object cxLabel7: TcxLabel
      Left = 67
      Top = 285
      Caption = 'Proposal'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      AnchorX = 117
    end
    object edtFileName: TcxDBTextEdit
      Left = 123
      Top = 284
      DataBinding.DataField = 'FileName'
      DataBinding.DataSource = dsRevision
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 537
    end
    object btnCopy: TcxButton
      Left = 681
      Top = 283
      Width = 42
      Height = 25
      Hint = 'Copy File Name to ClipBoard'
      OptionsImage.ImageIndex = 41
      OptionsImage.Images = dmProdSchedule.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 24
      OnClick = btnCopyClick
    end
    object cxLabel9: TcxLabel
      Left = 11
      Top = 314
      Caption = 'Proposal File Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 25
      AnchorX = 117
    end
    object edtProposal: TDBEdit
      Left = 123
      Top = 313
      Width = 600
      Height = 23
      DataField = 'Proposal'
      DataSource = dsRevision
      TabOrder = 26
      OnDblClick = edtTakeOffSetDblClick
      OnMouseEnter = edtTakeOffSetMouseEnter
      OnMouseLeave = edtTakeOffSetMouseLeave
    end
    object cxLabel8: TcxLabel
      Left = 25
      Top = 338
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 27
      AnchorX = 88
    end
    object mComments: TcxDBMemo
      Left = 25
      Top = 356
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsRevision
      Properties.ScrollBars = ssBoth
      TabOrder = 28
      Height = 106
      Width = 698
    end
    object cxLabel14: TcxLabel
      Left = 39
      Top = 24
      Caption = 'Proposal Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 117
    end
    object cbRevisionType: TcxDBComboBox
      Left = 123
      Top = 23
      DataBinding.DataField = 'RevisionType'
      DataBinding.DataSource = dsRevision
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Proposal'
        'Value Engineering')
      Properties.OnChange = cbRevisionTypePropertiesChange
      TabOrder = 1
      Width = 121
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 516
    Top = 8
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
    object acIncrement: TAction
      Caption = 'Create Bid Increment'
      Hint = 'Add a Bid Revision # Increment'
      OnExecute = acIncrementExecute
    end
    object acNew: TAction
      Caption = 'New'
      Hint = 'Create a New Revision'
      ImageIndex = 35
      OnExecute = acNewExecute
    end
    object acPlans: TAction
      Caption = 'Plans'
      Hint = 'View/Create Plans'
      OnExecute = acPlansExecute
    end
  end
  object datRevision: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datRevisionBeforePost
    AfterPost = datRevisionAfterPost
    OnNewRecord = datRevisionNewRecord
    CommandText = 'SELECT *'#13#10'FROM ProjectBidRevisions'#13#10'WHERE ID = :BidRevisionID'
    Parameters = <
      item
        Name = 'BidRevisionID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 288
    Top = 104
  end
  object dsRevision: TDataSource
    DataSet = datRevision
    Left = 328
    Top = 104
  end
  object qryNextRevision: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT =  :JobID'#13#10'DECLARE @MAJOR BIT =  :Major'#13#10#13#10'DE' +
      'CLARE @NEXTREVISION INT'#13#10#13#10'SELECT @NEXTREVISION = MAX(BidRevisio' +
      'n)'#13#10'FROM ProjectBidRevisions'#13#10'WHERE JobID = @JOBID'#13#10#13#10'IF @MAJOR ' +
      '= 1'#13#10'BEGIN'#13#10#9'SELECT CASE WHEN @NEXTREVISION IS NULL THEN 0 ELSE ' +
      '@NEXTREVISION + 1 END AS NextBidRevision'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SEL' +
      'ECT CASE WHEN @NEXTREVISION IS NULL THEN 0 ELSE @NEXTREVISION + ' +
      '0.1 END AS NextBidRevision'#13#10'END'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Major'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 408
    Top = 72
  end
  object qryArchitectDesignerPlans: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',PlanType'#13#10#9',DocumentName'#13#10#9',FileName'#13#10#9',Do' +
      'cumentDate'#13#10#9',LinkToDocument'#13#10#9',Comments'#13#10'FROM ArchitectDesigner' +
      'Plans'#13#10'WHERE PlanType = '#39'Architectural'#39#13#10#9'AND JobID = :JobID'#13#10#9'A' +
      'ND CancelledDate IS NULL'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 536
    Top = 169
  end
  object dsArchitectDesignerPlans: TDataSource
    DataSet = qryArchitectDesignerPlans
    Left = 568
    Top = 169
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
    Left = 536
    Top = 65
  end
  object updCustomTeamLog: TADOCommand
    CommandText = 
      'DECLARE'#9'@JOBNUM INT = :JobID'#13#10'DECLARE'#9'@BIDSUBMITTED DATETIME = :' +
      'BidDate'#13#10'DECLARE'#9'@BIDAMOUNT MONEY = :BidAmount'#13#10'DECLARE'#9'@LFBID I' +
      'NT = :BidLF'#13#10'DECLARE'#9'@BIDBY VARCHAR(50) = :BidBy'#13#10#13#10';WITH Projec' +
      'tBid AS ('#13#10#9'SELECT '#13#10#9#9' @JOBNUM AS JobID'#13#10#9#9',@BIDSUBMITTED AS Bi' +
      'dSubmitted'#13#10#9#9',@BIDAMOUNT AS BidAmount'#13#10#9#9',@LFBID AS BidLF'#13#10#9#9',@' +
      'BIDBY AS BidBy'#13#10#9')'#13#10#13#10' MERGE customteamlog su'#13#10' USING ProjectBid' +
      ' sa'#13#10#9'ON su.JobNum = sa.JobID'#13#10' WHEN MATCHED '#13#10#9'THEN'#13#10#9#9'UPDATE'#13#10 +
      #9#9'SET '#13#10#9#9#9' su.BidSubmitted = sa.BidSubmitted'#13#10#9#9#9',su.BidAmount=' +
      ' sa.BidAmount'#13#10#9#9#9',su.LFBid = sa.BidLF'#13#10#9#9#9',su.BidBy = sa.BidBy'#13 +
      #10#13#10' WHEN NOT MATCHED BY TARGET THEN'#13#10#9'INSERT (Jobnum, BidSubmitt' +
      'ed, BidAmount, LFBid, BidBy)'#13#10#9'VALUES (sa.JobID, sa.BidSubmitted' +
      ', sa.BidAmount, sa.BidLF, sa.BidBy);'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end
      item
        Name = 'BidDate'
        Size = -1
        Value = Null
      end
      item
        Name = 'BidAmount'
        Size = -1
        Value = Null
      end
      item
        Name = 'BidLF'
        Size = -1
        Value = Null
      end
      item
        Name = 'BidBy'
        Size = -1
        Value = Null
      end>
    Left = 200
    Top = 329
  end
  object qryBidRevisionExists: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS BidRevisionCount'#13#10'FROM ProjectBidRevisions'#13#10'W' +
      'HERE JobID = :JobID'#13#10#9'AND BidRevision = :BidRevision'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'BidRevision'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 392
    Top = 329
  end
  object datPlanBids: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'DECLARE @PROJECTID INT = :ProjectID '#13#10'DECLARE @BIDDATE DATETIME ' +
      '= :BidDate'#13#10'DECLARE @BIDREVISIONID INT = :BidRevisionID '#13#10#13#10'IF @' +
      'BIDDATE IS NULL'#13#10'BEGIN'#13#10#9'SELECT B.*'#13#10#9#9',P.SQFT'#13#10#9#9',P.PlanUsedCou' +
      'nt'#13#10#9'FROM ProjectPlanBidRevisions B'#13#10#9#9'INNER JOIN ProjectPlans P' +
      ' ON P.ID = B.PlanID'#13#10#9'WHERE BidRevisionID = @BIDREVISIONID'#13#10#9#9'AN' +
      'D B.PlanID IN ('#13#10#9#9'SELECT ID'#13#10#9#9'FROM ProjectPlans P'#13#10#9#9'WHERE P.P' +
      'rojectID = @PROJECTID)'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SELECT B.*'#13#10#9#9',P.SQFT' +
      #13#10#9#9',P.PlanUsedCount'#13#10#9'FROM ProjectPlanBidRevisions B'#13#10#9#9'INNER J' +
      'OIN ProjectPlans P ON P.ID = B.PlanID'#13#10#9'WHERE BidRevisionID = @B' +
      'IDREVISIONID'#13#10#9#9'AND B.PlanID IN ('#13#10#9#9'SELECT ID'#13#10#9#9'FROM ProjectPl' +
      'ans P'#13#10#9#9'WHERE P.ProjectID = @PROJECTID'#13#10#9#9#9'AND (StartDate <= @B' +
      'IDDATE AND ISNULL(DiscontinuedDate,'#39'12/31/2999'#39') >= @BIDDATE) OR' +
      ' StartDate IS NULL)'#13#10'END'
    Parameters = <
      item
        Name = 'ProjectID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'BidDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'BidRevisionID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 67
      end>
    Left = 169
    Top = 632
  end
  object dsPlanBids: TDataSource
    DataSet = datPlanBids
    Left = 200
    Top = 632
  end
  object cmdCreatePlanBids: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID '#13#10'DECLARE @PROJECTID INT'#13#10#13#10'SET @PRO' +
      'JECTID = (SELECT ProjectID FROM PCJobData WHERE ID = @JOBID)'#13#10#13#10 +
      ';WITH bidsplans AS '#13#10#9'(SELECT P.ID AS PlanID'#13#10#9#9',B.BidRevisionID' +
      #13#10#9'FROM ProjectPlans P'#13#10#9#9'CROSS JOIN (SELECT ID AS BidRevisionID' +
      #13#10#9#9#9#9#9'FROM ProjectBidRevisions B '#13#10#9#9#9#9#9'WHERE JobID IN (SELECT ' +
      'ID FROM PCJobData WHERE PCProjectTypeID = 1 AND ProjectID = @PRO' +
      'JECTID)) B'#13#10#9'WHERE P.ProjectID = @PROJECTID)'#13#10#13#10'MERGE ProjectPla' +
      'nBidRevisions su'#13#10'USING bidsplans sa ON sa.PlanID = su.PlanID AN' +
      'D sa.BidRevisionID = su.BidRevisionID'#13#10'WHEN NOT MATCHED BY TARGE' +
      'T THEN '#13#10#9'INSERT (PlanID, BidRevisionID)'#13#10#9'VALUES (sa.PlanID, sa' +
      '.BidRevisionID);'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 425
    Top = 632
  end
  object qryPlans: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PROJECTID INT = :ProjectID '#13#10'DECLARE @BIDDATE DATETIME ' +
      '= :BidDate'#13#10#13#10'IF @BIDDATE IS NULL'#13#10'BEGIN'#13#10#9'SELECT *'#13#10#9'FROM Proje' +
      'ctPlans P'#13#10#9'WHERE P.ProjectID = @PROJECTID'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'S' +
      'ELECT *'#13#10#9'FROM ProjectPlans P'#13#10#9'WHERE P.ProjectID = @PROJECTID'#13#10 +
      #9#9'AND (CAST(StartDate AS DATE) <= CAST(@BIDDATE AS DATE) AND ISN' +
      'ULL(CAST(DiscontinuedDate AS DATE),'#39'12/31/2999'#39') >= CAST(@BIDDAT' +
      'E AS DATE)) OR StartDate IS NULL'#13#10'END'
    Parameters = <
      item
        Name = 'ProjectID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'BidDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 57
    Top = 640
  end
  object dsPlans: TDataSource
    DataSet = qryPlans
    Left = 113
    Top = 640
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
    Left = 632
    Top = 65
  end
  object cmdCopyToNew: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CommandText = 
      'DECLARE @BIDREVISIONID INT = :BidRevisionID'#13#10'DECLARE @JOBID INT'#13 +
      #10'DECLARE @NEXTREVISION FLOAT'#13#10'DECLARE @OLDREVISION FLOAT'#13#10'DECLAR' +
      'E @NEWBIDREVISIONID INT'#13#10'DECLARE @FILENAME VARCHAR(500)'#13#10#13#10'SELEC' +
      'T @JOBID = JobID, @OLDREVISION = BidRevision, @FILENAME = [FileN' +
      'ame] FROM ProjectBidRevisions WHERE ID = @BIDREVISIONID'#13#10#13#10'SELEC' +
      'T @NEXTREVISION = MAX(BidRevision)'#13#10'FROM ProjectBidRevisions'#13#10'WH' +
      'ERE JobID = @JOBID'#13#10#13#10'SET @NEXTREVISION = (SELECT CASE WHEN @NEX' +
      'TREVISION IS NULL THEN 0 ELSE @NEXTREVISION + 1 END)'#13#10#13#10'SET @FIL' +
      'ENAME = (SELECT CASE WHEN CHARINDEX('#39'Rev '#39'+CAST(@OLDREVISION AS ' +
      'VARCHAR(10)), @FILENAME) > 0 THEN'#13#10#9'REPLACE(@FILENAME, '#39'Rev '#39'+CA' +
      'ST(@OLDREVISION AS VARCHAR(10)), '#39'Rev '#39'+CAST(@NEXTREVISION AS VA' +
      'RCHAR(10))) ELSE @FILENAME END)'#13#10#13#10'INSERT INTO ProjectBidRevisio' +
      'ns'#13#10'       (JobID,BidRevision,BidDate,BidBy,BidAmount,BidLF,Arch' +
      'itectDesignerPlansID,TakeOffSet,Proposal,Comments,[FileName],Cha' +
      'ngeOrderID)'#13#10'SELECT JobID,@NEXTREVISION AS BidRevision,BidDate,B' +
      'idBy,BidAmount,BidLF,ArchitectDesignerPlansID,TakeOffSet,Proposa' +
      'l,Comments,@FILENAME AS [Filename],ChangeOrderID'#13#10'FROM ProjectBi' +
      'dRevisions'#13#10'WHERE ID = @BIDREVISIONID'#13#10#13#10'SET @NEWBIDREVISIONID =' +
      ' @@IDENTITY'#13#10#13#10'INSERT INTO ProjectPlanBidRevisions'#13#10#9'(PlanID,Bid' +
      'RevisionID,CabinetLF,UnitPrice,HomeSqft,NumberOfUnits)'#13#10'SELECT P' +
      'lanID,@NEWBIDREVISIONID AS BidRevisionID,CabinetLF,UnitPrice,Hom' +
      'eSqft,NumberOfUnits'#13#10'FROM ProjectPlanBidRevisions'#13#10'WHERE BidRevi' +
      'sionID = @BIDREVISIONID'#13#10#13#10'INSERT INTO ProjectBidBaseHouseInfo '#13 +
      #10#9'(BidRevisionID,InteriorMaterial,ExteriorMaterial,ExteriorFinis' +
      'h,DoorStyle,HingesSlides,Hardware,CrownMolding,DrawerBoxes,Featu' +
      'resComment)'#13#10'SELECT @NEWBIDREVISIONID AS BidRevisionID,InteriorM' +
      'aterial,ExteriorMaterial,ExteriorFinish,DoorStyle,HingesSlides,H' +
      'ardware,CrownMolding,DrawerBoxes,FeaturesComment '#13#10'FROM ProjectB' +
      'idBaseHouseInfo'#13#10'WHERE BidRevisionID = @BIDREVISIONID'#13#10#13#10'SELECT ' +
      '@JOBID AS JobID, @NEXTREVISION AS BidRevision'#13#10
    Parameters = <
      item
        Name = 'BidRevisionID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 296
    Top = 393
  end
  object updBidStatus: TADOCommand
    CommandText = 
      'DECLARE @ID INT = :ID'#13#10'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @STA' +
      'TUS VARCHAR(20) = :Status'#13#10#13#10'UPDATE ProjectBidRevisions SET [Sta' +
      'tus] = NULL WHERE JobID = @JOBID AND [Status] = @STATUS'#13#10'UPDATE ' +
      'ProjectBidRevisions SET [Status] = @STATUS WHERE ID = @ID'#13#10
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'ID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Status'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 72
    Top = 417
  end
  object qrySentBy: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT D.EmployeeID'#13#10#9',EL.FullName'#13#10'FROM DesEngDeptEmployees D'#13#10 +
      #9'INNER JOIN HR.dbo.vEmployeeList EL ON EL.ID = D.EmployeeID'#13#10'WHE' +
      'RE D.DepartmentID = 11'#13#10'ORDER BY EL.FullName'
    Parameters = <>
    Left = 288
    Top = 177
  end
  object dsSentBy: TDataSource
    DataSet = qrySentBy
    Left = 328
    Top = 177
  end
end
