object frmBuilderBillingProfilesDEF: TfrmBuilderBillingProfilesDEF
  Left = 2104
  Top = 53
  Caption = 'Builder Billing Profile DEF'
  ClientHeight = 845
  ClientWidth = 968
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 968
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmBuilderBillingProfiles.ButtonImageList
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
    object cxLabel19: TcxLabel
      Left = 659
      Top = 12
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 724
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 862
      Top = 11
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsProfile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 88
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 730
      Top = 11
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsProfile
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yyy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 94
    end
    object cxLabel20: TcxLabel
      Left = 840
      Top = 12
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 856
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 466
    Height = 804
    Align = alLeft
    TabOrder = 1
    object pnlBuilderBillingProfiles: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 464
      Height = 190
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Builder Billing Profile Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cxLabel1: TcxLabel
        Left = 98
        Top = 24
        Caption = 'Builder'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 134
      end
      object cbBuilderID: TcxDBLookupComboBox
        Left = 140
        Top = 23
        DataBinding.DataField = 'BuilderID'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsContractors
        TabOrder = 1
        Width = 200
      end
      object cxLabel2: TcxLabel
        Left = 35
        Top = 50
        Caption = 'Builder Profile Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 134
      end
      object edtProfileName: TcxDBTextEdit
        Left = 140
        Top = 50
        DataBinding.DataField = 'ProfileName'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 200
      end
      object edtSoftware: TcxDBTextEdit
        Left = 140
        Top = 77
        DataBinding.DataField = 'Software'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        TabOrder = 4
        Width = 200
      end
      object edtSoftwareUsername: TcxDBTextEdit
        Left = 140
        Top = 104
        DataBinding.DataField = 'SoftwareUsername'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        TabOrder = 5
        Width = 200
      end
      object edtSoftwarePassword: TcxDBTextEdit
        Left = 140
        Top = 131
        DataBinding.DataField = 'SoftwarePassword'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        TabOrder = 6
        Width = 200
      end
      object cxLabel3: TcxLabel
        Left = 57
        Top = 78
        Caption = 'Billing Software'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 7
        AnchorX = 134
      end
      object cxLabel4: TcxLabel
        Left = 78
        Top = 105
        Caption = 'User Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 134
      end
      object cxLabel5: TcxLabel
        Left = 84
        Top = 132
        Caption = 'Password'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 9
        AnchorX = 134
      end
      object cxLabel25: TcxLabel
        Left = 11
        Top = 159
        Caption = 'Contract Link'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 78
      end
      object edtContractLink: TcxDBHyperLinkEdit
        Left = 83
        Top = 158
        DataBinding.DataField = 'ContractLink'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.UsePrefix = upNever
        TabOrder = 11
        Width = 326
      end
    end
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 191
      Width = 464
      Height = 211
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'OCIP'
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
        Left = 60
        Top = 24
        Caption = 'OCIP Provided'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 134
      end
      object cxLabel7: TcxLabel
        Left = 11
        Top = 78
        Caption = 'OCIP Calculation Method'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 134
      end
      object cbOCIPProvided: TcxDBImageComboBox
        Left = 140
        Top = 23
        DataBinding.DataField = 'OCIPProvided'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = 'False'
          end>
        TabOrder = 2
        Width = 93
      end
      object cbOCIPMethodID: TcxDBLookupComboBox
        Left = 140
        Top = 77
        DataBinding.DataField = 'OCIPMethodID'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBuilderBillingOCIPMethods
        TabOrder = 4
        Width = 200
      end
      object cxLabel16: TcxLabel
        Left = 74
        Top = 132
        Caption = 'OCIP Notes'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 7
        AnchorX = 134
      end
      object mOCIPNotes: TcxDBMemo
        Left = 140
        Top = 131
        DataBinding.DataField = 'OCIPNotes'
        DataBinding.DataSource = dsProfile
        Properties.ScrollBars = ssVertical
        TabOrder = 6
        Height = 68
        Width = 200
      end
      object cxLabel23: TcxLabel
        Left = 14
        Top = 52
        Caption = 'OCIP Deduct from Billing'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 134
      end
      object cbOCIPDeductFromBilling: TcxDBImageComboBox
        Left = 140
        Top = 50
        DataBinding.DataField = 'OCIPDeductFromBilling'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = 'False'
          end>
        TabOrder = 3
        Width = 93
      end
      object cxLabel24: TcxLabel
        Left = 40
        Top = 105
        Caption = 'Deductible Amount'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 9
        AnchorX = 134
      end
      object edtDeductibleAmount: TcxDBCurrencyEdit
        Left = 140
        Top = 104
        DataBinding.DataField = 'DeductibleAmount'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        TabOrder = 5
        Width = 93
      end
    end
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 1
      Top = 402
      Width = 464
      Height = 195
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Retention'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object cxLabel8: TcxLabel
        Left = 83
        Top = 25
        Caption = 'Retention'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 134
      end
      object cxDBImageComboBox1: TcxDBImageComboBox
        Left = 140
        Top = 23
        DataBinding.DataField = 'OCIPRequired'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = 'False'
          end>
        TabOrder = 1
        Width = 93
      end
      object cxLabel9: TcxLabel
        Left = 50
        Top = 51
        Caption = 'Retention Action'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 134
      end
      object cbRetentionActionID: TcxDBLookupComboBox
        Left = 140
        Top = 50
        DataBinding.DataField = 'RetentionActionID'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBuilderBillingRetentionActions
        TabOrder = 3
        Width = 200
      end
      object mRetentionNotes: TcxDBMemo
        Left = 140
        Top = 77
        DataBinding.DataField = 'RetentionNotes'
        DataBinding.DataSource = dsProfile
        Properties.ScrollBars = ssVertical
        TabOrder = 4
        Height = 100
        Width = 200
      end
      object cxLabel10: TcxLabel
        Left = 52
        Top = 78
        Caption = 'Retention Notes'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 134
      end
    end
    object JvCaptionPanel6: TJvCaptionPanel
      Left = 1
      Top = 597
      Width = 464
      Height = 206
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Pre-Lien'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      object cxLabel11: TcxLabel
        Left = 91
        Top = 25
        Caption = 'Pre-Lien'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 134
      end
      object cbPrelienNeeded: TcxDBImageComboBox
        Left = 140
        Top = 23
        DataBinding.DataField = 'PrelienNeeded'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = 'False'
          end>
        TabOrder = 1
        Width = 93
      end
      object cxLabel12: TcxLabel
        Left = 18
        Top = 51
        Caption = 'Pre-Lien Action Needed'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 134
      end
      object cbPrelienActionID: TcxDBLookupComboBox
        Left = 140
        Top = 50
        DataBinding.DataField = 'PrelienActionID'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBuilderBillingPrelienActions
        TabOrder = 3
        Width = 200
      end
      object cxLabel13: TcxLabel
        Left = 60
        Top = 78
        Caption = 'Pre-Lien Notes'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 134
      end
      object mPreLienNotes: TcxDBMemo
        Left = 140
        Top = 77
        DataBinding.DataField = 'PreLienNotes'
        DataBinding.DataSource = dsProfile
        Properties.ScrollBars = ssVertical
        TabOrder = 5
        Height = 100
        Width = 200
      end
    end
  end
  object Panel2: TPanel
    Left = 466
    Top = 41
    Width = 502
    Height = 804
    Align = alClient
    TabOrder = 2
    object pnlBillingInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 500
      Height = 357
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Billing Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      DesignSize = (
        494
        351)
      object cxLabel14: TcxLabel
        Left = 29
        Top = 24
        Caption = 'Billing Cut-Off Type'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 126
      end
      object cbBillingCutOffType: TcxDBComboBox
        Left = 132
        Top = 23
        DataBinding.DataField = 'BillingCutOffType'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Day of Week'
          'Day of Month'
          'Twice Monthly'
          'nth Day of Week'
          'Days')
        Properties.OnChange = cbBillingCutOffTypePropertiesChange
        TabOrder = 1
        Width = 200
      end
      object pcBilling: TcxPageControl
        Left = 1
        Top = 50
        Width = 457
        Height = 82
        TabOrder = 2
        Properties.ActivePage = tsBillDayOfWeek
        Properties.CustomButtons.Buttons = <>
        ClientRectBottom = 82
        ClientRectRight = 457
        ClientRectTop = 24
        object tsBillDayOfWeek: TcxTabSheet
          Caption = 'tsBillDayOfWeek'
          ImageIndex = 0
          object lbBillingDayOfWeek: TcxLabel
            Left = 21
            Top = 4
            Caption = 'Day of Week'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 87
          end
          object cbBillingDayofWeek: TcxDBComboBox
            Left = 21
            Top = 27
            DataBinding.DataField = 'BillingCutOffValue1'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              'Monday'
              'Tuesday'
              'Wednesday'
              'Thursday'
              'Friday'
              'Saturday'
              'Sunday')
            TabOrder = 1
            Width = 185
          end
        end
        object tsBillDayOfMonth: TcxTabSheet
          Caption = 'tsBillDayOfMonth'
          ImageIndex = 1
          object lbBillingDayofMonth: TcxLabel
            Left = 21
            Top = 4
            Caption = 'Day of Month'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 90
          end
          object cbBillingDayOfMonth: TcxDBComboBox
            Left = 21
            Top = 27
            DataBinding.DataField = 'BillingCutOffValue1'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              '1'
              '2'
              '3'
              '4'
              '5'
              '6'
              '7'
              '8'
              '9'
              '10'
              '11'
              '12'
              '13'
              '14'
              '15'
              '16'
              '17'
              '18'
              '19'
              '20'
              '21'
              '22'
              '23'
              '24'
              '25'
              '26'
              '27'
              '28'
              '29'
              '30'
              '31')
            TabOrder = 1
            Width = 185
          end
        end
        object tsBillTwiceMonthly: TcxTabSheet
          Caption = 'tsBillTwiceMonthly'
          ImageIndex = 2
          object lbBillingTwiceMonthly1: TcxLabel
            Left = 21
            Top = 4
            Caption = 'Day of Month'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 90
          end
          object cbBillingTwiceMonthly1: TcxDBComboBox
            Left = 21
            Top = 27
            DataBinding.DataField = 'BillingCutOffValue1'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              '1'
              '2'
              '3'
              '4'
              '5'
              '6'
              '7'
              '8'
              '9'
              '10'
              '11'
              '12'
              '13'
              '14'
              '15'
              '16'
              '17'
              '18'
              '19'
              '20'
              '21'
              '22'
              '23'
              '24'
              '25'
              '26'
              '27'
              '28'
              '29'
              '30'
              '31')
            TabOrder = 1
            Width = 185
          end
          object lbBillingTwiceMonthly2: TcxLabel
            Left = 242
            Top = 4
            Caption = 'Day of Month'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 2
            AnchorX = 311
          end
          object cbBillingTwiceMonthly2: TcxDBComboBox
            Left = 242
            Top = 27
            DataBinding.DataField = 'BillingCutOffValue2'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              '1'
              '2'
              '3'
              '4'
              '5'
              '6'
              '7'
              '8'
              '9'
              '10'
              '11'
              '12'
              '13'
              '14'
              '15'
              '16'
              '17'
              '18'
              '19'
              '20'
              '21'
              '22'
              '23'
              '24'
              '25'
              '26'
              '27'
              '28'
              '29'
              '30'
              '31')
            TabOrder = 3
            Width = 185
          end
        end
        object tsBillNthDay: TcxTabSheet
          Caption = 'tsBillNthDay'
          ImageIndex = 3
          object lbBillingOccurances: TcxLabel
            Left = 21
            Top = 4
            Caption = '# of Occurances'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 105
          end
          object edtBillingOccurances: TcxDBTextEdit
            Left = 21
            Top = 27
            DataBinding.DataField = 'BillingCutOffValue1'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            TabOrder = 1
            Width = 85
          end
          object lbBillingOccuranceDayOfWeek: TcxLabel
            Left = 242
            Top = 4
            Caption = 'Day of Week'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 2
            AnchorX = 308
          end
          object cbBillingOccuranceDayOfWeek: TcxDBComboBox
            Left = 242
            Top = 27
            DataBinding.DataField = 'BillingCutOffValue2'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              'Monday'
              'Tuesday'
              'Wednesday'
              'Thursday'
              'Friday'
              'Saturday'
              'Sunday')
            TabOrder = 3
            Width = 185
          end
        end
        object tsBillDays: TcxTabSheet
          Caption = 'tsBillDays'
          ImageIndex = 4
          object lbBillingDays: TcxLabel
            Left = 21
            Top = 4
            Caption = 'Days'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 49
          end
          object edtBillingDays: TcxDBTextEdit
            Left = 21
            Top = 27
            DataBinding.DataField = 'BillingCutOffValue1'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            TabOrder = 1
            Width = 85
          end
        end
      end
      object cxLabel17: TcxLabel
        Left = 1
        Top = 163
        Caption = 'Billing Notes'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 62
      end
      object mBillingNotes: TcxDBMemo
        Left = 68
        Top = 162
        Hint = 'Double Click for a bigger View'
        Anchors = [akLeft, akTop, akRight, akBottom]
        DataBinding.DataField = 'BillingNotes'
        DataBinding.DataSource = dsProfile
        ParentShowHint = False
        Properties.ScrollBars = ssVertical
        ShowHint = True
        TabOrder = 4
        OnDblClick = mBillingNotesDblClick
        Height = 183
        Width = 413
      end
      object cxLabel18: TcxLabel
        Left = 28
        Top = 135
        Caption = 'Action'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 62
      end
      object cbBillingActionID: TcxDBLookupComboBox
        Left = 68
        Top = 135
        DataBinding.DataField = 'BillingActionID'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBuilderBillingBillingInfoActions
        TabOrder = 6
        Width = 200
      end
    end
    object pnlPaymentInfo: TJvCaptionPanel
      Left = 1
      Top = 358
      Width = 500
      Height = 445
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Payment Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      DesignSize = (
        494
        439)
      object cxLabel21: TcxLabel
        Left = 28
        Top = 135
        Caption = 'Action'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        Visible = False
        AnchorX = 62
      end
      object cbPaymentCutOffType: TcxDBComboBox
        Left = 132
        Top = 23
        DataBinding.DataField = 'PaymentCutOffType'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Day of Week'
          'Day of Month'
          'Twice Monthly'
          'nth Day of Week'
          'Days')
        Properties.OnChange = cbPaymentCutOffTypePropertiesChange
        TabOrder = 4
        Width = 200
      end
      object cbPaymentActionID: TcxDBLookupComboBox
        Left = 68
        Top = 135
        DataBinding.DataField = 'PaymentActionID'
        DataBinding.DataSource = dsProfile
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsBuilderBillingPaymentInfoActions
        TabOrder = 1
        Visible = False
        Width = 200
      end
      object cxLabel22: TcxLabel
        Left = 2
        Top = 163
        Caption = 'Cycle Notes'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 63
      end
      object mPaymentCycleNotes: TcxDBMemo
        Left = 69
        Top = 162
        Hint = 'Double Click for a bigger View'
        Anchors = [akLeft, akTop, akRight, akBottom]
        DataBinding.DataField = 'PaymentCycleNotes'
        DataBinding.DataSource = dsProfile
        ParentShowHint = False
        Properties.ScrollBars = ssVertical
        ShowHint = True
        TabOrder = 3
        OnDblClick = mBillingNotesDblClick
        Height = 269
        Width = 412
      end
      object cxLabel15: TcxLabel
        Left = 13
        Top = 24
        Caption = 'Payment Cut-Off Type'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 126
      end
      object pcPayment: TcxPageControl
        Left = 1
        Top = 50
        Width = 455
        Height = 82
        TabOrder = 6
        Properties.ActivePage = tsPayDayOfWeek
        Properties.CustomButtons.Buttons = <>
        ClientRectBottom = 82
        ClientRectRight = 455
        ClientRectTop = 24
        object tsPayDayOfWeek: TcxTabSheet
          Caption = 'tsPayDayOfWeek'
          ImageIndex = 0
          object lbPaymentDayOfWeek: TcxLabel
            Left = 21
            Top = 4
            Caption = 'Day of Week'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 87
          end
          object cbPaymentDayofWeek: TcxDBComboBox
            Left = 21
            Top = 27
            DataBinding.DataField = 'PaymentCutOffValue1'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              'Monday'
              'Tuesday'
              'Wednesday'
              'Thursday'
              'Friday'
              'Saturday'
              'Sunday')
            TabOrder = 1
            Width = 185
          end
        end
        object tsPayDayOfMonth: TcxTabSheet
          Caption = 'tsPayDayOfMonth'
          ImageIndex = 1
          OnDblClick = mBillingNotesDblClick
          object lbPaymentDayofMonth: TcxLabel
            Left = 21
            Top = 4
            Caption = 'Day of Month'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 90
          end
          object cbPaymentDayOfMonth: TcxDBComboBox
            Left = 21
            Top = 27
            DataBinding.DataField = 'PaymentCutOffValue1'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              '1'
              '2'
              '3'
              '4'
              '5'
              '6'
              '7'
              '8'
              '9'
              '10'
              '11'
              '12'
              '13'
              '14'
              '15'
              '16'
              '17'
              '18'
              '19'
              '20'
              '21'
              '22'
              '23'
              '24'
              '25'
              '26'
              '27'
              '28'
              '29'
              '30'
              '31')
            TabOrder = 1
            Width = 185
          end
        end
        object tsPayTwiceMonthly: TcxTabSheet
          Caption = 'tsPayTwiceMonthly'
          ImageIndex = 2
          object lbPaymentTwiceMonthly1: TcxLabel
            Left = 21
            Top = 4
            Caption = 'Day of Month'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 90
          end
          object cbPaymentTwiceMonthly1: TcxDBComboBox
            Left = 21
            Top = 27
            DataBinding.DataField = 'PaymentCutOffValue1'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              '1'
              '2'
              '3'
              '4'
              '5'
              '6'
              '7'
              '8'
              '9'
              '10'
              '11'
              '12'
              '13'
              '14'
              '15'
              '16'
              '17'
              '18'
              '19'
              '20'
              '21'
              '22'
              '23'
              '24'
              '25'
              '26'
              '27'
              '28'
              '29'
              '30'
              '31')
            TabOrder = 1
            Width = 185
          end
          object lbPaymentTwiceMonthly2: TcxLabel
            Left = 242
            Top = 4
            Caption = 'Day of Month'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 2
            AnchorX = 311
          end
          object cbPaymentTwiceMonthly2: TcxDBComboBox
            Left = 242
            Top = 27
            DataBinding.DataField = 'PaymentCutOffValue2'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              '1'
              '2'
              '3'
              '4'
              '5'
              '6'
              '7'
              '8'
              '9'
              '10'
              '11'
              '12'
              '13'
              '14'
              '15'
              '16'
              '17'
              '18'
              '19'
              '20'
              '21'
              '22'
              '23'
              '24'
              '25'
              '26'
              '27'
              '28'
              '29'
              '30'
              '31')
            TabOrder = 3
            Width = 185
          end
        end
        object tsPayNthDay: TcxTabSheet
          Caption = 'tsPayNthDay'
          ImageIndex = 3
          object lbPaymentOccurances: TcxLabel
            Left = 21
            Top = 4
            Caption = '# of Occurances'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 105
          end
          object edtPaymentOccurances: TcxDBTextEdit
            Left = 21
            Top = 27
            DataBinding.DataField = 'PaymentCutOffValue1'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            TabOrder = 1
            Width = 85
          end
          object lbPaymentOccuranceDayOfWeek: TcxLabel
            Left = 242
            Top = 4
            Caption = 'Day of Week'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 2
            AnchorX = 308
          end
          object cbPaymentOccuranceDayOfWeek: TcxDBComboBox
            Left = 242
            Top = 27
            DataBinding.DataField = 'PaymentCutOffValue2'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              'Monday'
              'Tuesday'
              'Wednesday'
              'Thursday'
              'Friday'
              'Saturday'
              'Sunday')
            TabOrder = 3
            Width = 185
          end
        end
        object tsPayDays: TcxTabSheet
          Caption = 'tsPayDays'
          ImageIndex = 4
          object lbPaymentDays: TcxLabel
            Left = 21
            Top = 4
            Caption = 'Days'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 49
          end
          object edtPaymentDays: TcxDBTextEdit
            Left = 21
            Top = 27
            DataBinding.DataField = 'PaymentCutOffValue1'
            DataBinding.DataSource = dsProfile
            Properties.Alignment.Horz = taCenter
            TabOrder = 1
            Width = 85
          end
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmBuilderBillingProfiles.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 184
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsProfile: TDataSource
    DataSet = datProfile
    Left = 256
    Top = 88
  end
  object datProfile: TFDQuery
    AfterOpen = datProfileAfterOpen
    BeforePost = datProfileBeforePost
    Connection = dmBuilderBillingProfiles.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM BuilderBillingProfiles'
      'WHERE ID = :ID ')
    Left = 184
    Top = 89
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryContractors: TFDQuery
    Connection = dmBuilderBillingProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Name'
      'FROM Contractor'
      'ORDER BY Name')
    Left = 384
    Top = 73
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 384
    Top = 129
  end
  object qryBuilderBillingOCIPMethods: TFDQuery
    Connection = dmBuilderBillingProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM BuilderBillingOCIPMethods'
      'ORDER BY Description')
    Left = 336
    Top = 217
  end
  object dsBuilderBillingOCIPMethods: TDataSource
    DataSet = qryBuilderBillingOCIPMethods
    Left = 336
    Top = 249
  end
  object qryBuilderBillingPaymentInfoActions: TFDQuery
    Connection = dmBuilderBillingProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM BuilderBillingPaymentInfoActions'
      'ORDER BY Description')
    Left = 160
    Top = 393
  end
  object dsBuilderBillingPaymentInfoActions: TDataSource
    DataSet = qryBuilderBillingPaymentInfoActions
    Left = 160
    Top = 433
  end
  object qryBuilderBillingPrelienActions: TFDQuery
    Connection = dmBuilderBillingProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM BuilderBillingPrelienActions'
      'ORDER BY Description')
    Left = 368
    Top = 529
  end
  object dsBuilderBillingPrelienActions: TDataSource
    DataSet = qryBuilderBillingPrelienActions
    Left = 368
    Top = 561
  end
  object qryBuilderBillingRetentionActions: TFDQuery
    Connection = dmBuilderBillingProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM BuilderBillingRetentionActions'
      'ORDER BY Description')
    Left = 376
    Top = 337
  end
  object dsBuilderBillingRetentionActions: TDataSource
    DataSet = qryBuilderBillingRetentionActions
    Left = 376
    Top = 369
  end
  object qryBuilderBillingBillingInfoActions: TFDQuery
    Connection = dmBuilderBillingProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM BuilderBillingBillingInfoActions'
      'ORDER BY Description')
    Left = 840
    Top = 233
  end
  object dsBuilderBillingBillingInfoActions: TDataSource
    DataSet = qryBuilderBillingBillingInfoActions
    Left = 840
    Top = 273
  end
end
