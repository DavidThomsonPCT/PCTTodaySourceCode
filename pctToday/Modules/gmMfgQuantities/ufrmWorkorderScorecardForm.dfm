inherited frmWorkorderScorecardForm: TfrmWorkorderScorecardForm
  Left = 2162
  Top = 198
  Caption = 'Shop Workorder Form'
  ClientHeight = 686
  ClientWidth = 1302
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1320
  ExplicitHeight = 727
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 667
    Width = 1302
    ExplicitTop = 667
    ExplicitWidth = 1302
  end
  inherited ToolBar1: TToolBar
    Width = 1302
    ExplicitWidth = 1302
    inherited btnPost: TToolButton
      OnClick = btnPostClick
    end
    inherited btnCancel: TToolButton
      OnClick = btnCancelClick
    end
    object PCTPrint1: TPCTPrint
      Left = 94
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 133
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 172
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton2: TToolButton
      Left = 211
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 6
      Style = tbsSeparator
    end
    object lblWO: TcxLabel
      Left = 219
      Top = 5
      Caption = 'WO#'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
    end
  end
  object pnlInstall: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 1302
    Height = 256
    Align = alTop
    Buttons = []
    Caption = 'Workorder'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    OutlookLook = True
    ParentFont = False
    Resizable = False
    TabOrder = 2
    object lblLoggedInBy: TLabel
      Left = 1072
      Top = 222
      Width = 76
      Height = 13
      Caption = 'Logged In By'
    end
    object lblLoggedInDate: TLabel
      Left = 808
      Top = 222
      Width = 88
      Height = 13
      Caption = 'Logged In Date'
    end
    object edWoCompleted: TcxDBDateEdit
      Left = 505
      Top = 137
      DataBinding.DataField = 'Completed'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      Properties.OnValidate = edWoCompletedPropertiesValidate
      StyleDisabled.TextColor = clBtnText
      TabOrder = 0
      Width = 89
    end
    object lblNumMissing: TcxLabel
      Left = 785
      Top = 58
      Caption = '# of Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 1
      Transparent = True
    end
    object edMfgMissingItems: TcxDBTextEdit
      Left = 901
      Top = 57
      DataBinding.DataField = 'Missing_Items'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 2
      Width = 46
    end
    object lblMissingDescription: TcxLabel
      Left = 784
      Top = 84
      Caption = 'Missing Comments'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object memMfgMissingComments: TcxDBMemo
      Left = 901
      Top = 84
      DataBinding.DataField = 'Missing_Comments'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Enabled = False
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 4
      Height = 55
      Width = 343
    end
    object edLoggedInByWO: TcxDBTextEdit
      Left = 1154
      Top = 219
      TabStop = False
      DataBinding.DataField = 'WO_LoggedInBy'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 5
      Width = 90
    end
    object edLoggedInDateWO: TcxDBDateEdit
      Left = 901
      Top = 219
      TabStop = False
      DataBinding.DataField = 'WO_LoggedInDate'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 6
      Width = 105
    end
    object edDelCommit: TcxDBDateEdit
      Left = 184
      Top = 84
      DataBinding.DataField = 'WO_Commit_Delivery'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 7
      Width = 89
    end
    object lblReasonForMissing: TcxLabel
      Left = 798
      Top = 145
      Caption = 'Missing Reasons'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 8
      Transparent = True
    end
    object memMfgMissingReasons: TcxDBMemo
      Left = 901
      Top = 145
      DataBinding.DataField = 'Missing_Reasons'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 9
      Height = 41
      Width = 342
    end
    object edwoEngineered: TcxDBDateEdit
      Left = 505
      Top = 56
      DataBinding.DataField = 'Engineered'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 10
      Width = 89
    end
    object edwoManufactured: TcxDBDateEdit
      Left = 505
      Top = 83
      DataBinding.DataField = 'Manufactured'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 11
      Width = 89
    end
    object edWOFinished: TcxDBDateEdit
      Left = 505
      Top = 110
      DataBinding.DataField = 'Finished'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 12
      Width = 89
    end
    object edWoReceivedMFG: TcxDBDateEdit
      Left = 505
      Top = 29
      DataBinding.DataField = 'Received'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 13
      Width = 89
    end
    object lblReceived: TcxLabel
      Left = 443
      Top = 30
      Caption = 'Received'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 14
      Transparent = True
    end
    object lblEngineered: TcxLabel
      Left = 431
      Top = 57
      Caption = 'Engineered'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 15
      Transparent = True
    end
    object lblManufactured: TcxLabel
      Left = 418
      Top = 84
      Caption = 'Manufactured'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 16
      Transparent = True
    end
    object lblFinished: TcxLabel
      Left = 449
      Top = 111
      Caption = 'Finished'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 17
      Transparent = True
    end
    object lblComDelivery: TcxLabel
      Left = 61
      Top = 85
      Caption = 'Target WO Delivery'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 18
      Transparent = True
    end
    object lblCompleted: TcxLabel
      Left = 433
      Top = 138
      Caption = 'Completed'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 19
      Transparent = True
    end
    object lblComInstall: TcxLabel
      Left = 74
      Top = 112
      Caption = 'Target WO Install'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 20
      Transparent = True
    end
    object edInstCommit: TcxDBDateEdit
      Left = 184
      Top = 111
      DataBinding.DataField = 'WO_Commit_Install'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 21
      Width = 89
    end
    object lblDelivered: TcxLabel
      Left = 440
      Top = 165
      Caption = 'Delivered'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 22
      Transparent = True
    end
    object edWODelivered: TcxDBDateEdit
      Left = 505
      Top = 164
      DataBinding.DataField = 'WO_Delivery_Complete'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 23
      Width = 89
    end
    object lblInstalled: TcxLabel
      Left = 446
      Top = 192
      Caption = 'Installed'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 24
      Transparent = True
    end
    object edWoInstalled: TcxDBDateEdit
      Left = 505
      Top = 191
      DataBinding.DataField = 'WO_Install_Complete'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 25
      Width = 89
    end
    object edTargetShop: TcxDBDateEdit
      Left = 184
      Top = 54
      DataBinding.DataField = 'Target_Shop_Complete'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      Properties.OnValidate = edTargetShopPropertiesValidate
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 26
      Width = 89
    end
    object cxLabel1: TcxLabel
      Left = 45
      Top = 58
      Caption = 'Target Shop Complete'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 27
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Left = 28
      Top = 31
      Caption = 'Committed Delivery Date'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 28
      Transparent = True
    end
    object edCommittedDelivery: TcxDBDateEdit
      Left = 184
      Top = 30
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dmMfgQuantities.dsInstallSC
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 29
      Width = 89
    end
    object cxLabel17: TcxLabel
      Left = 20
      Top = 165
      Caption = 'Workorder Comments'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Properties.WordWrap = True
      TabOrder = 30
      Transparent = True
      Width = 68
      AnchorX = 88
      AnchorY = 180
    end
    object memComments: TcxDBMemo
      Left = 130
      Top = 165
      DataBinding.DataField = 'WO_Comments'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 31
      Height = 75
      Width = 143
    end
    object cxLabel3: TcxLabel
      Left = 798
      Top = 31
      Caption = 'Workorder Type'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 32
      Transparent = True
    end
    object cbType: TcxDBComboBox
      Left = 901
      Top = 30
      DataBinding.DataField = 'Type'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Items.Strings = (
        'Shop'
        'Delivery'
        'Install'
        'Punchlist')
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      TabOrder = 33
      Width = 100
    end
    object edCSComplete: TcxDBComboBox
      Left = 183
      Top = 138
      DataBinding.DataField = 'Missed_MfgComplete'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edCSCompletePropertiesCloseUp
      StyleDisabled.TextColor = clBtnText
      TabOrder = 34
      Width = 90
    end
    object lblPerComplete: TcxLabel
      Left = 81
      Top = 139
      Caption = '100% Complete'
      ParentColor = False
      Style.Color = clBtnFace
      Style.Shadow = False
      Style.TransparentBorder = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      TabOrder = 35
      Transparent = True
      AnchorX = 177
      AnchorY = 148
    end
    object cxLabel4: TcxLabel
      Left = 823
      Top = 192
      Caption = 'Department'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 36
      Transparent = True
    end
    object cbDepartment: TcxDBComboBox
      Left = 901
      Top = 192
      DataBinding.DataField = 'Missed_SubDept'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Enabled = False
      Properties.Items.Strings = (
        'Engineering'
        'Doors'
        'Milling'
        'Face Frame'
        'Line Sanding'
        'Nailing'
        'Custom'
        'Finishing'
        'Molding'
        'Final Assembly')
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 37
      Width = 105
    end
    object cxLabel5: TcxLabel
      Left = 1029
      Top = 192
      Caption = 'Process'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 38
      Transparent = True
    end
    object cbProcess: TcxDBComboBox
      Left = 1083
      Top = 192
      DataBinding.DataField = 'Missed_Process'
      DataBinding.DataSource = dmMfgQuantities.dsWoSc
      Enabled = False
      Properties.Items.Strings = (
        'Vendor'
        'Produce Order'
        'Send Order'
        'Confirm Order'
        'Door Receiving'
        'Door Boring'
        'Custom Modification'
        'Sanding'
        'Towline'
        'Door Glazing'
        'Finish QA'
        'Install Doors'
        'Drill Knobs'
        'Final Inspection')
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 39
      Width = 160
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 295
    Width = 1302
    Height = 372
    Align = alClient
    Buttons = []
    Caption = 'Parts Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdParts: TcxGrid
      Left = 1
      Top = 24
      Width = 1294
      Height = 341
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvParts: TcxGridDBTableView
        OnKeyPress = tvPartsKeyPress
        OnCanFocusRecord = tvPartsCanFocusRecord
        OnCellClick = tvPartsCellClick
        OnEditKeyDown = tvPartsEditKeyDown
        DataController.DataSource = dmMfgQuantities.dsPartsEdit2
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPartsParts
          end>
        NewItemRow.InfoText = 'Click here to add new Parts or Instructions'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OnColumnHeaderClick = tvPartsColumnHeaderClick
        object tvPartsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPartswonum: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPartsQuantity: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Quantity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvPartsCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Category'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Part'
          Properties.ListColumns = <
            item
              FieldName = 'Part'
            end>
          Properties.ListSource = dmMfgQuantities.dsCategory
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvPartsParts: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPartsInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object tvPartsWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Wood'
          Properties.ListColumns = <
            item
              FieldName = 'Wood'
            end>
          Properties.ListSource = dmMfgQuantities.dsWoodSearch
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvPartsFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'FinishType'
          Properties.ListColumns = <
            item
              FieldName = 'FinishType'
            end>
          Properties.ListSource = dmMfgQuantities.dsFinishTypeSearch
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvPartsFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Finish_Color'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Color'
            end>
          Properties.ListSource = dmMfgQuantities.dsFinishColorSearch
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPartsType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Customer Service'
            'Delivery Punch List'
            'Install Punch List')
          Visible = False
          HeaderAlignmentHorz = taCenter
          MinWidth = 105
          Options.HorzSizing = False
          Width = 105
        end
        object tvPartsCommitDate: TcxGridDBColumn
          Caption = 'Mfg Committed Date'
          DataBinding.FieldName = 'mfg_commitdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPartsMfgNotes: TcxGridDBColumn
          Caption = 'Mfg Notes'
          DataBinding.FieldName = 'MfgNotes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvPartsFinishNotes: TcxGridDBColumn
          Caption = 'Finish Notes'
          DataBinding.FieldName = 'FinishNotes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvPartsMfgDate: TcxGridDBColumn
          Caption = 'Mfg Complete'
          DataBinding.FieldName = 'MfgDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPartsFinishDate: TcxGridDBColumn
          Caption = 'Finish Complete'
          DataBinding.FieldName = 'FinishDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPartsQADate: TcxGridDBColumn
          Caption = 'QA Complete'
          DataBinding.FieldName = 'QADate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPartsLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPartsLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPartsPartsComment: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'PartsComment'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPartsCompletedDate: TcxGridDBColumn
          Caption = 'Completed Date'
          DataBinding.FieldName = 'CompletedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 83
        end
        object tvPartsCompletedQty: TcxGridDBColumn
          Caption = 'Completed Qty'
          DataBinding.FieldName = 'CompletedQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          HeaderAlignmentHorz = taCenter
          Width = 84
        end
        object tvPartsLocationCode: TcxGridDBColumn
          Caption = 'Bin #'
          DataBinding.FieldName = 'LocationCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvParts: TcxGridLevel
        GridView = tvParts
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 806
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 838
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 774
    Top = 4
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 872
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45355.289259849540000000
      ShrinkToPageWidth = True
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {
        546F6F6C426172310D0A62746E506F73740D0A62746E43616E63656C0D0A546F
        6F6C427574746F6E310D0A546F6F6C427574746F6E340D0A}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
