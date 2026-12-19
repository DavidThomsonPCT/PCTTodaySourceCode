object frmWindowCoveringCustomerServiceDEF: TfrmWindowCoveringCustomerServiceDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Window Covering Customer Service'
  ClientHeight = 829
  ClientWidth = 979
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 979
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 144
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmWindowCoveringTracking.imgList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
    end
  end
  object pnlPOInfo: TJvCaptionPanel
    Left = 0
    Top = 241
    Width = 979
    Height = 126
    Align = alTop
    Buttons = []
    Caption = 'Customer Service Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label10: TLabel
      Left = 42
      Top = 28
      Width = 22
      Height = 13
      Caption = 'ID #'
    end
    object Label1: TLabel
      Left = 732
      Top = 3
      Width = 40
      Height = 13
      Caption = 'Login By'
    end
    object Label4: TLabel
      Left = 40
      Top = 82
      Width = 24
      Height = 13
      Caption = 'Type'
    end
    object Label14: TLabel
      Left = 6
      Top = 55
      Width = 58
      Height = 13
      Caption = 'Assigned To'
    end
    object Label9: TLabel
      Left = 212
      Top = 28
      Width = 53
      Height = 39
      Alignment = taRightJustify
      Caption = 'Customer Service Description'
      WordWrap = True
    end
    object Label13: TLabel
      Left = 769
      Top = 65
      Width = 47
      Height = 13
      Caption = 'Closed By'
    end
    object Label12: TLabel
      Left = 793
      Top = 38
      Width = 23
      Height = 13
      Caption = 'Date'
    end
    object edtID: TcxDBTextEdit
      Left = 70
      Top = 25
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsCS
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 45
    end
    object edtLoginBy: TcxDBTextEdit
      Left = 778
      Top = -1
      DataBinding.DataField = 'LoginBy'
      DataBinding.DataSource = dsCS
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 93
    end
    object edtLoginDate: TcxDBDateEdit
      Left = 877
      Top = -1
      DataBinding.DataField = 'LoginDate'
      DataBinding.DataSource = dsCS
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 93
    end
    object edtType: TcxDBLookupComboBox
      Left = 70
      Top = 79
      DataBinding.DataField = 'TypeID'
      DataBinding.DataSource = dsCS
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsType
      Properties.OnNewLookupDisplayText = edtTypePropertiesNewLookupDisplayText
      TabOrder = 4
      Width = 125
    end
    object edtAssignedTo: TcxDBLookupComboBox
      Left = 70
      Top = 52
      DataBinding.DataField = 'AssignedToID'
      DataBinding.DataSource = dsCS
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsAssignedTo
      Properties.OnNewLookupDisplayText = edtAssignedToPropertiesNewLookupDisplayText
      TabOrder = 3
      Width = 125
    end
    object edtComments: TcxDBMemo
      Left = 271
      Top = 25
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsCS
      Properties.ScrollBars = ssBoth
      TabOrder = 5
      Height = 92
      Width = 474
    end
    object edtClosedBy: TcxDBTextEdit
      Left = 822
      Top = 62
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsCS
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 95
    end
    object edtClosedDate: TcxDBDateEdit
      Left = 822
      Top = 35
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsCS
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtClosedDatePropertiesCloseUp
      TabOrder = 7
      Width = 95
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 979
    Height = 200
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object GroupBox1: TGroupBox
      Left = 6
      Top = 19
      Width = 388
      Height = 171
      Caption = 'Job Information'
      Color = clBtnFace
      ParentColor = False
      TabOrder = 0
      object Label5: TLabel
        Left = 54
        Top = 22
        Width = 28
        Height = 13
        Caption = 'Job #'
      end
      object Label11: TLabel
        Left = 35
        Top = 46
        Width = 47
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sales Rep'
        WordWrap = True
      end
      object Label6: TLabel
        Left = 35
        Top = 70
        Width = 47
        Height = 13
        Caption = 'Job Name'
      end
      object Label15: TLabel
        Left = 50
        Top = 120
        Width = 32
        Height = 13
        Caption = 'Owner'
      end
      object Label16: TLabel
        Left = 54
        Top = 146
        Width = 28
        Height = 13
        Caption = 'Buyer'
      end
      object Label18: TLabel
        Left = 186
        Top = 46
        Width = 19
        Height = 13
        Caption = 'PDS'
      end
      object Label17: TLabel
        Left = 185
        Top = 22
        Width = 20
        Height = 13
        Caption = 'Part'
      end
      object Label8: TLabel
        Left = 33
        Top = 95
        Width = 52
        Height = 13
        Caption = 'Contractor'
      end
      object edtJobNum: TcxDBTextEdit
        Left = 88
        Top = 19
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 78
      end
      object edtSalesInitials: TcxDBTextEdit
        Left = 88
        Top = 43
        DataBinding.DataField = 'Sales_Initial'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 45
      end
      object edtJobName: TcxDBTextEdit
        Left = 88
        Top = 68
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 250
      end
      object edtOwner: TcxDBTextEdit
        Left = 88
        Top = 117
        DataBinding.DataField = 'Owner'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 250
      end
      object edtBuyer: TcxDBTextEdit
        Left = 88
        Top = 143
        DataBinding.DataField = 'Buyer'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 250
      end
      object edtPDSSalesRep: TcxDBTextEdit
        Left = 211
        Top = 43
        DataBinding.DataField = 'PDSSalesRep'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 45
      end
      object edtPart: TcxDBTextEdit
        Left = 211
        Top = 19
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 47
      end
      object edtContractor: TcxDBTextEdit
        Left = 88
        Top = 92
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 250
      end
    end
    object GroupBox2: TGroupBox
      Left = 469
      Top = 19
      Width = 428
      Height = 171
      Caption = 'Job Site Information'
      TabOrder = 1
      object Label7: TLabel
        Left = 64
        Top = 103
        Width = 19
        Height = 13
        Caption = 'City'
      end
      object Label19: TLabel
        Left = 45
        Top = 22
        Width = 38
        Height = 13
        Caption = 'Street#'
      end
      object Label20: TLabel
        Left = 23
        Top = 49
        Width = 60
        Height = 13
        Caption = 'Street Name'
      end
      object Label21: TLabel
        Left = 14
        Top = 76
        Width = 69
        Height = 13
        Caption = 'Suite / PO Box'
      end
      object Label22: TLabel
        Left = 57
        Top = 130
        Width = 26
        Height = 13
        Caption = 'State'
      end
      object Label23: TLabel
        Left = 191
        Top = 130
        Width = 14
        Height = 13
        Caption = 'Zip'
      end
      object edtJobLocation: TcxDBTextEdit
        Left = 86
        Top = 100
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 250
      end
      object edtStreet_Num: TcxDBTextEdit
        Left = 86
        Top = 19
        DataBinding.DataField = 'Street_Num'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 75
      end
      object edtStreet_Name: TcxDBTextEdit
        Left = 86
        Top = 46
        DataBinding.DataField = 'Street_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 250
      end
      object edtSuitePOBox: TcxDBTextEdit
        Left = 86
        Top = 73
        DataBinding.DataField = 'SuitePOBox'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 75
      end
      object edtState: TcxDBTextEdit
        Left = 86
        Top = 127
        DataBinding.DataField = 'State'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 43
      end
      object edtZip: TcxDBTextEdit
        Left = 211
        Top = 127
        DataBinding.DataField = 'Zip'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 75
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 577
    Width = 979
    Height = 252
    Align = alClient
    Buttons = []
    Caption = 'Customer Follow-Up'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitTop = 575
    ExplicitWidth = 935
    ExplicitHeight = 254
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 24
      Width = 971
      Height = 221
      Align = alClient
      TabOrder = 0
      OnEnter = grdFollowUpEnter
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 927
      ExplicitHeight = 223
      object tvFollowUp: TcxGridDBTableView
        OnCanFocusRecord = tvFollowUpCanFocusRecord
        OnEditing = tvFollowUpEditing
        OnEditKeyDown = tvFollowUpEditKeyDown
        DataController.DataSource = dsFollowUp
        DataController.DetailKeyFieldNames = 'ID'
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWindowCoveringTracking.styOddRow
        OnColumnHeaderClick = tvFollowUpColumnHeaderClick
        object tvFollowUpID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvFollowUpLoggedInDate: TcxGridDBColumn
          Caption = 'Log In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 85
        end
        object tvFollowUpLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 76
        end
        object tvFollowUpFollowUpSource: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'FollowUpSource'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvFollowUpType: TcxGridDBColumn
          Caption = 'Source'
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvFollowUpContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvFollowUpFollowUpNotes: TcxGridDBColumn
          Caption = 'Follow-Up Comments'
          DataBinding.FieldName = 'FollowUpNotes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 384
        end
        object tvFollowUpActionTaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTakenID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              SortOrder = soAscending
              FieldName = 'ActionTaken'
            end>
          Properties.ListSource = dsActionTaken
          HeaderAlignmentHorz = taCenter
          Width = 143
        end
        object tvFollowUpNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'FollowUpDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvFollowUp: TcxGridLevel
        GridView = tvFollowUp
      end
    end
  end
  object pnlJobContacts: TJvCaptionPanel
    Left = 0
    Top = 367
    Width = 979
    Height = 210
    Align = alTop
    Buttons = []
    Caption = 'Job Contacts'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitTop = 365
    ExplicitWidth = 935
    object grdJobContacts: TcxGrid
      Left = 1
      Top = 24
      Width = 971
      Height = 179
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 927
      object tvJobContacts: TcxGridDBTableView
        PopupMenu = pmClearContacts
        OnDblClick = tvJobContactsDblClick
        OnEditing = tvJobContactsEditing
        DataController.DataSource = dsJobContacts
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmWindowCoveringTracking.styOddRow
        object tvJobContactsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvJobContactsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvJobContactsRoleType: TcxGridDBColumn
          Caption = 'Role'
          DataBinding.FieldName = 'RoleType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvJobContactsFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvJobContactsLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvJobContactsPhone: TcxGridDBColumn
          Caption = 'Office'
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvJobContactsCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvJobContactsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SingleClick = True
          Properties.Prefix = 'mailto:'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvJobContactsName: TcxGridDBColumn
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvJobContactsTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvJobContactsSort: TcxGridDBColumn
          DataBinding.FieldName = 'Sort'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 33
        end
      end
      object lvJobContacts: TcxGridLevel
        GridView = tvJobContacts
      end
    end
  end
  object alDB: TActionList
    Images = dmWindowCoveringTracking.imgList
    OnUpdate = alDBUpdate
    Left = 232
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 12
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datCS: TADODataSet
    Connection = dmWindowCoveringTracking.conMPCS
    CursorType = ctStatic
    AfterPost = datCSAfterPost
    OnNewRecord = datCSNewRecord
    CommandText = 
      'SELECT CS.ID'#13#10'      ,CS.WindowID'#13#10'      ,CS.LoginBy'#13#10'      ,CS.L' +
      'oginDate'#13#10'      ,CS.AssignedToID'#13#10'      ,CS.TypeID'#13#10'      ,CS.Fo' +
      'llowUpDate'#13#10'      ,CS.Comments'#13#10'      ,CS.ClosedBy'#13#10'      ,CS.Cl' +
      'osedDate'#13#10'FROM Window_CustomerService CS'#13#10'WHERE CS.ID = :CSID'
    Parameters = <
      item
        Name = 'CSID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 296
    Top = 288
  end
  object dsCS: TDataSource
    DataSet = datCS
    Left = 328
    Top = 288
  end
  object qryType: TADODataSet
    Connection = dmWindowCoveringTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Window_CS_Type'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 592
    Top = 289
  end
  object dsType: TDataSource
    DataSet = qryType
    Left = 632
    Top = 289
  end
  object qryJobInfo: TADODataSet
    Connection = dmWindowCoveringTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Pa' +
      'rt END AS JobNumPart'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',J' +
      'D.Job_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.PDSSal' +
      'esRep'#13#10#9',JD.Owner'#13#10#9',JD.Buyer'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Na' +
      'me'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.State'#13#10#9',CTL.Zip'#13#10'FROM  PCJobData JD' +
      ' '#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE JD' +
      '.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3998610000c
      end>
    Left = 416
    Top = 88
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 416
    Top = 144
  end
  object qryAssignedTo: TADODataSet
    Connection = dmWindowCoveringTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Window_CS_AssignedTo'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 400
    Top = 289
  end
  object dsAssignedTo: TDataSource
    DataSet = qryAssignedTo
    Left = 456
    Top = 289
  end
  object datFollowUp: TADODataSet
    Connection = dmWindowCoveringTracking.conMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpBeforePost
    OnNewRecord = datFollowUpNewRecord
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',CustomerServiceID'#13#10#9',WindowID'#13#10#9',JobID'#13#10#9',Logged' +
      'InBy'#13#10#9',LoggedInDate'#13#10#9',Contact'#13#10#9',FollowUpDate'#13#10#9',FollowUpNotes' +
      #13#10#9',FollowUpSource'#13#10#9',ActionTakenID'#13#10'FROM Window_CS_FollowUp'#13#10'WH' +
      'ERE CustomerServiceID = :CustomerServiceID'
    Parameters = <
      item
        Name = 'CustomerServiceID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 160
    Top = 695
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 208
    Top = 695
  end
  object qryActionTaken: TADODataSet
    Connection = dmWindowCoveringTracking.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM FollowupActions'#13#10'ORDER BY ActionTaken'#13#10
    Parameters = <>
    Left = 720
    Top = 671
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 720
    Top = 711
  end
  object qryJobContacts: TADODataSet
    Connection = dmWindowCoveringTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort) AS'#13#10#9 +
      '(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT' +
      ' OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE J' +
      'D.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.F' +
      'irst_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email' +
      #13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS ' +
      'Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON' +
      ' LC.ID = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'CustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9'FROM PCJobData ' +
      'JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Custo' +
      'merService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.I' +
      'D'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',' +
      'LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Designer'#39' AS ' +
      'RoleType'#13#10#9#9',5 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Le' +
      'ads_Contacts LC ON LC.ID = JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSuper'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9'FROM P' +
      'CJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.R' +
      'ole_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD' +
      '.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9 +
      #9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS R' +
      'oleType'#13#10#9#9',8 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Lea' +
      'ds_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHERE JD.ID = @JOBID'#13#10 +
      #9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',L' +
      'C.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9 +
      #9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS Sort'#13#10#9'FROM PCJobDat' +
      'a JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Own' +
      'er'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC' +
      '.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13 +
      #10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13 +
      #10#9#9',4 AS Sort'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Conta' +
      'cts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10 +
      'SELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 378897
      end>
    Left = 512
    Top = 436
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 512
    Top = 476
  end
  object updJobRole: TADOCommand
    Connection = dmWindowCoveringTracking.conMPCS
    Parameters = <>
    Left = 512
    Top = 519
  end
  object pmClearContacts: TPopupMenu
    Left = 632
    Top = 473
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
end
