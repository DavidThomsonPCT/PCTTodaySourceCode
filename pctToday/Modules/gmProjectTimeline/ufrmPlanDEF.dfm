object frmPlanDEF: TfrmPlanDEF
  Left = 0
  Top = 0
  Caption = 'Plan DEF'
  ClientHeight = 419
  ClientWidth = 993
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 993
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProjectTimeline.ButtonImageList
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
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 993
    Height = 378
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Plan Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 459
    object cxLabel2: TcxLabel
      Left = 119
      Top = 24
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 146
    end
    object edtPlan: TcxDBTextEdit
      Left = 152
      Top = 23
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 121
    end
    object cxLabel3: TcxLabel
      Left = 84
      Top = 53
      Caption = 'Plan Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      AnchorX = 146
    end
    object edtPlanName: TcxDBTextEdit
      Left = 152
      Top = 52
      DataBinding.DataField = 'PlanName'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 210
    end
    object cxLabel1: TcxLabel
      Left = 29
      Top = 221
      Caption = 'Plan Notes/Variations'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 146
    end
    object mComments: TcxDBMemo
      Left = 152
      Top = 220
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsPlan
      Properties.ScrollBars = ssVertical
      TabOrder = 12
      Height = 143
      Width = 537
    end
    object cxLabel4: TcxLabel
      Left = 6
      Top = 81
      Caption = 'Standard Garage Location'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 146
    end
    object cbStandardGarageLocation: TcxDBComboBox
      Left = 152
      Top = 81
      DataBinding.DataField = 'StandardGarageLocation'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Left'
        'Right'
        'N/A')
      TabOrder = 3
      Width = 121
    end
    object cbReverseGarageLocation: TcxDBComboBox
      Left = 152
      Top = 110
      DataBinding.DataField = 'ReverseGarageLocation'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Left'
        'Right'
        'N/A')
      TabOrder = 4
      Width = 121
    end
    object cxLabel5: TcxLabel
      Left = 13
      Top = 111
      Caption = 'Reverse Garage Location'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 16
      AnchorX = 146
    end
    object cxLabel6: TcxLabel
      Left = 779
      Top = 52
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 850
    end
    object cxLabel7: TcxLabel
      Left = 790
      Top = 81
      Caption = 'Logged By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 18
      AnchorX = 850
    end
    object cxLabel8: TcxLabel
      Left = 749
      Top = 111
      Caption = 'Discontinued Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 19
      AnchorX = 850
    end
    object cxLabel9: TcxLabel
      Left = 760
      Top = 139
      Caption = 'Discontinued By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 850
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 856
      Top = 52
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsPlan
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 121
    end
    object edtDiscontinuedDate: TcxDBDateEdit
      Left = 856
      Top = 110
      DataBinding.DataField = 'DiscontinuedDate'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 121
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 856
      Top = 81
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsPlan
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 121
    end
    object edtDiscontinuedBy: TcxDBTextEdit
      Left = 856
      Top = 139
      DataBinding.DataField = 'DiscontinuedBy'
      DataBinding.DataSource = dsPlan
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 121
    end
    object cxLabel10: TcxLabel
      Left = 86
      Top = 138
      Caption = 'Core Plans'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 21
      AnchorX = 146
    end
    object ckCorePlan: TcxDBCheckBox
      Left = 152
      Top = 139
      DataBinding.DataField = 'CorePlan'
      DataBinding.DataSource = dsPlan
      Properties.Alignment = taCenter
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 5
      Width = 13
    end
    object cxLabel12: TcxLabel
      Left = 552
      Top = 24
      Caption = 'Sort Order'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      AnchorX = 610
    end
    object edtSortOrder: TcxDBCurrencyEdit
      Left = 616
      Top = 23
      DataBinding.DataField = 'SortOrder'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 6
      Width = 73
    end
    object cxLabel11: TcxLabel
      Left = 795
      Top = 24
      Caption = 'Start Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 23
      AnchorX = 850
    end
    object edtStartDate: TcxDBDateEdit
      Left = 856
      Top = 23
      DataBinding.DataField = 'StartDate'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object edtSQFT: TcxDBCurrencyEdit
      Left = 152
      Top = 162
      DataBinding.DataField = 'SQFT'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 24
      Width = 121
    end
    object edtPlanUsedCount: TcxDBCurrencyEdit
      Left = 152
      Top = 191
      DataBinding.DataField = 'PlanUsedCount'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 25
      Width = 121
    end
    object cxLabel13: TcxLabel
      Left = 89
      Top = 163
      Caption = 'Plan SQFT'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 26
      AnchorX = 146
    end
    object cxLabel14: TcxLabel
      Left = 54
      Top = 192
      Caption = 'Plan Used Count'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 27
      AnchorX = 146
    end
  end
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 208
    Top = 4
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
    object acAddRoom: TAction
      Category = 'DBAction'
      Caption = 'Add Room'
      Hint = 'Add a Room to the Plan'
    end
  end
  object datPlan: TFDQuery
    BeforePost = datPlanBeforePost
    AfterPost = datPlanAfterPost
    OnNewRecord = datPlanNewRecord
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT * '
      'FROM ProjectPlans'
      'WHERE ID = :PlanID')
    Left = 296
    Top = 173
    ParamData = <
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlan: TDataSource
    DataSet = datPlan
    Left = 368
    Top = 173
  end
  object cmdCreateAmendments: TFDCommand
    Connection = dmProjectTimeline.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PLANID INT = :PlanID'
      ''
      
        'INSERT INTO ProjectPlansContractAddendum (ProjectID, PlanID, Con' +
        'tractAddendumID, Addendum)'
      'SELECT PA.ProjectID, @PLANID AS PlanID, PA.ID, PA.Addendum '
      'FROM ProjectContractAddendum PA'
      
        #9'LEFT OUTER JOIN ProjectPlansContractAddendum PPA ON PPA.Project' +
        'ID = PA.ProjectID AND PPA.PlanID = @PLANID'
      'WHERE PA.ProjectID = @PROJECTID'
      #9'AND PPA.ID IS NULL')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 400
    Top = 224
  end
  object cmdUpdateGarageLocation: TFDCommand
    Connection = dmProjectTimeline.conMPCS
    CommandText.Strings = (
      'UPDATE PCProductionData '
      #9'SET GarageLocation = '
      #9#9'CASE '
      
        #9#9#9'WHEN PD.ArchitecturalLayout = '#39'Standard'#39' THEN StandardGarageL' +
        'ocation '
      
        #9#9#9'WHEN PD.ArchitecturalLayout = '#39'Reverse'#39' THEN ReverseGarageLoc' +
        'ation '
      #9#9'END'
      'FROM PCProductionData PD'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      'WHERE PD.PlanID = :PlanID AND PD.ArchitecturalLayout IS NOT NULL'
      #9'AND PD.GarageLocation <> CASE '
      
        #9#9#9'WHEN PD.ArchitecturalLayout = '#39'Standard'#39' THEN StandardGarageL' +
        'ocation '
      
        #9#9#9'WHEN PD.ArchitecturalLayout = '#39'Reverse'#39' THEN ReverseGarageLoc' +
        'ation '
      #9#9'END')
    ParamData = <
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 554
    Top = 224
  end
  object MainMenu1: TMainMenu
    Left = 400
    Top = 97
    object Modules1: TMenuItem
      Caption = 'Modules'
      object RoomTypes1: TMenuItem
        Caption = 'Room Types'
      end
      object RoomCategories1: TMenuItem
        Caption = 'Room Locations'
        OnClick = RoomCategories1Click
      end
    end
  end
  object cmdBackFill: TFDCommand
    Connection = dmProjectTimeline.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      ''
      'INSERT INTO ProjectPlansAPCSpecifications '
      'SELECT '
      #9'P.ProjectID'
      #9',P.ID AS PlanID'
      #9',H.ID AS APCSpecificationsID'
      #9',NULL AS Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',NULL AS PCOStatusID'
      'FROM ProjectPlans P'
      
        #9'LEFT OUTER JOIN ProjectAPCSpecifications H ON H.ProjectID = P.P' +
        'rojectID'
      
        #9'LEFT OUTER JOIN ProjectPlansAPCSpecifications D ON D.ProjectID ' +
        '= P.ProjectID AND D.PlanID = P.ID'
      'WHERE P.ProjectID = @PROJECTID'
      #9'AND D.PlanID IS NULL'
      ''
      'INSERT INTO ProjectPlansApprovedDrawings '
      'SELECT '
      #9'P.ProjectID'
      #9',P.ID AS PlanID'
      #9',H.ID AS ApprovedDrawingsID'
      #9',NULL AS Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',NULL AS PCOStatusID'
      'FROM ProjectPlans P'
      
        #9'LEFT OUTER JOIN ProjectApprovedDrawings H ON H.ProjectID = P.Pr' +
        'ojectID'
      
        #9'LEFT OUTER JOIN ProjectPlansApprovedDrawings D ON D.ProjectID =' +
        ' P.ProjectID AND D.PlanID = P.ID'
      'WHERE P.ProjectID = @PROJECTID'
      #9'AND D.PlanID IS NULL'
      ''
      'INSERT INTO ProjectPlansOptionsPricingProgram '
      'SELECT '
      #9'P.ProjectID'
      #9',P.ID AS PlanID'
      #9',H.ID AS OptionsPricingID'
      #9',NULL AS Comments'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',NULL AS PCOStatusID'
      'FROM ProjectPlans P'
      
        #9'LEFT OUTER JOIN ProjectOptionsPricingProgram H ON H.ProjectID =' +
        ' P.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlansOptionsPricingProgram D ON D.Projec' +
        'tID = P.ProjectID AND D.PlanID = P.ID'
      'WHERE P.ProjectID = @PROJECTID'
      #9'AND D.PlanID IS NULL'
      ''
      'INSERT INTO ProjectPlansBuyerOptionsProgram '
      'SELECT '
      #9'P.ProjectID'
      #9',P.ID AS PlanID'
      #9',H.ID AS BuyerOptionsProgramID'
      #9',NULL AS Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',NULL AS PCOStatusID'
      'FROM ProjectPlans P'
      
        #9'LEFT OUTER JOIN ProjectBuyerOptionsProgram H ON H.ProjectID = P' +
        '.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlansBuyerOptionsProgram D ON D.ProjectI' +
        'D = P.ProjectID AND D.PlanID = P.ID'
      'WHERE P.ProjectID = @PROJECTID'
      #9'AND D.PlanID IS NULL'
      ''
      'INSERT INTO ProjectPlansMasterCabinetFile '
      'SELECT '
      #9'P.ProjectID'
      #9',P.ID AS PlanID'
      #9',H.ID AS MasterCabinetFileID'
      #9',NULL AS Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',NULL AS PCOStatusID'
      #9',NULL AS BaseDrawingsStatusID'
      #9',NULL AS MerchDrawingsStatusID'
      #9',NULL AS ReverseDrawingsStatusID'
      'FROM ProjectPlans P'
      
        #9'LEFT OUTER JOIN ProjectMasterCabinetFile H ON H.ProjectID = P.P' +
        'rojectID'
      
        #9'LEFT OUTER JOIN ProjectPlansMasterCabinetFile D ON D.ProjectID ' +
        '= P.ProjectID AND D.PlanID = P.ID'
      'WHERE P.ProjectID = @PROJECTID'
      #9'AND D.PlanID IS NULL'
      ''
      'INSERT INTO ProjectPlansMasterContract '
      'SELECT '
      #9'P.ProjectID'
      #9',P.ID AS PlanID'
      #9',H.ID AS MasterContractID'
      #9',NULL AS Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',NULL AS PCOStatusID'
      'FROM ProjectPlans P'
      
        #9'LEFT OUTER JOIN ProjectMasterContract H ON H.ProjectID = P.Proj' +
        'ectID'
      
        #9'LEFT OUTER JOIN ProjectPlansMasterContract D ON D.ProjectID = P' +
        '.ProjectID AND D.PlanID = P.ID'
      'WHERE P.ProjectID = @PROJECTID'
      #9'AND D.PlanID IS NULL'
      ''
      'INSERT INTO ProjectPlansFieldMeasureBooks '
      'SELECT '
      #9'P.ProjectID'
      #9',P.ID AS PlanID'
      #9',H.ID AS FieldMeasureBooksID'
      #9',NULL AS Notes'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',NULL AS PCOStatusID'
      'FROM ProjectPlans P'
      
        #9'LEFT OUTER JOIN ProjectFieldMeasureBooks H ON H.ProjectID = P.P' +
        'rojectID'
      
        #9'LEFT OUTER JOIN ProjectPlansFieldMeasureBooks D ON D.ProjectID ' +
        '= P.ProjectID AND D.PlanID = P.ID'
      'WHERE P.ProjectID = @PROJECTID'
      #9'AND D.PlanID IS NULL'
      '')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 760
    Top = 209
  end
end
