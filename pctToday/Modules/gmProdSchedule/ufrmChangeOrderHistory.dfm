object frmChangeOrderHistory: TfrmChangeOrderHistory
  Left = 0
  Top = 0
  Caption = 'Change Ordrer History'
  ClientHeight = 780
  ClientWidth = 1821
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1821
    Height = 113
    Align = alTop
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 51
      Top = 13
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 83
    end
    object cxLabel2: TcxLabel
      Left = 22
      Top = 42
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 83
    end
    object cxLabel3: TcxLabel
      Left = 26
      Top = 71
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 83
    end
    object cxLabel4: TcxLabel
      Left = 245
      Top = 13
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 270
    end
    object edtJobNum: TcxDBTextEdit
      Left = 89
      Top = 12
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 65
    end
    object edtPart: TcxDBTextEdit
      Left = 276
      Top = 12
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 63
    end
    object edtContractor: TcxDBTextEdit
      Left = 89
      Top = 41
      DataBinding.DataField = 'ContractorName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 250
    end
    object edtJobName: TcxDBTextEdit
      Left = 89
      Top = 70
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 250
    end
    object btnNewPlan: TcxButton
      Left = 441
      Top = 40
      Width = 120
      Height = 25
      Caption = 'New Change Order'
      TabOrder = 8
      OnClick = btnNewPlanClick
    end
    object btnJobFolderLink: TcxButton
      Left = 441
      Top = 11
      Width = 120
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 9
      OnClick = btnJobFolderLinkClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 113
    Width = 1821
    Height = 667
    Align = alClient
    TabOrder = 1
    object grdChangeOrders: TcxGrid
      Left = 1
      Top = 1
      Width = 1819
      Height = 665
      Align = alClient
      TabOrder = 0
      object tvChangeOrders: TcxGridDBTableView
        PopupMenu = pmCopy
        OnDblClick = tvChangeOrdersDblClick
        OnEditing = tvChangeOrdersEditing
        DataController.DataSource = dsChangeOrders
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnCustomDrawColumnHeader = tvChangeOrdersCustomDrawColumnHeader
        object tvChangeOrdersID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangeOrdersJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangeOrdersFileName: TcxGridDBColumn
          Caption = 'File Name'
          DataBinding.FieldName = 'FileName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 223
        end
        object tvChangeOrdersDocumentDate: TcxGridDBColumn
          Caption = 'Document Date'
          DataBinding.FieldName = 'DocumentDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 95
        end
        object tvChangeOrdersLinkToDocument: TcxGridDBColumn
          Caption = 'Linked To Document'
          DataBinding.FieldName = 'LinkToDocument'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvChangeOrdersComments: TcxGridDBColumn
          Caption = 'CO Comments'
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 375
        end
        object tvChangeOrdersAppliedLotsComments: TcxGridDBColumn
          Caption = 'Applied Lots Comments'
          DataBinding.FieldName = 'AppliedLotsComments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 205
        end
        object tvChangeOrdersLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvChangeOrdersLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChangeOrdersProposalFilename: TcxGridDBColumn
          Caption = 'Proposal Filename'
          DataBinding.FieldName = 'ProposalFilename'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 188
        end
        object tvChangeOrdersStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangeOrdersProposalComments: TcxGridDBColumn
          Caption = 'Proposal Comments'
          DataBinding.FieldName = 'ProposalComments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 375
        end
        object tvChangeOrdersArchiectDesignPlansFileName: TcxGridDBColumn
          Caption = 'Archiect/Design Plans Filename'
          DataBinding.FieldName = 'ArchiectDesignPlansFileName'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 252
        end
        object tvChangeOrdersCancelledBy: TcxGridDBColumn
          Caption = 'Cancelled By'
          DataBinding.FieldName = 'CancelledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvChangeOrdersCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvChangeOrdersCancelledComments: TcxGridDBColumn
          Caption = 'Cancelled Comments'
          DataBinding.FieldName = 'CancelledComments'
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvChangeOrders: TcxGridLevel
        GridView = tvChangeOrders
      end
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Contra' +
      'ctorID'#13#10#9',JD.JobFolderLink'#13#10#9',C.Name AS ContractorName'#13#10#9',C.Buil' +
      'derInitials'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTER JOIN Contractor C ON' +
      ' C.ID = JD.ContractorID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4161240000c
      end>
    Left = 336
    Top = 17
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 336
    Top = 49
  end
  object qryChangeOrders: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryChangeOrdersAfterOpen
    CommandText = 
      'SELECT CO.*'#13#10#9',PBR.FileName AS ProposalFilename'#13#10#9',ADP.FileName ' +
      'AS ArchiectDesignPlansFilename'#13#10#9',PBR.Comments AS ProposalCommen' +
      'ts'#13#10'FROM ChangeOrders CO'#13#10#9'LEFT OUTER JOIN ProjectBidRevisions P' +
      'BR ON PBR.ID = CO.BidRevisionID'#13#10#9'LEFT OUTER JOIN ArchitectDesig' +
      'nerPlans ADP ON ADP.ID = PBR.ArchitectDesignerPlansID'#13#10'WHERE CO.' +
      'JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 409369
      end>
    Left = 120
    Top = 217
  end
  object dsChangeOrders: TDataSource
    DataSet = qryChangeOrders
    Left = 152
    Top = 217
  end
  object pmCopy: TPopupMenu
    Left = 216
    Top = 305
    object CopyFileNametoClipboard1: TMenuItem
      Caption = 'Copy File Name to Clipboard'
      OnClick = CopyFileNametoClipboard1Click
    end
  end
end
