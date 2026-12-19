inherited frmErrorDataEntry1: TfrmErrorDataEntry1
  Left = 2187
  Top = 88
  BorderIcons = [biSystemMenu]
  Caption = 'Data Entry Form'
  ClientHeight = 847
  ClientWidth = 1195
  Color = clBtnFace
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 828
    Width = 1195
  end
  object pnlStages: TPanel [1]
    Left = 0
    Top = 41
    Width = 627
    Height = 787
    Align = alLeft
    TabOrder = 1
    object pnlStage2: TJvCaptionPanel
      Left = 1
      Top = 446
      Width = 625
      Height = 60
      Align = alTop
      Buttons = []
      Caption = '(Stage 2) Sub-Department Assignment'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object pnlSubDept: TPanel
        Left = 1
        Top = 24
        Width = 617
        Height = 31
        Align = alTop
        TabOrder = 0
        object lblSubDept: TcxLabel
          Left = 91
          Top = 6
          Caption = 'Sub-Dept'
          ParentColor = False
          Style.Color = clBtnFace
          TabOrder = 0
          Transparent = True
        end
        object lblSubDeptAssignDate: TcxLabel
          Left = 305
          Top = 6
          Caption = 'Date'
          ParentColor = False
          Style.Color = clBtnFace
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          Transparent = True
          AnchorX = 332
        end
        object edSubDeptAssignedDate: TcxDBTextEdit
          Left = 339
          Top = 5
          TabStop = False
          DataBinding.DataField = 'SubDeptCompleteDate'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          TabOrder = 3
          OnEditing = NoEditsAtAll
          Width = 125
        end
        object edSubDept: TcxDBLookupComboBox
          Left = 146
          Top = 5
          DataBinding.DataField = 'SubDept'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          Properties.DropDownListStyle = lsFixedList
          Properties.DropDownWidth = 250
          Properties.KeyFieldNames = 'SubDeptID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListSource = dmErrors.dsDESubDept
          Properties.OnEditValueChanged = EditValueChanged
          Properties.OnInitPopup = edSubDeptPropertiesInitPopup
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 1
          OnEditing = edSubDeptEditing
          Width = 125
        end
        object btnReassign: TButton
          Left = 4
          Top = 1
          Width = 72
          Height = 25
          Caption = 'Reassign'
          TabOrder = 4
          OnClick = btnReassignClick
        end
        object edSubDeptAssignedBy: TcxDBTextEdit
          Left = 523
          Top = 5
          TabStop = False
          DataBinding.DataField = 'SubDeptCompleteBy'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          TabOrder = 5
          OnEditing = NoEditsAtAll
          Width = 85
        end
        object cxLabel1: TcxLabel
          Left = 501
          Top = 6
          Caption = 'By'
          ParentColor = False
          Style.Color = clBtnFace
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 6
          Transparent = True
          AnchorX = 517
        end
      end
    end
    object pnlStage1: TJvCaptionPanel
      Left = 1
      Top = 162
      Width = 625
      Height = 284
      Align = alTop
      Buttons = []
      Caption = '(Stage 1) Basic Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      TabStop = True
      object Label1: TLabel
        Left = 175
        Top = 112
        Width = 12
        Height = 13
        Caption = 'By'
      end
      object Label2: TLabel
        Left = 63
        Top = 112
        Width = 25
        Height = 13
        Caption = 'Login'
      end
      object lblMainDept: TcxLabel
        Left = 0
        Top = 25
        Caption = 'Main Department'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 12
        Transparent = True
      end
      object edMainDept: TcxDBLookupComboBox
        Left = 92
        Top = 24
        DataBinding.DataField = 'MainDept'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'DeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dsErrorDepartments
        Properties.OnEditValueChanged = EditValueChanged
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 0
        OnEditing = StageOneIsLocked
        Width = 214
      end
      object lblMainItem: TcxLabel
        Left = 35
        Top = 46
        Caption = 'Main Item'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 13
        Transparent = True
      end
      object edMainItem: TcxDBLookupComboBox
        Left = 92
        Top = 45
        DataBinding.DataField = 'MainItem'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.KeyFieldNames = 'ItemID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsDEErrorItems
        Properties.OnEditValueChanged = EditValueChanged
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 1
        OnEditing = StageOneIsLocked
        Width = 214
      end
      object lblSpecificItem: TcxLabel
        Left = 21
        Top = 67
        Caption = 'Specific Item'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 14
        Transparent = True
      end
      object edSpecificItem: TcxDBLookupComboBox
        Left = 92
        Top = 66
        DataBinding.DataField = 'SpecificItem'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.KeyFieldNames = 'SpecificItemID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsDESpecificItem
        Properties.OnEditValueChanged = EditValueChanged
        Properties.OnInitPopup = edSpecificItemPropertiesInitPopup
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 2
        OnEditing = StageOneIsLocked
        Width = 214
      end
      object lblDataEntryCompleteDate: TcxLabel
        Left = 480
        Top = 248
        Caption = 'Date'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 15
        Transparent = True
      end
      object memComments: TcxDBMemo
        Left = 2
        Top = 147
        DataBinding.DataField = 'ErrorComments'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        ParentFont = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = EditValueChanged
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 8
        OnEditing = StageOneIsLocked
        Height = 97
        Width = 304
      end
      object memActionTake: TcxDBMemo
        Left = 312
        Top = 147
        DataBinding.DataField = 'ActionTaken'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        ParentFont = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = EditValueChanged
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 9
        OnEditing = StageOneIsLocked
        Height = 97
        Width = 301
      end
      object lblErrorComments: TcxLabel
        Left = 5
        Top = 132
        Caption = 'Error Comments'
        ParentColor = False
        ParentFont = False
        Style.Color = clBtnFace
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 16
        Transparent = True
      end
      object lblActionTaken: TcxLabel
        Left = 312
        Top = 132
        Caption = 'Action Taken'
        ParentColor = False
        ParentFont = False
        Style.Color = clBtnFace
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 17
        Transparent = True
      end
      object lblDataEntryCompleteBy: TcxLabel
        Left = 245
        Top = 248
        Caption = 'By'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 18
        Transparent = True
      end
      object edErrorEntryCompleteBy: TcxDBTextEdit
        Left = 267
        Top = 247
        TabStop = False
        DataBinding.DataField = 'ErrorEntryCompletedBy'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 11
        OnEditing = NoEditsAtAll
        Width = 110
      end
      object edErrorEntryCompleteDate: TcxDBDateEdit
        Left = 513
        Top = 247
        DataBinding.DataField = 'ErrorEntryCompleteDate'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Enabled = False
        Properties.ShowTime = False
        Properties.OnEditValueChanged = EditValueChanged
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        OnEditing = StageOneIsLocked
        OnExit = edErrorEntryCompleteDate1Exit
        Width = 90
      end
      object edCabinetNum: TcxDBTextEdit
        Left = 395
        Top = 52
        DataBinding.DataField = 'CabinetNum'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = EditValueChanged
        StyleHot.Color = clSkyBlue
        TabOrder = 4
        OnEditing = StageOneIsLocked
        Width = 55
      end
      object edRoomNum: TcxDBTextEdit
        Left = 395
        Top = 24
        DataBinding.DataField = 'RoomNum'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = EditValueChanged
        StyleHot.Color = clSkyBlue
        TabOrder = 3
        OnEditing = StageOneIsLocked
        Width = 55
      end
      object lblRoomNum: TcxLabel
        Left = 347
        Top = 25
        Caption = 'Room #'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 19
        Transparent = True
        AnchorX = 389
      end
      object lblCabinetNum: TcxLabel
        Left = 355
        Top = 53
        Caption = 'Cab #'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 21
        Transparent = True
        AnchorX = 389
      end
      object lblTotalCost: TcxLabel
        Left = 336
        Top = 110
        Caption = 'Total Cost'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 22
        Transparent = True
      end
      object edTotalCost: TcxDBCurrencyEdit
        Left = 395
        Top = 109
        DataBinding.DataField = 'ErrorCost'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = EditValueChanged
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 5
        OnEditing = StageOneIsLocked
        Width = 55
      end
      object edUOM: TcxDBComboBox
        Left = 457
        Top = 80
        DataBinding.DataField = 'UnitOfMeasure'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'LF'
          'PCS')
        Properties.OnEditValueChanged = EditValueChanged
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 7
        OnEditing = StageOneIsLocked
        Width = 49
      end
      object edQty: TcxDBCurrencyEdit
        Left = 395
        Top = 80
        DataBinding.DataField = 'Quantity'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Properties.OnEditValueChanged = EditValueChanged
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 6
        OnEditing = StageOneIsLocked
        Width = 55
      end
      object lblQty: TcxLabel
        Left = 367
        Top = 81
        Caption = 'Qty'
        ParentColor = False
        Style.Color = clBtnFace
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 23
        Transparent = True
        AnchorX = 389
      end
      object pnlCloseRecord: TJvCaptionPanel
        Left = 480
        Top = 119
        Width = 387
        Height = 131
        Buttons = [capClose]
        Caption = 'Delete This Record'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        TabOrder = 24
        Visible = False
        OnButtonClick = pnlCloseRecordButtonClick
        object lblDateClosed: TcxLabel
          Left = 12
          Top = 25
          Caption = 'Date Deleted'
          ParentColor = False
          Style.Color = clBtnFace
          TabOrder = 0
          Transparent = True
        end
        object edDateClosed: TcxDBDateEdit
          Left = 81
          Top = 24
          DataBinding.DataField = 'DeleteDate'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          Properties.OnEditValueChanged = EditValueChanged
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 1
          Width = 93
        end
        object lblClosedBy: TcxLabel
          Left = 235
          Top = 25
          Caption = 'Deleted By'
          ParentColor = False
          Style.Color = clBtnFace
          TabOrder = 2
          Transparent = True
        end
        object edClosedBy: TcxDBTextEdit
          Left = 292
          Top = 24
          TabStop = False
          DataBinding.DataField = 'DeletedBy'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          TabOrder = 3
          OnEditing = NoEditsAtAll
          Width = 77
        end
        object lblCloseReason: TcxLabel
          Left = 12
          Top = 47
          Caption = 'Reason Deleted:'
          ParentColor = False
          Style.Color = clBtnFace
          TabOrder = 4
          Transparent = True
        end
        object memCloseReason: TcxDBMemo
          Left = 8
          Top = 70
          DataBinding.DataField = 'DeleteComments'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          Properties.ScrollBars = ssVertical
          Properties.OnEditValueChanged = EditValueChanged
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 5
          Height = 50
          Width = 357
        end
      end
      object cbPunchlist: TcxDBCheckBox
        Left = 457
        Top = 108
        Caption = 'Punchlist'
        DataBinding.DataField = 'PunchList'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.DisplayChecked = '1'
        Properties.ImmediatePost = True
        Properties.NullStyle = nssUnchecked
        Properties.OnEditValueChanged = EditValueChanged
        StyleHot.Color = clSkyBlue
        TabOrder = 25
        OnEditing = StageOneIsLocked
      end
      object lblMainError: TcxLabel
        Left = 33
        Top = 88
        Caption = 'Main Error'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 26
        Transparent = True
      end
      object edMainError: TcxDBLookupComboBox
        Left = 92
        Top = 87
        DataBinding.DataField = 'MainError'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.KeyFieldNames = 'MainErrorID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsDEMainError
        Properties.OnEditValueChanged = EditValueChanged
        Properties.OnInitPopup = edMainErrorPropertiesInitPopup
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 27
        OnEditing = StageOneIsLocked
        Width = 214
      end
      object cxDBLabel1: TcxDBLabel
        Left = 192
        Top = 110
        AutoSize = True
        DataBinding.DataField = 'LoginBy'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        TabOrder = 28
      end
      object cxDBDateEdit1: TcxDBDateEdit
        Left = 92
        Top = 109
        DataBinding.DataField = 'LoginDate'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 29
        Width = 66
      end
      object cbErrorEntry: TcxCheckBox
        Left = 18
        Top = 248
        Caption = 'Error Entry Completed'
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 30
        OnClick = cbErrorEntryClick
      end
      object edRoomName: TcxDBTextEdit
        Left = 456
        Top = 24
        DataBinding.DataField = 'RoomName'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.OnEditValueChanged = EditValueChanged
        TabOrder = 20
        Width = 145
      end
    end
    object pnlJobInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 625
      Height = 161
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = ' Job Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object lblContractor: TcxLabel
        Left = 18
        Top = 46
        Caption = 'Contractor'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 0
        Transparent = True
      end
      object lblJobnum: TcxLabel
        Left = 42
        Top = 25
        Caption = 'Job #'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 1
        Transparent = True
      end
      object lblSalesRep: TcxLabel
        Left = 214
        Top = 25
        Caption = 'Sales Rep'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 2
        Transparent = True
      end
      object lblJobName: TcxLabel
        Left = 23
        Top = 67
        Caption = 'Job Name'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 3
        Transparent = True
      end
      object lblJobLocation: TcxLabel
        Left = 7
        Top = 88
        Caption = 'Job  Location'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 4
        Transparent = True
      end
      object lblPart: TcxLabel
        Left = 134
        Top = 25
        Caption = 'Part'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 5
        Transparent = True
      end
      object cxLabel2: TcxLabel
        Left = 41
        Top = 109
        Caption = 'WO #'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 6
        Transparent = True
      end
      object cxLabel3: TcxLabel
        Left = 169
        Top = 109
        Caption = 'Error #'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 7
        Transparent = True
      end
      object edJobNum: TcxTextEdit
        Left = 80
        Top = 24
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 49
      end
      object edPart: TcxDBComboBox
        Left = 159
        Top = 24
        Hint = 'Select the part for this ticket.'
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        ParentShowHint = False
        Properties.OnCloseUp = edPartPropertiesCloseUp
        ShowHint = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        OnEditing = edPartEditing
        OnEnter = edPartEnter
        OnExit = edPartPropertiesCloseUp
        Width = 55
      end
      object edSalesRep: TcxTextEdit
        Left = 264
        Top = 24
        TabStop = False
        Style.Color = clBtnFace
        TabOrder = 10
        OnEditing = NoEditsAtAll
        Width = 28
      end
      object edContractor: TcxTextEdit
        Left = 80
        Top = 45
        TabStop = False
        ParentFont = False
        Style.Color = clBtnFace
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 11
        OnEditing = NoEditsAtAll
        Width = 212
      end
      object edJobname: TcxTextEdit
        Left = 80
        Top = 66
        TabStop = False
        Style.Color = clBtnFace
        TabOrder = 12
        OnEditing = NoEditsAtAll
        Width = 212
      end
      object edJobLocation: TcxTextEdit
        Left = 80
        Top = 87
        TabStop = False
        Style.Color = clBtnFace
        TabOrder = 13
        OnEditing = NoEditsAtAll
        Width = 212
      end
      object edtWONum: TcxTextEdit
        Left = 80
        Top = 108
        TabStop = False
        Properties.Alignment.Horz = taCenter
        Style.Color = clBtnFace
        TabOrder = 14
        OnEditing = NoEditsAtAll
        Width = 78
      end
      object edtErrorID: TcxTextEdit
        Left = 214
        Top = 109
        TabStop = False
        Properties.Alignment.Horz = taCenter
        Style.Color = clBtnFace
        TabOrder = 15
        OnEditing = NoEditsAtAll
        Width = 78
      end
      object GroupBox1: TGroupBox
        Left = 305
        Top = 20
        Width = 308
        Height = 112
        Caption = 'Documents'
        TabOrder = 16
        object lblJobPictures: TcxLabel
          Left = 7
          Top = 15
          Caption = 'Job'
          ParentColor = False
          Style.Color = clBtnFace
          Style.HotTrack = False
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 0
          Transparent = True
          Width = 21
          AnchorX = 28
        end
        object lblWorkorderDocs: TcxLabel
          Left = 8
          Top = 39
          Caption = 'WO'
          ParentColor = False
          Style.Color = clBtnFace
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 1
          Transparent = True
          OnMouseEnter = lblWorkorderDocsMouseEnter
          Width = 22
          AnchorX = 30
        end
        object lblErrorDocs: TcxLabel
          Left = 2
          Top = 63
          Caption = 'Error'
          ParentColor = False
          Style.Color = clBtnFace
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 2
          Transparent = True
          OnMouseEnter = lblErrorDocsMouseEnter
          Width = 28
          AnchorX = 30
        end
        object lblRFAlink: TcxLabel
          Left = 6
          Top = 87
          Caption = 'RFA'
          ParentColor = False
          Style.Color = clBtnFace
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 3
          Transparent = True
          OnMouseEnter = lblRFAlinkMouseEnter
          Width = 24
          AnchorX = 30
        end
        object hlErrorLink: TcxDBHyperLinkEdit
          Left = 30
          Top = 62
          TabStop = False
          DataBinding.DataField = 'ErrorDocLink'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          ParentShowHint = False
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.OnStartClick = hlErrorLinkPropertiesStartClick
          Properties.Prefix = ''
          ShowHint = True
          Style.BorderStyle = ebsOffice11
          Style.Color = clBtnFace
          TabOrder = 5
          OnEditing = NoEditsAtAll
          Width = 275
        end
        object hlRFAlink: TcxDBHyperLinkEdit
          Left = 30
          Top = 86
          TabStop = False
          DataBinding.DataField = 'woLinktoRFA'
          DataBinding.DataSource = dmErrors.dsErrorJobList
          ParentShowHint = False
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          ShowHint = True
          Style.BorderStyle = ebsOffice11
          Style.Color = clBtnFace
          TabOrder = 6
          OnEditing = NoEditsAtAll
          Width = 275
        end
        object btnNoWOLink: TcxButton
          Left = 286
          Top = 39
          Width = 18
          Height = 19
          OptionsImage.Glyph.SourceDPI = 96
          OptionsImage.Glyph.Data = {
            424D360400000000000036000000280000001000000010000000010020000000
            000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF000000FFFF0000FFFF0000FFFF0000FFFF0000FFFFFFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
            FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
            FFFF0000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
            FFFF0000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
            FFFF0000FFFF0000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF000000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF000000FFFF0000
            FFFFFFFFFF000000FFFF0000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF000000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF000000FFFF0000
            FFFFFFFFFF00FFFFFF000000FFFF0000FFFF0000FFFFFFFFFF00FFFFFF00FFFF
            FF00FFFFFF000000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF000000FFFF0000
            FFFFFFFFFF00FFFFFF00FFFFFF000000FFFF0000FFFF0000FFFFFFFFFF00FFFF
            FF00FFFFFF000000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF000000FFFF0000
            FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF000000FFFF0000FFFF0000FFFFFFFF
            FF00FFFFFF000000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF000000FFFF0000
            FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000FFFF0000FFFF0000
            FFFFFFFFFF000000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF000000
            FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000FFFF0000
            FFFF0000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
            FFFF0000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
            FFFF0000FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
            FFFF0000FFFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF000000FFFF0000FFFF0000FFFF0000FFFF0000FFFFFFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
          TabOrder = 7
          OnClick = btnNoWOLinkClick
        end
        object hlWorkorderLink: TcxDBHyperLinkEdit
          Left = 30
          Top = 38
          TabStop = False
          DataBinding.DataField = 'WorkorderDocLink'
          DataBinding.DataSource = dmErrors.dsErrorJobList
          ParentShowHint = False
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          ShowHint = True
          Style.BorderStyle = ebsOffice11
          Style.Color = clBtnFace
          TabOrder = 4
          OnEditing = NoEditsAtAll
          Width = 258
        end
        object hlJobPictures: TcxHyperLinkEdit
          Left = 30
          Top = 13
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Properties.OnStartClick = hlJobPicturesPropertiesStartClick
          Style.BorderStyle = ebsOffice11
          Style.Color = clBtnFace
          TabOrder = 8
          Text = 'hlJobPictures'
          OnEditing = NoEditsAtAll
          Width = 275
        end
      end
      object cxLabel4: TcxLabel
        Left = 115
        Top = 132
        Caption = 'Order Process. PM'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 17
        Transparent = True
      end
      object edOrderProcessPM: TcxTextEdit
        Left = 214
        Top = 131
        TabStop = False
        Properties.Alignment.Horz = taCenter
        Style.Color = clBtnFace
        TabOrder = 18
        OnEditing = NoEditsAtAll
        Width = 78
      end
    end
    object pnlStage3: TJvCaptionPanel
      Left = 1
      Top = 506
      Width = 625
      Height = 280
      Align = alClient
      Buttons = []
      Caption = '(Stage 3) Review and Identify Cause'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      object pnlSubDeptReview: TPanel
        Left = 1
        Top = 215
        Width = 617
        Height = 58
        Align = alBottom
        Locked = True
        TabOrder = 1
        TabStop = True
        object lblCauseIdentBy: TcxLabel
          Left = 244
          Top = 33
          Caption = 'By'
          ParentColor = False
          Style.Color = clBtnFace
          TabOrder = 4
          Transparent = True
        end
        object edSubDeptReviewCompleteBy: TcxDBTextEdit
          Left = 266
          Top = 32
          DataBinding.DataField = 'ReviewCompletedBy'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          TabOrder = 0
          OnEditing = NoEditsAtAll
          Width = 110
        end
        object lblCauseAssignDate: TcxLabel
          Left = 479
          Top = 33
          Caption = 'Date'
          ParentColor = False
          Style.Color = clBtnFace
          TabOrder = 5
          Transparent = True
        end
        object edReviewCompleteDate: TcxDBDateEdit
          Left = 512
          Top = 32
          DataBinding.DataField = 'ReviewCompleteDate'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          Enabled = False
          Properties.ShowTime = False
          Properties.OnEditValueChanged = EditValueChanged
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 3
          OnEditing = StageThreeIsLocked
          OnExit = edReviewCompleteDateExit
          Width = 90
        end
        object lblVendorName: TcxLabel
          Left = 384
          Top = 7
          Caption = 'Vendor Name'
          ParentColor = False
          Style.Color = clBtnFace
          TabOrder = 6
          Transparent = True
        end
        object cbVendorName: TcxDBLookupComboBox
          Left = 458
          Top = 6
          DataBinding.DataField = 'VendorName'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'VendorID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListSource = dmErrors.dsVendors
          Properties.OnEditValueChanged = EditValueChanged
          StyleHot.Color = clSkyBlue
          TabOrder = 2
          OnEditing = StageThreeIsLocked
          Width = 150
        end
        object lblSpecificError: TcxLabel
          Left = 8
          Top = 7
          Caption = 'Process Step'
          ParentColor = False
          Style.Color = clBtnFace
          TabOrder = 7
          Transparent = True
        end
        object cbTaskName: TcxDBLookupComboBox
          Left = 80
          Top = 6
          DataBinding.DataField = 'TaskName'
          DataBinding.DataSource = dmErrors.dsErrorDataEntry
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'TaskName'
          Properties.ListColumns = <
            item
              FieldName = 'TaskName'
            end>
          Properties.ListSource = dmErrors.dsTask
          Properties.OnEditValueChanged = cbDepartmentPropertiesEditValueChanged
          StyleFocused.Color = clInfoBk
          StyleHot.Color = clSkyBlue
          TabOrder = 1
          OnEditing = StageThreeIsLocked
          OnEnter = cbTaskNameEnter
          Width = 296
        end
        object cbReview: TcxCheckBox
          Left = 14
          Top = 33
          Caption = 'Error Review Complete'
          Properties.Alignment = taRightJustify
          Properties.NullStyle = nssUnchecked
          Style.TransparentBorder = False
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          OnClick = cbReviewClick
        end
      end
      object memStory: TcxDBMemo
        Left = 1
        Top = 42
        Align = alClient
        DataBinding.DataField = 'TheStoryComments'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        ParentFont = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = EditValueChanged
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 0
        OnEditing = StageThreeIsLocked
        Height = 173
        Width = 617
      end
      object lblTheStory: TPanel
        Left = 1
        Top = 24
        Width = 617
        Height = 18
        Align = alTop
        Caption = 
          'Manager'#39's Comments (the story of who, what, when where, why, how' +
          ')'
        TabOrder = 2
      end
    end
  end
  object pnlReviews: TPanel [2]
    Left = 627
    Top = 41
    Width = 568
    Height = 787
    Align = alClient
    TabOrder = 2
    object pnlStage4: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 566
      Height = 172
      Align = alTop
      Buttons = []
      Caption = '(Stage 4) Building Awareness'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cbEmployeeName: TcxDBLookupComboBox
        Left = 87
        Top = 24
        DataBinding.DataField = 'EmployeeID'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.DropDownListStyle = lsEditList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmErrors.dsEmployees
        Properties.OnEditValueChanged = EditValueChanged
        Properties.OnInitPopup = cbEmployeeNamePropertiesInitPopup
        Properties.OnNewLookupDisplayText = cbEmployeeNamePropertiesNewLookupDisplayText
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 0
        OnEditing = StageFourIsLocked
        Width = 172
      end
      object lblEmployeeName: TcxLabel
        Left = 5
        Top = 25
        Caption = 'Employee Name'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 3
        Transparent = True
      end
      object lblEmployeePosition: TcxLabel
        Left = 289
        Top = 25
        Caption = 'Employee Position'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 4
        Transparent = True
      end
      object lblTeamSuggestion: TcxLabel
        Left = 4
        Top = 50
        Caption = 'Employee/Team Discussion:'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 5
        Transparent = True
      end
      object memTeamSuggestion: TcxDBMemo
        Left = 5
        Top = 65
        DataBinding.DataField = 'AwarenessNotes'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        ParentFont = False
        Properties.ScrollBars = ssVertical
        Properties.OnEditValueChanged = EditValueChanged
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 2
        OnEditing = StageFourIsLocked
        Height = 71
        Width = 548
      end
      object cbEmployeePosition: TcxDBLookupComboBox
        Left = 381
        Top = 24
        DataBinding.DataField = 'EmployeePositionID'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.DropDownListStyle = lsEditList
        Properties.KeyFieldNames = 'PositionID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmErrors.dsEmplPositions
        Properties.OnEditValueChanged = EditValueChanged
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 1
        OnEditing = StageFourIsLocked
        Width = 172
      end
      object lblAwarenessCompleteBy: TcxLabel
        Left = 233
        Top = 143
        Caption = 'By'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 6
        Transparent = True
      end
      object edAwarenessAcceptedBy: TcxDBTextEdit
        Left = 255
        Top = 142
        TabStop = False
        DataBinding.DataField = 'AwarenessCompleteby'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 7
        Width = 110
      end
      object lblAwarenessCompleteDate: TcxLabel
        Left = 412
        Top = 143
        Caption = 'Date'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 8
        Transparent = True
      end
      object edAwarenessCompleteDate: TcxDBDateEdit
        Left = 445
        Top = 142
        DataBinding.DataField = 'AwarnessCompleteDate'
        DataBinding.DataSource = dmErrors.dsErrorDataEntry
        Enabled = False
        Properties.ShowTime = False
        Properties.OnChange = edAwarnessCompleteDatePropertiesChange
        Properties.OnEditValueChanged = EditValueChanged
        StyleDisabled.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        StyleFocused.Color = clInfoBk
        StyleHot.Color = clSkyBlue
        TabOrder = 9
        OnEditing = StageFourIsLocked
        OnExit = edAwarenessCompleteDateExit
        Width = 90
      end
      object cbAwareness: TcxCheckBox
        Left = 16
        Top = 143
        Caption = 'Awareness Complete'
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        OnClick = cbAwarenessClick
      end
    end
    object pnlReviewComments: TJvCaptionPanel
      Left = -2
      Top = 421
      Width = 569
      Height = 367
      Align = alCustom
      Buttons = []
      Caption = ' Review Comments'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object cxGrid1: TcxGrid
        Left = 1
        Top = 24
        Width = 561
        Height = 336
        Align = alClient
        TabOrder = 0
        object gvReviewItems: TcxGridDBTableView
          OnEditing = gvReviewItemsEditing
          DataController.DataSource = dmErrors.dsErrorReviews
          DataController.KeyFieldNames = 'ID'
          NewItemRow.InfoText = 'Click here to add a new review'
          NewItemRow.Visible = True
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OptionsView.Indicator = True
          Styles.ContentEven = dmErrors.styOddRow
          object gvReviewItemsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            Visible = False
          end
          object gvReviewItemsErrorID: TcxGridDBColumn
            DataBinding.FieldName = 'ErrorID'
            Visible = False
          end
          object gvReviewItemsReviewDate: TcxGridDBColumn
            Caption = 'Review Date'
            DataBinding.FieldName = 'ReviewDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.OnEditValueChanged = EditValueChanged
            BestFitMaxWidth = 75
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soDescending
            Width = 75
          end
          object gvReviewItemsReviewedBy: TcxGridDBColumn
            Caption = 'Reviewed By'
            DataBinding.FieldName = 'ReviewedBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            BestFitMaxWidth = 65
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object gvReviewItemsReviewComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxMemoProperties'
            Properties.OnEditValueChanged = EditValueChanged
            HeaderAlignmentHorz = taCenter
            Width = 390
          end
          object gvReviewItemsLastChangeDate: TcxGridDBColumn
            DataBinding.FieldName = 'LastChangeDate'
            Visible = False
          end
          object gvReviewItemsLastChangeBy: TcxGridDBColumn
            DataBinding.FieldName = 'LastChangeBy'
            Visible = False
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = gvReviewItems
        end
      end
      object pnlResponsibleDepts: TJvCaptionPanel
        Left = 12
        Top = 554
        Width = 437
        Height = 467
        Buttons = [capClose]
        Caption = 'Secondary Departments Responsible'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        Locked = True
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        Visible = False
        OnButtonClick = pnlResponsibleDeptsButtonClick
        OnResize = pnlResponsibleDeptsResize
        object gbSDRSales: TGroupBox
          Left = 4
          Top = 24
          Width = 423
          Height = 67
          Caption = ' Sales '
          TabOrder = 0
          object ckCustomSales: TcxDBCheckBox
            Left = 30
            Top = 14
            Caption = 'Custom Sales'
            DataBinding.DataField = 'CustomSales'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 0
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckCustomSalesEng: TcxDBCheckBox
            Left = 30
            Top = 29
            Caption = 'Custom Sales Engineering'
            DataBinding.DataField = 'CustomSalesEng'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 1
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckProductionSalesEng: TcxDBCheckBox
            Left = 217
            Top = 29
            Caption = 'Production Sales Engineering'
            DataBinding.DataField = 'ProdSalesEng'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 2
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckProductionSales: TcxDBCheckBox
            Left = 217
            Top = 14
            Caption = 'Production Sales'
            DataBinding.DataField = 'ProdSales'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 3
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckSalesEng: TcxDBCheckBox
            Left = 30
            Top = 45
            Caption = 'Sales Engineering'
            DataBinding.DataField = 'SalesEng'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 4
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
        end
        object gbSDRMfg: TGroupBox
          Left = 4
          Top = 92
          Width = 423
          Height = 179
          Caption = ' Manufacturing '
          TabOrder = 1
          object ckDoorDepartment: TcxDBCheckBox
            Left = 28
            Top = 28
            Caption = 'Door Department'
            DataBinding.DataField = 'DoorDept'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 0
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckDoorSanding: TcxDBCheckBox
            Left = 28
            Top = 43
            Caption = 'Door Sanding'
            DataBinding.DataField = 'DoorSanding'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 1
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckCustomDepartment: TcxDBCheckBox
            Left = 28
            Top = 58
            Caption = 'Custom Department'
            DataBinding.DataField = 'CustomDept'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 2
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckPaintDepartment: TcxDBCheckBox
            Left = 28
            Top = 73
            Caption = 'Paint Department'
            DataBinding.DataField = 'PaintDept'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 3
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckMolding: TcxDBCheckBox
            Left = 28
            Top = 88
            Caption = 'Molding'
            DataBinding.DataField = 'Molding'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 4
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckMilling: TcxDBCheckBox
            Left = 28
            Top = 103
            Caption = 'Milling'
            DataBinding.DataField = 'Milling'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 5
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckFaceframe: TcxDBCheckBox
            Left = 28
            Top = 118
            Caption = 'Faceframe'
            DataBinding.DataField = 'FaceFrame'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 6
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckSafety: TcxDBCheckBox
            Left = 28
            Top = 148
            Caption = 'Safety'
            DataBinding.DataField = 'Safety'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 7
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckNailing: TcxDBCheckBox
            Left = 217
            Top = 13
            Caption = 'Nailing'
            DataBinding.DataField = 'Nailing'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 8
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckLineSanding: TcxDBCheckBox
            Left = 217
            Top = 28
            Caption = 'Line Sanding'
            DataBinding.DataField = 'LineSanding'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 9
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckStainDepartment: TcxDBCheckBox
            Left = 217
            Top = 43
            Caption = 'Stain Department'
            DataBinding.DataField = 'StainDept'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 10
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckFinalAssembly: TcxDBCheckBox
            Left = 217
            Top = 58
            Caption = 'Final Assembly'
            DataBinding.DataField = 'FinalAssy'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 11
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckManufacturingEngineering: TcxDBCheckBox
            Left = 28
            Top = 13
            Caption = 'Manufacturing Engineering'
            DataBinding.DataField = 'DoorDept'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 12
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckQA: TcxDBCheckBox
            Left = 217
            Top = 73
            Caption = 'QA'
            DataBinding.DataField = 'QA'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 13
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckStorage: TcxDBCheckBox
            Left = 217
            Top = 88
            Caption = 'Storage'
            DataBinding.DataField = 'Storage'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 14
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckVendor: TcxDBCheckBox
            Left = 217
            Top = 103
            Caption = 'Vendor'
            DataBinding.DataField = 'Vendor'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 15
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckMaintenance: TcxDBCheckBox
            Left = 28
            Top = 133
            Caption = 'Maintenance'
            DataBinding.DataField = 'FaceFrame'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 16
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckQAStation1: TcxDBCheckBox
            Left = 217
            Top = 118
            Caption = 'QA Station 1'
            DataBinding.DataField = 'QAStation1'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 17
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckQAStation2: TcxDBCheckBox
            Left = 217
            Top = 134
            Caption = 'QA Station 2'
            DataBinding.DataField = 'QAStation2'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 18
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckQAStation3: TcxDBCheckBox
            Left = 217
            Top = 151
            Caption = 'QA Station 3'
            DataBinding.DataField = 'QAStation3'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 19
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
        end
        object gbSDROutsideServices: TGroupBox
          Left = 4
          Top = 270
          Width = 423
          Height = 72
          Caption = 'Outside Services'
          TabOrder = 2
          object ckDelivery: TcxDBCheckBox
            Left = 28
            Top = 14
            Caption = 'Delivery'
            DataBinding.DataField = 'Delivery'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 0
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckInstall: TcxDBCheckBox
            Left = 28
            Top = 29
            Caption = 'Install'
            DataBinding.DataField = 'Install'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 1
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckCSOffice: TcxDBCheckBox
            Left = 217
            Top = 13
            Caption = 'CS Office'
            DataBinding.DataField = 'CSOffice'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 2
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckWorkOrder: TcxDBCheckBox
            Left = 217
            Top = 28
            Caption = 'Work Order'
            DataBinding.DataField = 'Workorder'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 3
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
          object ckVendorCS: TcxDBCheckBox
            Left = 28
            Top = 45
            Caption = 'Vendor'
            DataBinding.DataField = 'VendorCS'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.GlyphCount = 1
            Properties.NullStyle = nssUnchecked
            TabOrder = 4
            OnClick = ckCustomSalesClick
            OnEditing = SecResponsibleDeptsIsLocked
          end
        end
        object pnlSecDeptsComplete: TPanel
          Left = 4
          Top = 345
          Width = 423
          Height = 36
          TabOrder = 3
          object lblSRDCompleteBy: TcxLabel
            Left = 8
            Top = 10
            Caption = 'Completed By'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 0
            Transparent = True
          end
          object edSRDCompleteBy: TcxDBTextEdit
            Left = 80
            Top = 8
            TabStop = False
            DataBinding.DataField = 'SRDCompleteBy'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            TabOrder = 1
            OnEditing = NoEditsAtAll
            Width = 111
          end
          object lblSRDCompleteDate: TcxLabel
            Left = 217
            Top = 10
            Caption = 'Completed Date'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 2
            Transparent = True
          end
          object edSRDCompleteDate: TcxDBDateEdit
            Left = 301
            Top = 8
            DataBinding.DataField = 'SRDCompleteDate'
            DataBinding.DataSource = dmErrors.dsSecResponsibleDepts
            Properties.OnEditValueChanged = EditValueChanged
            TabOrder = 3
            OnEditing = SecResponsibleDeptsIsLocked
            OnExit = edErrorEntryCompleteDate1Exit
            Width = 116
          end
        end
        object pnlLegend: TPanel
          Left = 3
          Top = 385
          Width = 423
          Height = 73
          TabOrder = 4
          object ckLegendGreen: TcxCheckBox
            Left = 122
            Top = 47
            TabStop = False
            Caption = 'Identified by Sub-Department'
            Properties.Glyph.SourceDPI = 96
            Properties.Glyph.Data = {
              424D360400000000000036000000280000001000000010000000010020000000
              000000000000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF008000FF008000FF008000FF008000FF008000FF008000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF008000FF008000FF008000FF008000FF008000FF008000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF008000FF008000FF008000FF008000FF008000FF008000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF008000FF008000FF008000FF008000FF008000FF008000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF008000FF008000FF008000FF008000FF008000FF008000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF008000FF008000FF008000FF008000FF008000FF008000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Properties.GlyphCount = 1
            Properties.ReadOnly = True
            TabOrder = 0
          end
          object ckLegendYellow: TcxCheckBox
            Left = 122
            Top = 33
            TabStop = False
            Caption = 'Secondary Departments Responsible'
            Properties.Glyph.SourceDPI = 96
            Properties.Glyph.Data = {
              424D360400000000000036000000280000001000000010000000010020000000
              000000000000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Properties.GlyphCount = 1
            Properties.ReadOnly = True
            TabOrder = 1
          end
          object ckLegendRed: TcxCheckBox
            Left = 122
            Top = 19
            TabStop = False
            Caption = 'Sub-Department at Fault'
            ParentBackground = False
            ParentColor = False
            ParentFont = False
            Properties.Glyph.SourceDPI = 96
            Properties.Glyph.Data = {
              424D360400000000000036000000280000001000000010000000010020000000
              000000000000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
              00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Properties.GlyphCount = 1
            Properties.ReadOnly = True
            Style.BorderColor = clWindowFrame
            Style.Color = clBtnFace
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.TextColor = clWindowText
            Style.IsFontAssigned = True
            TabOrder = 2
          end
          object lblLegend: TcxLabel
            Left = 103
            Top = 7
            Caption = 'Legend:'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 3
            Transparent = True
          end
        end
      end
      object pnlReassign: TJvCaptionPanel
        Left = 0
        Top = 3
        Width = 567
        Height = 336
        Buttons = []
        Caption = 'Reassign Record'
        CaptionColor = 33023
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWhite
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 2
        object cxGrid2: TcxGrid
          Left = 1
          Top = 63
          Width = 559
          Height = 266
          Align = alClient
          TabOrder = 0
          object gvReassign: TcxGridDBTableView
            OnKeyDown = gvReassignKeyDown
            Navigator.Buttons.First.Visible = True
            Navigator.Buttons.PriorPage.Visible = True
            Navigator.Buttons.Prior.Visible = True
            Navigator.Buttons.Next.Visible = True
            Navigator.Buttons.NextPage.Visible = True
            Navigator.Buttons.Last.Visible = True
            Navigator.Buttons.Insert.Visible = True
            Navigator.Buttons.Append.Visible = False
            Navigator.Buttons.Delete.Visible = True
            Navigator.Buttons.Edit.Visible = True
            Navigator.Buttons.Post.Visible = True
            Navigator.Buttons.Cancel.Visible = True
            Navigator.Buttons.Refresh.Visible = True
            Navigator.Buttons.SaveBookmark.Visible = True
            Navigator.Buttons.GotoBookmark.Visible = True
            Navigator.Buttons.Filter.Visible = True
            OnCanFocusRecord = gvReassignCanFocusRecord
            OnEditing = gvReassignEditing
            OnEditKeyDown = gvReassignEditKeyDown
            DataController.DataSource = dmErrors.dsReassign
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
            Filtering.ColumnFilteredItemsList = True
            NewItemRow.Visible = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.IncSearch = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Appending = True
            OptionsData.Deleting = False
            OptionsData.Inserting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupFooters = gfAlwaysVisible
            OptionsView.HeaderAutoHeight = True
            OptionsView.Indicator = True
            OnColumnHeaderClick = gvReassignColumnHeaderClick
            object gvReassignID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxTextEditProperties'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvReassignErrorID: TcxGridDBColumn
              DataBinding.FieldName = 'ErrorID'
              PropertiesClassName = 'TcxTextEditProperties'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object gvReassignRequestedBy: TcxGridDBColumn
              Caption = 'Requested By'
              DataBinding.FieldName = 'RequestedBy'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object gvReassignRequestedDate: TcxGridDBColumn
              Caption = 'Requested Date'
              DataBinding.FieldName = 'RequestedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object gvReassignReassignFrom: TcxGridDBColumn
              Caption = 'Reassign From (Dept)'
              DataBinding.FieldName = 'ReassignFrom'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object gvReassignReassignTo: TcxGridDBColumn
              Caption = 'Reassign To (Dept)'
              DataBinding.FieldName = 'ReassignTo'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object gvReassignReason: TcxGridDBColumn
              Caption = 'Reason for Reassignment'
              DataBinding.FieldName = 'Reason'
              PropertiesClassName = 'TcxTextEditProperties'
              HeaderAlignmentHorz = taCenter
              Width = 200
            end
          end
          object cxGrid2Level1: TcxGridLevel
            GridView = gvReassign
          end
        end
        object ToolBar1: TToolBar
          Left = 1
          Top = 24
          Width = 559
          Height = 39
          ButtonHeight = 38
          ButtonWidth = 39
          Caption = 'ToolBar1'
          Images = dmErrors.imgLstButtonGlyphs
          TabOrder = 1
          object ToolButton3: TToolButton
            Left = 0
            Top = 0
            Width = 8
            Caption = 'ToolButton3'
            ImageIndex = 2
            Style = tbsSeparator
          end
          object btnPostReassign: TToolButton
            Left = 8
            Top = 0
            Caption = 'btnPostReassign'
            ImageIndex = 11
            OnClick = btnPostReassignClick
          end
          object btnCancelReassign: TToolButton
            Left = 47
            Top = 0
            Caption = 'btnCancelReassign'
            ImageIndex = 10
            OnClick = btnCancelReassignClick
          end
          object ToolButton4: TToolButton
            Left = 86
            Top = 0
            Width = 8
            Caption = 'ToolButton4'
            ImageIndex = 2
            Style = tbsSeparator
          end
          object btnUpdateMainDept: TToolButton
            Left = 94
            Top = 0
            Caption = 'btnUpdateMainDept'
            ImageIndex = 9
            Style = tbsCheck
            Visible = False
            OnClick = btnUpdateMainDeptClick
          end
          object ToolButton1: TToolButton
            Left = 133
            Top = 0
            Width = 8
            Caption = 'ToolButton1'
            ImageIndex = 3
            Style = tbsSeparator
          end
        end
      end
    end
    object pnlStage5CL: TJvCaptionPanel
      Left = 1
      Top = 173
      Width = 566
      Height = 248
      Align = alTop
      Buttons = []
      Caption = '(Stage 5) Documentation'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object cxGrid3: TcxGrid
        Left = 1
        Top = 24
        Width = 558
        Height = 217
        Align = alClient
        TabOrder = 0
        object gvPolicyChangeLog: TcxGridDBTableView
          OnKeyDown = gvPolicyChangeLogKeyDown
          Navigator.Buttons.First.Visible = True
          Navigator.Buttons.PriorPage.Visible = True
          Navigator.Buttons.Prior.Visible = True
          Navigator.Buttons.Next.Visible = True
          Navigator.Buttons.NextPage.Visible = True
          Navigator.Buttons.Last.Visible = True
          Navigator.Buttons.Insert.Visible = True
          Navigator.Buttons.Append.Visible = False
          Navigator.Buttons.Delete.Visible = True
          Navigator.Buttons.Edit.Visible = True
          Navigator.Buttons.Post.Visible = True
          Navigator.Buttons.Cancel.Visible = True
          Navigator.Buttons.Refresh.Visible = True
          Navigator.Buttons.SaveBookmark.Visible = True
          Navigator.Buttons.GotoBookmark.Visible = True
          Navigator.Buttons.Filter.Visible = True
          OnCanFocusRecord = gvPolicyChangeLogCanFocusRecord
          OnEditing = gvPolicyChangeLogEditing
          OnEditKeyDown = gvPolicyChangeLogEditKeyDown
          DataController.DataSource = dmErrors.dsPolicy
          DataController.KeyFieldNames = 'ID'
          Filtering.ColumnFilteredItemsList = True
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OptionsView.Indicator = True
          Styles.ContentEven = dmErrors.styOddRow
          OnColumnHeaderClick = gvPolicyChangeLogColumnHeaderClick
          object gvPolicyChangeLogPolicyID: TcxGridDBColumn
            Caption = 'Policy ID'
            DataBinding.FieldName = 'PolicyID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object gvPolicyChangeLogErrorID: TcxGridDBColumn
            Caption = 'Error ID'
            DataBinding.FieldName = 'ErrorID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 64
          end
          object gvPolicyChangeLogLoggedInDate: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'LoggedInDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object gvPolicyChangeLogLoggedInBy: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'LoggedInBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object gvPolicyChangeLogMain_Dept: TcxGridDBColumn
            Caption = 'Main Department'
            DataBinding.FieldName = 'Main_Dept'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'Description'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.OnValidate = gvPolicyChangeLogMain_DeptPropertiesValidate
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object gvPolicyChangeLogSub_Dept: TcxGridDBColumn
            Caption = 'Sub-Department'
            DataBinding.FieldName = 'Sub_Dept'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownAutoSize = True
            Properties.KeyFieldNames = 'Description'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.OnValidate = gvPolicyChangeLogSub_DeptPropertiesValidate
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object gvPolicyChangeLogContact: TcxGridDBColumn
            DataBinding.FieldName = 'Contact'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object gvPolicyChangeLogPolicy_Title: TcxGridDBColumn
            Caption = 'Policy Title'
            DataBinding.FieldName = 'Policy_Title'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object gvPolicyChangeLogPolicy_Desc: TcxGridDBColumn
            Caption = 'Policy Description'
            DataBinding.FieldName = 'Policy_Desc'
            PropertiesClassName = 'TcxMemoProperties'
            Properties.Alignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 211
          end
          object gvPolicyChangeLogPolicy_Link: TcxGridDBColumn
            Caption = 'Policy Link'
            DataBinding.FieldName = 'Policy_Link'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.SingleClick = True
            Properties.Prefix = ''
            OnGetDisplayText = gvPolicyChangeLogPolicy_LinkGetDisplayText
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object gvPolicyChangeLogPolicyImp_Date: TcxGridDBColumn
            Caption = 'Implement Date'
            DataBinding.FieldName = 'PolicyImp_Date'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object gvPolicyChangeLogPolicyImp_By: TcxGridDBColumn
            Caption = 'Implemented By'
            DataBinding.FieldName = 'PolicyImp_By'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object gvPolicyChangeLogPolicy_FollowUpDate: TcxGridDBColumn
            Caption = 'Follow-Up Date'
            DataBinding.FieldName = 'Policy_FollowUpDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
        end
        object cxGrid3Level1: TcxGridLevel
          GridView = gvPolicyChangeLog
        end
      end
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1195
    Height = 41
    Align = alTop
    TabOrder = 3
    object tbButtons: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmErrors.imgLstButtonGlyphs
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnPost: TToolButton
        Left = 0
        Top = 0
        Hint = 'Post All Record Changes'
        Caption = 'btnPost'
        Enabled = False
        ImageIndex = 11
        OnClick = btnPostClick
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Hint = 'Cancel ALL Record Changes'
        Caption = 'btnCancel'
        Enabled = False
        ImageIndex = 10
        OnClick = btnCancelClick
      end
      object Separator2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnUploadDocuments: TToolButton
        Left = 86
        Top = 0
        Hint = 'Assign related documents to this error.'
        Caption = 'btnUploadDocuments'
        ImageIndex = 14
        OnClick = btnUploadDocumentsClick
      end
      object btnPrint: TToolButton
        Left = 125
        Top = 0
        Hint = 'Print this ticket.'
        ImageIndex = 3
        OnClick = btnPrintClick
      end
      object btnGoldenKey: TToolButton
        Left = 164
        Top = 0
        Hint = 'Unlock Error Data Entry Form...'
        Caption = 'Golden Key'
        ImageIndex = 23
        Style = tbsCheck
        Visible = False
        OnClick = btnGoldenKeyClick
      end
      object btnDeleteRecord: TToolButton
        Left = 203
        Top = 0
        Hint = 'Delete this record.'
        Caption = 'btnDeleteRecord'
        ImageIndex = 25
        Visible = False
        OnClick = btnDeleteRecordClick
      end
      object btnCost: TToolButton
        Left = 242
        Top = 0
        Caption = 'btnCost'
        ImageIndex = 26
        OnClick = btnCostClick
      end
      object ToolButton5: TToolButton
        Left = 281
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 27
        Style = tbsSeparator
      end
      object btnSplit: TToolButton
        Left = 289
        Top = 0
        Hint = 'Split Error'
        Caption = 'Split'
        ImageIndex = 27
        OnClick = btnSplitClick
      end
      object ToolButton2: TToolButton
        Left = 328
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 28
        Style = tbsSeparator
      end
    end
    object btnInputForm: TButton
      Left = 665
      Top = 7
      Width = 130
      Height = 25
      Caption = 'Input Form'
      TabOrder = 1
      OnClick = btnInputFormClick
    end
    object btnWorkOrders: TButton
      Left = 1032
      Top = 7
      Width = 105
      Height = 25
      Caption = 'View WO'#39's (0)'
      TabOrder = 2
      OnClick = btnWorkOrdersClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 422
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 500
    Top = 10
  end
  inherited tmrCheckUpdate: TTimer
    Left = 534
    Top = 10
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 460
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Company Error Ticket'
    Version = 0
    Left = 226
    Top = 570
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.CenterOnPageH = True
      PrinterPage.CenterOnPageV = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 167
      PrinterPage.GrayShading = True
      PrinterPage.Header = 168
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 167
      PrinterPage.Margins.Right = 167
      PrinterPage.Margins.Top = 168
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Process Improvement Ticket'
      ReportDocument.CreationDate = 45610.608495891200000000
      ReportTitle.AdjustOnReportScale = True
      ReportTitle.Text = 'Process Improvement Ticket # 999'
      ShrinkToPageWidth = True
      OptionsTransparent.Containers = False
      OptionsTransparent.Controls = False
      OptionsTransparent.Root = False
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {7063745365637572655374617475734261720D0A}
      AggregatedReportLinks = {}
    end
  end
  object cmdVerifyErrorDocuments: TADOCommand
    CommandText = 
      'DECLARE @ERRORID INT = :ErrorID'#13#10'DECLARE @SOURCEPATH VARCHAR(150' +
      ') '#13#10'DECLARE @FINDFILE TABLE (FileNames VARCHAR(500), ThePath VAR' +
      'CHAR(500), Part VARCHAR(10)) '#13#10'DECLARE @FILECOUNT INT = 0'#13#10#13#10'SET' +
      ' @SOURCEPATH = (SELECT ErrorDocLink FROM CompanyErrors WHERE Err' +
      'orID = @ERRORID)'#13#10#13#10'INSERT INTO @FINDFILE '#13#10'EXEC xp_DirTree @SOU' +
      'RCEPATH, 1, 1'#13#10#13#10'UPDATE @FINDFILE SET ThePath = @SOURCEPATH'#13#10#13#10'S' +
      'ELECT @FILECOUNT = COUNT(FF.FileNames) '#13#10'FROM CompanyErrors CE'#13#10 +
      #9'LEFT OUTER JOIN @FINDFILE FF ON FF.ThePath = CE.ErrorDocLink'#13#10'W' +
      'HERE ErrorID = @ERRORID'#13#10'GROUP BY ErrorDocLink'#13#10#13#10'IF @FILECOUNT ' +
      '= 0'#13#10'BEGIN'#13#10#9'UPDATE CompanyErrors SET ErrorDocLink = NULL WHERE ' +
      'ErrorID = @ERRORID'#13#10'END'
    Connection = dmErrors.dbErrors
    Parameters = <
      item
        Name = 'ErrorID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 1000
    Top = 120
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmErrors.dbErrors
    ProcedureName = 'spSendSQLEmail;1'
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
    Left = 712
    Top = 296
  end
  object cmdSplitError: TADOCommand
    CommandText = 
      #13#10'DECLARE @ERRORID INT = :ErrorID'#13#10'DECLARE @USERID VARCHAR(50) =' +
      ':UserID'#13#10'DECLARE @NEWERRORID INT'#13#10#13#10'BEGIN TRANSACTION'#13#10#13#10'BEGIN T' +
      'RY'#13#10#9'UPDATE CompanyErrors SET ErrorCost = ErrorCost / 2 WHERE Er' +
      'rorID = @ERRORID'#13#10#13#10#9'INSERT INTO CompanyErrors '#13#10#9#9'(Jobnum,Part,' +
      'Wonum,LoginDate,LoginBy,MainDept,MainItem,SpecificItem,MainError' +
      ',SpecificError'#13#10#9#9',RoomNum,CabinetNum,ErrorCost,Quantity,UnitOfM' +
      'easure,ErrorDocLink,ErrorComments,ActionTaken'#13#10#9#9',RootCauseComme' +
      'nts,CauseOfError,RptdByDept,RptdBySubDept,DeptComments,ErrorEntr' +
      'yCompleteDate'#13#10#9#9',ErrorEntryCompletedBy,SubDept,SubDeptCompleteD' +
      'ate,SubDeptCompleteBy,IdentByEmployee'#13#10#9#9',IDByEmployeePosition,R' +
      'eviewCompleteDate,ReviewCompletedBy,VendorName,VendorCommonCause' +
      #13#10#9#9',SolutionsAcceptedDate,SolutionsAcceptedBy,IndividualSuggest' +
      'ion,TeamSuggestion,AwarenessNotes'#13#10#9#9',ErrorCompleteDate,Individu' +
      'alInformDate,TeamInformDate,AwarenessCompleteby,AwarnessComplete' +
      'Date'#13#10#9#9',ErrorCompletedBy,ErrorCompleted,DateErrorOccurred,TheSt' +
      'oryComments,PolicyChangeID'#13#10#9#9',pcJobDataID,EmployeeID,EmployeePo' +
      'sitionID,ShopIncomplete,ShippedIncomplete,woRegion'#13#10#9#9',LastChang' +
      'eDate,LastChangeBy,DeleteDate,DeletedBy,DeleteComments,CloseDate' +
      ',CloseBy'#13#10#9#9',CloseComments,Department,TaskName,Reassigned,PunchL' +
      'ist,ErrorStage,TeamReview'#13#10#9#9',DeletedComments,PlanRoomID,RoomNam' +
      'e)'#13#10#9'SELECT '#13#10#9#9'Jobnum,Part,Wonum ,GETDATE() AS LoginDate,@USERI' +
      'D AS LoginBy,MainDept,MainItem,SpecificItem,MainError,SpecificEr' +
      'ror'#13#10#9#9',RoomNum, CabinetNum, ErrorCost, Quantity, UnitOfMeasure,' +
      ' ErrorDocLink, ErrorComments, ActionTaken'#13#10#9#9',RootCauseComments,' +
      'CauseOfError, RptdByDept, RptdBySubDept, DeptComments, ErrorEntr' +
      'yCompleteDate'#13#10#9#9',ErrorEntryCompletedBy,SubDept,SubDeptCompleteD' +
      'ate, SubDeptCompleteBy, IdentByEmployee'#13#10#9#9',IDByEmployeePosition' +
      ', ReviewCompleteDate, ReviewCompletedBy,VendorName, VendorCommon' +
      'Cause'#13#10#9#9',SolutionsAcceptedDate, SolutionsAcceptedBy, Individual' +
      'Suggestion, TeamSuggestion ,AwarenessNotes'#13#10#9#9',ErrorCompleteDate' +
      ', IndividualInformDate, TeamInformDate, AwarenessCompleteby, Awa' +
      'rnessCompleteDate'#13#10#9#9',ErrorCompletedBy, ErrorCompleted, DateErro' +
      'rOccurred, TheStoryComments, PolicyChangeID'#13#10#9#9',pcJobDataID, Emp' +
      'loyeeID, EmployeePositionID,ShopIncomplete, ShippedIncomplete, w' +
      'oRegion'#13#10#9#9',LastChangeDate, LastChangeBy, DeleteDate, DeletedBy,' +
      ' DeleteComments, CloseDate, CloseBy'#13#10#9#9',CloseComments, Departmen' +
      't, TaskName, Reassigned, PunchList, ErrorStage, TeamReview'#13#10#9#9',D' +
      'eletedComments, PlanRoomID ,RoomName'#13#10#9'FROM CompanyErrors '#13#10#9'WHE' +
      'RE ErrorID = @ERRORID'#13#10#13#10#9'SET @NEWERRORID = @@IDENTITY'#13#10#13#10#9'INSER' +
      'T INTO CompanyErrorsReassign'#13#10#9'SELECT @NEWERRORID, RequestedBy, ' +
      'RequestedDate, ReassignFrom, ReassignTo, Reason'#13#10#9'FROM CompanyEr' +
      'rorsReassign '#13#10#9'WHERE ErrorID = @ERRORID'#13#10#13#10#9'UPDATE ErrorCosting' +
      #13#10#9#9'SET '#13#10#9#9' SlsAdmin = SlsAdmin / 2'#13#10#9#9',SlsMaterials = SlsMater' +
      'ials / 2'#13#10#9#9',SlsSubTot = SlsSubTot / 2'#13#10#9#9',MfgAdmin = MfgAdmin /' +
      ' 2'#13#10#9#9',MfgMaterials = MfgMaterials / 2'#13#10#9#9',MfgLabor = MfgLabor /' +
      ' 2'#13#10#9#9',MfgFinish = MfgFinish / 2'#13#10#9#9',MfgSubTot = MfgSubTot / 2'#13#10 +
      #9#9',OSAdmin = OSAdmin / 2'#13#10#9#9',OSMaterials = OSMaterials / 2'#13#10#9#9',O' +
      'SLabor = OSLabor/ 2'#13#10#9#9',OSFinish = OSFinish / 2'#13#10#9#9',OSDelivery =' +
      ' OSDelivery / 2'#13#10#9#9',OSInstall = OSInstall / 2'#13#10#9#9',OSSubTot = OSS' +
      'ubTot / 2'#13#10#9#9',ErrorTotal = ErrorTotal / 2'#13#10#9'WHERE ErrorID = @ERR' +
      'ORID'#13#10#13#10#9'INSERT INTO ErrorCosting'#13#10#9'SELECT '#13#10#9#9' @NEWERRORID'#13#10#9#9',' +
      'Jobnum'#13#10#9#9',Part'#13#10#9#9',SlsAdmin'#13#10#9#9',SlsMaterials'#13#10#9#9',SlsSubTot'#13#10#9#9',' +
      'MfgAdmin'#13#10#9#9',MfgMaterials'#13#10#9#9',MfgLabor'#13#10#9#9',MfgFinish'#13#10#9#9',MfgSubT' +
      'ot'#13#10#9#9',OSAdmin'#13#10#9#9',OSMaterials'#13#10#9#9',OSLabor'#13#10#9#9',OSFinish'#13#10#9#9',OSDe' +
      'livery'#13#10#9#9',OSInstall'#13#10#9#9',OSSubTot'#13#10#9#9',ErrorTotal'#13#10#9#9',LastUpDate'#13 +
      #10#9#9',LastUpDateBy'#13#10#9'FROM ErrorCosting'#13#10#9'WHERE ErrorID = @ERRORID'#13 +
      #10#13#10#9'INSERT INTO ErrorReviews '#13#10#9'SELECT @NEWERRORID, ReviewDate, ' +
      'ReviewedBy, Comments, LastChangeDate, LastChangeBy'#13#10#9'FROM ErrorR' +
      'eviews '#13#10#9'WHERE ErrorID = @ERRORID'#13#10#13#10#9'INSERT INTO ErrorSuggeste' +
      'dSolutions '#13#10#9'SELECT @NEWERRORID, CauseID, SolutionComments, Dat' +
      'eSuggested, SuggestedBy, LastChangeBy, LastChangeDate'#13#10#9'FROM Err' +
      'orSuggestedSolutions '#13#10#9'WHERE ErrorID = @ERRORID'#13#10#13#10'END TRY'#13#10'BEG' +
      'IN CATCH'#13#10'    SELECT '#13#10'        ERROR_NUMBER() AS ErrorNumber'#13#10'  ' +
      '      ,ERROR_SEVERITY() AS ErrorSeverity'#13#10'        ,ERROR_STATE()' +
      ' AS ErrorState'#13#10'        ,ERROR_PROCEDURE() AS ErrorProcedure'#13#10'  ' +
      '      ,ERROR_LINE() AS ErrorLine'#13#10'        ,ERROR_MESSAGE() AS Er' +
      'rorMessage;'#13#10#13#10'    IF @@TRANCOUNT > 0'#13#10'        ROLLBACK TRANSACT' +
      'ION;'#13#10'END CATCH;'#13#10#13#10'IF @@TRANCOUNT > 0 '#13#10'    COMMIT TRANSACTION;' +
      #13#10
    Connection = dmErrors.dbErrors
    Parameters = <
      item
        Name = 'ErrorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 193
    Top = 348
  end
  object qryJobWOCount: TADODataSet
    Connection = dmErrors.dbErrors
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS WOCount'#13#10'FROM WorkOrder'#13#10'WHERE woJobID = :Job' +
      'ID '#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Value = Null
      end>
    Left = 56
    Top = 571
  end
  object qryErrorDepartments: TADODataSet
    Connection = dmErrors.dbErrors
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ErrorDepartments'
    Parameters = <>
    Left = 449
    Top = 566
  end
  object dsErrorDepartments: TDataSource
    DataSet = qryErrorDepartments
    Left = 481
    Top = 566
  end
  object qryPlanRooms: TADODataSet
    Connection = dmErrors.dbErrors
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT PR.ID'#13#10#9',PR.RoomNumber'#13#10#9',PRR.Description AS RoomName'#13#10#9',' +
      'CE.ErrorID'#13#10'FROM CompanyErrors CE'#13#10#9'LEFT OUTER JOIN PCProduction' +
      'Data PD On PD.JobID = CE.pcJobDataID'#13#10#9'LEFT OUTER JOIN PCOProjec' +
      'tStakeHolders SH ON SH.PCOID = PD.PCOID'#13#10#9'LEFT OUTER JOIN PlanRo' +
      'oms PR ON PR.PlanID = PD.PlanID AND PR.ContractAddendumID = SH.C' +
      'ontractAddendumID AND PR.RoomNumber = CE.RoomNum'#13#10#9'LEFT OUTER JO' +
      'IN CompanyOptions.dbo.ProjectRooms PRR ON PRR.ID = PR.ProjectRoo' +
      'mID'#13#10'WHERE CE.ErrorID = :ErrorID'
    Parameters = <
      item
        Name = 'ErrorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 369
    Top = 651
  end
  object dsPlanRooms: TDataSource
    DataSet = qryPlanRooms
    Left = 401
    Top = 651
  end
  object spUpdateErrorDocLink: TADOStoredProc
    Connection = dmErrors.dbErrors
    ProcedureName = 'spUpdateErrorDocLink;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@ERRORID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@SOURCEPATH'
        Attributes = [paNullable]
        DataType = ftString
        Size = 150
        Value = Null
      end>
    Prepared = True
    Left = 442
    Top = 150
  end
  object qryNotifyEmails: TADODataSet
    Connection = dmErrors.dbErrors
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SALESREP VARCHAR(10) = :SalesRep'#13#10'DECLARE @ERRORBY VARC' +
      'HAR(10) = :ErrorBy'#13#10#13#10'DECLARE @SALESREPEMAIL VARCHAR(150)'#13#10'DECLA' +
      'RE @ERRORBYEMAIL VARCHAR(150)'#13#10#13#10#13#10'SELECT @SALESREPEMAIL = U.ema' +
      'il '#13#10'FROM mpcs.dbo.SalesReps SR'#13#10#9'INNER JOIN gasBinder.dbo.Users' +
      ' U ON U.UserID = SR.UserID'#13#10'WHERE SR.SalesRep = @SALESREP'#13#10#13#10'SEL' +
      'ECT @ERRORBYEMAIL = U.email '#13#10'FROM gasBinder.dbo.Users U'#13#10'WHERE ' +
      'U.USerID = @ERRORBY'#13#10#13#10'SELECT @SALESREPEMAIL AS SalesRepEmail --' +
      ', @ERRORBYEMAIL AS ErrorByEmail'
    Parameters = <
      item
        Name = 'SalesRep'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'ErrorBy'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 57
    Top = 395
  end
end
