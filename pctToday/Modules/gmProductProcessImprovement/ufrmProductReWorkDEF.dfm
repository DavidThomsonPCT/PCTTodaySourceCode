object frmProductReWorkDEF: TfrmProductReWorkDEF
  Left = 0
  Top = 0
  Caption = 'Enter Process Improvement'
  ClientHeight = 611
  ClientWidth = 1068
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 1068
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 131
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmProductReworks.ButtonImageList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
      object ToolButton2: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnUploadDocs: TToolButton
        Left = 90
        Top = 0
        Hint = 'Upload Docs'
        Caption = 'Upload Docs'
        ImageIndex = 12
        OnClick = btnUploadDocsClick
      end
    end
    object pnlProductLine: TPanel
      Left = 882
      Top = 1
      Width = 185
      Height = 39
      Align = alRight
      Caption = 'Window Covering'
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
    end
    object btnJobFolderLink: TButton
      Left = 591
      Top = 5
      Width = 135
      Height = 30
      Caption = 'Job Folder Link'
      TabOrder = 2
      WordWrap = True
      OnClick = btnJobFolderLinkClick
    end
    object btnErrorDocsFolder: TButton
      Left = 185
      Top = 10
      Width = 122
      Height = 25
      Caption = 'Error Docs Folder'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnErrorDocsFolderClick
    end
  end
  object pnlRework: TJvCaptionPanel
    Left = 0
    Top = 334
    Width = 1068
    Height = 277
    Align = alClient
    Buttons = []
    Caption = 'Process Improvement'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 18
      Top = 24
      Caption = 'Process Improve. #'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 6
      Width = 99
      AnchorX = 117
    end
    object cxLabel2: TcxLabel
      Left = 6
      Top = 158
      Caption = 'Process Improvement Description'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 7
      Width = 111
      AnchorX = 117
    end
    object cxLabel4: TcxLabel
      Left = 403
      Top = 78
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 419
    end
    object edtID: TcxDBTextEdit
      Left = 123
      Top = 23
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsRework
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 86
    end
    object mDescription: TcxDBMemo
      Left = 123
      Top = 158
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsRework
      Properties.ScrollBars = ssVertical
      TabOrder = 5
      Height = 105
      Width = 377
    end
    object edtMainDeptDate: TcxDBDateEdit
      Left = 303
      Top = 77
      DataBinding.DataField = 'MainDeptDate'
      DataBinding.DataSource = dsRework
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 85
    end
    object edtMainDeptBy: TcxDBTextEdit
      Left = 425
      Top = 77
      DataBinding.DataField = 'MainDeptBy'
      DataBinding.DataSource = dsRework
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 75
    end
    object edtMainDepartmentID: TcxDBLookupComboBox
      Left = 123
      Top = 77
      DataBinding.DataField = 'MainDepartmentID'
      DataBinding.DataSource = dsRework
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'MainDepartment'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMainDeprtment
      Properties.OnCloseUp = edtMainDepartmentIDPropertiesCloseUp
      TabOrder = 1
      OnExit = edtMainDepartmentIDPropertiesCloseUp
      Width = 145
    end
    object edtSubDepartmentID: TcxDBLookupComboBox
      Left = 123
      Top = 104
      DataBinding.DataField = 'SubDepartmentID'
      DataBinding.DataSource = dsRework
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'SubDepartment'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSubDepartment
      Properties.OnCloseUp = edtSubDepartmentIDPropertiesCloseUp
      TabOrder = 2
      OnExit = edtSubDepartmentIDPropertiesCloseUp
      Width = 145
    end
    object cxLabel6: TcxLabel
      Left = 61
      Top = 78
      Caption = 'Main Dept.'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 117
    end
    object cxLabel7: TcxLabel
      Left = 35
      Top = 105
      Caption = 'Sub Department'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 11
      AnchorX = 117
    end
    object edtSubDeptDate: TcxDBDateEdit
      Left = 303
      Top = 104
      DataBinding.DataField = 'SubDeptDate'
      DataBinding.DataSource = dsRework
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 85
    end
    object cxLabel9: TcxLabel
      Left = 403
      Top = 105
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 13
      AnchorX = 419
    end
    object edtSubDeptBy: TcxDBTextEdit
      Left = 425
      Top = 104
      DataBinding.DataField = 'SubDeptBy'
      DataBinding.DataSource = dsRework
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 75
    end
    object edtCost: TcxDBCurrencyEdit
      Left = 123
      Top = 50
      DataBinding.DataField = 'TotalError'
      DataBinding.DataSource = dsRework
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      TabOrder = 0
      OnEnter = edtCostEnter
      Width = 145
    end
    object cxLabel10: TcxLabel
      Left = 62
      Top = 51
      Caption = 'Error Total'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 117
    end
    object edtCostDate: TcxDBDateEdit
      Left = 303
      Top = 50
      DataBinding.DataField = 'CostDate'
      DataBinding.DataSource = dsRework
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 85
    end
    object cxLabel12: TcxLabel
      Left = 403
      Top = 51
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      AnchorX = 419
    end
    object edtCostBy: TcxDBTextEdit
      Left = 425
      Top = 50
      DataBinding.DataField = 'CostBy'
      DataBinding.DataSource = dsRework
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 75
    end
    object edtLoginDate: TcxDBDateEdit
      Left = 303
      Top = 23
      DataBinding.DataField = 'LoginDate'
      DataBinding.DataSource = dsRework
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 85
    end
    object cxLabel13: TcxLabel
      Left = 403
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 419
    end
    object edtLoginBy: TcxDBTextEdit
      Left = 425
      Top = 23
      DataBinding.DataField = 'LoginBy'
      DataBinding.DataSource = dsRework
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 75
    end
    object GroupBox1: TGroupBox
      Left = 534
      Top = 36
      Width = 489
      Height = 201
      Caption = 'Department Manager'
      TabOrder = 22
      object cxLabel14: TcxLabel
        Left = 19
        Top = 17
        Caption = 'Process Failure Identified'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 144
      end
      object cxLabel11: TcxLabel
        Left = 267
        Top = 17
        Caption = 'Process Failure Addressed'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 7
        AnchorX = 397
      end
      object edtFailureIdentifiedDate: TcxDBDateEdit
        Left = 19
        Top = 40
        DataBinding.DataField = 'FailureIdentifiedDate'
        DataBinding.DataSource = dsRework
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnChange = edtFailureIdentifiedDatePropertiesChange
        TabOrder = 0
        Width = 85
      end
      object cxLabel5: TcxLabel
        Left = 127
        Top = 41
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 143
      end
      object edtFailureIdentifiedBy: TcxDBTextEdit
        Left = 149
        Top = 40
        DataBinding.DataField = 'FailureIdentifiedBy'
        DataBinding.DataSource = dsRework
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 75
      end
      object edtFailureAddressedDate: TcxDBDateEdit
        Left = 267
        Top = 40
        DataBinding.DataField = 'FailureAddressedDate'
        DataBinding.DataSource = dsRework
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnChange = edtFailureAddressedDatePropertiesChange
        TabOrder = 3
        Width = 85
      end
      object cxLabel8: TcxLabel
        Left = 375
        Top = 41
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 9
        AnchorX = 391
      end
      object edtFailureAddressedBy: TcxDBTextEdit
        Left = 397
        Top = 40
        DataBinding.DataField = 'FailureAddressedBy'
        DataBinding.DataSource = dsRework
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 75
      end
      object mFailureAddressed: TcxDBMemo
        Left = 267
        Top = 67
        DataBinding.DataField = 'FailureAddressed'
        DataBinding.DataSource = dsRework
        Properties.ScrollBars = ssVertical
        Properties.OnChange = mFailureAddressedPropertiesChange
        TabOrder = 5
        Height = 127
        Width = 205
      end
      object mFailureIdentified: TcxDBMemo
        Left = 19
        Top = 67
        DataBinding.DataField = 'FailureIdentified'
        DataBinding.DataSource = dsRework
        Properties.ScrollBars = ssVertical
        Properties.OnChange = mFailureIdentifiedPropertiesChange
        TabOrder = 2
        Height = 127
        Width = 205
      end
    end
    object cxLabel3: TcxLabel
      Left = 745
      Top = 244
      Caption = 'Cancelled'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 23
      AnchorX = 795
    end
    object edtCancelledDate: TcxDBDateEdit
      Left = 801
      Top = 243
      DataBinding.DataField = 'CancelledDate'
      DataBinding.DataSource = dsRework
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtCancelledDatePropertiesCloseUp
      TabOrder = 24
      OnExit = edtCancelledDatePropertiesCloseUp
      Width = 101
    end
    object edtCancelledBy: TcxDBTextEdit
      Left = 944
      Top = 243
      DataBinding.DataField = 'CancelledBy'
      DataBinding.DataSource = dsRework
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 25
      Width = 82
    end
    object cxLabel15: TcxLabel
      Left = 922
      Top = 244
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 26
      AnchorX = 938
    end
    object cxLabel16: TcxLabel
      Left = 64
      Top = 132
      Caption = 'Main Error'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 27
      AnchorX = 117
    end
    object cbMainErrorID: TcxDBLookupComboBox
      Left = 123
      Top = 131
      DataBinding.DataField = 'MainErrorID'
      DataBinding.DataSource = dsRework
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsMainErrors
      TabOrder = 28
      Width = 377
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1068
    Height = 175
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label8: TLabel
      Left = 50
      Top = 27
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object Label17: TLabel
      Left = 184
      Top = 27
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label3: TLabel
      Left = 26
      Top = 123
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label11: TLabel
      Left = 31
      Top = 51
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sales Rep'
      WordWrap = True
    end
    object Label18: TLabel
      Left = 214
      Top = 51
      Width = 62
      Height = 13
      Caption = 'Product  Rep'
    end
    object Label15: TLabel
      Left = 360
      Top = 99
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Owner'
    end
    object Label5: TLabel
      Left = 31
      Top = 75
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label16: TLabel
      Left = 364
      Top = 123
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Buyer'
    end
    object Label6: TLabel
      Left = 19
      Top = 99
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Location'
    end
    object Label7: TLabel
      Left = 361
      Top = 27
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage'
    end
    object Label19: TLabel
      Left = 352
      Top = 51
      Width = 37
      Height = 13
      Alignment = taRightJustify
      Caption = 'Amount'
    end
    object Label21: TLabel
      Left = 526
      Top = 51
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object Label22: TLabel
      Left = 701
      Top = 29
      Width = 113
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Job Description'
    end
    object Label32: TLabel
      Left = 50
      Top = 147
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Plan#'
    end
    object Label33: TLabel
      Left = 345
      Top = 147
      Width = 44
      Height = 13
      Alignment = taRightJustify
      Caption = 'Elevation'
    end
    object Label35: TLabel
      Left = 662
      Top = 147
      Width = 33
      Height = 13
      Alignment = taRightJustify
      Caption = 'Layout'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 84
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 78
    end
    object edtPart: TcxDBTextEdit
      Left = 210
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 47
    end
    object edtContractor: TcxDBTextEdit
      Left = 84
      Top = 120
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 250
    end
    object edtSalesInitials: TcxDBTextEdit
      Left = 84
      Top = 48
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 45
    end
    object edtPDSSalesRep: TcxDBTextEdit
      Left = 282
      Top = 48
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 45
    end
    object edtOwner: TcxDBTextEdit
      Left = 395
      Top = 96
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 72
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 250
    end
    object edtBuyer: TcxDBTextEdit
      Left = 395
      Top = 120
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 250
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 84
      Top = 96
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 250
    end
    object edtStage: TcxDBTextEdit
      Left = 395
      Top = 24
      DataBinding.DataField = 'Stage'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 253
    end
    object edtStageAmount: TcxDBCurrencyEdit
      Left = 395
      Top = 48
      DataBinding.DataField = 'StageAmount'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 110
    end
    object edtStageDate: TcxDBDateEdit
      Left = 555
      Top = 48
      DataBinding.DataField = 'StageDate'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 93
    end
    object mProductDescription: TcxDBMemo
      Left = 701
      Top = 48
      DataBinding.DataField = 'Description'
      Enabled = False
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Height = 93
      Width = 354
    end
    object edtpdPlan: TcxDBTextEdit
      Left = 84
      Top = 144
      DataBinding.DataField = 'pd_Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 250
    end
    object edtElevation: TcxDBTextEdit
      Left = 395
      Top = 144
      DataBinding.DataField = 'Elevation'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 250
    end
    object edtLayout: TcxDBTextEdit
      Left = 701
      Top = 144
      DataBinding.DataField = 'Layout'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 354
    end
  end
  object pnlWOInfo: TJvCaptionPanel
    Left = 0
    Top = 216
    Width = 1068
    Height = 118
    Align = alTop
    Buttons = []
    Caption = 'Work Order Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label10: TLabel
      Left = 41
      Top = 29
      Width = 29
      Height = 13
      Caption = 'WO #'
    end
    object Label1: TLabel
      Left = 201
      Top = 56
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
    end
    object Label2: TLabel
      Left = 39
      Top = 56
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'Loggin'
    end
    object Label4: TLabel
      Left = 189
      Top = 29
      Width = 24
      Height = 13
      Caption = 'Type'
    end
    object Label9: TLabel
      Left = 419
      Top = 26
      Width = 59
      Height = 26
      Alignment = taRightJustify
      Caption = 'Work Order Description'
      WordWrap = True
    end
    object Label24: TLabel
      Left = 201
      Top = 83
      Width = 12
      Height = 13
      Alignment = taRightJustify
      Caption = 'By'
    end
    object Label29: TLabel
      Left = 19
      Top = 83
      Width = 51
      Height = 13
      Alignment = taRightJustify
      Caption = 'Completed'
    end
    object Label12: TLabel
      Left = 808
      Top = 83
      Width = 30
      Height = 13
      Caption = 'Image'
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 76
      Top = 26
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsWorkInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 45
    end
    object edtWOLoginBy: TcxDBTextEdit
      Left = 219
      Top = 53
      DataBinding.DataField = 'LoginBy'
      DataBinding.DataSource = dsWorkInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 85
    end
    object edtWOLoginDate: TcxDBDateEdit
      Left = 76
      Top = 53
      DataBinding.DataField = 'LoginDate'
      DataBinding.DataSource = dsWorkInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 95
    end
    object edtDescription: TcxDBMemo
      Left = 484
      Top = 26
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsWorkInfo
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Color = clBtnFace
      TabOrder = 1
      Height = 79
      Width = 316
    end
    object edtCompleteDate: TcxDBDateEdit
      Left = 76
      Top = 80
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsWorkInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 95
    end
    object edtCompleteBy: TcxDBTextEdit
      Left = 219
      Top = 80
      DataBinding.DataField = 'CompleteBy'
      DataBinding.DataSource = dsWorkInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 85
    end
    object edtWOType: TcxDBTextEdit
      Left = 219
      Top = 26
      DataBinding.DataField = 'WOType'
      DataBinding.DataSource = dsWorkInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 129
    end
    object edtImagePath: TcxDBHyperLinkEdit
      Left = 844
      Top = 80
      DataBinding.DataField = 'ImagePath'
      DataBinding.DataSource = dsWorkInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Properties.UsePrefix = upNever
      TabOrder = 7
      Width = 208
    end
  end
  object alDB: TActionList
    Images = dmProductReworks.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 216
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
  end
  object datRework: TFDQuery
    AfterOpen = datReworkAfterOpen
    BeforePost = datReworkBeforePost
    AfterPost = datReworkAfterPost
    OnNewRecord = datReworkNewRecord
    Connection = dmProductReworks.conMPCS
    SQL.Strings = (
      'SELECT *'
      '    ,ISNULL(VendorMaterialCost,0)+'
      '     ISNULL(VendorLaborCost,0)+'
      '      ISNULL(OfficeAdminCost,0)+'
      '       ISNULL(DeliveryCost,0)+'
      '        ISNULL(OnSiteLaborCost,0) AS TotalError'
      'FROM ProductReworks'
      'WHERE ID = :ReworkID')
    Left = 90
    Top = 264
    ParamData = <
      item
        Name = 'REWORKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
  end
  object dsRework: TDataSource
    DataSet = datRework
    Left = 154
    Top = 264
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 768
    Top = 112
  end
  object qryJobInfo: TFDQuery
    Connection = dmProductReworks.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',C.Name AS Contractor'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Shipped'
      #9',JD.JobFolderLink'
      #9',JD.Sales_Initial'
      #9',JD.Owner'
      #9',JD.Buyer'
      #9',JD.pd_Plan'
      #9',JD.Elevation'
      #9',JD.Layout'
      #9',JD.JobFolderLink'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',CTL.State'
      #9',CTL.Zip'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.ID = :JobID')
    Left = 736
    Top = 112
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 399861
      end>
  end
  object dsWorkInfo: TDataSource
    DataSet = qryWOInfo
    Left = 592
    Top = 248
  end
  object qryWOInfo: TFDQuery
    Connection = dmProductReworks.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'WO.ID'
      #9',WO.TypeID'
      #9',WT.Description AS WOType'
      #9',WO.Description'
      #9',WO.LoginBy'
      #9',WO.LoginDate'
      #9',WO.CompleteBy'
      #9',WO.CompleteDate'
      ' '#9',WO.ImagePath'
      'FROM ProductWorkOrders WO'
      #9'LEFT OUTER JOIN ProductWOType WT ON WT.ID = WO.TypeID'
      'WHERE WO.ID = :WONum')
    Left = 544
    Top = 248
    ParamData = <
      item
        Name = 'WONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 15
      end>
  end
  object qryMainDepartment: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductPIMainDepartments'
      'ORDER BY MainDepartment')
    Left = 272
    Top = 478
  end
  object dsMainDeprtment: TDataSource
    DataSet = qryMainDepartment
    Left = 272
    Top = 510
  end
  object qrySubDepartment: TFDQuery
    MasterSource = dsMainDeprtment
    MasterFields = 'ID'
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductPISubDepartments'
      'WHERE MainDepartmentID = :ID'
      'ORDER BY SubDepartment')
    Left = 360
    Top = 478
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsSubDepartment: TDataSource
    DataSet = qrySubDepartment
    Left = 360
    Top = 510
  end
  object MainMenu1: TMainMenu
    Left = 264
    Top = 1
    object Modules1: TMenuItem
      Caption = 'Modules'
      object PDSMainErrors1: TMenuItem
        Caption = 'PDS Main Errors'
        OnClick = PDSMainErrors1Click
      end
    end
  end
  object qryMainErrors: TFDQuery
    MasterSource = dsSubDepartment
    MasterFields = 'MainDepartmentID;ID'
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductMainErrors'
      'WHERE DepartmentID = :MainDepartmentID AND SubDepartmentID = :ID')
    Left = 432
    Top = 478
    ParamData = <
      item
        Name = 'MAINDEPARTMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsMainErrors: TDataSource
    DataSet = qryMainErrors
    Left = 432
    Top = 510
  end
end
