object frmCustomerSurveyDEF: TfrmCustomerSurveyDEF
  Left = 0
  Top = 0
  Caption = 'Customer Survey Data Entry'
  ClientHeight = 697
  ClientWidth = 947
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
    Width = 947
    Height = 44
    Align = alTop
    TabOrder = 0
    object Toolbar: TToolBar
      Left = 1
      Top = 1
      Width = 132
      Height = 42
      Align = alLeft
      BorderWidth = 1
      ButtonHeight = 39
      ButtonWidth = 39
      Color = clBtnFace
      Images = dmCustomerSurveys.imgLstButtonGlyphs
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
    object btnContacts: TButton
      Left = 776
      Top = 10
      Width = 99
      Height = 25
      Caption = 'View Contacts'
      TabOrder = 1
      OnClick = btnContactsClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 44
    Width = 947
    Height = 177
    Align = alTop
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
    TabOrder = 1
    object lblJobNum: TcxLabel
      Left = 81
      Top = 25
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 113
    end
    object lblPart: TcxLabel
      Left = 198
      Top = 25
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 223
    end
    object lblContractor: TcxLabel
      Left = 52
      Top = 54
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 16
      AnchorX = 113
    end
    object cxLabel5: TcxLabel
      Left = 7
      Top = 112
      Caption = 'Select Contact Role'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 113
    end
    object edtJobNum: TcxDBTextEdit
      Left = 119
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 65
    end
    object edtPart: TcxDBTextEdit
      Left = 229
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 43
    end
    object edtContractor: TcxDBTextEdit
      Left = 119
      Top = 53
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object cxLabel1: TcxLabel
      Left = 365
      Top = 25
      Caption = 'Street #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 18
      AnchorX = 409
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 415
      Top = 24
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 74
    end
    object edtStreetName: TcxDBTextEdit
      Left = 415
      Top = 53
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 200
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 415
      Top = 82
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object edtState: TcxDBTextEdit
      Left = 415
      Top = 111
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 42
    end
    object edtZip: TcxDBTextEdit
      Left = 522
      Top = 111
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 74
    end
    object cxLabel2: TcxLabel
      Left = 340
      Top = 53
      Caption = 'Street Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 19
      AnchorX = 409
    end
    object cxLabel3: TcxLabel
      Left = 384
      Top = 83
      Caption = 'City'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 409
    end
    object cxLabel4: TcxLabel
      Left = 379
      Top = 112
      Caption = 'State'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 21
      AnchorX = 409
    end
    object cxLabel6: TcxLabel
      Left = 495
      Top = 112
      Caption = 'Zip'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      AnchorX = 516
    end
    object cxLabel7: TcxLabel
      Left = 632
      Top = 25
      Caption = 'Contact Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 23
      AnchorX = 713
    end
    object edtName: TcxDBTextEdit
      Left = 719
      Top = 24
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsContact
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 200
    end
    object cxLabel8: TcxLabel
      Left = 675
      Top = 83
      Caption = 'Phone'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 24
      AnchorX = 713
    end
    object edtCalcPhone: TcxDBTextEdit
      Left = 719
      Top = 82
      DataBinding.DataField = 'CalcPhone'
      DataBinding.DataSource = dsContact
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 200
    end
    object cxLabel9: TcxLabel
      Left = 680
      Top = 112
      Caption = 'Email'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 25
      AnchorX = 713
    end
    object edtEmail: TcxDBTextEdit
      Left = 719
      Top = 111
      Hint = 'Click to Email'
      DataBinding.DataField = 'email'
      DataBinding.DataSource = dsContact
      ParentShowHint = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      ShowHint = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      OnClick = edtEmailClick
      Width = 200
    end
    object cxLabel21: TcxLabel
      Left = 680
      Top = 141
      Caption = 'Score'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 26
      AnchorX = 713
    end
    object edtScore: TcxDBCurrencyEdit
      Left = 719
      Top = 140
      DataBinding.DataField = 'Score'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 90
    end
    object cxLabel22: TcxLabel
      Left = 79
      Top = 83
      Caption = 'Buyer'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 27
      AnchorX = 113
    end
    object edtBuyer: TcxDBTextEdit
      Left = 119
      Top = 82
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object cbContactRole: TcxDBLookupComboBox
      Left = 119
      Top = 111
      DataBinding.DataField = 'ContactRole'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ContactRole'
      Properties.ListColumns = <
        item
          FieldName = 'ContactRole'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRolesContact
      TabOrder = 4
      Width = 200
    end
    object cxLabel23: TcxLabel
      Left = 689
      Top = 54
      Caption = 'Cell'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 28
      AnchorX = 713
    end
    object edtCell: TcxDBTextEdit
      Left = 719
      Top = 53
      DataBinding.DataField = 'Cell'
      DataBinding.DataSource = dsContact
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 29
      Width = 200
    end
    object cxLabel24: TcxLabel
      Left = 62
      Top = 140
      Caption = 'Cab. Rep'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 30
      AnchorX = 113
    end
    object edtSales_Initial: TcxDBTextEdit
      Left = 119
      Top = 140
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 31
      Width = 104
    end
  end
  object pnlStage: TJvCaptionPanel
    Left = 0
    Top = 221
    Width = 947
    Height = 152
    Align = alTop
    Buttons = []
    Caption = 'Survey Stage'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel10: TcxLabel
      Left = 70
      Top = 27
      Caption = 'Emailed'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 116
    end
    object edtEmailedDate: TcxDBDateEdit
      Left = 122
      Top = 26
      DataBinding.DataField = 'EmailedDate'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnChange = edtEmailedDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object edtEmailedBy: TcxDBTextEdit
      Left = 271
      Top = 26
      DataBinding.DataField = 'EmailedBy'
      DataBinding.DataSource = dsCustomerSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 92
    end
    object cxLabel11: TcxLabel
      Left = 248
      Top = 27
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 265
    end
    object cxLabel12: TcxLabel
      Left = 79
      Top = 85
      Caption = 'Called'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 116
    end
    object edtCalledDate: TcxDBDateEdit
      Left = 122
      Top = 84
      DataBinding.DataField = 'CalledDate'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnChange = edtCalledDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 100
    end
    object cxLabel13: TcxLabel
      Left = 248
      Top = 85
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      AnchorX = 265
    end
    object edtCalledBy: TcxDBTextEdit
      Left = 271
      Top = 84
      DataBinding.DataField = 'CalledBy'
      DataBinding.DataSource = dsCustomerSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 92
    end
    object cxLabel14: TcxLabel
      Left = 91
      Top = 56
      Caption = 'Text'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 116
    end
    object edtTextDate: TcxDBDateEdit
      Left = 122
      Top = 55
      DataBinding.DataField = 'TextDate'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnChange = edtTextDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
    object cxLabel15: TcxLabel
      Left = 248
      Top = 56
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 265
    end
    object edtTextBy: TcxDBTextEdit
      Left = 271
      Top = 55
      DataBinding.DataField = 'TextBy'
      DataBinding.DataSource = dsCustomerSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 92
    end
    object cxLabel16: TcxLabel
      Left = 60
      Top = 114
      Caption = 'Complete'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 16
      AnchorX = 116
    end
    object edtCompleteDate: TcxDBDateEdit
      Left = 122
      Top = 113
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsCustomerSurvey
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnChange = edtCompleteDatePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 100
    end
    object cxLabel17: TcxLabel
      Left = 248
      Top = 114
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 265
    end
    object edtCompleteBy: TcxDBTextEdit
      Left = 271
      Top = 113
      DataBinding.DataField = 'CompleteBy'
      DataBinding.DataSource = dsCustomerSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 92
    end
    object GroupBox1: TGroupBox
      Left = 482
      Top = 53
      Width = 339
      Height = 83
      Caption = 'Close Survey'
      TabOrder = 9
      object cxLabel18: TcxLabel
        Left = 25
        Top = 20
        Caption = 'Reason'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 67
      end
      object cxLabel19: TcxLabel
        Left = 39
        Top = 49
        Caption = 'Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 67
      end
      object cxLabel20: TcxLabel
        Left = 199
        Top = 49
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 216
      end
      object cbCloseDetail: TcxDBLookupComboBox
        Left = 73
        Top = 19
        DataBinding.DataField = 'CloseDetail'
        DataBinding.DataSource = dsCustomerSurvey
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ReasonID'
        Properties.ListColumns = <
          item
            FieldName = 'Detail'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsCloseReason
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 241
      end
      object edtCloseDate: TcxDBDateEdit
        Left = 73
        Top = 48
        DataBinding.DataField = 'CloseDate'
        DataBinding.DataSource = dsCustomerSurvey
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnEditValueChanged = edtCloseDatePropertiesEditValueChanged
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 100
      end
      object edtCloseBy: TcxDBTextEdit
        Left = 222
        Top = 48
        DataBinding.DataField = 'CloseBy'
        DataBinding.DataSource = dsCustomerSurvey
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 92
      end
    end
    object lblLink: TcxLabel
      Left = 489
      Top = 27
      Caption = 'Survey Link'
      TabOrder = 18
    end
    object edFormLink: TcxDBHyperLinkEdit
      Left = 559
      Top = 26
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
      TabOrder = 8
      Width = 370
    end
  end
  object pnlFollowUp: TJvCaptionPanel
    Left = 0
    Top = 373
    Width = 947
    Height = 324
    Align = alClient
    Buttons = []
    Caption = 'Follow-Up Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdFollowUps: TcxGrid
      Left = 1
      Top = 24
      Width = 939
      Height = 293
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
        Styles.ContentOdd = dmCustomerSurveys.styOddRow
        OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
        OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
        object tvFollowUpsEntryDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'EntryDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.AutoSelect = False
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ReadOnly = True
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 115
        end
        object tvFollowUpsUserName: TcxGridDBColumn
          Caption = 'User Name'
          DataBinding.FieldName = 'UserName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 95
        end
        object tvFollowUpsContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.UseLeftAlignmentOnEditing = False
          HeaderAlignmentHorz = taCenter
          Width = 165
        end
        object tvFollowUpsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 395
        end
        object tvFollowUpsNextFollowup: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'NextFollowup'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 115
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
  object ActionList1: TActionList
    Images = dmCustomerSurveys.imgLstButtonGlyphs
    OnUpdate = ActionList1Update
    Left = 240
    Top = 3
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
  object qryJobInfo: TFDQuery
    Connection = dmCustomerSurveys.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',JD.Buyer'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt '
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',JD.Job_Location'
      #9',CTL.State'
      #9',CTL.Zip'
      #9',JD.Sales_Initial'
      'FROM PCJobData JD'
      #9'INNER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.ID = :JobID')
    Left = 600
    Top = 72
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 406672
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 600
    Top = 128
  end
  object dsRolesContact: TDataSource
    DataSet = qryRolesContact
    Left = 352
    Top = 168
  end
  object qryRolesContact: TFDQuery
    Connection = dmCustomerSurveys.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT'
      #9' ID'
      #9','#39'Buyer'#39' AS ContactRole'
      #9',Role_Buyer AS ContactID'
      'FROM PCJobData '
      'WHERE ID = @JOBID AND Role_Buyer IS NOT NULL'
      'UNION'
      'SELECT'
      #9' ID'
      #9','#39'Contractor'#39
      #9',Role_Contractor'
      'FROM PCJobData '
      'WHERE ID = @JOBID AND Role_Contractor IS NOT NULL'
      'UNION'
      'SELECT'
      #9' ID'
      #9' ,'#39'Customer Service'#39
      #9',Role_CustomerService'
      'FROM PCJobData '
      'WHERE ID = @JOBID AND Role_CustomerService IS NOT NULL'
      'UNION'
      'SELECT'
      #9' ID'
      #9','#39'Designer'#39
      #9',Role_Designer'
      'FROM PCJobData '
      'WHERE ID = @JOBID AND Role_Designer IS NOT NULL'
      'UNION'
      'SELECT'
      #9' ID'
      #9','#39'Job Super'#39
      #9',Role_JobSuper'
      'FROM PCJobData '
      'WHERE ID = @JOBID AND Role_JobSuper IS NOT NULL'
      'UNION'
      'SELECT'
      #9' ID'
      #9','#39'Other'#39
      #9',Role_Other'
      'FROM PCJobData '
      'WHERE ID = @JOBID AND Role_Other IS NOT NULL'
      'UNION'
      'SELECT'
      #9' ID'
      #9','#39'Owner'#39
      #9',Role_Owner'
      'FROM PCJobData '
      'WHERE ID = @JOBID AND Role_Owner IS NOT NULL'
      'UNION'
      'SELECT'
      #9' ID'
      #9','#39'Owner 2'#39
      #9',Role_Owner_2'
      'FROM PCJobData '
      'WHERE ID = @JOBID AND Role_Owner_2 IS NOT NULL'
      'ORDER BY ContactRole')
    Left = 352
    Top = 120
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 406672
      end>
  end
  object dsContact: TDataSource
    DataSet = qryContact
    Left = 688
    Top = 339
  end
  object qryContact: TFDQuery
    MasterSource = dsRolesContact
    MasterFields = 'ContactID'
    Connection = dmCustomerSurveys.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',Name'
      #9',email'
      #9',Cell'
      
        #9',REPLACE(REPLACE(REPLACE(REPLACE(COALESCE(Phone, Cell),'#39'('#39','#39#39') ' +
        ','#39')'#39','#39#39'),'#39'-'#39','#39#39') ,'#39' '#39','#39#39') AS CalcPhone'
      'FROM Leads_Contacts'
      'WHERE ID = :ContactID'
      '')
    Left = 688
    Top = 304
    ParamData = <
      item
        Name = 'CONTACTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCustomerSurvey: TDataSource
    DataSet = datCustomerSurvey
    Left = 432
    Top = 315
  end
  object datCustomerSurvey: TFDQuery
    AfterOpen = datCustomerSurveyAfterOpen
    BeforePost = datCustomerSurveyBeforePost
    AfterPost = datCustomerSurveyAfterPost
    OnNewRecord = datCustomerSurveyNewRecord
    Connection = dmCustomerSurveys.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM CustomerSurveys '
      'WHERE JobID = :JobID')
    Left = 432
    Top = 264
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 406672
      end>
  end
  object qryClosedReason: TFDQuery
    Connection = dmCustomerSurveys.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SurveyCloseDetail'
      'ORDER BY Detail')
    Left = 832
    Top = 240
  end
  object dsCloseReason: TDataSource
    DataSet = qryClosedReason
    Left = 872
    Top = 296
  end
  object dsFollowUps: TDataSource
    DataSet = datFollowUps
    Left = 155
    Top = 521
  end
  object datFollowUps: TFDQuery
    BeforePost = datFollowUpsBeforePost
    AfterPost = datFollowUpsAfterPost
    OnNewRecord = datFollowUpsNewRecord
    Connection = dmCustomerSurveys.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM SurveyFollowup '
      'WHERE JobID = :JobID')
    Left = 160
    Top = 465
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryStage: TFDQuery
    Connection = dmCustomerSurveys.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM vCustomerSurveyStage'
      'WHERE JobID = :JobID')
    Left = 56
    Top = 469
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 405128
      end>
  end
end
