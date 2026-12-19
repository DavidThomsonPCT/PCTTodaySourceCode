object frmNewJobProjectDEF: TfrmNewJobProjectDEF
  Left = 0
  Top = 0
  Caption = 'New Job Lead (Project)'
  ClientHeight = 317
  ClientWidth = 1004
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1004
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label28: TLabel
      Left = 193
      Top = 15
      Width = 45
      Height = 13
      Alignment = taRightJustify
      Caption = 'Cab. Rep'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 136
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = imgLstButtonGlyphs
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 86
        Top = 0
        Caption = 'Admin'
        ImageIndex = 2
        Style = tbsCheck
      end
    end
    object cbSalesReps1: TcxDBLookupComboBox
      Left = 244
      Top = 12
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'SalesRep'
      Properties.ListColumns = <
        item
          FieldName = 'SalesRep'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSalesReps
      Properties.OnChange = cbSalesReps1PropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnEnter = cbSalesReps1PropertiesChange
      Width = 61
    end
  end
  object pnlJobData: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1004
    Height = 276
    Align = alClient
    Buttons = []
    Caption = 'Job Site Information'
    CaptionColor = 10213059
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 53
      Top = 32
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object Label4: TLabel
      Left = 29
      Top = 113
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label6: TLabel
      Left = 34
      Top = 59
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label7: TLabel
      Left = 20
      Top = 86
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Type'
    end
    object Label9: TLabel
      Left = 372
      Top = 86
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street #'
    end
    object Label10: TLabel
      Left = 495
      Top = 140
      Width = 14
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zip'
    end
    object Label11: TLabel
      Left = 484
      Top = 86
      Width = 74
      Height = 13
      Alignment = taRightJustify
      Caption = 'Suite/PO Box #'
    end
    object Label12: TLabel
      Left = 353
      Top = 59
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Location'
    end
    object Label13: TLabel
      Left = 387
      Top = 140
      Width = 26
      Height = 13
      Alignment = taRightJustify
      Caption = 'State'
    end
    object Label14: TLabel
      Left = 353
      Top = 113
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street Name'
    end
    object Label16: TLabel
      Left = 343
      Top = 179
      Width = 3
      Height = 13
      Alignment = taRightJustify
    end
    object Label15: TLabel
      Left = 687
      Top = 59
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Provider'
    end
    object Label17: TLabel
      Left = 703
      Top = 86
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Type'
    end
    object Label18: TLabel
      Left = 682
      Top = 113
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Category'
    end
    object Label19: TLabel
      Left = 694
      Top = 140
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Source'
    end
    object Label20: TLabel
      Left = 682
      Top = 32
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Login Date'
    end
    object Label21: TLabel
      Left = 854
      Top = 32
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
    end
    object Label5: TLabel
      Left = 342
      Top = 200
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Folder Link'
    end
    object Label8: TLabel
      Left = 17
      Top = 140
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Name'
      Visible = False
    end
    object Label24: TLabel
      Left = 369
      Top = 227
      Width = 44
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Type'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 87
      Top = 29
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 77
    end
    object edtJobName: TcxDBTextEdit
      Left = 87
      Top = 56
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtJobNamePropertiesChange
      Style.Color = 11777023
      TabOrder = 1
      Width = 200
    end
    object cbContractor: TcxDBLookupComboBox
      Left = 87
      Top = 110
      DataBinding.DataField = 'ContractorID'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ContractorID'
      Properties.ListColumns = <
        item
          FieldName = 'ContractorName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsContractors
      Properties.OnCloseUp = cbContractorPropertiesCloseUp
      Style.Color = 11777023
      TabOrder = 3
      OnExit = cbContractorPropertiesCloseUp
      Width = 200
    end
    object edtStreetNumber: TcxDBTextEdit
      Left = 419
      Top = 83
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Style.Color = clWindow
      TabOrder = 6
      Width = 57
    end
    object edtStreetName: TcxDBTextEdit
      Left = 419
      Top = 110
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Style.Color = clWindow
      TabOrder = 8
      Width = 200
    end
    object edtZip: TcxDBTextEdit
      Left = 515
      Top = 137
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 69
    end
    object edtSuitePOBox: TcxDBTextEdit
      Left = 562
      Top = 83
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 57
    end
    object cbJobLocation: TcxDBLookupComboBox
      Left = 419
      Top = 56
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          FieldName = 'City'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCities
      Properties.OnChange = cbBidTypePropertiesChange
      Style.Color = 11777023
      TabOrder = 5
      Width = 200
    end
    object cbBidType: TcxDBLookupComboBox
      Left = 87
      Top = 83
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjectType
      Properties.OnChange = cbBidTypePropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object cbState: TcxDBComboBox
      Left = 419
      Top = 137
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'CA'
        'NV')
      Properties.Sorted = True
      TabOrder = 9
      Width = 57
    end
    object cbLeadType: TcxDBLookupComboBox
      Left = 759
      Top = 83
      DataBinding.DataField = 'Lead_Type'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'TypeID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLeadTypes
      Properties.OnChange = cbLeadTypePropertiesChange
      Style.Color = 11777023
      TabOrder = 12
      Width = 165
    end
    object cbLeadCategory: TcxDBLookupComboBox
      Left = 759
      Top = 110
      DataBinding.DataField = 'Lead_Category'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'CategoryID'
      Properties.ListColumns = <
        item
          FieldName = 'Category'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLeadCategories
      Properties.OnChange = cbLeadCategoryPropertiesChange
      Style.Color = 11777023
      TabOrder = 13
      OnExit = cbLeadCategoryExit
      Width = 165
    end
    object cbLeadSource: TcxDBLookupComboBox
      Left = 759
      Top = 137
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'LeadSource'
      Properties.ListColumns = <
        item
          FieldName = 'LeadSource'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.RowSelect = False
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLeadSources
      Properties.OnChange = cbBidTypePropertiesChange
      Style.Color = 11777023
      TabOrder = 14
      Width = 165
    end
    object edtLeadProvider: TcxDBTextEdit
      Left = 759
      Top = 56
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtLeadProviderPropertiesChange
      Style.Color = 11777023
      TabOrder = 11
      Width = 165
    end
    object edtLeadLoginDate: TcxDBDateEdit
      Left = 759
      Top = 29
      DataBinding.DataField = 'loggedin'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 89
    end
    object edtLeadLoginBy: TcxDBTextEdit
      Left = 871
      Top = 29
      DataBinding.DataField = 'LoggedInBy'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 97
    end
    object gbContractor: TGroupBox
      Left = 18
      Top = 161
      Width = 284
      Height = 45
      Caption = 'Contractor'
      TabOrder = 17
      object Label22: TLabel
        Left = 18
        Top = 17
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'Acct. Mgr'
      end
      object Label3: TLabel
        Left = 172
        Top = 17
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cab. Rep'
      end
      object edtContAcctManager: TcxTextEdit
        Left = 70
        Top = 14
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 77
      end
      object edtContSalesRep: TcxTextEdit
        Left = 223
        Top = 14
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 47
      end
    end
    object gbJob: TGroupBox
      Left = 18
      Top = 207
      Width = 284
      Height = 48
      Caption = 'Job'
      TabOrder = 18
      object Label23: TLabel
        Left = 16
        Top = 17
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'Acct. Mgr'
      end
      object Label2: TLabel
        Left = 172
        Top = 17
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cab. Rep'
      end
      object cbJobAcctManager: TcxDBLookupComboBox
        Left = 70
        Top = 14
        DataBinding.DataField = 'AccountManagerID'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'UserID'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsAccountManager
        TabOrder = 0
        Width = 77
      end
      object cbSalesReps2: TcxDBLookupComboBox
        Left = 223
        Top = 14
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSalesReps
        Properties.OnChange = cbSalesReps1PropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 47
      end
    end
    object edJobFolderLink: TcxDBHyperLinkEdit
      Left = 419
      Top = 197
      DataBinding.DataField = 'JobFolderLink'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.SingleClick = True
      Properties.Prefix = ''
      TabOrder = 19
      Width = 505
    end
    object cbProjectID: TcxDBLookupComboBox
      Left = 87
      Top = 137
      DataBinding.DataField = 'ProjectID'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProjectName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjects
      Properties.OnCloseUp = cbProjectIDPropertiesCloseUp
      Style.Color = clWindow
      TabOrder = 4
      Visible = False
      OnExit = cbProjectIDPropertiesCloseUp
      Width = 200
    end
    object cbPCProjectTypeID: TcxDBLookupComboBox
      Left = 419
      Top = 224
      DataBinding.DataField = 'PCProjectTypeID'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPCProjectType
      Properties.OnChange = cbPCProjectTypeIDPropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 145
    end
  end
  object ActionList1: TActionList
    Images = imgLstButtonGlyphs
    OnUpdate = ActionList1Update
    Left = 432
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 1
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 0
      OnExecute = acCancelExecute
    end
  end
  object datJobInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datJobInfoBeforePost
    AfterPost = datJobInfoAfterPost
    OnNewRecord = datJobInfoNewRecord
    CommandText = 
      'SELECT '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',J' +
      'D.ContractorID'#13#10#9',JD.ContContact'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Locati' +
      'on'#13#10#9',JD.Customer_Expected_Delivery'#13#10#9',JD.AccountManagerID'#13#10#9',JD' +
      '.Role_Contractor'#13#10#9',JD.Sales_Class'#13#10#9',JD.JobFolderLink'#13#10#9',JD.Pro' +
      'jectID'#13#10#9',JD.PCProjectTypeID'#13#10'FROM PCJobData JD'#13#10'WHERE JD.ID = :' +
      'JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 400
    Top = 136
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 400
    Top = 168
  end
  object datCustomTeamLog: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datCustomTeamLogBeforePost
    OnNewRecord = datCustomTeamLogNewRecord
    CommandText = 
      'SELECT '#13#10#9'CTL.jobnum'#13#10#9',CTL.LeadLoginDate'#13#10#9',CTL.LeadLoginBy'#13#10#9',' +
      'CTL.bidtype'#13#10#9',CTL.Number_Of_Units'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Stre' +
      'et_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.State'#13#10#9',CTL.Zip'#13#10#9',CTL.nextfol' +
      'lowupdate'#13#10#9',CTL.Lead_Provider'#13#10#9',CTL.Lead_Type'#13#10#9',CTL.Lead_Cate' +
      'gory'#13#10#9',CTL.Lead_Source'#13#10#9',CTL.loggedin'#13#10#9',CTL.LoggedInBy'#13#10'FROM ' +
      'customteamlog CTL'#13#10'WHERE jobnum = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 440
    Top = 136
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 432
    Top = 168
  end
  object qryCities: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Cities'#13#10'ORDER BY City'
    Parameters = <>
    Left = 536
    Top = 136
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 528
    Top = 168
  end
  object qryContractors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'C.ID AS ContractorID'#13#10#9',C.Name AS ContractorName'#13#10#9',C.' +
      'Sales_Person'#13#10#9',C.AccountManagerID'#13#10#9',AM.UserID AS AccountManage' +
      'r'#13#10'FROM Contractor C'#13#10#9'LEFT OUTER JOIN AccountManagers AM On AM.' +
      'ID = C.AccountManagerID'#13#10'ORDER BY C.Name'
    Parameters = <>
    Left = 472
    Top = 136
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 464
    Top = 168
  end
  object qryContact: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, ContractorID'#13#10#9',Name AS ContactName'#13#10'FROM Leads_Conta' +
      'cts'#13#10'WHERE ContractorID = :ContractorID'#13#10'ORDER BY Name'#13#10
    DataSource = dsContractors
    IndexFieldNames = 'ContractorID'
    MasterFields = 'ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 504
    Top = 136
  end
  object dsContact: TDataSource
    DataSet = qryContact
    Left = 496
    Top = 168
  end
  object qryProjectType: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ProjectType'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 568
    Top = 136
  end
  object dsProjectType: TDataSource
    DataSet = qryProjectType
    Left = 560
    Top = 168
  end
  object imgLstButtonGlyphs: TImageList
    BkColor = 13160660
    Height = 32
    Width = 32
    Left = 366
    Bitmap = {
      494C010103002800040020002000D4D0C800FF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000800000002000000001002000000000000040
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000000
      FF00006B8C00006B9C00006BAD00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D4007B7BCE001010AD001010AD005A5AC600C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D4009494DE009494D600C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      0000007B00000073000000730000007300000073000000730000007300000073
      000000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000428C000073
      9400009CCE000094CE00006BA500007BBD00C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D4008484DE000008AD000010AD001010A5008C8CD600C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      520000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000ADFF000073A50000A5
      DE0000BDEF0000B5EF000073A5000073AD00C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B500C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B500C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A0000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000073AD00009C
      CE0000BDF70000C6F700009CCE000073A500007BB500C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D4009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E700C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A0000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4000094CE000084BD00007BB5000073A5000063
      9C0000C6F70000C6F70000C6F700007BAD000073A50000009400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D4003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD600C8D0D400C8D0D400C8D0D4007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      630000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4000094D600008CC60000B5EF000073A500006BA50000AD
      E70000CEFF0000CEFF0000D6FF0000A5D6000073A5000073A5000073AD00007B
      BD00C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D4009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600C8D0D4006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      630000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400009CDE000084BD0000CEFF0000CEFF00009CD60000BDEF0000CE
      FF0000CEFF0000CEFF0008D6FF0010D6FF00007BAD000073AD000094C6000073
      A500007BBD00C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      630000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400008CC60000B5E70000CEFF0000CEFF0000CEFF0008CE
      FF0010D6FF0010D6FF0018D6FF0029E7FF0010ADD6000094CE0000A5D600007B
      AD00006BA500006BAD00C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC600C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      630000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400009CDE00008CBD0000DEFF0008D6FF0010D6FF0018D6
      FF0021D6FF0029DEFF0031DEFF0042E7FF0018BDE70000A5DE0000BDF70000A5
      DE000073AD00006B9C00C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC600C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      630000730000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400008CC60010BDE70021DEFF0029DEFF0029DE
      FF0031DEFF0042E7FF0042DEFF0008ADDE0000ADE70000C6F70010D6FF0052F7
      FF0018A5CE00006BA500C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D4007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400009CE700008CBD0039E7FF0039E7FF0042E7
      FF0052EFFF0031CEEF0000A5DE0000BDF70000CEFF0031DEFF0084FFFF00B5FF
      FF0052BDD600006BA500C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D4001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D40000948C0000B5EF0000C6F700C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400008CC60029C6E7005AEFFF005AEF
      FF0010B5E70000B5EF0000C6FF0021DEFF006BF7FF00ADFFFF007BE7EF00007B
      B500007BB500007BA500C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B500C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000C6
      FF0000ADE70000B5E70000B5E70000A5E70000ADEF0000D6CE00C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D40000ADEF00008CBD000094C6004ADEF70000AD
      E70000BDF70008D6FF004AE7FF0094FFFF00A5FFFF0029A5CE00007BBD00008C
      CE00C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B500C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD520000730000C8D0D400C8D0D400C8D0D400C8D0D40000B5EF0000AD
      DE0000ADE70000B5EF0000D6FF0008E7FF0008B5DE000094D60000B5F700C8D0
      D400C8D0D4000094EF0000A5DE000094C600009CD60000ADE70000BDEF0000CE
      FF0031DEFF007BFFFF00B5FFFF005AC6DE00007BB5000094D600C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD520000730000C8D0D400C8D0D400C8D0D400C8D0D40000A5D60008B5
      E70000B5E70000ADDE00009CD60000BDEF0008DEFF0018C6EF00009CCE0000A5
      EF0000ADEF00009CCE000094CE0000ADDE0000B5EF0000C6FF0018D6FF0063EF
      FF00A5FFFF0084EFF7000894C6000084C60000ADF700C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD520000730000C8D0D400C8D0D400C8D0D400C8D0D40000ADDE0018D6
      FF0008D6FF0010D6FF0000C6F700009CD60000B5EF0008DEFF0010BDE7000094
      CE000094CE0000A5D60000B5E70000C6F70008D6FF004AE7FF0094FFFF00A5FF
      FF0031B5DE00008CCE0000A5E700C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B500C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A0000730000C8D0D400C8D0D400C8D0D400C8D0D40000B5E70021DE
      FF0039E7FF0063EFFF005AEFFF0021D6FF00009CD60000BDF70000DEFF0000AD
      DE0000ADE70000BDF70000CEFF0031DEFF007BF7FF00B5FFFF0063D6EF000094
      C60000A5E700C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE00C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A0000730000C8D0D400C8D0D400C8D0D400C8D0D40008B5E70029DE
      FF0029DEFF0042E7FF0042E7FF0052FFFF0021D6FF00009CD60000C6F70000B5
      E70000C6FF0018D6FF0063EFFF00A5FFFF0094FFFF0010ADD600009CDE0000B5
      FF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B0000730000C8D0D400C8D0D400C8D0D400C8D0D40000B5E70039E7
      FF0029DEFF0018C6EF0000529400C8D0D4004AFFFF0010B5E70000BDF70008D6
      FF004AE7FF0094FFFF00ADFFFF0039CEE70000A5CE0000B5EF00C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      00000073000000730000C8D0D400C8D0D400C8D0D400C8D0D40000ADE70039E7
      FF0031DEFF0021B5DE0010ADDE00C8D0D40042F7FF0031EFFF0031DEFF0084FF
      FF00B5FFFF006BE7F70000A5DE0000B5DE000000FF00C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C600C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000B5E70031DE
      FF0039DEFF0021B5DE0029E7FF00C8D0D400C8D0D40039FFFF0021CEF70039C6
      EF0029DEFF0000A5DE0000ADEF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00C8D0D4008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000BDFF0018CE
      FF004AE7FF0029B5DE0039DEFF00C8D0D400C8D0D40000F7FF0031EFFF0010AD
      DE0021DEFF0010C6F70000BDF700C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE00C8D0D400C8D0D4008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B500C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B0000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000CE
      FF005AEFFF0031BDDE0031BDE70052FFFF00C8D0D400C8D0D40031FFFF0029CE
      F70021CEF70021D6FF0000BDF700C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600C8D0D400C8D0D400C8D0D400C8D0D4007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C600C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B0000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D40000E7
      FF0029DEFF004AD6EF0031BDDE0042D6F7005AFFFF00C8D0D40039FFFF0039E7
      FF0029C6EF0031E7FF0000BDF700C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C600C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D4005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B0000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D40000D6FF0063EFFF0039BDDE0039BDDE0042D6F70039D6FF0042DEFF0042E7
      FF0031CEEF0042E7FF0000B5E70000A5FF00C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D4003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B500C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      730000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D40000D6FF0018D6FF0063E7F70042BDDE0039BDDE0031BDDE0042D6F7004AE7
      FF0042DEFF0042E7FF0000BDFF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4004242D6002129D6005A7BF700739CFF005284
      FF000808C600C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D4002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B0000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D40000E7FF0042E7FF006BEFFF004ACEE7004ACEEF005AEFFF0052EF
      FF0052EFFF0042DEFF0000C6FF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400A5A5EF004A4ADE000810CE001821
      D6008484E700C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D4001818C6001839E7000810CE002121BD008484
      DE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD0000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D40000E7FF004AEFFF007BFFFF006BF7FF0063EFFF005AEF
      FF005AEFFF0029CEF70000CEFF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D4007B7B
      DE00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4003131C600ADADE700C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      000000840000C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D40000E7FF0031DEFF0084FFFF0084FFFF0084FF
      FF0063EFFF0000BDEF0000DEFF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D40000D6FF0000BDF70021CEF70018CE
      F70000B5EF0000CEFF00C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0D400C8D0
      D400C8D0D400C8D0D400C8D0D400C8D0D4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000200000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFFFFFFFFFFFFFFFFFF00000000
      FFFFFFFFFFFFFFFFFFFFE1FF00000000F0FFF9FFFFE007FFFFFFC0FF00000000
      E03FF07FFFE007FFFFFF80FF00000000E01FE01FFFE007FFFFFFC07F00000000
      C007C00FFFE007FFFFFE003F00000000C0038007FFE007FFFFFC000F00000000
      C0010007FFE007FFFFF8000700000000E0000003FFE007FFFFFC000300000000
      E0000003FFE007FFFFFC000300000000E0000007FFE007FFFFFE000300000000
      E000000FC0000003FFFE000300000000F800003FC0000003F1FF000300000000
      FC00007FC0000003E03E000F00000000FF0000FFC0000003C018003F00000000
      FF8001FFC0000003C000007F00000000FFC001FFC0000003C00001FF00000000
      FF8000FFC0000003C00007FF00000000FF80007FC0000003C0000FFF00000000
      FF00003FC0000003C1003FFF00000000FF00003FC0000003C1007FFF00000000
      FE00001FFFE007FFC181FFFF00000000FE00800FFFE007FFC181FFFF00000000
      FE00C00FFFE007FFE0C1FFFF00000000FC01E007FFE007FFE041FFFF00000000
      FC03F003FFE007FFF000FFFF00000000FC03F803FFE007FFF001FFFF00000000
      FE07FC03FFE007FFF801FFFF00000000FF07FE0FFFE007FFFC01FFFF00000000
      FFEFFF3FFFE007FFFE01FFFF00000000FFFFFFFFFFFFFFFFFF03FFFF00000000
      FFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000000000
      000000000000}
  end
  object qryAccountManagers: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM AccountManagers'#13#10'ORDER BY UserID'
    Parameters = <>
    Left = 600
    Top = 136
  end
  object dsAccountManager: TDataSource
    DataSet = qryAccountManagers
    Left = 592
    Top = 168
  end
  object qryContactName: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT Name '#13#10'FROM Leads_Contacts'#13#10'WHERE ID = :ContactID'
    Parameters = <
      item
        Name = 'ContactID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 624
    Top = 193
  end
  object qryAccountManager: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT UserID'#13#10'FROM AccountManagers'#13#10'WHERE ID = :AccountManagerI' +
      'D'
    Parameters = <
      item
        Name = 'AccountManagerID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 648
    Top = 193
  end
  object updExpected: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @EXPECTED DATETIME = :Expec' +
      'ted'#13#10'DECLARE @USERID VARCHAR(50) = :UserID'#13#10#13#10'DECLARE @SALES DAT' +
      'ETIME'#13#10'DECLARE @GREEN DATETIME'#13#10'DECLARE @FINAL DATETIME'#13#10#13#10'SELEC' +
      'T @FINAL = MIN(CalendarDays)'#13#10'FROM'#13#10#9'(SELECT TOP (25) CalendarDa' +
      'ys '#13#10#9'FROM Calendar '#13#10#9'WHERE (CalendarDays < @EXPECTED) '#13#10#9#9'AND ' +
      '(OfficeWorkdays LIKE '#39'Workday'#39') '#13#10#9'ORDER BY CalendarDays DESC) A' +
      'S Cal'#13#10#13#10'SELECT @GREEN = MIN(CalendarDays)'#13#10'FROM'#13#10#9'(SELECT TOP (' +
      '30) CalendarDays '#13#10#9' FROM Calendar '#13#10#9' WHERE (CalendarDays < @EX' +
      'PECTED) '#13#10#9#9'AND (OfficeWorkdays LIKE '#39'Workday'#39') '#13#10#9'ORDER BY Cale' +
      'ndarDays DESC) AS Cal'#13#10#13#10'SELECT @SALES = MIN(CalendarDays)'#13#10'FROM' +
      #13#10#9'(SELECT TOP (35) CalendarDays '#13#10#9' FROM Calendar '#13#10#9' WHERE (Ca' +
      'lendarDays < @EXPECTED) '#13#10#9#9'AND (OfficeWorkdays LIKE '#39'Workday'#39') ' +
      #13#10#9' ORDER BY CalendarDays DESC) AS Cal'#13#10#13#10'UPDATE PCJobData '#13#10#9'SE' +
      'T Target_Sales_DT = @SALES,'#13#10#9#9'Target_GrnFldr_Complete_DT = @GRE' +
      'EN,'#13#10#9#9'Target_Finalized_DT = @FINAL'#13#10'WHERE ID = @JOBID'#13#10#13#10'INSERT' +
      ' INTO ChangeLog_CabinetCustExpectedDelvDate (JobID, LoginDate, L' +
      'oginBy, ContactPerson, Comments, ExpectedDeliveryDate) '#13#10#9'VALUES' +
      ' (@JOBID, GETDATE(), @USERID, '#39'SYSTEM'#39','#39'Initial Entry from Job R' +
      'equest Form'#39',@EXPECTED) '#13#10#13#10#13#10
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Expected'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 616
    Top = 241
  end
  object updFollowUp: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID'#13#10#13#10'DECLARE @SALES DATETIME'#13#10'DECLARE @GREEN DATETIME'#13#10'DECLARE ' +
      '@FINAL DATETIME'#13#10'DECLARE @JOBNUMPART VARCHAR(20)'#13#10#13#10'SET @JOBNUMP' +
      'ART = (SELECT CASE WHEN LEN(Part) <> 0 THEN CAST(JobNum AS VARCH' +
      'AR(10))+'#39'-'#39'+Part ELSE CAST(JobNum AS VARCHAR(10)) END FROM PCJob' +
      'Data WHERE ID = @JOBID)'#13#10#13#10'INSERT INTO ChangeLog (fielda, JobID,' +
      ' JobID_New, datelogged, userlogged, Contact, FollowUpSource, why' +
      ', changeto) '#13#10#9'VALUES ('#39'FollowUp'#39',@JOBNUMPART, @JOBID, GETDATE()' +
      ', @USERID, NULL,'#39'Cab'#39','#39'New Job Lead'#39',GetDate()) '
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 656
    Top = 241
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmLeads.ConnMPCS
    ProcedureName = 'spSendSQLEmailJobRequest;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Prepared = True
    Left = 542
    Top = 3
  end
  object qryRecipients: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT eMail'#13#10'FROM gasBinder.dbo.Users '#13#10'WHERE Status = '#39'ENABLED' +
      #39' AND eMail IS NOT NULL '#13#10#9'AND ((UserInitials = :UserID) OR (Not' +
      'ifyNewJob = 1 )) '
    Parameters = <
      item
        Name = 'UserID'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 5
        Value = Null
      end>
    Left = 240
    Top = 65
  end
  object qrySalesReps: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM SalesReps'#13#10'WHERE ISNULL(LastJob,0) > 0'#13#10#9'AND ISNU' +
      'LL(Active,0) = 1'#13#10'ORDER BY SalesRep'
    Parameters = <>
    Left = 632
    Top = 136
  end
  object dsSalesReps: TDataSource
    DataSet = qrySalesReps
    Left = 624
    Top = 168
  end
  object qryContractorData: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'C.ID'#13#10#9',C.Sales_Person'#13#10#9',C.AccountManagerID '#13#10#9',AM.Us' +
      'erID'#13#10'FROM Contractor C'#13#10#9'LEFT OUTER JOIN AccountManagers AM ON ' +
      'AM.ID = C.AccountManagerID'#13#10'WHERE C.Name = :ContractorName'
    Parameters = <
      item
        Name = 'ContractorName'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 672
    Top = 193
  end
  object qryLeadTypes: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Lead_Types'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 792
    Top = 210
  end
  object qryLeadCategories: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT LC.TypeID'#13#10#9',LT.Name AS TypeName'#13#10#9',LC.CatID AS CategoryI' +
      'D'#13#10#9',LC.Name AS Category'#13#10'FROM Lead_Categories LC'#13#10#9'INNER JOIN L' +
      'ead_Types LT ON LT.TypeID = LC.TypeID'#13#10'WHERE LT.Name = :TypeName' +
      #13#10'ORDER BY LC.Name'
    IndexFieldNames = 'TypeID'
    Parameters = <
      item
        Name = 'TypeName'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 824
    Top = 210
  end
  object qryLeadSources: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM vLeadSources'#13#10'WHERE Category = :Category'#13#10'ORDER B' +
      'Y LeadSource'
    Parameters = <
      item
        Name = 'Category'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 856
    Top = 210
  end
  object dsLeadTypes: TDataSource
    DataSet = qryLeadTypes
    Left = 792
    Top = 242
  end
  object dsLeadCategories: TDataSource
    DataSet = qryLeadCategories
    Left = 824
    Top = 242
  end
  object dsLeadSources: TDataSource
    DataSet = qryLeadSources
    Left = 856
    Top = 242
  end
  object qryNextJobNumber: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SALESREP VARCHAR(20) = :SalesRep'#13#10'DECLARE @DONTCARE BIT' +
      ' = :DontCare'#13#10'DECLARE @LASTJOBNUMBER INT'#13#10'DECLARE @NEXTJOBNUMBER' +
      ' INT'#13#10'DECLARE @RECORDCOUNT INT'#13#10#13#10'DECLARE @SLASTJOB VARCHAR(10)'#13 +
      #10'DECLARE @LASTJOBTEST INT'#13#10'DECLARE @SNEXTJOB VARCHAR(10)'#13#10'DECLAR' +
      'E @NEXTJOBTEST INT'#13#10#13#10'SET @LASTJOBNUMBER = (SELECT LastJob AS La' +
      'stJobNum FROM SalesReps WHERE SalesRep = @SALESREP)'#13#10'SET @NEXTJO' +
      'BNUMBER = (SELECT (LastJob + 1) AS NextJobNum FROM SalesReps WHE' +
      'RE SalesRep = @SALESREP)'#13#10#13#10'IF @DONTCARE = 0'#13#10'BEGIN'#13#10#9'-- JobNumb' +
      'er already used'#13#10#9'SET @RECORDCOUNT = (SELECT COUNT(*) FROM PCJob' +
      'Data WHERE JobNum = @NEXTJOBNUMBER)'#13#10#9'IF @RECORDCOUNT <> 0'#13#10#9'BEG' +
      'IN'#13#10#9#9'SET @NEXTJOBNUMBER = -1'#13#10#9'END'#13#10#9'ELSE'#13#10#9'BEGIN'#13#10#9#9'-- Range C' +
      'heck'#13#10#9#9'SET @SLASTJOB = CAST(@LASTJOBNUMBER AS VARCHAR(10))'#13#10#9#9'S' +
      'ET @LASTJOBTEST = CAST(LEFT(@SLASTJOB,2) AS INT)'#13#10#13#10#9#9'SET @SNEXT' +
      'JOB = CAST(@NEXTJOBNUMBER AS VARCHAR(10))'#13#10#9#9'SET @NEXTJOBTEST = ' +
      'CAST(LEFt(@SNEXTJOB,2) AS INT)'#13#10#13#10#9#9'IF @LASTJOBTEST <> @NEXTJOBT' +
      'EST'#13#10#9#9'BEGIN'#13#10#9#9#9'SET @NEXTJOBNUMBER = -2'#13#10#9#9'END'#13#10#9#9'ELSE'#13#10#9#9'BEGIN' +
      #13#10#9#9#9'SET @NEXTJOBNUMBER = (SELECT (LastJob + 1) AS NextJobNum FR' +
      'OM SalesReps WHERE SalesRep = @SALESREP)'#13#10#9#9'END'#13#10#9'END'#13#10'END'#13#10'SELE' +
      'CT @NEXTJOBNUMBER AS NextJobNum'
    Parameters = <
      item
        Name = 'SalesRep'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end
      item
        Name = 'DontCare'
        Size = -1
        Value = Null
      end>
    Left = 642
    Top = 63
  end
  object datSalesRep: TADODataSet
    Connection = dmLeads.ConnMPCS
    CommandText = 
      'SELECT '#13#10#9'SalesRep'#13#10#9',LastJob'#13#10'FROM SalesReps '#13#10'WHERE SalesRep =' +
      ' :SalesRep'
    Parameters = <
      item
        Name = 'SalesRep'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 482
    Top = 55
  end
  object qryJobInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.PDSSalesRep'#13#10#9',JD.Job_Name'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Cont' +
      'ractor'#13#10#9',JD.ContractorID'#13#10#9',JD.ArchitectID'#13#10#9',JD.DesignerID'#13#10#9',' +
      'JD.Job_Location'#13#10#9',JD.JobStatus'#13#10#9',JD.JobFolderLink'#13#10#9',JD.Accoun' +
      'tManagerID'#13#10#9',JD.Role_Contractor'#13#10#9',JD.ProjectID'#13#10#9',CTL.Street_N' +
      'um'#13#10#9',CTL.Street_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.CustomerJobStatus' +
      #13#10#9',CTL.State'#13#10#9',CTL.Zip'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customt' +
      'eamlog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 954
    Top = 102
  end
  object qryContactInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Leads_Contacts '#13#10'WHERE ID = :ContactID'
    Parameters = <
      item
        Name = 'ContactID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 954
    Top = 153
  end
  object qryContractorInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Contractor'#13#10'WHERE ID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 954
    Top = 201
  end
  object updSetNoBid: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @JOBID INT = ' +
      ':JobID'#13#10#13#10'DECLARE @USESAPPLIANCES BIT'#13#10'DECLARE @USESCOUNTERS BIT' +
      #13#10'DECLARE @USESFLOORING BIT'#13#10'DECLARE @USESDESIGNSERVIES BIT'#13#10'DEC' +
      'LARE @USESWINDOWCOVERS BIT '#13#10#13#10'DECLARE @FOUNDAPPLIANCES INT'#13#10'DEC' +
      'LARE @FOUNDCOUNTERS INT'#13#10'DECLARE @FOUNDFLOORING INT'#13#10'DECLARE @FO' +
      'UNDDESIGNSERVIES INT'#13#10'DECLARE @FOUNDWINDOWCOVERS INT'#13#10'DECLARE @F' +
      'OUNDBID INT'#13#10#13#10'SET @FOUNDBID = (SELECT COUNT(JobID) FROM Product' +
      'LineBids WHERE JobID = @JOBID)'#13#10#13#10'IF @FOUNDBID = 0'#13#10'BEGIN'#13#10#9'INSE' +
      'RT INTO ProductLineBids (JobID) VALUES (@JOBID)'#13#10'END '#13#10#13#10'SELECT ' +
      #13#10#9' @USESAPPLIANCES = UsesAppliances'#13#10#9',@USESCOUNTERS = UsesCoun' +
      'ters'#13#10#9',@USESFLOORING = UsesFlooring'#13#10#9',@USESDESIGNSERVIES = Use' +
      'sDesignServies'#13#10#9',@USESWINDOWCOVERS = UsesWindowCovers '#13#10'FROM Co' +
      'ntractorProfile'#13#10'WHERE ContractorID = @CONTRACTORID'#13#10#13#10'IF @USESA' +
      'PPLIANCES = 0'#13#10'BEGIN'#13#10#9'SET @FOUNDAPPLIANCES = (SELECT COUNT(ID) ' +
      'FROM Appliance_Jobs WHERE JobID = @JOBID)'#13#10#9'IF @FOUNDAPPLIANCES ' +
      '= 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE ProductLineBids SET RequestApplianceBid = ' +
      '0, NoApplianceBidReasonID = 5 WHERE JobID = @JOBID'#13#10#9'END'#13#10'END'#13#10#13 +
      #10'IF @USESCOUNTERS = 0'#13#10'BEGIN'#13#10#9'SET @FOUNDCOUNTERS = (SELECT COUN' +
      'T(ID) FROM CounterTop_Jobs WHERE JobID = @JOBID)'#13#10#9'IF @FOUNDCOUN' +
      'TERS = 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE ProductLineBids SET RequestCounterTop' +
      'Bid = 0, NoCounterTopBidReasonID = 7 WHERE JobID = @JOBID'#13#10#9'END'#13 +
      #10'END'#13#10#13#10'IF @USESFLOORING = 0'#13#10'BEGIN'#13#10#9'SET @FOUNDFLOORING = (SELE' +
      'CT COUNT(ID) FROM Floor_Jobs WHERE JobID = @JOBID)'#13#10#9'IF @FOUNDFL' +
      'OORING = 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE ProductLineBids SET RequestFloorBid' +
      ' = 0, NoFloorBidReasonID = 6 WHERE JobID = @JOBID'#13#10#9'END'#13#10'END'#13#10#13#10 +
      'IF @USESDESIGNSERVIES = 0'#13#10'BEGIN'#13#10#9'SET @FOUNDDESIGNSERVIES = (SE' +
      'LECT COUNT(ID) FROM Design_Jobs WHERE JobID = @JOBID)'#13#10#9'IF @FOUN' +
      'DDESIGNSERVIES = 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE ProductLineBids SET Request' +
      'DesignBid = 0, NoDesignBidReasonID = 2 WHERE JobID = @JOBID'#13#10#9'EN' +
      'D'#13#10'END'#13#10#13#10'IF @USESWINDOWCOVERS  = 0'#13#10'BEGIN'#13#10#9'SET @FOUNDWINDOWCOV' +
      'ERS = (SELECT COUNT(ID) FROM Window_Jobs WHERE JobID = @JOBID)'#13#10 +
      #9'IF @FOUNDWINDOWCOVERS = 0'#13#10#9'BEGIN'#13#10#9#9'UPDATE ProductLineBids SET' +
      ' RequestwindowBid = 0, NoWindowBidReasonID = 5 WHERE JobID = @JO' +
      'BID'#13#10#9'END'#13#10'END'#13#10
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 307
    Top = 74
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 328
    Top = 169
  end
  object qryProjects: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PP.ID'#13#10#9',PP.ProjectName'#13#10#9',C.Name AS Contractor'#13#10'FROM ' +
      'ProductProjects PP'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = PP.B' +
      'uilderID'#13#10'WHERE (C.Name = :Contractor AND PP.Status = '#39'Active'#39') ' +
      'OR PP.ID IN (371,373)'#13#10'UNION ALL'#13#10'SELECT '#13#10#9'-1'#13#10#9','#39'... Add New P' +
      'roject...'#39#13#10#9',NULL'#13#10'ORDER BY PP.ProjectName'
    Parameters = <
      item
        Name = 'Contractor'
        DataType = ftString
        Size = 150
        Value = Null
      end>
    Left = 288
    Top = 168
  end
  object dsPCProjectType: TDataSource
    DataSet = qryPCProjectType
    Left = 496
    Top = 217
  end
  object qryPCProjectType: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM PCProjectType'#13#10'ORDER BY Description '
    Parameters = <>
    Left = 464
    Top = 217
  end
  object cmdNewProject: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @NEWPROJECTID INT'#13#10#13#10'DECLAR' +
      'E @HASPROJECTID INT = NULL'#13#10#13#10'SET @HASPROJECTID = (SELECT COUNT(' +
      'JD.ID) FROM PCJobData JD INNER JOIN ProductProjects P ON P.ID = ' +
      'JD.ProjectID WHERE JD.ID = @JOBID AND P.ID IS NOT NULL)'#13#10#13#10'IF @H' +
      'ASPROJECTID = 0'#13#10'BEGIN'#13#10#9'INSERT INTO ProductProjects (BuilderID,' +
      ' ProjectName, ProjectLocation, ProjectType, Status, StatusLogged' +
      'Date, StatusLoggedBy)'#13#10#9'SELECT ContractorID, Job_Name, Job_Locat' +
      'ion, '#39'Prod.'#39', '#39'Active'#39', GETDATE(), '#39'System'#39#13#10#9'FROm PCJobData'#13#10#9'W' +
      'HERE ID = @JOBID'#13#10#13#10#9'SET @NEWPROJECTID = @@IDENTITY'#13#10#13#10#9'UPDATE P' +
      'CJobData SET ProjectID = @NEWPROJECTID WHERE ID = @JOBID'#13#10'END'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 680
    Top = 8
  end
end
