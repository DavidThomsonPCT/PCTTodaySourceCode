object frmSelectionsAudit: TfrmSelectionsAudit
  Left = 0
  Top = 0
  Caption = 'Selections Audit'
  ClientHeight = 434
  ClientWidth = 675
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
    Width = 675
    Height = 211
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Info'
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
      Left = 55
      Top = 21
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 87
    end
    object cxLabel2: TcxLabel
      Left = 26
      Top = 50
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 87
    end
    object cxLabel3: TcxLabel
      Left = 11
      Top = 79
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 87
    end
    object cxLabel4: TcxLabel
      Left = 56
      Top = 108
      Caption = 'Lot #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 87
    end
    object cxLabel5: TcxLabel
      Left = 60
      Top = 137
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 87
    end
    object cxLabel6: TcxLabel
      Left = 223
      Top = 21
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 248
    end
    object edtJobNum: TcxDBTextEdit
      Left = 93
      Top = 20
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 70
    end
    object edtPart: TcxDBTextEdit
      Left = 254
      Top = 20
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 51
    end
    object edtBuilder: TcxDBTextEdit
      Left = 93
      Top = 49
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 212
    end
    object edtProjectName: TcxDBTextEdit
      Left = 93
      Top = 78
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 212
    end
    object edtLotNumber: TcxDBTextEdit
      Left = 93
      Top = 107
      DataBinding.DataField = 'LotNumber'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 108
    end
    object edtPlan: TcxDBTextEdit
      Left = 93
      Top = 136
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 108
    end
    object ckIgnorePOAmount: TcxDBCheckBox
      Left = 352
      Top = 72
      Caption = 'Ignore PO Amount Highlighting'
      DataBinding.DataField = 'IgnorePOAmount'
      DataBinding.DataSource = dsSelectionsAudit
      Properties.Alignment = taLeftJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 14
    end
    object ckIgnoreSelectorAmount: TcxDBCheckBox
      Left = 352
      Top = 47
      Caption = 'Ignore Selector Amount Highlighting'
      DataBinding.DataField = 'IgnoreSelectorAmount'
      DataBinding.DataSource = dsSelectionsAudit
      Properties.Alignment = taLeftJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 13
    end
    object cxLabel7: TcxLabel
      Left = 352
      Top = 105
      Caption = 'Ignore Notes'
      TabOrder = 15
    end
    object mIgnoreNotes: TcxDBMemo
      Left = 352
      Top = 125
      DataBinding.DataField = 'IgnoreNotes'
      DataBinding.DataSource = dsSelectionsAudit
      TabOrder = 16
      Height = 76
      Width = 278
    end
    object ckIgnoreSelector: TcxDBCheckBox
      Left = 352
      Top = 22
      Caption = 'Ignore Selector'
      DataBinding.DataField = 'IgnoreSelector'
      DataBinding.DataSource = dsSelectionsAudit
      Properties.Alignment = taLeftJustify
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 12
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 252
    Width = 675
    Height = 182
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Score'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitTop = 214
    ExplicitHeight = 187
    object rgAuditScoreID: TcxDBRadioGroup
      Left = 107
      Top = 26
      Alignment = alCenterCenter
      DataBinding.DataField = 'AuditScoreID'
      DataBinding.DataSource = dsSelectionsAudit
      Properties.Columns = 4
      Properties.Items = <
        item
          Caption = 'Pass'
          Value = '1'
        end
        item
          Caption = 'Fail'
          Value = '2'
        end
        item
          Caption = 'Corrected'
          Value = '3'
        end
        item
          Caption = 'N/A'
          Value = '4'
        end>
      Style.Edges = []
      TabOrder = 0
      Height = 18
      Width = 546
    end
    object cxLabel8: TcxLabel
      Left = 50
      Top = 52
      Caption = 'Audit Notes'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 117
    end
    object cxLabel9: TcxLabel
      Left = 57
      Top = 147
      Caption = 'Audit Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 117
    end
    object cxLabel10: TcxLabel
      Left = 393
      Top = 147
      Caption = 'Audit By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 442
    end
    object mAuditNotes: TcxDBMemo
      Left = 123
      Top = 50
      DataBinding.DataField = 'AuditNotes'
      DataBinding.DataSource = dsSelectionsAudit
      TabOrder = 6
      Height = 90
      Width = 430
    end
    object edtAuditDate: TcxDBDateEdit
      Left = 123
      Top = 146
      DataBinding.DataField = 'AuditDate'
      DataBinding.DataSource = dsSelectionsAudit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 121
    end
    object edtAuditBy: TcxDBTextEdit
      Left = 448
      Top = 146
      DataBinding.DataField = 'AuditBy'
      DataBinding.DataSource = dsSelectionsAudit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 105
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 675
    Height = 41
    Align = alTop
    TabOrder = 2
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
      Images = dmSelectionsCompleteAuditReport.ButtonImageList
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
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
    object btnJobInputForm: TcxButton
      Left = 536
      Top = 9
      Width = 97
      Height = 25
      Caption = 'Job Input Form'
      TabOrder = 1
      OnClick = btnJobInputFormClick
    end
  end
  object qryJobInfo: TFDQuery
    Connection = dmSelectionsCompleteAuditReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Builder'
      #9',P.ProjectName'
      #9',JD.Lot_Num AS LotNumber'
      #9',PP.[Plan] AS [Plan]'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ProjectID = JD.ProjectID ' +
        'AND PP.ID = PD.PlanID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE JD.ID = :JobID')
    Left = 112
    Top = 96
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
    Left = 144
    Top = 96
  end
  object datSelectionsAudit: TFDQuery
    OnNewRecord = datSelectionsAuditNewRecord
    Connection = dmSelectionsCompleteAuditReport.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SelectionsAudit'
      'WHERE JobID = :JobID')
    Left = 288
    Top = 272
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSelectionsAudit: TDataSource
    DataSet = datSelectionsAudit
    Left = 320
    Top = 272
  end
  object qryFailedReasons: TFDQuery
    Connection = dmSelectionsCompleteAuditReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9'PD.JobID'
      #9',JD.Lot_Num'
      #9',JD.pd_POApproval AS POPostedComplete'
      #9',JD.pd_POAmount AS POAmount'
      #9',JD.Finalized_Sales'
      #9',JD.Finalized_Sales_Amount'
      #9',JD.Finalized_Sales_Amount_Gross'
      #9',JD.SpecHomeID'
      #9',SH.Description AS LotStatus'
      #9',V.ID AS VersionID'
      #9',V.VersionNumber'
      #9',V.FinalVersionBy'
      #9',ISNULL(B.BaseHouseAmount,0) + ISNULL(B.OCIPAmount,0) +'
      
        #9' + ISNULL((SELECT SUM(ISNULL(Price,0) * CASE WHEN ISNULL(Qty,0)' +
        ' = 0 THEN 1 ELSE Qty END) '
      #9'    FROM CompanyOptions.dbo.LotOptions '
      #9#9'WHERE JobID = JD.ID '
      #9#9#9'AND VersionID = V.ID '
      #9#9#9'AND PlanID = PD.PlanID '
      
        #9#9#9'AND ProjectOptionsPricingProgramID = PSH.OptionsPricingID),0)' +
        ' AS SelectorAmount'
      
        #9',(SELECT COUNT(DISTINCT ID) FROM CompanyOptions.dbo.LotSelectio' +
        'nVersions WHERE JobID = JD.ID) AS VersionCount'
      #9',JD.Final_Field_Measure AS FinalFieldMeasureDate'
      #9',JD.pd_pctPM AS PMAssigned'
      #9',JD.pd_pctDES AS PCTDesignerAssigned'
      ''
      
        #9',CASE WHEN ISNULL(B.BaseHouseAmount,0) + ISNULL(B.OCIPAmount,0)' +
        ' +'
      
        #9' + ISNULL((SELECT SUM(ISNULL(Price,0) * CASE WHEN ISNULL(Qty,0)' +
        ' = 0 THEN 1 ELSE Qty END) '
      #9'    FROM CompanyOptions.dbo.LotOptions '
      #9#9'WHERE JobID = JD.ID '
      #9#9#9'AND VersionID = V.ID '
      #9#9#9'AND PlanID = PD.PlanID '
      
        #9#9#9'AND ProjectOptionsPricingProgramID = PSH.OptionsPricingID),0)' +
        ' <> JD.Finalized_Sales_Amount OR '
      #9#9'ISNULL(B.BaseHouseAmount,0) + ISNULL(B.OCIPAmount,0) +'
      
        #9#9#9' + ISNULL((SELECT SUM(ISNULL(Price,0) * CASE WHEN ISNULL(Qty,' +
        '0) = 0 THEN 1 ELSE Qty END) '
      #9#9#9#9'FROM CompanyOptions.dbo.LotOptions '
      #9#9#9#9'WHERE JobID = JD.ID '
      #9#9#9#9#9'AND VersionID = V.ID '
      #9#9#9#9#9'AND PlanID = PD.PlanID '
      
        #9#9#9#9#9'AND ProjectOptionsPricingProgramID = PSH.OptionsPricingID),' +
        '0) <> JD.Finalized_Sales_Amount_Gross THEN '#39'Selector Amount does' +
        'n'#39#39't match Finalized'#39' END AS R1'
      ''
      
        #9',CASE WHEN ISNULL(B.BaseHouseAmount,0) + ISNULL(B.OCIPAmount,0)' +
        ' +'
      
        #9' + ISNULL((SELECT SUM(ISNULL(Price,0) * CASE WHEN ISNULL(Qty,0)' +
        ' = 0 THEN 1 ELSE Qty END) '
      #9'    FROM CompanyOptions.dbo.LotOptions '
      #9#9'WHERE JobID = JD.ID '
      #9#9#9'AND VersionID = V.ID '
      #9#9#9'AND PlanID = PD.PlanID '
      
        #9#9#9'AND ProjectOptionsPricingProgramID = PSH.OptionsPricingID),0)' +
        ' <> JD.pd_POAmount THEN '#39'Selector Amount doesn'#39#39't match PO Amoun' +
        't'#39' END AS R2'
      
        #9',CASE WHEN (SELECT COUNT(ID) FROM [CompanyOptions].[dbo].[LotFi' +
        'nishChoices1] WHERE JobID = PD.JobID AND VersionID = V.ID) = 0 T' +
        'HEN '#39'No Cabinet Finish & Door Options'#39' END AS R3'
      
        #9',CASE WHEN (SELECT COUNT(ID) FROM [CompanyOptions].[dbo].[LotHa' +
        'rdwareChoices1] WHERE JobID = PD.JobID AND VersionID = V.ID) = 0' +
        ' THEN '#39'No Hardware Options'#39' END AS R4'
      
        #9',CASE WHEN JD.Final_Field_Measure IS NULL THEN '#39'No Field Measur' +
        'e'#39' END AS R5'#9
      
        #9',CASE WHEN SH.Description IS NULL THEN '#39'No Lot Status'#39' END AS R' +
        '6'
      #9',CASE WHEN JD.pd_pctPM IS NULL THEN '#39'No PM Assigned'#39' END AS R7'
      
        #9',CASE WHEN JD.pd_pctDES IS NULL THEN '#39'No PCT Designer Assigned'#39 +
        ' END AS R8'
      'FROM dbo.ProductProjects AS PP'
      #9'INNER JOIN dbo.PCJobData AS JD ON JD.ProjectID = PP.ID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN mpcs.dbo.PCOs PCO ON PCO.ID = PD.PCOID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.PCOProjectStakeHolders PSH ON PSH.PCOI' +
        'D = PD.PCOID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ProjectPlansContractAddendum B ON B.Pl' +
        'anID = PD.PlanID AND B.ContractAddendumID = PSH.ContractAddendum' +
        'ID'
      #9'LEFT OUTER JOIN ProjectPlans PLN ON PLN.ID = PD.PlanID'
      
        #9'LEFT OUTER JOIN (SELECT ID, Name FROM Contractor) C ON C.ID = P' +
        'P.BuilderID'
      #9'LEFT OUTER JOIN SpecHome SH ON SH.ID = JD.SpecHomeID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.' +
        'JobID = PD.JobID AND V.FinalVersionDate IS NOT NULL'
      'WHERE PD.JobID = @JOBID')
    Left = 184
    Top = 1
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 412970
      end>
  end
  object ActionList1: TActionList
    Images = dmSelectionsCompleteAuditReport.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 148
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
end
