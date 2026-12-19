object frmSubscriptionsDEF: TfrmSubscriptionsDEF
  Left = 2104
  Top = 53
  Caption = 'Subscriptions DEF'
  ClientHeight = 347
  ClientWidth = 1200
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1200
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      1200
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmSubscriptions.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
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
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object btnClose: TButton
      Left = 1069
      Top = 9
      Width = 107
      Height = 25
      Action = acClose
      Anchors = [akTop, akRight]
      TabOrder = 1
    end
  end
  object pnlSubscriptions: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1200
    Height = 306
    Align = alClient
    Buttons = []
    Caption = 'Subscription'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 1
    ExplicitTop = 40
    DesignSize = (
      1194
      300)
    object Label1: TLabel
      Left = 17
      Top = 27
      Width = 45
      Height = 13
      Caption = 'Company'
      FocusControl = edtCompany
    end
    object Label2: TLabel
      Left = 25
      Top = 54
      Width = 37
      Height = 13
      Caption = 'Product'
      FocusControl = edtProduct
    end
    object Label3: TLabel
      Left = 34
      Top = 81
      Width = 28
      Height = 13
      Caption = 'Notes'
      FocusControl = mNotes
    end
    object Label4: TLabel
      Left = 392
      Top = 27
      Width = 76
      Height = 13
      Caption = 'Purchased Date'
      FocusControl = edtPurchasedDate
    end
    object Label5: TLabel
      Left = 394
      Top = 82
      Width = 74
      Height = 13
      Caption = 'Renewal Period'
    end
    object Label6: TLabel
      Left = 382
      Top = 109
      Width = 86
      Height = 13
      Caption = 'Payment Renewal'
    end
    object Label7: TLabel
      Left = 370
      Top = 136
      Width = 98
      Height = 13
      Caption = 'Subscription Amount'
      FocusControl = edtAmount
    end
    object Label8: TLabel
      Left = 417
      Top = 163
      Width = 51
      Height = 13
      Caption = '# of Seats'
    end
    object Label9: TLabel
      Left = 613
      Top = 27
      Width = 54
      Height = 13
      Caption = 'Admin User'
    end
    object Label10: TLabel
      Left = 413
      Top = 190
      Width = 55
      Height = 13
      Caption = 'Yearly Cost'
    end
    object Label11: TLabel
      Left = 601
      Top = 101
      Width = 87
      Height = 26
      Hint = 'Double Click for Examples'
      Alignment = taCenter
      AutoSize = False
      Caption = '(Total Amount per Renewal Period)'
      ParentShowHint = False
      ShowHint = True
      WordWrap = True
      OnDblClick = Label11DblClick
    end
    object Label12: TLabel
      Left = 19
      Top = 216
      Width = 43
      Height = 13
      Caption = 'Web Site'
    end
    object Label13: TLabel
      Left = 2
      Top = 182
      Width = 60
      Height = 28
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Statement Description'
      FocusControl = edtStatementDescription
      WordWrap = True
    end
    object Label14: TLabel
      Left = 374
      Top = 55
      Width = 94
      Height = 13
      Caption = 'Last Renewed Date'
      FocusControl = edtLastRenewedDate
    end
    object edtCompany: TcxDBTextEdit
      Left = 68
      Top = 24
      DataBinding.DataField = 'Company'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 282
    end
    object edtProduct: TcxDBTextEdit
      Left = 68
      Top = 51
      DataBinding.DataField = 'Product'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 282
    end
    object mNotes: TcxDBMemo
      Left = 68
      Top = 78
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsSubscription
      Properties.ScrollBars = ssVertical
      TabOrder = 2
      Height = 102
      Width = 282
    end
    object edtPurchasedDate: TcxDBDateEdit
      Left = 474
      Top = 24
      DataBinding.DataField = 'PurchasedDate'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 3
      Width = 121
    end
    object edtAmount: TcxDBCurrencyEdit
      Left = 474
      Top = 132
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edtAmountPropertiesChange
      TabOrder = 5
      Width = 121
    end
    object cbRenewalPeriodID: TcxDBLookupComboBox
      Left = 474
      Top = 78
      DataBinding.DataField = 'RenewalPeriodID'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'RenewalPeriod'
        end
        item
          Caption = 'Multipler'
          HeaderAlignment = taCenter
          Width = 55
          FieldName = 'Multiplier'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPeriods
      Properties.OnChange = cbRenewalPeriodIDPropertiesChange
      TabOrder = 6
      Width = 121
    end
    object cbPaymentID: TcxDBLookupComboBox
      Left = 474
      Top = 105
      DataBinding.DataField = 'PaymentID'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsPayments
      TabOrder = 7
      Width = 121
    end
    object cbAdminUser: TcxDBLookupComboBox
      Left = 673
      Top = 24
      DataBinding.DataField = 'AdminUser'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'UserID'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsUsers
      Properties.OnCloseUp = cbAdminUserPropertiesCloseUp
      Properties.OnInitPopup = cbAdminUserPropertiesInitPopup
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      OnExit = cbAdminUserPropertiesCloseUp
      Width = 104
    end
    object edtSeatCount: TcxDBCurrencyEdit
      Left = 474
      Top = 159
      DataBinding.DataField = 'SeatCount'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 9
      Width = 121
    end
    object btnLoginInfo: TButton
      Left = 673
      Top = 51
      Width = 104
      Height = 25
      Action = acLogin
      TabOrder = 10
    end
    object cxDBHyperLinkEdit1: TcxDBHyperLinkEdit
      Left = 68
      Top = 213
      DataBinding.DataField = 'WebSite'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 11
      Width = 527
    end
    object GroupBox1: TGroupBox
      Left = 794
      Top = 25
      Width = 386
      Height = 265
      Anchors = [akTop, akRight, akBottom]
      Caption = 'Users'
      TabOrder = 12
      DesignSize = (
        386
        265)
      object grdUsers: TcxGrid
        Left = 7
        Top = 17
        Width = 372
        Height = 241
        Anchors = [akLeft, akTop, akRight, akBottom]
        TabOrder = 0
        object tvUsers: TcxGridDBTableView
          OnEditing = tvUsersEditing
          DataController.DataSource = dsSubscriptionUsers
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvUsersUserID
            end>
          NewItemRow.InfoText = 'Click here to add a new User'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsSelection.InvertSelect = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmSubscriptions.styOddRow
          OnCustomDrawColumnHeader = tvUsersCustomDrawColumnHeader
          object tvUsersID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvUsersSubscriptionID: TcxGridDBColumn
            Caption = 'Subscription ID'
            DataBinding.FieldName = 'SubscriptionID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvUsersUserID: TcxGridDBColumn
            Caption = 'User'
            DataBinding.FieldName = 'UserID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'UserID'
            Properties.ListColumns = <
              item
                FieldName = 'FullName'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsUsers
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 175
          end
          object tvUsersLoginDate: TcxGridDBColumn
            Caption = 'Login Date'
            DataBinding.FieldName = 'LoginDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
          object tvUsersLoginBy: TcxGridDBColumn
            Caption = 'Login By'
            DataBinding.FieldName = 'LoginBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 80
          end
        end
        object lvUsers: TcxGridLevel
          GridView = tvUsers
        end
      end
    end
    object edtYearlyCost: TcxCurrencyEdit
      Left = 474
      Top = 186
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 121
    end
    object edtStatementDescription: TcxDBTextEdit
      Left = 68
      Top = 186
      DataBinding.DataField = 'StatementDescription'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      Width = 282
    end
    object edtLastRenewedDate: TcxDBDateEdit
      Left = 474
      Top = 51
      DataBinding.DataField = 'LastRenewedDate'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 4
      Width = 121
    end
  end
  object alDB: TActionList
    Images = dmSubscriptions.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 352
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acClose: TAction
      Category = 'DBAction'
      Caption = 'Close Subscription'
      Hint = 'Close Subscription'
      OnExecute = acCloseExecute
    end
    object acLogin: TAction
      Category = 'DBAction'
      Caption = 'Login Info'
      Hint = 'Login Info'
      OnExecute = acLoginExecute
    end
  end
  object dsSubscription: TDataSource
    DataSet = datSubscription
    Left = 112
    Top = 168
  end
  object datSubscription: TFDQuery
    AfterPost = datSubscriptionAfterPost
    Connection = dmSubscriptions.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM Subscriptions S'
      'WHERE S.ID = :ID')
    Left = 112
    Top = 129
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryPeriods: TFDQuery
    Connection = dmSubscriptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SubscriptionPeriods'
      '')
    Left = 304
    Top = 129
  end
  object qryPayments: TFDQuery
    Connection = dmSubscriptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SubscriptionPayments')
    Left = 272
    Top = 129
  end
  object qryUsersActive: TFDQuery
    Connection = dmSubscriptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID, Status, FullName'
      'FROM gasBinder.dbo.Users'
      'WHERE Status = '#39'Enabled'#39
      'ORDER BY UserID')
    Left = 192
    Top = 169
  end
  object dsPeriods: TDataSource
    DataSet = qryPeriods
    Left = 304
    Top = 161
  end
  object dsPayments: TDataSource
    DataSet = qryPayments
    Left = 272
    Top = 161
  end
  object dsUsers: TDataSource
    DataSet = qryUsersActive
    Left = 192
    Top = 201
  end
  object qryUsersAll: TFDQuery
    Connection = dmSubscriptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID, Status, FullName'
      'FROM gasBinder.dbo.Users'
      'ORDER BY UserID')
    Left = 192
    Top = 137
  end
  object datSubscriptionUsers: TFDQuery
    OnNewRecord = datSubscriptionUsersNewRecord
    Connection = dmSubscriptions.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',SubscriptionID'
      #9',UserID'
      #9',LoginDate'
      #9',LoginBy'
      'FROM SubscriptionUsers'
      'WHERE SubscriptionID = :SubscriptionID')
    Left = 880
    Top = 152
    ParamData = <
      item
        Name = 'SUBSCRIPTIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSubscriptionUsers: TDataSource
    DataSet = datSubscriptionUsers
    Left = 880
    Top = 184
  end
end
