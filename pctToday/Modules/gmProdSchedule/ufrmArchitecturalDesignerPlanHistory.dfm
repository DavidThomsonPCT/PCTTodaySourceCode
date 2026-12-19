object frmArchitecturalDesignerPlanHistory: TfrmArchitecturalDesignerPlanHistory
  Left = 0
  Top = 0
  Caption = 'Architectural & Designer Plan History'
  ClientHeight = 790
  ClientWidth = 1774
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
    Width = 1774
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
      Caption = 'New Plan'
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
    Width = 1774
    Height = 677
    Align = alClient
    TabOrder = 1
    object grdPlans: TcxGrid
      Left = 1
      Top = 1
      Width = 1772
      Height = 675
      Align = alClient
      TabOrder = 0
      object tvPlans: TcxGridDBTableView
        PopupMenu = pmCopy
        OnDblClick = tvPlansDblClick
        OnEditing = tvPlansEditing
        DataController.DataSource = dsPlans
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnCustomDrawColumnHeader = tvPlansCustomDrawColumnHeader
        object tvPlansID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPlansPlanType: TcxGridDBColumn
          Caption = 'Type'
          DataBinding.FieldName = 'PlanType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 150
        end
        object tvPlansDocumentName: TcxGridDBColumn
          Caption = 'Document Name'
          DataBinding.FieldName = 'DocumentName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPlansFileName: TcxGridDBColumn
          Caption = 'File Name'
          DataBinding.FieldName = 'FileName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvPlansDocumentDate: TcxGridDBColumn
          Caption = 'Document Date'
          DataBinding.FieldName = 'DocumentDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 95
        end
        object tvPlansComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 836
        end
        object tvPlansLinkToDocument: TcxGridDBColumn
          Caption = 'Linked To Document'
          DataBinding.FieldName = 'LinkToDocument'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          OnGetDisplayText = tvPlansLinkToDocumentGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 432
        end
        object tvPlansLoggedBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPlansLoggedDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvPlansCancelledBy: TcxGridDBColumn
          DataBinding.FieldName = 'CancelledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPlansCancelledDate: TcxGridDBColumn
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvPlans: TcxGridLevel
        GridView = tvPlans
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
  object qryPlans: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryPlansAfterOpen
    CommandText = 'SELECT *'#13#10'FROM ArchitectDesignerPlans'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 416124
      end>
    Left = 120
    Top = 217
  end
  object dsPlans: TDataSource
    DataSet = qryPlans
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
