object frmArchitecturalDesignerPlanDEF: TfrmArchitecturalDesignerPlanDEF
  Left = 0
  Top = 0
  Caption = 'New Arch/Des Plan Entry'
  ClientHeight = 725
  ClientWidth = 910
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
    Width = 910
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      910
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
    object btnCancelWhateverThisIs: TcxButton
      Left = 792
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelWhateverThisIsClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 910
    Height = 684
    Align = alClient
    TabOrder = 1
    DesignSize = (
      910
      684)
    object cxLabel1: TcxLabel
      Left = 79
      Top = 12
      Caption = 'Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 107
    end
    object cxLabel2: TcxLabel
      Left = 29
      Top = 43
      Caption = 'Builder Initials'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 107
    end
    object cxLabel3: TcxLabel
      Left = 12
      Top = 132
      Caption = 'Document Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 107
    end
    object cxLabel4: TcxLabel
      Left = 79
      Top = 161
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 107
    end
    object cxLabel5: TcxLabel
      Left = 81
      Top = 219
      Caption = 'Link'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 107
    end
    object cxDBComboBox1: TcxDBComboBox
      Left = 113
      Top = 11
      DataBinding.DataField = 'PlanType'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Architectural'
        'Designer')
      TabOrder = 5
      Width = 200
    end
    object edtBuilderInitials: TcxTextEdit
      Left = 113
      Top = 42
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 80
    end
    object edtDocumentName: TcxDBTextEdit
      Left = 113
      Top = 131
      DataBinding.DataField = 'DocumentName'
      DataBinding.DataSource = dsPlan
      Properties.MaxLength = 12
      TabOrder = 8
      Width = 121
    end
    object edtDocumentDate: TcxDBDateEdit
      Left = 113
      Top = 160
      DataBinding.DataField = 'DocumentDate'
      DataBinding.DataSource = dsPlan
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 9
      Width = 121
    end
    object hlLinkToDocument: TcxDBHyperLinkEdit
      Left = 113
      Top = 218
      DataBinding.DataField = 'LinkToDocument'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taLeftJustify
      Properties.UsePrefix = upNever
      TabOrder = 10
      Width = 776
    end
    object cxLabel6: TcxLabel
      Left = 50
      Top = 190
      Caption = 'File Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 107
    end
    object edtFileName: TcxDBTextEdit
      Left = 113
      Top = 189
      DataBinding.DataField = 'FileName'
      DataBinding.DataSource = dsPlan
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 390
    end
    object mComments: TcxDBMemo
      Left = 16
      Top = 281
      Anchors = [akLeft, akTop, akRight, akBottom]
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsPlan
      TabOrder = 13
      Height = 391
      Width = 877
    end
    object cxLabel7: TcxLabel
      Left = 16
      Top = 259
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 79
    end
    object cxLabel8: TcxLabel
      Left = 27
      Top = 74
      Caption = 'Project Initials'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 105
    end
    object edtProjectAbbr: TcxTextEdit
      Left = 113
      Top = 73
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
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
      TabOrder = 17
      OnClick = btnCopyClick
    end
    object imgPreview: TcxDBImage
      Left = 568
      Top = 6
      DataBinding.DataField = 'Preview'
      DataBinding.DataSource = dsPlan
      Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave]
      TabOrder = 18
      OnDblClick = imgPreviewDblClick
      Height = 206
      Width = 321
    end
    object cxLabel9: TcxLabel
      Left = 80
      Top = 103
      Caption = 'Delta'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 19
      AnchorX = 111
    end
    object edtDelta: TcxDBCurrencyEdit
      Left = 113
      Top = 102
      DataBinding.DataField = 'Delta'
      DataBinding.DataSource = dsPlan
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 7
      Width = 80
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 188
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
  object datPlan: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datPlanAfterOpen
    BeforePost = datPlanBeforePost
    AfterPost = datPlanAfterPost
    OnNewRecord = datPlanNewRecord
    CommandText = 'SELECT *'#13#10'FROM ArchitectDesignerPlans'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 224
  end
  object dsPlan: TDataSource
    DataSet = datPlan
    Left = 256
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
    Left = 400
    Top = 81
  end
end
