object frmReleaseInfo: TfrmReleaseInfo
  Left = 0
  Top = 0
  Caption = 'Release Info'
  ClientHeight = 350
  ClientWidth = 452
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
    Width = 452
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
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
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 452
    Height = 174
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Release Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel6: TcxLabel
      Left = 111
      Top = 25
      Caption = 'Release'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 154
    end
    object edRelease: TcxDBTextEdit
      Left = 160
      Top = 24
      DataBinding.DataField = 'pd_Release'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 120
    end
    object cxLabel40: TcxLabel
      Left = 12
      Top = 83
      Caption = 'Construction Release Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 154
    end
    object edtpd_ConstructionReleaseDate: TcxDBDateEdit
      Left = 160
      Top = 82
      DataBinding.DataField = 'pd_ConstructionReleaseDate'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 120
    end
    object cxLabel58: TcxLabel
      Left = 69
      Top = 112
      Caption = 'Build Sequence'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 154
    end
    object edBuildSequence: TcxDBTextEdit
      Left = 160
      Top = 111
      DataBinding.DataField = 'pd_BuildSequence'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 120
    end
    object cxLabel57: TcxLabel
      Left = 55
      Top = 141
      Caption = 'Sales Release Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 154
    end
    object edtSalesReleaseDate: TcxDBDateEdit
      Left = 160
      Top = 140
      DataBinding.DataField = 'SalesReleaseDate'
      DataBinding.DataSource = dsProductionInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 9
      Width = 120
    end
    object cxLabel1: TcxLabel
      Left = 23
      Top = 54
      Caption = 'Projected Release Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 146
    end
    object edtProjectedReleaseDate: TcxDBDateEdit
      Left = 160
      Top = 53
      DataBinding.DataField = 'ProjectedReleaseDate'
      DataBinding.DataSource = dsProductionInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 120
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 215
    Width = 452
    Height = 135
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Last Revision'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitHeight = 116
    object cxLabel2: TcxLabel
      Left = 39
      Top = 101
      Caption = 'Date'
      TabOrder = 0
    end
    object cxLabel3: TcxLabel
      Left = 4
      Top = 23
      Caption = 'Comments'
      TabOrder = 1
    end
    object cxLabel5: TcxLabel
      Left = 258
      Top = 101
      Caption = 'By'
      TabOrder = 2
    end
    object mRevisionComments: TcxDBMemo
      Left = 73
      Top = 22
      DataBinding.DataField = 'ReleaseRevisionComments'
      DataBinding.DataSource = dsProductionInfo
      Properties.OnChange = mRevisionCommentsPropertiesChange
      TabOrder = 3
      Height = 73
      Width = 288
    end
    object edtRevisionDate: TcxDBDateEdit
      Left = 73
      Top = 101
      DataBinding.DataField = 'ReleaseRevisionDate'
      DataBinding.DataSource = dsProductionInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 84
    end
    object edtRevisionBy: TcxDBTextEdit
      Left = 281
      Top = 101
      DataBinding.DataField = 'ReleaseRevisionBy'
      DataBinding.DataSource = dsProductionInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 80
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 120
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
  end
  object datProductionInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datProductionInfoBeforePost
    OnNewRecord = datProductionInfoNewRecord
    CommandText = 'SELECT *'#13#10'FROM PCProductionData'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 208
    Top = 249
  end
  object dsProductionInfo: TDataSource
    DataSet = datProductionInfo
    Left = 240
    Top = 249
  end
  object datJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datJobInfoAfterOpen
    BeforePost = datJobInfoBeforePost
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',Lot_Num'#13#10#9',pd_Plan'#13#10#9',Elevation'#13#10#9',Layout'#13#10#9',pd_' +
      'Release'#13#10#9',pd_ConstructionReleaseDate'#13#10#9',pd_PricingRev'#13#10#9',pd_Bui' +
      'ldSequence'#13#10#9',ProjectID'#13#10#9',Role_Buyer'#13#10#9',Role_Contractor'#13#10#9',Role' +
      '_CustomerService'#13#10#9',Role_Designer'#13#10#9',Role_JobSuper'#13#10#9',Role_Other' +
      #13#10#9',Role_Owner'#13#10#9',Role_Owner_2'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobI' +
      'D'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 120
    Top = 217
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 152
    Top = 217
  end
  object qryAmendments: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM ProjectPlansContractAddendum PPA'#13#10'WHERE PlanID = ' +
      ' :PlanID'
    Parameters = <
      item
        Name = 'PlanID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 360
    Top = 225
  end
  object dsAmendments: TDataSource
    DataSet = qryAmendments
    Left = 320
    Top = 257
  end
  object qryBasePrice: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM ProjectPlansContractAddendum PPA'#13#10'WHERE ProjectID' +
      ' = :ProjectID'#13#10#9'AND PlanID = :PlanID'#13#10
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'PlanID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 368
    Top = 73
  end
  object dsBasePrice: TDataSource
    DataSet = qryBasePrice
    Left = 368
    Top = 105
  end
  object qryStakeHolder: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM PCOProjectStakeHolders'#13#10'WHERE ProjectID = :Projec' +
      'tID AND PCOID = :PCOID '
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'PCOID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 336
    Top = 73
  end
  object dsStakeHolder: TDataSource
    DataSet = qryStakeHolder
    Left = 336
    Top = 105
  end
  object qryGetProjectRoles: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID '#13#10'DECLARE @PROJECTID INT'#13#10#13#10'SELECT @' +
      'PROJECTID = JD.ProjectID'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Product' +
      'Projects PP ON PP.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN Contractor' +
      ' C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN Contractor A ON A' +
      '.ID = JD.ArchitectID'#13#10#9'LEFT OUTER JOIN Contractor D ON D.ID = JD' +
      '.DesignerID'#13#10'WHERE JD.ID = @JOBID'#13#10'ORDER BY JD.pd_ConstructionRe' +
      'leaseDate DESC'#13#10#13#10'SELECT JD.ID'#13#10#9',JD.ProjectID'#13#10#9',JD.Role_Buyer'#13 +
      #10#9',JD.Role_Contractor'#13#10#9',JD.Role_CustomerService'#13#10#9',JD.Role_Desi' +
      'gner'#13#10#9',JD.Role_JobSuper'#13#10#9',JD.Role_Other'#13#10#9',JD.Role_Owner'#13#10#9',JD' +
      '.Role_Owner_2'#13#10'FROM PCJobData JD'#13#10'WHERE ProjectID = @PROJECTID A' +
      'ND JD.PCProjectTypeID = 1'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 361
    Top = 197
  end
end
