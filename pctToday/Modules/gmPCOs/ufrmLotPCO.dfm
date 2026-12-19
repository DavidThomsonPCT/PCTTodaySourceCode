object frmLotPCO: TfrmLotPCO
  Left = 0
  Top = 0
  Caption = 'Lot PCO'
  ClientHeight = 608
  ClientWidth = 1399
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1399
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 258
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmPCOs.ButtonImageList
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
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 94
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 133
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 180
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 219
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1399
    Height = 123
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 45
      Top = 27
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 77
    end
    object cxLabel2: TcxLabel
      Left = 168
      Top = 208
      Caption = 'cxLabel2'
      TabOrder = 1
    end
    object cxLabel3: TcxLabel
      Left = 46
      Top = 55
      Caption = 'Lot #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 77
    end
    object cxLabel4: TcxLabel
      Left = 50
      Top = 84
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 77
    end
    object cxLabel5: TcxLabel
      Left = 196
      Top = 27
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 221
    end
    object edtJobNum: TcxDBTextEdit
      Left = 83
      Top = 26
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 89
    end
    object edtPart: TcxDBTextEdit
      Left = 227
      Top = 26
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 57
    end
    object edtLotNum: TcxDBTextEdit
      Left = 83
      Top = 54
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 89
    end
    object edtPlan: TcxDBTextEdit
      Left = 83
      Top = 83
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 89
    end
    object cxLabel6: TcxLabel
      Left = 497
      Top = 84
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 514
    end
    object edtPCOLoggedBy: TcxDBTextEdit
      Left = 520
      Top = 83
      DataBinding.DataField = 'PCOLoggedBy'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 90
    end
    object edtPCOLoggedDate: TcxDBDateEdit
      Left = 520
      Top = 54
      DataBinding.DataField = 'PCOLoggedDate'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 90
    end
    object cxLabel7: TcxLabel
      Left = 486
      Top = 55
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 514
    end
    object cxLabel8: TcxLabel
      Left = 476
      Top = 27
      Caption = 'PCO #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      AnchorX = 514
    end
    object cbPCOID: TcxDBLookupComboBox
      Left = 520
      Top = 25
      DataBinding.DataField = 'PCOID'
      DataBinding.DataSource = dsProductionData
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'PCONumber'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPCONumbers
      Properties.OnChange = cbPCOIDPropertiesChange
      TabOrder = 14
      Width = 90
    end
    object cxLabel9: TcxLabel
      Left = 188
      Top = 55
      Caption = 'Stage'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 221
    end
    object edtFinalizedStage: TcxDBTextEdit
      Left = 227
      Top = 54
      DataBinding.DataField = 'FinalizedStage'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 190
    end
    object GroupBox1: TGroupBox
      Left = 632
      Top = 20
      Width = 721
      Height = 94
      Caption = 'Late Change'
      TabOrder = 17
      object cxLabel10: TcxLabel
        Left = 19
        Top = 15
        Caption = 'Requested Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 105
      end
      object cxLabel11: TcxLabel
        Left = 42
        Top = 44
        Caption = 'Comments'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 105
      end
      object cxLabel12: TcxLabel
        Left = 217
        Top = 15
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 234
      end
      object cxLabel13: TcxLabel
        Left = 365
        Top = 15
        Caption = 'Complete'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 421
      end
      object cxLabel14: TcxLabel
        Left = 534
        Top = 15
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 551
      end
      object edtLateChangeRequestDate: TcxDBDateEdit
        Left = 111
        Top = 14
        DataBinding.DataField = 'LateChangeRequestDate'
        DataBinding.DataSource = dsProductionData
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnChange = edtLateChangeRequestDatePropertiesChange
        TabOrder = 5
        Width = 90
      end
      object edtLateChangeCompleteDate: TcxDBDateEdit
        Left = 427
        Top = 14
        DataBinding.DataField = 'LateChangeCompleteDate'
        DataBinding.DataSource = dsProductionData
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnChange = edtLateChangeCompleteDatePropertiesChange
        TabOrder = 6
        Width = 90
      end
      object edtLateChangeRequestBy: TcxDBTextEdit
        Left = 240
        Top = 14
        DataBinding.DataField = 'LateChangeRequestBy'
        DataBinding.DataSource = dsProductionData
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 90
      end
      object edtLateChangeCompleteBy: TcxDBTextEdit
        Left = 557
        Top = 15
        DataBinding.DataField = 'LateChangeCompleteBy'
        DataBinding.DataSource = dsProductionData
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 90
      end
      object mLateChangeComments: TcxDBMemo
        Left = 111
        Top = 43
        DataBinding.DataField = 'LateChangeComments'
        DataBinding.DataSource = dsProductionData
        TabOrder = 9
        Height = 45
        Width = 536
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 164
    Width = 1399
    Height = 444
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'PCO'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdPCOs: TcxGrid
      Left = 1
      Top = 24
      Width = 1391
      Height = 413
      Align = alClient
      TabOrder = 0
      object tvPCOs: TcxGridDBTableView
        OnEditing = tvPCOsEditing
        DataController.DataSource = dsPCOs
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvPCOsLotsAffected
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPCOsPCONumber
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvPCOsLotsAffected
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPCOs.styOddRow
        OnCustomDrawColumnHeader = tvPCOsCustomDrawColumnHeader
        object tvPCOsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPCOsProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPCOsProjectName: TcxGridDBColumn
          Caption = 'Project Name'
          DataBinding.FieldName = 'ProjectName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
        object tvPCOsBuilder: TcxGridDBColumn
          DataBinding.FieldName = 'Builder'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 145
        end
        object tvPCOsPCONumber: TcxGridDBColumn
          Caption = 'PCO #'
          DataBinding.FieldName = 'PCONumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvPCOsRequestDate: TcxGridDBColumn
          Caption = 'Requested Date'
          DataBinding.FieldName = 'RequestDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvPCOsRequestCompleteDate: TcxGridDBColumn
          Caption = 'Requested Complete Date'
          DataBinding.FieldName = 'RequestCompleteDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvPCOsDescription: TcxGridDBColumn
          Caption = 'PCO Description'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvPCOsCaption1: TcxGridDBColumn
          DataBinding.FieldName = 'Caption1'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPCOsCaption2: TcxGridDBColumn
          DataBinding.FieldName = 'Caption2'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPCOsCaption3: TcxGridDBColumn
          DataBinding.FieldName = 'Caption3'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPCOsCaption4: TcxGridDBColumn
          DataBinding.FieldName = 'Caption4'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPCOsCaption5: TcxGridDBColumn
          DataBinding.FieldName = 'Caption5'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPCOsCaption6: TcxGridDBColumn
          DataBinding.FieldName = 'Caption6'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPCOsCaption7: TcxGridDBColumn
          DataBinding.FieldName = 'Caption7'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPCOsLotsAffected: TcxGridDBColumn
          Caption = '# of Lots Affected'
          DataBinding.FieldName = 'LotsAffected'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPCOsFolderLink: TcxGridDBColumn
          Caption = 'PCO Folder Link'
          DataBinding.FieldName = 'FolderLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.UsePrefix = upNever
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPCOsCompleteDate: TcxGridDBColumn
          Caption = 'Complete Date'
          DataBinding.FieldName = 'CompleteDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvPCOs: TcxGridLevel
        GridView = tvPCOs
      end
    end
  end
  object alDB: TActionList
    Images = dmPCOs.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 328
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
    end
  end
  object qryJobInfo: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',PP.ProjectName'
      #9',JD.Lot_Num'
      #9',JD.Shipped'
      #9',PL.[Plan]'
      #9',PCO.PCONumber'
      #9',PD.PCOID'
      #9',PD.PCOLoggedBy'
      #9',PD.PCOLoggedDate'
      #9',JD.pd_Release'
      #9',JD.pd_BuildSequence'
      #9',JD.Committed_Delivery_Date'
      #9',CASE '
      #9#9'WHEN JD.Shipped IS NOT NULL THEN '#39'7 - Shipped'#39
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39'6 - Manufacturing'#39
      
        #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN '#39'5 - Green Fol' +
        'der Complete'#39
      
        #9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND JD.pd_POApproval I' +
        'S NOT NULL THEN '#39'4 - Order Processing'#39
      
        #9#9'WHEN JD.Final_Field_Measure IS NULL AND JD.pd_POApproval IS NO' +
        'T NULL THEN '#39'3 - Selections Complete'#39
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Relea' +
        'sed'#39
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unrelease' +
        'd'#39
      #9'ELSE '#39'No Stage'#39' END AS FinalizedStage'
      'FROM PCJobData JD'
      #9'INNER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProjectPlans PL ON PL.ID = PD.PlanID'
      #9'LEFT OUTER JOIN PCOs PCO ON PCO.ID = PD.PCOID'
      'WHERE JD.ID = :JobID'
      ''
      '')
    Left = 400
    Top = 6
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 432
    Top = 6
  end
  object datProductionData: TFDQuery
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JobID'
      #9',PCOID'
      #9',PCOLoggedBy'
      #9',PCOLoggedDate'
      #9',LateChangeRequestDate'
      #9',LateChangeRequestBy'
      #9',LateChangeCompleteDate'
      #9',LateChangeCompleteBy'
      #9',LateChangeComments'
      'FROM PCProductionData'
      'WHERE JobID = :JobID')
    Left = 376
    Top = 62
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProductionData: TDataSource
    DataSet = datProductionData
    Left = 376
    Top = 118
  end
  object qryPCONumbers: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'#9
      'FROM PCOs'
      'WHERE ProjectID = :ProjectID'
      'ORDER BY PCONumber DESC ')
    Left = 336
    Top = 255
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 31
      end>
  end
  object dsPCONumbers: TDataSource
    DataSet = qryPCONumbers
    Left = 368
    Top = 255
  end
  object qryPCOs: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectID'
      #9',PP.ProjectName'
      #9',P.PCONumber'
      #9',P.Description'
      #9',P.RequestDate'
      #9',P.RequestCompleteDate'
      
        #9',MAX(CASE WHEN PC.PCOCategoryID = 1 THEN PC.Rev END) AS Caption' +
        '1'
      
        #9',MAX(CASE WHEN PC.PCOCategoryID = 2 THEN PC.Rev END) AS Caption' +
        '2'
      
        #9',MAX(CASE WHEN PC.PCOCategoryID = 3 THEN PC.Rev END) AS Caption' +
        '3'
      
        #9',MAX(CASE WHEN PC.PCOCategoryID = 4 THEN PC.Rev END) AS Caption' +
        '4'
      
        #9',MAX(CASE WHEN PC.PCOCategoryID = 5 THEN PC.Rev END) AS Caption' +
        '5'
      
        #9',MAX(CASE WHEN PC.PCOCategoryID = 6 THEN PC.Rev END) AS Caption' +
        '6'
      
        #9',MAX(CASE WHEN PC.PCOCategoryID = 7 THEN PC.Rev END) AS Caption' +
        '7'
      ' '#9',(SELECT COUNT(JobID) '
      #9'  FROM PCProductionData PD'
      #9'  WHERE P.ID = PD.PCOID) AS LotsAffected'
      #9',P.FolderLink'
      #9',P.CompleteDate'
      ' '#9',B.Name AS Builder'
      'FROM PCOs P'
      #9'INNER JOIN ProductProjects PP ON PP.ID = P.ProjectID'
      #9'LEFT OUTER JOIN PCOProjectCategories PC ON PC.PCOID = P.ID'
      #9'LEFT OUTER JOIN PCOCategories C ON C.ID = PC.PCOCategoryID'
      #9'LEFT OUTER JOIN Contractor B ON B.ID = PP.BuilderID '
      'WHERE P.ProjectID = :ProjectID'
      'GROUP BY P.ID'
      #9',P.PCONumber'
      #9',P.ProjectID'
      #9',PP.ProjectName'
      #9',P.Description'
      #9',P.RequestDate'
      #9',P.RequestBy'
      #9',P.RequestCompleteDate'
      #9',P.FolderLink'
      #9',P.CompleteDate'
      '  '#9',B.Name'
      '')
    Left = 88
    Top = 280
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPCOs: TDataSource
    DataSet = qryPCOs
    Left = 120
    Top = 280
  end
end
