object frmLotProcessingInformation: TfrmLotProcessingInformation
  Left = 0
  Top = 0
  Caption = 'Lot Processing Information'
  ClientHeight = 387
  ClientWidth = 957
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
    Width = 957
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 305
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
        OnClick = PCTRefreshButton1Click
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 133
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        OnClick = PCTResetGrid1Click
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
        OnClick = PCTCollapseAll1Click
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 219
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        OnClick = PCTExpandAll1Click
      end
      object ToolButton3: TToolButton
        Left = 258
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 266
        Top = 0
        Caption = 'Admin'
        ImageIndex = 12
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
    object btnProjectFolderLink: TButton
      Left = 649
      Top = 9
      Width = 120
      Height = 25
      Caption = 'Project Folder Link'
      TabOrder = 1
      OnClick = btnProjectFolderLinkClick
    end
    object btnJobFolderLink: TButton
      Left = 796
      Top = 9
      Width = 120
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 2
      OnClick = btnJobFolderLinkClick
    end
    object btnProjectSetup: TButton
      Left = 355
      Top = 8
      Width = 120
      Height = 25
      Caption = 'Project Setup'
      TabOrder = 3
      OnClick = btnProjectSetupClick
    end
    object btnProjectPCOs: TButton
      Left = 502
      Top = 8
      Width = 120
      Height = 25
      Caption = 'Project PCOs'
      TabOrder = 4
      OnClick = btnProjectPCOsClick
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 957
    Height = 225
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Lot Information'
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
      Left = 454
      Top = 27
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 486
    end
    object cxLabel3: TcxLabel
      Left = 455
      Top = 55
      Caption = 'Lot #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 486
    end
    object cxLabel4: TcxLabel
      Left = 459
      Top = 84
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 486
    end
    object edtJobNum: TcxDBTextEdit
      Left = 492
      Top = 26
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 89
    end
    object edtLotNum: TcxDBTextEdit
      Left = 492
      Top = 54
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 89
    end
    object edtPlan: TcxDBTextEdit
      Left = 492
      Top = 83
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 89
    end
    object cxLabel6: TcxLabel
      Left = 622
      Top = 84
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 639
    end
    object edtPCOLoggedBy: TcxDBTextEdit
      Left = 645
      Top = 83
      DataBinding.DataField = 'PCOLoggedBy'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 90
    end
    object edtPCOLoggedDate: TcxDBDateEdit
      Left = 645
      Top = 54
      DataBinding.DataField = 'PCOLoggedDate'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 90
    end
    object cxLabel7: TcxLabel
      Left = 611
      Top = 55
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 639
    end
    object cxLabel8: TcxLabel
      Left = 601
      Top = 27
      Caption = 'PCO #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 639
    end
    object cxLabel2: TcxLabel
      Left = 21
      Top = 26
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 97
    end
    object edtProjectName: TcxDBTextEdit
      Left = 103
      Top = 25
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 330
    end
    object cxLabel5: TcxLabel
      Left = 56
      Top = 55
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      AnchorX = 97
    end
    object edtBuilderName: TcxDBTextEdit
      Left = 103
      Top = 54
      DataBinding.DataField = 'BuilderName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 330
    end
    object cxLabel15: TcxLabel
      Left = 395
      Top = 113
      Caption = 'PCO Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 486
    end
    object mPCODescription: TcxDBMemo
      Left = 492
      Top = 112
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPCONumbers
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Color = clBtnFace
      Style.ReadOnly = False
      TabOrder = 16
      Height = 92
      Width = 434
    end
    object cxLabel9: TcxLabel
      Left = 64
      Top = 84
      Hint = 'Finalized Stage'
      Caption = 'Stage'
      ParentShowHint = False
      ShowHint = True
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 97
    end
    object edtFinalizedStage: TcxDBTextEdit
      Left = 103
      Top = 80
      Hint = 'Finalized Stage'
      DataBinding.DataField = 'FinalizedStage'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 330
    end
    object edtPCONumber: TcxDBTextEdit
      Left = 645
      Top = 25
      DataBinding.DataField = 'PCONumber'
      DataBinding.DataSource = dsProductionData
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 19
      OnEnter = edtPCONumberEnter
      Width = 90
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 266
    Width = 957
    Height = 121
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Lot Processing Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object pnlFieldMeasureScheduling: TJvCaptionPanel
      Left = 21
      Top = 26
      Width = 250
      Height = 85
      AutoDrag = False
      Buttons = []
      Caption = 'Field Measure & Scheduling'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label23: TLabel
        Left = 10
        Top = 26
        Width = 108
        Height = 15
        Caption = 'Field Measure Books'
        FocusControl = edtFieldMeasureBooks
      end
      object Label24: TLabel
        Left = 132
        Top = 26
        Width = 22
        Height = 15
        Alignment = taRightJustify
        Caption = 'Rev.'
      end
      object edtFieldMeasureBooks: TcxDBTextEdit
        Left = 162
        Top = 23
        DataBinding.DataField = 'FieldMeasureBooks'
        DataBinding.DataSource = dsStakeHolders
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 65
      end
    end
    object pnlSelectionsProcessing: TJvCaptionPanel
      Left = 348
      Top = 26
      Width = 250
      Height = 85
      AutoDrag = False
      Buttons = []
      Caption = 'Selections Processing'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object Label12: TLabel
        Left = 10
        Top = 55
        Width = 42
        Height = 15
        Caption = 'Selector'
        FocusControl = edtSelector
      end
      object Label13: TLabel
        Left = 10
        Top = 84
        Width = 65
        Height = 15
        Caption = 'Billing Sheet'
        FocusControl = edtBillingSheet
        Visible = False
      end
      object Label11: TLabel
        Left = 132
        Top = 55
        Width = 22
        Height = 15
        Alignment = taRightJustify
        Caption = 'Rev.'
      end
      object Label32: TLabel
        Left = 132
        Top = 84
        Width = 22
        Height = 15
        Alignment = taRightJustify
        Caption = 'Rev.'
        Visible = False
      end
      object Label2: TLabel
        Left = 1
        Top = 26
        Width = 113
        Height = 15
        Alignment = taRightJustify
        Caption = 'Base House Drawings'
        FocusControl = edtApprovedDrawings
      end
      object Label27: TLabel
        Left = 132
        Top = 26
        Width = 19
        Height = 15
        Alignment = taRightJustify
        Caption = 'Ver.'
      end
      object edtSelector: TcxDBTextEdit
        Left = 162
        Top = 52
        DataBinding.DataField = 'Selector'
        DataBinding.DataSource = dsStakeHolders
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 65
      end
      object edtBillingSheet: TcxDBTextEdit
        Left = 162
        Top = 81
        DataBinding.DataField = 'BillingSheet'
        DataBinding.DataSource = dsStakeHolders
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Visible = False
        Width = 65
      end
      object edtApprovedDrawings: TcxDBTextEdit
        Left = 162
        Top = 23
        DataBinding.DataField = 'ApprovedDrawings'
        DataBinding.DataSource = dsStakeHolders
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 65
      end
    end
    object pnlOrderProcessing: TJvCaptionPanel
      Left = 676
      Top = 26
      Width = 250
      Height = 85
      AutoDrag = False
      Buttons = []
      Caption = 'Order Processing'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object Label19: TLabel
        Left = 10
        Top = 55
        Width = 85
        Height = 15
        Caption = 'Master Contract'
        FocusControl = edtMasterContract
      end
      object Label20: TLabel
        Left = 10
        Top = 76
        Width = 111
        Height = 30
        Alignment = taRightJustify
        Caption = 'Appliance Plumbing Counters'
        FocusControl = edtAppliancePlumbingCounters
        Visible = False
        WordWrap = True
      end
      object Label18: TLabel
        Left = 132
        Top = 55
        Width = 22
        Height = 15
        Alignment = taRightJustify
        Caption = 'Rev.'
      end
      object Label33: TLabel
        Left = 132
        Top = 82
        Width = 22
        Height = 15
        Alignment = taRightJustify
        Caption = 'Rev.'
        Visible = False
      end
      object Label1: TLabel
        Left = 10
        Top = 26
        Width = 101
        Height = 15
        Caption = 'Master Cabinet File'
        FocusControl = edtMasterCabinetFile
      end
      object Label3: TLabel
        Left = 132
        Top = 26
        Width = 19
        Height = 15
        Alignment = taRightJustify
        Caption = 'Ver.'
      end
      object edtMasterContract: TcxDBTextEdit
        Left = 162
        Top = 52
        DataBinding.DataField = 'MasterContract'
        DataBinding.DataSource = dsStakeHolders
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 65
      end
      object edtAppliancePlumbingCounters: TcxDBTextEdit
        Left = 162
        Top = 79
        DataBinding.DataField = 'AppliancePlumbingCounters'
        DataBinding.DataSource = dsStakeHolders
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Visible = False
        Width = 65
      end
      object edtMasterCabinetFile: TcxDBTextEdit
        Left = 162
        Top = 23
        DataBinding.DataField = 'MasterCabinetFile'
        DataBinding.DataSource = dsStakeHolders
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 65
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
      #9',JD.JobFolderLink'
      #9',CASE '
      
        #9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeCom' +
        'pleteDate IS NULL THEN '#39'0 - Changes Needed'#39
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
      #9',C.Name AS BuilderName'
      ' '#9',PP.ProjectFolderLink'
      'FROM PCJobData JD'
      #9'INNER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProjectPlans PL ON PL.ID = PD.PlanID'
      #9'LEFT OUTER JOIN PCOs PCO ON PCO.ID = PD.PCOID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      'WHERE JD.ID = :JobID')
    Left = 616
    Top = 182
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
    Left = 648
    Top = 182
  end
  object datProductionData: TFDQuery
    BeforePost = datProductionDataBeforePost
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'PD.JobID'
      #9',PD.PCOID'
      #9',PCO.PCONumber'
      #9',PD.PCOLoggedBy'
      #9',PD.PCOLoggedDate'
      #9',PD.LateChangeRequestDate'
      #9',PD.LateChangeRequestBy'
      #9',PD.LateChangeComments'
      #9',PD.LateChangeCompleteDate'
      #9',PD.LateChangeCompleteBy'
      #9',PD.LateChangeCompleteComments'
      #9',PD.ActionTakenDate'
      #9',PD.ActionTakenBy'
      #9',PD.ActionTakenComments'
      'FROM PCProductionData PD'
      #9'INNER JOIN PCOs PCO ON PCO.ID = PD.PCOID '
      'WHERE PD.JobID = :JobID')
    Left = 776
    Top = 166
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
    Left = 808
    Top = 166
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
      'WHERE ID = :PCOID'
      'ORDER BY PCONumber DESC ')
    Left = 336
    Top = 223
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPCONumbers: TDataSource
    DataSet = qryPCONumbers
    Left = 368
    Top = 223
  end
  object qryStakeHolders: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'H.PCOID'
      #9',CA.Addendum AS ContractAddendum'
      #9',AD.[Version] AS ApprovedDrawings'
      #9',CS.Revision AS APCSpecifications'
      #9',AP.DeltaNumber AS ArchitecturalPlan'
      #9',H.BiddingMerchandisingApprovedDate'
      #9',H.BiddingMerchandisingApprovedBy'
      #9',MO.Revision AS ManagedOptionsProgram'
      #9',BC.Revision AS BuilderCutOffs'
      #9',BO.Revision AS BuyerOptionsProgram'
      #9',H.CustomerSelectionsApprovedDate'
      #9',H.CustomerSelectionsApprovedBy'
      #9',S.Revision AS Selector'
      #9',BS.Revision AS BillingSheet'
      #9',H.SelectionsProcessingDate'
      #9',H.SelectionsProcessingBy'
      #9',CF.[Version] AS MasterCabinetFile'
      #9',H.MasterCabinetFilesApprovedDate'
      #9',H.MasterCabinetFilesApprovedBy'
      #9',MC.Revision AS MasterContract'
      #9',APC.Revision AS AppliancePlumbingCounters'
      #9',H.OrderProcessingDate'
      #9',H.OrderProcessingBy'
      #9',FM.Revision AS FieldMeasureBooks'
      #9',H.FieldMeasureBooksDate'
      #9',H.FieldMeasureBooksBy'
      'FROM PCOProjectStakeHolders H'
      
        #9'LEFT OUTER JOIN ProjectContractAddendum CA ON CA.ID = H.Contrac' +
        'tAddendumID'
      
        #9'LEFT OUTER JOIN ProjectApprovedDrawings AD ON AD.ID = H.Approve' +
        'dDrawingsID'
      
        #9'LEFT OUTER JOIN ProjectAPCSpecifications CS ON CS.ID = H.APCSpe' +
        'cificationsID'
      
        #9'LEFT OUTER JOIN ProjectArchitecturalPlan AP ON AP.ID = H.Archit' +
        'ecturalPlanID'
      
        #9'LEFT OUTER JOIN ProjectManagedOptionsProgram MO ON MO.ID = H.Ma' +
        'nagedOptionsProgramID'
      
        #9'LEFT OUTER JOIN ProjectBuilderCutOffs BC ON BC.ID = H.BuilderCu' +
        'tOffsID'
      
        #9'LEFT OUTER JOIN ProjectBuyerOptionsProgram BO ON BO.ID = H.Buye' +
        'rOptionsProgramID'
      #9'LEFT OUTER JOIN ProjectSelector S ON S.ID = H.SelectorID'
      
        #9'LEFT OUTER JOIN ProjectBillingSheet BS ON BS.ID = H.BillingShee' +
        'tID'
      
        #9'LEFT OUTER JOIN ProjectMasterCabinetFile CF ON CF.ID = H.Master' +
        'CabinetFileID'
      
        #9'LEFT OUTER JOIN ProjectMasterContract MC ON MC.ID = H.MasterCon' +
        'tractID'
      
        #9'LEFT OUTER JOIN ProjectAppliancePlumbingCounters APC ON APC.ID ' +
        '= H.AppliancePlumbingCountersID'
      
        #9'LEFT OUTER JOIN ProjectFieldMeasureBooks FM ON FM.ID = H.FieldM' +
        'easureBooksID'
      'WHERE H.PCOID = :PCOID')
    Left = 232
    Top = 209
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsStakeHolders: TDataSource
    DataSet = qryStakeHolders
    Left = 263
    Top = 208
  end
  object JvCreateProcess1: TJvCreateProcess
    Left = 40
    Top = 168
  end
  object qryAllowAdmin: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(AllowLotSales,0) AS AllowLotSales'
      'FROM gasBinder.dbo.Users'
      'WHERE UserID = :UserID')
    Left = 72
    Top = 169
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryHasSelections: TFDQuery
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      
        'SELECT LO.JobID, COUNT(DISTINCT LO.ProjectOptionsPricingProgramI' +
        'D) AS Pricings, JD.JobNum, JD.Part'
      'FROM CompanyOptions.dbo.LotOptions LO'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM mpcs.dbo.PCJobData) JD' +
        ' ON JD.ID = LO.JobID'
      'WHERE JobID = :JobID'
      'GROUP BY LO.JobID, JD.JobNum, JD.Part'
      'HAVING COUNT(DISTINCT LO.ProjectOptionsPricingProgramID) > 1')
    Left = 440
    Top = 191
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
