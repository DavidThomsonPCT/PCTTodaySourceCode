inherited frmDataEntry: TfrmDataEntry
  Left = 2582
  Top = 289
  Caption = 'Survey Data Entry'
  ClientHeight = 703
  ClientWidth = 823
  ExplicitWidth = 837
  ExplicitHeight = 743
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 684
    Width = 823
    Panels = <
      item
        Text = 'UserID:'
        Width = 120
      end
      item
        Width = 280
      end
      item
        Text = 'gasBinder: '
        Width = 420
      end>
    ExplicitTop = 683
    ExplicitWidth = 819
  end
  object ScrollBox1: TScrollBox [1]
    Left = 0
    Top = 44
    Width = 823
    Height = 640
    VertScrollBar.Smooth = True
    VertScrollBar.Tracking = True
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    Color = clBtnFace
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 819
    ExplicitHeight = 639
    object GroupBox2: TGroupBox
      Left = 0
      Top = 392
      Width = 817
      Height = 239
      Caption = 'Followup Information'
      TabOrder = 22
    end
    object lblScore: TcxLabel
      Left = 593
      Top = 120
      Caption = 'Score'
    end
    object edFormLink: TcxDBHyperLinkEdit
      Left = 126
      Top = 143
      TabStop = False
      DataBinding.DataField = 'FormLink'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.ReadOnly = True
      Properties.SingleClick = True
      Properties.UsePrefix = upNever
      Properties.Prefix = ''
      Style.BorderStyle = ebsNone
      Style.Color = clBtnFace
      Style.TransparentBorder = True
      StyleFocused.BorderStyle = ebsNone
      StyleHot.BorderStyle = ebsNone
      TabOrder = 0
      Width = 629
    end
    object lblLink: TcxLabel
      Left = 61
      Top = 144
      Caption = 'Survey Link'
    end
    object memoComments: TcxDBMemo
      Left = 3
      Top = 186
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsCustomerSurvey
      TabOrder = 12
      OnEditing = BoxEditing
      Height = 89
      Width = 813
    end
    object lblComments: TcxLabel
      Left = 6
      Top = 170
      Caption = 'Company Comments'
    end
    object lblNotes: TcxLabel
      Left = 6
      Top = 281
      Caption = 'Misc. Notes'
    end
    object memoNotes: TcxDBMemo
      Left = 3
      Top = 299
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.ReadOnly = False
      TabOrder = 13
      OnEditing = BoxEditing
      Height = 89
      Width = 813
    end
    object lblJobNum: TcxLabel
      Left = 88
      Top = 5
      Caption = 'Job #'
    end
    object lblPart: TcxLabel
      Left = 96
      Top = 28
      Caption = 'Part'
    end
    object lblContractor: TcxLabel
      Left = 64
      Top = 51
      Caption = 'Contractor'
    end
    object DBlblPart: TcxDBLabel
      Left = 126
      Top = 28
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Height = 21
      Width = 99
    end
    object DBlblContractor: TcxDBLabel
      Left = 126
      Top = 51
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      ParentColor = False
      ParentFont = False
      Properties.ShowAccelChar = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Height = 21
      Width = 172
    end
    object lblContactName: TcxLabel
      Left = 319
      Top = 5
      Caption = 'Contact Name'
    end
    object lblPhone: TcxLabel
      Left = 317
      Top = 28
      Caption = 'Phone Number'
    end
    object cxLabel1: TcxLabel
      Left = 346
      Top = 51
      Caption = 'Street #'
    end
    object lblStreetName: TcxLabel
      Left = 327
      Top = 74
      Caption = 'Street Name'
    end
    object lblSuite: TcxLabel
      Left = 318
      Top = 97
      Caption = 'Suite / PO Box'
    end
    object lblCity: TcxLabel
      Left = 368
      Top = 120
      Caption = 'City'
    end
    object lblState: TcxLabel
      Left = 595
      Top = 5
      Caption = 'State'
    end
    object lblStage: TcxLabel
      Left = 593
      Top = 74
      Caption = 'Stage'
    end
    object Panel1: TPanel
      Left = 3
      Top = 409
      Width = 814
      Height = 227
      Caption = 'Followup Information'
      TabOrder = 14
      object grdFollowUps: TcxGrid
        Left = 1
        Top = 1
        Width = 812
        Height = 225
        Align = alClient
        TabOrder = 0
        object tvFollowUps: TcxGridDBTableView
          OnKeyDown = tvFollowUpsKeyDown
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCanFocusRecord = tvFollowUpsCanFocusRecord
          OnEditing = tvFollowUpsEditing
          OnEditKeyDown = tvFollowUpsEditKeyDown
          DataController.DataSource = dsFollowUps
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new follow up'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          Styles.ContentOdd = frmCustSurvey.styOddRow
          OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
          OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
          object tvFollowUpsEntryDate: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'EntryDate'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.AutoSelect = False
            Properties.ReadOnly = True
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 89
          end
          object tvFollowUpsUserName: TcxGridDBColumn
            Caption = 'User Name'
            DataBinding.FieldName = 'UserName'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 83
          end
          object tvFollowUpsContact: TcxGridDBColumn
            DataBinding.FieldName = 'Contact'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.UseLeftAlignmentOnEditing = False
            HeaderAlignmentHorz = taCenter
            Width = 157
          end
          object tvFollowUpsComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 372
          end
          object tvFollowUpsNextFollowup: TcxGridDBColumn
            Caption = 'Follow-Up Date'
            DataBinding.FieldName = 'NextFollowup'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soAscending
            Width = 107
          end
          object tvFollowUpsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            DataBinding.IsNullValueType = True
            Visible = False
          end
          object tvFollowUpsJobNumber: TcxGridDBColumn
            DataBinding.FieldName = 'JobNumber'
            DataBinding.IsNullValueType = True
            Visible = False
          end
          object grdFollowUpsDBTableViewJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            DataBinding.IsNullValueType = True
            Visible = False
          end
        end
        object lvFollowUps: TcxGridLevel
          GridView = tvFollowUps
        end
      end
    end
    object cxLabel2: TcxLabel
      Left = 556
      Top = 97
      Caption = 'Close Reason'
    end
    object edScore: TcxDBCurrencyEdit
      Left = 631
      Top = 120
      DataBinding.DataField = 'Score'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0.00;(0.00)'
      Properties.ValidateOnEnter = False
      Properties.OnValidate = edScorePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      OnEditing = BoxEditing
      Width = 125
    end
    object cbCloseReason: TcxDBLookupComboBox
      Left = 631
      Top = 97
      DataBinding.DataField = 'CloseDetail'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ReasonID'
      Properties.ListColumns = <
        item
          FieldName = 'Detail'
        end>
      Properties.ListOptions.CaseInsensitive = True
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmCustomerSurveys.dsCloseDetail
      Properties.ReadOnly = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 125
    end
    object cbCurrentStage: TcxDBLookupComboBox
      Left = 631
      Top = 73
      DataBinding.DataField = 'CurrentStage'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Stage'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.CaseInsensitive = True
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmCustomerSurveys.dsStages
      Properties.ReadOnly = True
      Properties.OnChange = cbCurrentStagePropertiesChange
      Properties.OnPopup = cbCurrentStagePropertiesPopup
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      OnExit = cbCurrentStagePropertiesChange
      Width = 125
    end
    object cbState: TcxDBLookupComboBox
      Left = 631
      Top = 4
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Abbreviation'
      Properties.ListColumns = <
        item
          SortOrder = soAscending
          FieldName = 'Name'
        end>
      Properties.ListOptions.CaseInsensitive = True
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsStates
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 125
    end
    object cbCity: TcxDBLookupComboBox
      Left = 397
      Top = 120
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          SortOrder = soAscending
          FieldName = 'City'
        end>
      Properties.ListOptions.CaseInsensitive = True
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCities
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 135
    end
    object edSuite: TcxDBTextEdit
      Left = 397
      Top = 97
      DataBinding.DataField = 'SuiteNum'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.BeepOnError = True
      Properties.MaxLength = 0
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 135
    end
    object edStreetName: TcxDBTextEdit
      Left = 397
      Top = 73
      DataBinding.DataField = 'StreetName'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.BeepOnError = True
      Properties.MaxLength = 0
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 135
    end
    object edStreetNum: TcxDBTextEdit
      Left = 397
      Top = 50
      DataBinding.DataField = 'StreetNum'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.BeepOnError = True
      Properties.MaxLength = 0
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 135
    end
    object mskedContactNum: TcxDBMaskEdit
      Left = 397
      Top = 27
      DataBinding.DataField = 'ContactPhone'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.EditMask = '!\(999\)000-0000;1;_'
      Properties.MaxLength = 0
      Properties.OnValidate = mskedContactNumPropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 135
    end
    object edContactName: TcxDBTextEdit
      Left = 397
      Top = 4
      DataBinding.DataField = 'ContactName'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.BeepOnError = True
      Properties.MaxLength = 0
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 135
    end
    object edZip: TcxDBTextEdit
      Left = 631
      Top = 27
      DataBinding.DataField = 'ZipCode'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.BeepOnError = True
      Properties.MaxLength = 0
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 126
    end
    object cxLabel3: TcxLabel
      Left = 606
      Top = 28
      Caption = 'Zip'
    end
    object edEmail: TcxDBHyperLinkEdit
      Left = 631
      Top = 50
      DataBinding.DataField = 'email'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clWindowText
      TabOrder = 35
      Width = 126
    end
    object cxLabel4: TcxLabel
      Left = 595
      Top = 51
      Caption = 'Email'
    end
    object cxLabel5: TcxLabel
      Left = 22
      Top = 74
      Caption = 'Select Contact Role'
    end
    object cbContactLookup: TcxLookupComboBox
      Left = 126
      Top = 73
      Properties.Alignment.Horz = taCenter
      Properties.DropDownWidth = 95
      Properties.ImmediatePost = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          Caption = 'Contact Type'
          HeaderAlignment = taCenter
          Width = 95
          FieldName = 'Type'
        end
        item
          MinWidth = 0
          Width = 0
          FieldName = 'ContactID'
        end>
      Properties.ListSource = dsRoles
      Properties.OnValidate = cbContactLookupPropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 38
      Width = 145
    end
  end
  object DBlblJobNum: TcxDBLabel [2]
    Left = 126
    Top = 49
    DataBinding.DataField = 'JobNum'
    DataBinding.DataSource = dsJobInfo
    ParentColor = False
    ParentFont = False
    Properties.Alignment.Horz = taLeftJustify
    Style.Color = clBtnFace
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -11
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = [fsBold]
    Style.IsFontAssigned = True
    Height = 21
    Width = 99
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 823
    Height = 44
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 819
    object tlbrButtons: TToolBar
      Left = 1
      Top = 1
      Width = 132
      Height = 42
      Align = alLeft
      BorderWidth = 1
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'tlbrButtons'
      Color = clBtnFace
      Images = frmCustSurvey.imgLstButtonGlyphs
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnPost: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 11
        Caption = 'Separator1'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 89
        Top = 0
        Caption = 'Admin'
        ImageIndex = 21
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 258
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 296
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 196
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 226
    Top = 5
  end
  object datCustomerSurvey: TADODataSet
    AfterOpen = datCustomerSurveyAfterOpen
    BeforePost = datCustomerSurveyBeforePost
    OnNewRecord = datCustomerSurveyNewRecord
    CommandText = 'SELECT * '#13#10'FROM CustomerSurveys '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 320
    Top = 251
  end
  object dsCustomerSurvey: TDataSource
    DataSet = datCustomerSurvey
    Left = 320
    Top = 283
  end
  object ActionList1: TActionList
    Images = frmCustSurvey.imgLstButtonGlyphs
    OnUpdate = ActionList1Update
    Left = 504
    Top = 363
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 13
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datFollowUps: TADODataSet
    BeforePost = datFollowUpsBeforePost
    AfterPost = datFollowUpsAfterPost
    OnNewRecord = datFollowUpsNewRecord
    CommandText = 'SELECT * '#13#10'FROM SurveyFollowup '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 163
    Top = 548
  end
  object dsFollowUps: TDataSource
    DataSet = datFollowUps
    Left = 235
    Top = 548
  end
  object qryStates: TADODataSet
    LockType = ltReadOnly
    CommandText = 'SELECT* '#13#10'FROM Competitors.dbo.States'
    Parameters = <>
    Left = 467
    Top = 516
  end
  object dsStates: TDataSource
    DataSet = qryStates
    Left = 467
    Top = 572
  end
  object qryCities: TADODataSet
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM Cities'
    Parameters = <>
    Left = 555
    Top = 516
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 555
    Top = 580
  end
  object qryJobInfo: TADODataSet
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Contractor'#13#10#9',CASE WHEN LEN(Part)' +
      ' = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE CAST(JobNum AS VARCHA' +
      'R(10))+'#39'-'#39'+Part END AS JobNumPart '#13#10'FROM PCJobData '#13#10'WHERE ID = ' +
      ':JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 323
    Top = 524
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 323
    Top = 580
  end
  object qryContacts: TADODataSet
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',Name'#13#10#9',Street_number'#13#10#9',street_name'#13#10#9',Address2'#13#10#9 +
      ',city'#13#10#9',STATE'#13#10#9',zip'#13#10#9',email'#13#10#9',REPLACE(REPLACE(REPLACE(REPLAC' +
      'E(COALESCE(Phone, Cell),'#39'('#39','#39#39') ,'#39')'#39','#39#39'),'#39'-'#39','#39#39') ,'#39' '#39','#39#39') AS Cal' +
      'cPhone'#13#10'FROM Leads_Contacts'#13#10'WHERE ID = :ContactID'#13#10
    Parameters = <
      item
        Name = 'ContactID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 104
    Top = 259
  end
  object dsContacts: TDataSource
    DataSet = qryContacts
    Left = 104
    Top = 315
  end
  object qryRoles: TADODataSet
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT'#13#10#9' ID'#13#10#9','#39'Buyer'#39' AS Type'#13#10#9',' +
      'Role_Buyer AS ContactID'#13#10'FROM PCJobData '#13#10'WHERE ID = @JOBID AND ' +
      'Role_Buyer IS NOT NULL'#13#10'UNION'#13#10'SELECT'#13#10#9' ID'#13#10#9','#39'Contractor'#39#13#10#9',R' +
      'ole_Contractor'#13#10'FROM PCJobData '#13#10'WHERE ID = @JOBID AND Role_Cont' +
      'ractor IS NOT NULL'#13#10'UNION'#13#10'SELECT'#13#10#9' ID'#13#10#9' ,'#39'Customer Service'#39#13#10 +
      #9',Role_CustomerService'#13#10'FROM PCJobData '#13#10'WHERE ID = @JOBID AND R' +
      'ole_CustomerService IS NOT NULL'#13#10'UNION'#13#10'SELECT'#13#10#9' ID'#13#10#9','#39'Designe' +
      'r'#39#13#10#9',Role_Designer'#13#10'FROM PCJobData '#13#10'WHERE ID = @JOBID AND Role' +
      '_Designer IS NOT NULL'#13#10'UNION'#13#10'SELECT'#13#10#9' ID'#13#10#9','#39'Job Super'#39#13#10#9',Rol' +
      'e_JobSuper'#13#10'FROM PCJobData '#13#10'WHERE ID = @JOBID AND Role_JobSuper' +
      ' IS NOT NULL'#13#10'UNION'#13#10'SELECT'#13#10#9' ID'#13#10#9','#39'Other'#39#13#10#9',Role_Other'#13#10'FROM' +
      ' PCJobData '#13#10'WHERE ID = @JOBID AND Role_Other IS NOT NULL'#13#10'UNION' +
      #13#10'SELECT'#13#10#9' ID'#13#10#9','#39'Owner'#39#13#10#9',Role_Owner'#13#10'FROM PCJobData '#13#10'WHERE ' +
      'ID = @JOBID AND Role_Owner IS NOT NULL'#13#10'UNION'#13#10'SELECT'#13#10#9' ID'#13#10#9','#39 +
      'Owner 2'#39#13#10#9',Role_Owner_2'#13#10'FROM PCJobData '#13#10'WHERE ID = @JOBID AND' +
      ' Role_Owner_2 IS NOT NULL'#13#10'ORDER BY Type'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 232
    Top = 320
  end
  object dsRoles: TDataSource
    DataSet = qryRoles
    Left = 232
    Top = 384
  end
end
