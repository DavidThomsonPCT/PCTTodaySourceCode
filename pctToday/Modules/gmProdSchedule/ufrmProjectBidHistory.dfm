object frmProjectBidHistory: TfrmProjectBidHistory
  Left = 0
  Top = 0
  Caption = 'Project Proposal History'
  ClientHeight = 762
  ClientWidth = 1533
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
    Width = 1533
    Height = 134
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
      Left = 43
      Top = 24
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 75
    end
    object edtJobNum: TcxDBTextEdit
      Left = 81
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 65
    end
    object cxLabel4: TcxLabel
      Left = 237
      Top = 24
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 262
    end
    object edtPart: TcxDBTextEdit
      Left = 268
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 63
    end
    object cxLabel2: TcxLabel
      Left = 14
      Top = 53
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 75
    end
    object edtContractor: TcxDBTextEdit
      Left = 81
      Top = 52
      DataBinding.DataField = 'ContractorName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
    object cxLabel3: TcxLabel
      Left = 18
      Top = 82
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 75
    end
    object edtJobName: TcxDBTextEdit
      Left = 81
      Top = 81
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 250
    end
    object btnNewBidRevision: TcxButton
      Left = 377
      Top = 24
      Width = 135
      Height = 25
      Action = acNewProposal
      TabOrder = 8
    end
    object btnPlans: TcxButton
      Left = 581
      Top = 24
      Width = 135
      Height = 25
      Action = acPlans
      TabOrder = 9
    end
    object pnlDecision: TJvCaptionPanel
      Left = 377
      Top = 58
      Width = 1056
      Height = 60
      AutoDrag = False
      Buttons = []
      Caption = 'Decision'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 10
      object Label58: TLabel
        Left = 369
        Top = 26
        Width = 45
        Height = 15
        Alignment = taRightJustify
        Caption = 'Decision'
        WordWrap = True
      end
      object Label59: TLabel
        Left = 8
        Top = 26
        Width = 81
        Height = 15
        Alignment = taRightJustify
        Caption = 'Proposal Name'
      end
      object Label60: TLabel
        Left = 550
        Top = 26
        Width = 24
        Height = 15
        Alignment = taRightJustify
        Caption = 'Date'
        WordWrap = True
      end
      object Label61: TLabel
        Left = 921
        Top = 26
        Width = 13
        Height = 15
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label1: TLabel
        Left = 685
        Top = 26
        Width = 115
        Height = 15
        Alignment = taRightJustify
        Caption = 'Decision Logged Date'
        WordWrap = True
      end
      object cbDecision: TcxDBComboBox
        Left = 420
        Top = 23
        DataBinding.DataField = 'Decision'
        DataBinding.DataSource = dsDecision
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Sold'
          'Lost'
          '')
        TabOrder = 0
        Width = 121
      end
      object cbDecisionBidRevisionID: TcxDBLookupComboBox
        Left = 95
        Top = 23
        DataBinding.DataField = 'DecisionBidRevisionID'
        DataBinding.DataSource = dsDecision
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'FileName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBidRevisions
        TabOrder = 1
        Width = 260
      end
      object edtDecisionDate: TcxDBDateEdit
        Left = 580
        Top = 23
        DataBinding.DataField = 'DecisionDate'
        DataBinding.DataSource = dsDecision
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 95
      end
      object edtDecisionBy: TcxDBTextEdit
        Left = 940
        Top = 23
        DataBinding.DataField = 'DecisionBy'
        DataBinding.DataSource = dsDecision
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 95
      end
      object edtDecisionLoggedDate: TcxDBDateEdit
        Left = 806
        Top = 23
        DataBinding.DataField = 'DecisionLoggedDate'
        DataBinding.DataSource = dsDecision
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 95
      end
    end
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 1533
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProdSchedule.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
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
    end
    object btnCloseOut: TcxButton
      Left = 150
      Top = 9
      Width = 115
      Height = 25
      Caption = 'Close Out'
      TabOrder = 1
      OnClick = btnCloseOutClick
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 175
    Width = 1533
    Height = 587
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Proposal History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdRevisions: TcxGrid
      Left = 1
      Top = 24
      Width = 1525
      Height = 556
      Align = alClient
      TabOrder = 0
      object tvRevisions: TcxGridDBTableView
        OnDblClick = tvRevisionsDblClick
        OnEditing = tvRevisionsEditing
        DataController.DataSource = dsRevisions
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        object tvRevisionsID: TcxGridDBColumn
          Caption = 'Rev ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRevisionsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRevisionsBidRevision: TcxGridDBColumn
          Caption = 'Bid Rev'
          DataBinding.FieldName = 'BidRevision'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = '0.0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRevisionsProposal: TcxGridDBColumn
          Caption = 'Proposal File Name'
          DataBinding.FieldName = 'BidRevFileName'
          PropertiesClassName = 'TcxTextEditProperties'
          OnGetDisplayText = tvRevisionsTakeOffSetGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvRevisionsStatus: TcxGridDBColumn
          DataBinding.FieldName = 'Status'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvRevisionsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 500
        end
        object tvRevisionsBidAmount: TcxGridDBColumn
          Caption = 'Proposal Amount'
          DataBinding.FieldName = 'BidAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvRevisionsBidLF: TcxGridDBColumn
          Caption = 'Proposal LF'
          DataBinding.FieldName = 'BidLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRevisionsBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 70
        end
        object tvRevisionsBidBy: TcxGridDBColumn
          Caption = 'Bid By'
          DataBinding.FieldName = 'BidBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvRevisionsBidPricePerLF: TcxGridDBColumn
          Caption = 'Proposal Price/LF'
          DataBinding.FieldName = 'BidPricePerLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvRevisionsArchPlanSet: TcxGridDBColumn
          Caption = 'Arch Plan Set'
          DataBinding.FieldName = 'ArchFileName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvRevisionsTakeOffSet: TcxGridDBColumn
          Caption = 'Take Off Set'
          DataBinding.FieldName = 'TakeOffSet'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.Prefix = ''
          Visible = False
          OnGetDisplayText = tvRevisionsTakeOffSetGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvRevisions: TcxGridLevel
        GridView = tvRevisions
      end
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Contra' +
      'ctorID'#13#10#9',C.Name AS ContractorName'#13#10#9',C.BuilderInitials'#13#10'FROM PC' +
      'JobData JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.Contracto' +
      'rID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4161240000c
      end>
    Left = 152
    Top = 65
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 184
    Top = 65
  end
  object qryRevisions: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT PBR.ID'#13#10#9',PBR.JobID'#13#10#9',PBR.B' +
      'idRevision'#13#10#9',PBR.BidDate'#13#10#9',PBR.BidBy'#13#10#9',PBR.BidAmount'#13#10#9',PBR.B' +
      'idLF'#13#10#9',CASE WHEN ISNULL(PBR.BidLF,0) = 0 THEN NULL ELSE PBR.Bid' +
      'Amount / PBR.BidLF END AS BidPricePerLF'#13#10#9',ADP.FileName AS ArchF' +
      'ileName'#13#10#9',PBR.TakeOffSet'#13#10#9',PBR.Proposal'#13#10#9',PBR.FileName AS Bid' +
      'RevFileName'#13#10#9',CO.FileName AS AssignedChangeOrder'#13#10#9',PBR.Comment' +
      's'#13#10#9',PBR.Status'#13#10'FROM ProjectBidRevisions PBR'#13#10#9'LEFT OUTER JOIN ' +
      'ArchitectDesignerPlans ADP ON ADP.ID = ArchitectDesignerPlansID ' +
      'AND ADP.PlanType = '#39'Architectural'#39#13#10#9'LEFT OUTER JOIN ChangeOrder' +
      's CO ON CO.ID = PBR.ChangeOrderID'#13#10'WHERE PBR.JobID = @JOBID '#13#10'OR' +
      'DER BY BidRevision'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 409369
      end>
    Left = 288
    Top = 192
  end
  object dsRevisions: TDataSource
    DataSet = qryRevisions
    Left = 288
    Top = 248
  end
  object datDecision: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datDecisionBeforePost
    AfterPost = datDecisionAfterPost
    OnNewRecord = datDecisionNewRecord
    CommandText = 
      'SELECT '#13#10#9'PD.JobID'#13#10#9',PD.Decision'#13#10#9',PD.DecisionBidRevisionID'#13#10#9 +
      ',PD.DecisionBy'#13#10#9',PD.DecisionDate'#13#10#9',PD.DecisionLoggedDate'#13#10'FROM' +
      ' PCProjectData PD'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 617
    Top = 232
  end
  object dsDecision: TDataSource
    DataSet = datDecision
    Left = 617
    Top = 288
  end
  object qryBidRevisions: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',FileName'#13#10'FROM ProjectBidRevisions'#13#10'WHERE ' +
      'JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 753
    Top = 232
  end
  object dsBidRevisions: TDataSource
    DataSet = qryBidRevisions
    Left = 745
    Top = 280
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
    Left = 728
    Top = 9
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 248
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
    object acNewProposal: TAction
      Caption = 'New Proposal Revision'
      Hint = 'Create a New Proposal Revision'
      OnExecute = acNewProposalExecute
    end
    object acPlans: TAction
      Caption = 'Plans (0)'
      Hint = 'View / Create plans'
      OnExecute = acPlansExecute
    end
  end
end
