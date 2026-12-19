object frmMfgWorkOrderForm: TfrmMfgWorkOrderForm
  Left = 2097
  Top = 12
  Caption = 'Workorder'
  ClientHeight = 812
  ClientWidth = 1580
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
  object nlPartsInfo: TJvCaptionPanel
    Left = 0
    Top = 365
    Width = 1580
    Height = 447
    Align = alClient
    Buttons = []
    Caption = 'Parts Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdParts: TcxGrid
      Left = 1
      Top = 24
      Width = 1572
      Height = 416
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
        OnEditing = tvPartsEditing
        DataController.DataSource = dsParts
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
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object tvPartsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPartsglKeyField: TcxGridDBColumn
          Caption = 'Key Field'
          DataBinding.FieldName = 'glKeyField'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPartsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvPartsjobnum: TcxGridDBColumn
          Caption = 'Job Num'
          DataBinding.FieldName = 'jobnum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvPartspart: TcxGridDBColumn
          DataBinding.FieldName = 'part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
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
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 200
          Properties.KeyFieldNames = 'Part'
          Properties.ListColumns = <
            item
              FieldName = 'Part'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCategory
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvPartsParts: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 190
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
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 200
          Properties.KeyFieldNames = 'Wood'
          Properties.ListColumns = <
            item
              FieldName = 'Wood'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWoodType
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvPartsFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 200
          Properties.KeyFieldNames = 'FinishType'
          Properties.ListColumns = <
            item
              FieldName = 'FinishType'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFinishType
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvPartsFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownSizeable = True
          Properties.DropDownWidth = 200
          Properties.KeyFieldNames = 'Finish_Color'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Color'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFinishColor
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
          Width = 100
        end
        object tvPartsFinishNotes: TcxGridDBColumn
          Caption = 'Finish Notes'
          DataBinding.FieldName = 'FinishNotes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 190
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
        object tvPartsMfgDate: TcxGridDBColumn
          Caption = 'Mfg Complete'
          DataBinding.FieldName = 'MfgDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.OnValidate = tvPartsMfgDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPartsFinishDate: TcxGridDBColumn
          Caption = 'Finish Complete'
          DataBinding.FieldName = 'FinishDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnValidate = tvPartsFinishDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPartsQADate: TcxGridDBColumn
          Caption = 'QA Complete'
          DataBinding.FieldName = 'QADate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.OnValidate = tvPartsQADatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPartsPartsComment: TcxGridDBColumn
          Caption = 'Parts Comment'
          DataBinding.FieldName = 'PartsComment'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPartswoComments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'woComments'
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPartsCompletedDate: TcxGridDBColumn
          Caption = 'Completed Date'
          DataBinding.FieldName = 'CompletedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.AssignedValues.DisplayFormat = True
          Properties.OnValidate = tvPartsCompletedDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 81
        end
        object tvPartsCompletedQty: TcxGridDBColumn
          Caption = 'Completed Qty'
          DataBinding.FieldName = 'CompletedQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;(,0)'
          HeaderAlignmentHorz = taCenter
          Width = 76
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
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1580
    Height = 41
    Align = alTop
    TabOrder = 1
    object lbWONum: TLabel
      Left = 312
      Top = 9
      Width = 58
      Height = 23
      Caption = 'WO#:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 228
      Height = 39
      Align = alLeft
      ButtonHeight = 40
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = imgList
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Width = 9
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 9
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 48
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton1: TToolButton
        Left = 87
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 95
        Top = 0
        Caption = 'Admin'
        Enabled = False
        ImageIndex = 29
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton4: TToolButton
        Left = 134
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 142
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPrintClick
      end
      object ToolButton3: TToolButton
        Left = 181
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnWoScore: TToolButton
        Left = 189
        Top = 0
        Caption = 'btnWoScore'
        ImageIndex = 0
      end
    end
    object btnPrintBarCodes: TcxButton
      Left = 832
      Top = 9
      Width = 100
      Height = 25
      Caption = 'Print Barcodes'
      TabOrder = 1
      OnClick = btnPrintBarCodesClick
    end
  end
  object pnlJobInformation: TPanel
    Left = 0
    Top = 41
    Width = 1580
    Height = 104
    Align = alTop
    TabOrder = 2
    object Label2: TLabel
      Left = 1
      Top = 1
      Width = 1578
      Height = 22
      Align = alTop
      AutoSize = False
      Caption = '  Job Information'
      Color = clActiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 8
      ExplicitWidth = 1580
    end
    object Label5: TLabel
      Left = 511
      Top = 57
      Width = 83
      Height = 13
      Caption = 'Committed Install'
    end
    object Label6: TLabel
      Left = 509
      Top = 81
      Width = 88
      Height = 13
      Caption = 'Construction Type'
    end
    object Label7: TLabel
      Left = 1149
      Top = 56
      Width = 108
      Height = 13
      Caption = 'Punchlist Del Complete'
    end
    object Label8: TLabel
      Left = 1133
      Top = 80
      Width = 122
      Height = 13
      Caption = 'Punchlist Install Complete'
    end
    object lblJobnum: TcxLabel
      Left = 54
      Top = 28
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 96
      Top = 27
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clBtnText
      TabOrder = 1
      Width = 54
    end
    object lblPart: TcxLabel
      Left = 154
      Top = 28
      Caption = 'Part'
      TabOrder = 2
    end
    object edPart: TcxDBTextEdit
      Left = 185
      Top = 27
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clBtnText
      TabOrder = 3
      Width = 36
    end
    object lblSalesRep: TcxLabel
      Left = 227
      Top = 22
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taCenter
      Properties.WordWrap = True
      TabOrder = 4
      Transparent = True
      Width = 32
      AnchorX = 243
    end
    object edSalesRep: TcxDBTextEdit
      Left = 266
      Top = 27
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clBtnText
      TabOrder = 5
      Width = 30
    end
    object lblContractor: TcxLabel
      Left = 25
      Top = 52
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 6
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 96
      Top = 51
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 7
      Width = 200
    end
    object lblJobName: TcxLabel
      Left = 30
      Top = 76
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 8
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 96
      Top = 75
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 9
      Width = 200
    end
    object lblJobLocation: TcxLabel
      Left = 535
      Top = 31
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 10
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 619
      Top = 30
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 11
      Width = 239
    end
    object edConstructionType: TcxDBTextEdit
      Left = 619
      Top = 78
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clBtnText
      TabOrder = 13
      Width = 239
    end
    object lblLFSizeFinal: TcxLabel
      Left = 732
      Top = 55
      Caption = 'LF Size Final'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 14
      Transparent = True
    end
    object edLFSizeFinal: TcxDBTextEdit
      Left = 812
      Top = 54
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 15
      Width = 46
    end
    object cbHighlight: TcxDBCheckBox
      Left = 1143
      Top = 29
      Caption = 'New Punchlist Check'
      DataBinding.DataField = 'Highlight_PL'
      DataBinding.DataSource = dsJobInfo
      ParentBackground = False
      ParentColor = False
      Properties.NullStyle = nssUnchecked
      Style.BorderStyle = ebsSingle
      Style.Color = clBtnFace
      Style.TransparentBorder = False
      StyleDisabled.Color = clCaptionText
      TabOrder = 16
    end
    object edPunchDelComp: TcxDBDateEdit
      Left = 1287
      Top = 53
      DataBinding.DataField = 'Punch_Del_CompleteDate'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clBtnText
      TabOrder = 17
      Width = 85
    end
    object edPunchInstComp: TcxDBDateEdit
      Left = 1287
      Top = 75
      DataBinding.DataField = 'Punch_Inst_CompleteDate'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clBtnText
      TabOrder = 18
      Width = 85
    end
    object stCommittedInstall: TStaticText
      Left = 619
      Top = 53
      Width = 79
      Height = 20
      Alignment = taCenter
      AutoSize = False
      BevelKind = bkTile
      Caption = 'stCommittedInstall'
      TabOrder = 19
    end
    object edCommittedInstall: TcxDBDateEdit
      Left = 619
      Top = 53
      DataBinding.DataField = 'Committed_CabInstall'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clBtnText
      TabOrder = 12
      Width = 85
    end
  end
  object pnlWorkorderInformation: TPanel
    Left = 0
    Top = 145
    Width = 1580
    Height = 220
    Align = alTop
    TabOrder = 3
    object Label1: TLabel
      Left = 1
      Top = 1
      Width = 1578
      Height = 22
      Align = alTop
      AutoSize = False
      Caption = '  Workorder Information'
      Color = clActiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 1580
    end
    object lbStatus: TLabel
      Left = 1231
      Top = 33
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'Status'
    end
    object lblLoggedInDate: TLabel
      Left = 945
      Top = 196
      Width = 74
      Height = 13
      Caption = 'Logged In Date'
    end
    object lblLoggedInBy: TLabel
      Left = 1163
      Top = 189
      Width = 38
      Height = 26
      Alignment = taRightJustify
      Caption = 'Logged In By'
      WordWrap = True
    end
    object cxLabel5: TcxLabel
      Left = 72
      Top = 31
      Caption = 'Committed Delivery Date'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
      Transparent = True
    end
    object edCommittedDelivery: TcxDBDateEdit
      Left = 201
      Top = 30
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 1
      Width = 95
    end
    object cxLabel4: TcxLabel
      Left = 84
      Top = 71
      Caption = 'Target Shop Complete'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 2
      Transparent = True
    end
    object edTargetShop: TcxDBDateEdit
      Left = 201
      Top = 70
      DataBinding.DataField = 'woTargetedShopComplete'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 3
      Width = 95
    end
    object lblComDelivery: TcxLabel
      Left = 96
      Top = 112
      Caption = 'Target WO Delivery'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 4
      Transparent = True
    end
    object edDelCommit: TcxDBDateEdit
      Left = 201
      Top = 111
      DataBinding.DataField = 'woCommitDelivery'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 5
      Width = 95
    end
    object lblComInstall: TcxLabel
      Left = 106
      Top = 153
      Caption = 'Target WO Install'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 6
      Transparent = True
    end
    object edInstCommit: TcxDBDateEdit
      Left = 201
      Top = 151
      DataBinding.DataField = 'woCommitInstall'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 7
      Width = 95
    end
    object lblPerComplete: TcxLabel
      Left = 114
      Top = 194
      Caption = '100% Complete'
      ParentColor = False
      Style.Color = clBtnFace
      Style.Shadow = False
      Style.TransparentBorder = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      TabOrder = 8
      Transparent = True
      AnchorX = 195
      AnchorY = 203
    end
    object cbMfgComplete: TcxDBComboBox
      Left = 201
      Top = 192
      DataBinding.DataField = 'mfg_complete'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edCSCompletePropertiesCloseUp
      StyleDisabled.TextColor = clBtnText
      TabOrder = 9
      OnExit = edCSCompletePropertiesCloseUp
      Width = 95
    end
    object lblReceived: TcxLabel
      Left = 565
      Top = 31
      Caption = 'Received'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 10
      Transparent = True
    end
    object edWoReceived: TcxDBDateEdit
      Left = 619
      Top = 30
      DataBinding.DataField = 'woReceived'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnText
      TabOrder = 11
      Width = 95
    end
    object lblEngineered: TcxLabel
      Left = 555
      Top = 58
      Caption = 'Engineered'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 12
      Transparent = True
    end
    object edwoEngineered: TcxDBDateEdit
      Left = 619
      Top = 57
      DataBinding.DataField = 'woEngineered'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnText
      TabOrder = 13
      Width = 95
    end
    object lblManufactured: TcxLabel
      Left = 542
      Top = 85
      Caption = 'Manufactured'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 14
      Transparent = True
    end
    object edwoManufactured: TcxDBDateEdit
      Left = 619
      Top = 84
      DataBinding.DataField = 'woManufactured'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnText
      TabOrder = 15
      Width = 95
    end
    object lblFinished: TcxLabel
      Left = 570
      Top = 112
      Caption = 'Finished'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 16
      Transparent = True
    end
    object edWOFinished: TcxDBDateEdit
      Left = 619
      Top = 111
      DataBinding.DataField = 'woFinished'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnText
      TabOrder = 17
      Width = 95
    end
    object lblCompleted: TcxLabel
      Left = 558
      Top = 139
      Caption = 'Completed'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 18
      Transparent = True
    end
    object edMfgCompletedate: TcxDBDateEdit
      Left = 619
      Top = 138
      DataBinding.DataField = 'mfg_completedate'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnText
      TabOrder = 19
      Width = 95
    end
    object lblDelivered: TcxLabel
      Left = 564
      Top = 166
      Caption = 'Delivered'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 20
      Transparent = True
    end
    object edWODelivered: TcxDBDateEdit
      Left = 619
      Top = 165
      DataBinding.DataField = 'woDeliveryComplete'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnText
      TabOrder = 21
      Width = 95
    end
    object lblInstalled: TcxLabel
      Left = 568
      Top = 194
      Caption = 'Installed'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 22
      Transparent = True
    end
    object edWoInstalled: TcxDBDateEdit
      Left = 619
      Top = 192
      DataBinding.DataField = 'woInstallCompleted'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      StyleDisabled.TextColor = clBtnText
      TabOrder = 23
      Width = 95
    end
    object cxLabel6: TcxLabel
      Left = 936
      Top = 31
      Caption = 'Workorder Class'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 24
      Transparent = True
    end
    object cblClass: TcxDBLookupComboBox
      Left = 1025
      Top = 30
      DataBinding.DataField = 'woclass'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'woClass'
      Properties.ListColumns = <
        item
          FieldName = 'woClass'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsClass
      TabOrder = 25
      Width = 145
    end
    object edtwoBinNum: TcxDBTextEdit
      Left = 1268
      Top = 30
      DataBinding.DataField = 'wobinnum'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      TabOrder = 26
      Width = 99
    end
    object lblReasonForMissing: TcxLabel
      Left = 937
      Top = 58
      Caption = 'Missing Reasons'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 27
      Transparent = True
    end
    object memMfgMissingReasons: TcxDBMemo
      Left = 1025
      Top = 57
      DataBinding.DataField = 'Missing_Reason'
      DataBinding.DataSource = dsWorkOrder
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 28
      Height = 48
      Width = 342
    end
    object cxLabel13: TcxLabel
      Left = 889
      Top = 112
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
      TabOrder = 29
      Transparent = True
      Width = 130
      AnchorX = 1019
      AnchorY = 121
    end
    object memComments: TcxDBMemo
      Left = 1025
      Top = 111
      DataBinding.DataField = 'wocomments'
      DataBinding.DataSource = dsWorkOrder
      StyleDisabled.TextColor = clBtnText
      TabOrder = 30
      Height = 48
      Width = 342
    end
    object cxLabel10: TcxLabel
      Left = 958
      Top = 166
      Caption = 'Department'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 31
      Transparent = True
    end
    object cbMissingDept: TcxDBComboBox
      Left = 1025
      Top = 165
      DataBinding.DataField = 'Missing_Dept'
      DataBinding.DataSource = dsWorkOrder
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
      TabOrder = 32
      Width = 105
    end
    object edCSLoggedInDate: TcxDBDateEdit
      Left = 1025
      Top = 192
      TabStop = False
      DataBinding.DataField = 'cs_loggedindate'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Properties.ShowTime = False
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 33
      Width = 105
    end
    object cxLabel12: TcxLabel
      Left = 1160
      Top = 166
      Caption = 'Process'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 34
      Transparent = True
    end
    object cbMissingProcess: TcxDBComboBox
      Left = 1207
      Top = 165
      DataBinding.DataField = 'Missing_Process'
      DataBinding.DataSource = dsWorkOrder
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
      TabOrder = 35
      Width = 160
    end
    object edtCSLoggedInBy: TcxDBTextEdit
      Left = 1207
      Top = 192
      TabStop = False
      DataBinding.DataField = 'cs_loggedinby'
      DataBinding.DataSource = dsWorkOrder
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
      TabOrder = 36
      Width = 105
    end
  end
  object qryAllowScoreForm: TADOQuery
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    SQL.Strings = (
      'SELECT UserID, ISNULL(AllowScoreForm,0) AS AllowScoreForm'
      'FROM gasBinder.dbo.Users'
      'WHERE UserID =  :UserID')
    Left = 61
    Top = 679
  end
  object qryWoodType: TADOQuery
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    SQL.Strings = (
      'SELECT DISTINCT Wood '
      'FROM Mfg_Finishing_QuantitiesView'
      'WHERE JobNum = :JobNum'
      'ORDER BY Wood')
    Left = 301
    Top = 432
  end
  object dsWoodType: TDataSource
    DataSet = qryWoodType
    Left = 301
    Top = 480
  end
  object dsFinishType: TDataSource
    DataSet = qryFinishType
    Left = 285
    Top = 591
  end
  object qryFinishType: TADOQuery
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'SELECT FinishType '
      'FROM Parts_Finish'
      'ORDER BY FinishType')
    Left = 293
    Top = 535
  end
  object qryFinishColor: TADOQuery
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    SQL.Strings = (
      'SELECT DISTINCT Finish_Color '
      'FROM Mfg_Finishing_QuantitiesView '
      'WHERE JobNum = :JobNum'
      'ORDER BY Finish_Color')
    Left = 549
    Top = 519
  end
  object dsFinishColor: TDataSource
    DataSet = qryFinishColor
    Left = 549
    Top = 567
  end
  object dsCategory: TDataSource
    DataSet = qryCategory
    Left = 77
    Top = 567
  end
  object qryCategory: TADOQuery
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT Part '
      'FROM Parts_Category '
      'ORDER BY Part')
    Left = 77
    Top = 519
  end
  object cmd: TADOCommand
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <>
    Left = 760
    Top = 560
  end
  object imgList: TImageList
    Height = 32
    Width = 32
    Left = 756
    Top = 620
    Bitmap = {
      494C01012E003000040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000800000008001000001002000000000000000
      03000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00EFEFEF00CBCBCB00AAAAAB00939395008A898B008887
      89009E9EA000BBBBBC00DFDEDF00FCFCFC00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00EDECED00A4A3A40067666600656260006E6A67006F6C
      6800605E5E0087868600D3D3D300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00F7F7F700ECECEC00E2E2E300DFDEDD00DFDFDB00DFDFE000E7E7E700F2F2
      F200FFFFFF00DEDDDD00ACA8A700A29F9600A5A29800A09B9F009893A1009691
      A200A5A19B00A4A19600A4A19D00CBCAC900FCFCFC00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00C3C3C30087868800636263004D4E5D00454663005A58580073727500A5A5
      A600C4C3C3009C999300A29E9800827BA700564AB3003E2FBA003425BD003324
      BE004C40B600726AAC009C989D009E9B9200AEACAB00EFEFEF00FBFBFB00FAFA
      FA00FCFCFC00FDFDFD00FEFEFE00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FBFBFB00F8F8F6009EA4EF005F6AED00F7F6F300F9F9F900FEFE
      FE00A29E96009D98A6005246B6002A19C0002716C1002B1AC0002C1CC0002C1C
      C0002818C1002716C1003C2EBB008881AB00ABA89D009A979600A3A2A300B6B5
      B600CECECF00E0E0E000F0F1F000FDFDFD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FEFEFF005861F0002531EB00D5D7FD00FFFFFF00D2D0
      D1009E98AB003D2EBC002615C1002D1DBF002E1EBF002E1EBF002E1EBF002E1E
      BF002D1DBF002514BC002B1BC1002E1EC0008178B000AEAAA000B7B4B400FDFD
      FD00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00BCBEF600252CE300222AE300757AEF00F6F6F200ADA9
      A5004639BC002616C0002E1EBF002E1EBF002E1EBF002E1EBF002E1EBF002E1E
      BF002616BD009B94E000C4BFEC002E1DC0002C1BBF00968FB200AEAAA100D9D7
      D700FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FDFEFF005E60E4002527DB002C2FDC003234E100A3A1C200BFBB
      AB002413C0002E1EBF002E1EBF002E1EBF002E1EBF002E1EBF002E1EBF002E1E
      BF00776DD500FFFFFF00B0AAE6002615BD002716C0004B3DBC00B6B2B000B7B4
      B200FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00675BD2002514BD002F20BF002C1CC0003B2DB700B8B5B200A19B
      BF002D1DBF002E1EBF002E1EBF002E1EBF002E1EBF002E1DBE002B1AC0003626
      C5009A92DF002413BC002A1ABE002E1EBF002E1EBF002514BF006E64BF00C2BF
      B500FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00D1CEEA00281A9300271B7E00281C760022167400443A8000CAC9BC008A82
      C3002E1EBF002E1EBF002E1EBF002E1EC0002E20C2002E21C700261AB9008C87
      C9002112BF002C1CC0002E1EBF002E1EBF002E1EBF002716BF00574AC000C6C4
      BD00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF006F689D001C1168002C217D002E238600291C86004C448900D2D0C200867D
      C6002E1EBF002E1EBF002E1FC2002E24C9002E28CD002C28D7003A38AB004E4D
      8C002E27CF002E25C9002E20C4002E1EBF002E1EBF002716BF005346C100CBC9
      C300FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FAFA
      FD002F2397003125A0003327A2003327A1002E21A100493FA000D1CFC4009892
      CA002E1EBF002E21C4002E27CC002E2BD3002E2ED900282ADB005B5DE5007779
      EA002E2FD9002E2CD4002E28CD002E22C5002E1EBF002615BE006155C400D1CF
      C800FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00EFEEF700655C
      B60030249E0032269E0032269E0032269E0030239E00382D9C00C2BFC100C0BC
      D2002C1EC2002D27CC002E2DD4002D30DB002E33E000272CE100686DEB008F93
      F1002E33E1002E31DD002D2DD6002D28CD002E21C4002412BE008981CA00D8D6
      CB00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      000000000000CC99660000000000FFCC9900CC996600CC99660000000000CC99
      6600000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F3F4F100F9F8FD00635AB5002417
      970032269E0032269E0030249F003023A1002F23A200291C9D009A95B400E7E6
      DB00251BC7002E2CD3002E30DB002F33E1002F36E500242FE6007279EF00A4A9
      F5002E36E5002F34E2002E31DD002E2CD5002C23CB003021C100C3BFD600D0CE
      C800CDCCCB00CDCBCB00CDCBCA00D2D1D0000000000000000000000000000000
      0000000000000000000000000000669933006666330066993300000000000000
      000000000000CC99660000000000FFCC9900CC996600CC99660000000000CC99
      6600000000000000000000000000669933006666330066993300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FAFBF500968FCF00231697003226
      9E0032259E003225A3003E339E00463D8F0048408B003C3197006056A900E7E6
      DA00271FCB002C2CD8002E33E0002F36E5002D38E800222FEA008188F300B9BD
      F8002D39E9002E36E6002F34E1002F30DA00211BCE00776ECE00E9E7DE00C4C1
      C000C5C2C100C5C2C100C6C4C300C3BFBE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CC99660000000000FFCC9900CC996600CC99660000000000CC99
      6600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D7D5E4003C30A4002E229C003226
      9E003326A400423A7F00403E45003535310034342F003A393900413D6000AEAA
      BB00817AD4002020D8002E34E3002E38E7002E39EB00212FEB009299F500D0D4
      FA002D39EC002E38E7002F36E4002225DC004D48D100E1DEE400D9D7D200C4C1
      C100CBC9C800CBC9C800CCCAC900CAC7C6000000000000000000000000000000
      0000000000009966990000000000CC66CC009966990099669900000000009966
      990000000000CC99660000000000FFCC9900CC996600CC99660000000000CC99
      660000000000FF99990000000000FFCCCC00FF999900FF99990000000000FF99
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009C97C700281B9A0032269E003125
      9F00382F820032322C002A2928002C2B2D002C2B2D002B2A2B00272724004A48
      5300F8F7ED007C78D9002328DE002631E9002D3AEC002130EC00939CF600D5D9
      FB002D3AED002935EA001F26E100524FD700DBD8E700EAE9E000C6C3C300CECC
      CB00CECCCB00CECCCB00CFCDCC00CDCBCA000000000000000000000000000000
      0000000000009966990000000000CC66CC009966990099669900000000009966
      990000000000CC99660000000000FFCC9900FFCC9900CC99660000000000CC99
      660000000000FF99990000000000FFCCCC00FF999900FF99990000000000FF99
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007068B300291D9D003125A2003023
      A800302C43002C2B28002D2C2E002C2B2D002C2B2D002D2C2E002D2C2E002424
      2600D6D5DD00FFFFF200B0ADE5004D50DF00252EE5001B29EB004957F0006D78
      F300222CE7003A3EE0008B89E100F1EFF300F6F7EE00D3D1D000D9D7D500DAD8
      D700D9D7D600D1CFCE00D2D0CF00D1CECD000000000000000000000000000000
      0000000000009966990000000000CC66CC009966990099669900000000009966
      9900FFFFFF000000000000000000000000000000000000000000000000000000
      000000000000FF99990000000000FFCCCC00FF999900FF99990000000000FF99
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000584FA9002C1FA3003023AA003022
      B4002C2B31002D2C2C002E2D2F003130320032313300302E30002D2C2E002D2D
      25004436B900B7B4CE00FFFFF300FCFBF700C0BEEC009292E8007678E6007174
      E600AFADEA00EBE8F600FFFFFF00D3D1CE006A686B0061606200666567006664
      660072707200CFCDCC00D6D4D300D3D1D1000000000000000000000000000000
      0000000000009966990000000000CC66CC009966990099669900000000009966
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000FF99990000000000FFCCCC00FF999900FF99990000000000FF99
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005A50AF002B1DAA003022B200301F
      BB002D2B3600323130003C3A3A00413F3F00424040003E3C3D00363536002E2E
      25002917C3002D1EB1006B62B700BFBBD300F5F5ED00FFFFF500FFFFF700FFFF
      F700FCFCF200D7D7D200868385003130330018171B001A191D001A191D001A19
      1D002F2E3200CECCCB00DAD8D700D7D5D4000000000000000000000000000000
      0000000000009966990000000000CC66CC00CC66CC0099669900000000009966
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000FF99990000000000FFCCCC00FFCCCC00FF99990000000000FF99
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000746BBE002718B0002F1FB9002E1F
      C100302D6800403E3100474545004A4848004B4949004947470044423E003533
      35002F21C9002D1CBC002414B3003427AE00D6D4E300D8D7D300D6D4D300D7D5
      D400D4D2D100C1BFBF00B3B1B100B9B7B700BEBCBC00BEBCBC00BEBCBC00BEBC
      BC00C1BFBF00D9D6D500DBD9D800DAD8D7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000099CCFF006699CC006699CC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A39DD3002514B7002E1FC1002F26
      CB003031C6003B3A54004B483B00504D4700514E49004E4C4200434039003132
      90003029CD002E22C5002615B900564AC400F9F9F900DEDCDA00DDDBDA00DCDA
      D900E7E5E400EAE8E600ECEAE800ECEAE900ECEAE900ECEAE900ECEAE900ECEA
      E900EAE8E700DEDCDB00DEDCDB00DEDCDB000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000CCFFFF0099CCFF006699CC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DFDEEA004133C700291FC700302E
      D1003139E3003039D300333885003C3D5D003E3E5600373A6B002F37AC003139
      E4003031D4003029CD002011BF00A29AE100FFFFFD00DEDDDB00DFDDDC00E2E0
      DF00AAA8A900ADABAB00ADABAB00ADABAB00ADABAB00ADABAB00ADABAB00ADAB
      AB00B3B1B100DDDBDA00E0DEDD00DFDEDD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000CCFFFF00CCFFFF0099CCFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FBFBF300A7A3E900221DCC002F33
      D600333DE1003441E9003243F0002F41E7002F40E2003042ED003342EE00333F
      E3003137D9002525D0005049D200F4F3FC00FCFCFA00E2E0DF00E3E0DF00EDEB
      E900010005000D0C10000D0C10000D0C10000D0C10000D0C10000D0C10000D0C
      100025242800D9D7D600E6E4E300E2E0DF000000000000000000000000000000
      000000000000000000000000000099CCFF006699CC006699CC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000099CCFF006699CC006699CC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FAFAFE007F85
      EA002A3CE7003245EB003447ED003548EE003548EF003448EE003347EC002E41
      E9004851E300D0D2F600FFFFFF00FFFFFF00FAFAFA00E6E6E500E8E7E600E7E7
      E600F7F7F600F7F6F500F7F6F500F7F6F500F7F6F500F7F6F500F7F6F500F7F6
      F500F5F5F300E8E8E700E8E8E700E7E6E5000000000000000000000000000000
      0000000000000000000000000000CCFFFF0099CCFF006699CC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000CCFFFF0099CCFF006699CC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF005766ED002E42EC00283DEE00273EEE00273EEE00283DEE00293EED003F50
      EC00ECEDFC00FFFFFF00FFFFFF00FFFFFF00FAFAFA00EAE8E800ECEBE900EDEB
      EA00E6E4E400E7E5E400E7E5E400E7E5E400E7E5E400E7E5E400E7E5E400E7E5
      E400E7E5E400ECEAE900EDECEB00EBE9E8000000000000000000000000000000
      0000000000000000000000000000CCFFFF00CCFFFF0099CCFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000CCFFFF00CCFFFF0099CCFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FDFDFE00CFD4FB00A6AEF8008D99F6008894F50099A3F600BAC1F900EBED
      FD00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFA00ECEDEB00F0F0EE00F8F8
      F6002C2A2E003534380035343800353438003534380035343800353438003534
      38004A494C00E6E7E500F2F3F100EDEDEB000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFA00EEEFEE00F2F2F100F9FA
      F9003C3B3E004544480045444800454448004544480045444800454448004544
      480059585A00E9E9E900F4F5F400EFEFEE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFB0000000000F5F5F500F5F5
      F500F6F6F600F6F6F600F6F6F600F6F6F600F6F6F600F6F6F600F6F6F600F6F6
      F600F6F6F600F5F5F500F6F6F600F2F1F1000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFB00F4F5F400F9FAF800F8F9
      F800FAFBF900FAFBF900FAFBF900FAFBF900FAFBF900FAFBF900FAFBF900FAFB
      F900FAFAF900F8F9F800F9FAF900F5F5F4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFB00F6F6F500FCFCFB00FBFB
      FA00FBFBFA00FBFBFA00FBFBFA00FBFBFA00FBFBFA00FBFBFA00FBFBFA00FBFB
      FA00FBFBFA00FBFBFA00FCFCFB00F6F6F5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFDFD00F7F6F600F8F8F800F8F8
      F800F8F8F800F8F8F800F8F8F800F8F8F800F8F8F800F8F8F800F8F8F800F8F8
      F800F8F8F800F8F8F800F8F8F800F6F6F6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFF7F7F7FFF5F5F5FFFFFFFFFFFEFEFEFFFEFEFEFFFEFEFEFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000CECECEFF4C4C4CFF0A0A0AFF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF0A0A0AFF4C4C4CFFCFCF
      CFFF00000000000000000000000000000000FDFDFDFFFCFCFCFFFCFCFCFFFDFD
      FDFFFEFEFEFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFEFEFEFFFDFDFDFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFF
      FFFFF1F1F0FF575756FF535353FFEDEDEDFFFFFFFFFFF8F9F8FFFCFDFCFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000000000000000E0E0
      E0FF393939FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF3939
      39FFE0E0E0FF000000000000000000000000FCFCFCFFFCFCFCFFFCFCFCFFF5F5
      F5FFEDEDEDFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFBFBFBFFEDEDEDFFF5F5F5FFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFFFFFF
      FFFFA3A3A2FF616260FF6B6B6AFFA3A3A4FFE9E9E8FF353734FF747473FFFFFF
      FFFFFBFBFBFFFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000008B8B
      8BFF000000FF010101FF353535FF5D5D5DFF5F5F5FFF5F5F5FFF5E5E5EFF5B5B
      5BFF5C5C5CFF5C5C5CFF5C5C5CFF5C5C5CFF5C5C5CFF5C5C5CFF5C5C5CFF5C5C
      5CFF5C5C5CFF5C5C5CFF5C5C5CFF5C5C5CFF5B5B5BFF353535FF010101FF0000
      00FF8C8C8CFF000000000000000000000000FCFCFCFFFCFCFCFFF5F5F5FF9393
      93FF6B6B6BFFB2B2B2FFF6F6F6FFFEFEFEFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFEFEFEFFCECECEFF6B6B6BFF939393FFF5F5F5FFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFF
      FFFFCCCDCBFF313331FF313131FFDBDBDBFF7F7F7FFF5D5E5CFF474847FFD1D1
      D1FFFFFFFFFFFDFDFDFFFFFFFFFFFEFEFEFFFDFDFDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FEFEFEFF5F5F
      5FFF000000FF171717FFD1D1D1FFE0E0E0FFA4A4A4FFA3A3A3FFAFAFAFFFEFEF
      EFFFE3E3E3FFDFDFDFFFDFDFDFFFDFDFDFFFDFDFDFFFDFDFDFFFDFDFDFFFDFDF
      DFFFDFDFDFFFDFDFDFFFDFDFDFFFE2E2E2FFFCFCFCFFCFCFCFFF171717FF0000
      00FF606060FF000000000000000000000000FCFCFCFFFCFCFCFFEDEDEDFF6D6D
      6DFF4D4D4DFF515151FF8D8D8DFFE4E4E4FFFEFEFEFFFBFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFDFDFDFF9B9B9BFF4D4D4DFF676767FFEBEBEBFFFDFDFDFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFC
      FDFFFFFFFFFFB4B4B4FFAAABAAFFFFFFFFFF9C9C9CFF303030FF4E4E4DFFCBCC
      CBFF717170FFC3C4C3FFFFFFFFFFFDFDFDFFFFFFFFFFFEFEFEFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFA7A7A7FF6D6D6DFFA5A5A5FF5C5C5CFFC3C3
      C3FF3D3D3DFF1E1E1EFF202020FF202020FF202020FF202020FF202020FF2020
      20FF202020FF202020FF1E1E1EFF3B3B3BFFE6E6E6FFE1E1E1FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFC8C8
      C8FF6B6B6BFF4D4D4DFF4D4D4DFF6D6D6DFFC8C9C9FFFBFBFBFFFCFCFCFFFCFC
      FCFFFBFCFCFFF8F8F8FF828282FF4D4D4DFF787878FFF4F4F4FFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFDFDFDFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFF
      FFFFF8F9FBFFEAEAECFFF3F2F1FFFFFFFFFFFCFCFCFF858585FFCFCFCEFF7172
      70FF5C5D5BFF565755FFFBFBFAFFEFEFEFFFD6D6D6FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFA7A7A7FFA6A6A6FF000000007A7A7AFFD0D0
      D0FFAFAFAFFFA1A1A1FFA2A2A2FFA2A2A2FFA2A2A2FFA2A2A2FFA2A2A2FFA2A2
      A2FFA2A2A2FFA2A2A2FFA1A1A1FFADADADFFF6F6F6FFE0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFBFCFCFFFEFE
      FEFFE2E2E2FF8B8B8BFF515151FF4D4D4DFF666666FFE4E5E5FFFDFDFDFFFCFC
      FCFFFCFCFCFFEEEEEEFF6D6D6DFF4D4D4DFF8F8F8FFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFEFE
      FEFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFEFFFEFFFBFEFEFFFBFCFCFFF1F3
      F3FFB1BECFFFBAC0CBFFFCFAF8FFFDFFFEFFFAFBFCFFDEDDDDFFFFFFFFFF5D5D
      5CFF626362FF4C4C4BFFF1F1F0FF626261FF292929FFB6B6B6FFFFFFFFFFFCFC
      FCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFB2B2B2FF5B5B5BFF797979FF5B5B5BFFE2E2
      E2FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFEFEFEFFF5F5F5FFA5A5A5FF4F4F4FFF505050FFC4C5C5FF00000000FCFC
      FCFFFEFEFEFFE0E0E0FF5D5D5DFF4D4D4DFFA8A9A9FF00000000FCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFFEFEFEFFFEFE
      FEFFFEFEFEFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFD
      FEFFFEFEFEFFFFFFFFFFFEFEFEFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFB
      FBFFC4C4C4FFEEEEEEFFFFFFFFFFFEFEFEFFF8FBFDFFFFFFFFFFC6D0D7FF1637
      56FF2C4A7FFF7488A2FFCDD9D9FFFFFFFFFFFCFCFCFFD7D6D5FFFFFFFFFFCCCC
      CCFF393939FFB5B5B6FFDDDDDCFF4A4B49FF868685FF6A6A6AFFFFFFFFFFFCFC
      FCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE0E0E0FFF7F7F7FFDFDFDFFFDDDDDDFFE4E4E4FFFBFB
      FBFF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFEFEFEFFE2E2E2FF5F5F5FFF4D4D4DFF9FA0A0FFFEFEFEFFFEFE
      FEFF00000000C5C5C5FF515151FF4F4F4FFFC1C2C2FF00000000FCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFCBCBCBFF7574
      75FF8F8E8FFFF2F2F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC6C6
      C7FF767577FF767677FF9E9E9FFFFAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFFFFFFFFFF9393
      93FF212121FF6E6E6EFFFFFFFFFFFCFDFDFFFFFFFFFFE9EEF1FF274566FF0522
      5FFF264B8DFF122D62FF0A294AFF49677FFF95A3B1FFC9CDD1FFFFFFFFFFF4F4
      F4FFE2E2E2FFFFFFFFFFF8F8F8FF535452FF212120FFB1B1B2FFFFFFFFFFFCFC
      FCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE0E0E0FFF7F7F7FFDFDFDFFFDDDDDDFFE4E4E4FFFBFB
      FBFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
      FEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFF00000000E0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFF4F4F4FF797979FF656565FFBABABAFFF7F7F7FFD9D9
      D9FFA0A0A0FF666666FF4D4D4DFF585858FFD8D8D8FFFEFEFEFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFC6C5C6FF2221
      23FF626163FFFBFAFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC3C3
      C3FF252426FF19171BFF747375FFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFFFFF5353
      53FF939392FF50504FFFECEDECFFFFFFFFFFFFFFFEFF4E6983FF0A316BFF2145
      83FF284C8AFF37497CFF1B3768FF042B61FF061D45FF1A2D48FF59728EFF9AA5
      AAFFD7DDDDFFFBFBFAFFD6D7D5FFE9E9E7FFDEDDDBFFFEFFFEFFFEFEFDFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFB2B2B2FF5B5B5BFF797979FF5C5C5CFFCECE
      CEFF6D6D6DFF555555FF575757FF575757FF575757FF575757FF575757FF5757
      57FF575757FF575757FF555555FF6B6B6BFFEDEDEDFFE1E1E1FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFBFBFBFFC7C7C7FFD9D9D9FFC3C3C3FF868686FF5A5A
      5AFF4D4D4DFF4D4D4DFF4E4E4EFF7F7F7FFFF0F0F0FFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFF4F4F4FFB3B2B3FF999899FF2625
      27FF757476FFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBDB
      DBFF343336FF1C1B1DFF929192FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFFFFFFFFFFA0A0
      A0FF212220FF7F807EFFECECEDFFDAD9D8FF7D848EFF051E47FF294982FF1930
      63FF263A6EFF4B516DFF4A4D5FFF525D7FFF2E4676FF22447DFF0C346EFF001A
      41FF39536EFFD9DAD9FFE3E5E6FFCFD5DBFF778194FFA8B0C1FFFFFFFFFFFDFD
      FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFA7A7A7FFA6A6A6FF000000007B7B7BFFC7C7
      C7FF6C6C6CFF555555FF565656FF565656FF565656FF565656FF565656FF5656
      56FF565656FF565656FF555555FF6A6A6AFFEDEDEDFFE1E1E1FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFBFCFCFFF9F9F9FF9D9D9DFF515151FF4D4D4DFF4D4D
      4DFF585858FF7F7F7FFFB9B9B9FFEBECECFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFE9E9E9FF8F8F8FFF545355FF2B2A
      2CFF403F40FF737374FF8A898BFFA5A4A6FFBEBEBFFFD0D0D1FFE0E0E1FFEEED
      EEFFF5F4F5FFFAFAFAFFFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE6E6
      E6FF3D3C3FFF1D1B1EFFA2A1A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFD
      FDFFDADAD9FFF6F6F5FFFCFDFDFFFFFFFFFF5B6C8FFF0C2E6EFF295091FF1736
      6EFF234279FF4A5371FF525461FF535362FF223F74FF415988FF545F7EFF3143
      66FF213458FF656F85FF414C68FF101E3FFF000832FF8E98B4FFFFFFFFFFFCFC
      FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFA7A7A7FF6D6D6DFFA6A6A6FF5B5B5BFFDDDD
      DDFF00000000FDFDFDFFFDFDFDFFFDFDFDFFFDFDFDFFFDFDFDFFFDFDFDFFFDFD
      FDFFFDFDFDFFFDFDFDFFFDFDFDFFFEFEFEFF00000000E0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFEDEDEDFF6B6B6BFF4D4D4DFF4D4D4DFF5353
      53FFBBBBBBFFF7F7F7FF00000000FEFEFEFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFBABABAFFB8B8B8FF959496FF6867
      69FF777778FFB3B3B4FF9D9C9DFF706F70FF3C3B3EFF504F51FF525154FF4A49
      4CFF666568FF6F6F70FF787778FF808080FF8A8A8BFF949495FF9F9FA0FF9998
      9AFF333234FF1C1B1EFF7A797BFFB6B6B7FFB4B4B5FFB3B3B4FFB2B2B3FFB3B2
      B3FFB1B1B1FFA9A9AAFFBCBBBCFFF1F1F1FFFFFFFFFFFFFFFFFFFFFFFFFFFEFE
      FEFFFFFFFFFFFEFEFEFFFCFCFDFFFFFFFFFF6476A0FF0C2E74FF265394FF133A
      74FF24488AFF444D6AFF41444FFF323644FF223F73FF3F5278FF5E5D67FF4241
      4EFF2A2C40FF0B1B3FFF0A183DFF1D2C4FFF081C45FF96A0BBFFFFFFFFFFFCFC
      FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE1E1E1FFE1E1E1FFA5A5A5FFA5A5A5FFB0B0B0FFF4F4
      F4FF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFF5F5
      F5FFEDEDEDFFFCFCFCFFFCFCFCFFF5F5F5FF797979FF4D4D4DFF4D4D4DFF4F4F
      4FFFC1C1C1FF00000000FAFAFAFFECECECFFF6F6F6FF00000000FCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFDFDFDFFF919192FF878688FF4B4A
      4CFF8C8B8DFFFEFEFEFFC7C6C7FF8E8E8FFFBEBEBFFFE8E8E8FFDBDBDBFF8584
      86FF747375FFBBBABCFFA0A0A1FFA9A8AAFFA8A7A9FF9C9B9DFF959496FF8180
      82FF515052FF666567FF676668FF939294FF919092FF939294FF969597FF6D6C
      6EFF3A393BFF7A797BFF767577FFC0C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFDFD
      FDFFFBFCFBFFFDFDFDFFFDFDFEFFFFFFFFFF60719AFF0A2C6FFF245091FF1237
      71FF224686FF353E5BFF2A2E32FF333843FF264076FF33426AFF35323FFF1E1C
      2DFF1B1A2BFF1C2849FF1A284DFF1C2A4DFF051942FF96A0BBFFFFFFFFFFFCFC
      FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE0E0E0FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFF5F5F5FF9393
      93FF6B6B6BFFCACACAFFFEFEFEFFFDFDFDFF9B9B9BFF4D4D4DFF4D4D4DFF4D4D
      4DFFA0A0A0FFFEFEFEFFB9B9B9FF686868FF848484FFC6C6C6FFF3F3F3FFFEFE
      FEFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFA0A0A1FF8F8E90FF6A69
      6BFF929193FFB1B0B2FF707071FFD6D6D6FFFFFFFFFFFFFFFFFFFFFFFFFFF9F9
      FAFFAEAEAEFF89888AFFB9B8BAFFABAAACFFF2F2F2FFFFFFFFFFFFFFFFFFE4E4
      E5FF878687FFB1B1B2FFACACADFFFFFFFFFFFFFFFFFFFFFFFFFFCACACBFF6C6B
      6CFFAFAFAFFFA0A0A0FFB1B1B1FFF8F8F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFBFCFCFFFFFFFFFF5F7299FF0A2D71FF2B5295FF1434
      6FFF1E4684FF34425DFF2C3039FF2C2F39FF213D72FF212E55FF17141DFF1E1B
      29FF1D1D2FFF1A2A4CFF192B51FF1D2C4FFF091D47FF99A4BCFFFFFFFFFFFCFC
      FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE3E3E3FFC7C7C7FF707070FF777777FF787878FFE0E0
      E0FFAFAFAFFFA2A2A2FFA2A2A2FFA2A2A2FFA2A2A2FFA2A2A2FFA2A2A2FFA2A2
      A2FFA2A2A2FFA2A2A2FFA2A2A2FFAEAEAEFFF6F6F6FFE0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFEDEDEDFF6C6C
      6CFF4D4D4DFF737373FFEBEBEBFF00000000BFBFBFFF4F4F4FFF4D4D4DFF4D4D
      4DFF848484FFC8C8C8FF5E5E5EFF4D4D4DFF4D4D4DFF535353FF7B7B7BFFC8C8
      C8FFFBFBFBFFFBFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFD8D8D8FF5D5C5EFF5C5B
      5DFF5A5A5BFF727273FFA5A4A5FFF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFDFDFDFFB5B5B6FF7C7B7DFFA8A7A9FF919191FFEAEAEAFFFFFFFFFFE5E5
      E5FF6C6C6DFF7D7C7EFFABAAABFFFFFFFFFFFFFFFFFFC3C3C4FF69686AFFBBBB
      BBFF969696FFB3B3B3FFFCFCFCFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFF7F7F
      7FFF515151FFE8E8E8FFFFFFFFFFFFFFFFFF5F7295FF0B2663FF294682FF153A
      74FF224787FF455472FF434B5BFF3B4353FF24437AFF23335AFF1E1E27FF2423
      34FF1F2033FF203050FF203157FF213055FF0F224CFF9CA7BFFFFFFFFFFFFCFC
      FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFA8A8A8FF8A8A8AFF868686FF5C5C5CFFCBCB
      CBFF3C3C3CFF1E1E1EFF202020FF202020FF202020FF202020FF202020FF2020
      20FF202020FF202020FF1E1E1EFF3B3B3BFFE6E6E6FFE1E1E1FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFACAC
      ACFF4F4F4FFF4D4D4DFFA2A2A2FFFAFAFAFFDEDEDEFF5C5C5CFF4D4D4DFF4D4D
      4DFF5C5C5CFF646464FF4D4D4DFF575757FF5F5F5FFF4D4D4DFF4D4D4DFF6B6B
      6BFFEDEDEDFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFFCFCFCFF737274FF6362
      65FF6B6A6BFF929292FFEBEAEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFEFEFEFFB5B4B5FF7B7A7CFFA4A3A5FF838384FFEAEAEAFFE6E5
      E6FF747375FF8C8B8DFFABABACFFFFFFFFFFC8C8C9FF69696AFFC0BFC1FF9191
      92FFB3B3B3FFFDFDFDFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFFFFFC8C8C8FF4F4F
      4FFF848484FF8F8F8FFFEBECECFFD6D5D2FF53627FFF11245CFF294881FF163D
      79FF264788FF465678FF455164FF454E64FF254780FF24365BFF242530FF2A2C
      40FF26283CFF273759FF25375BFF263252FF162853FF9EA9BFFFFFFFFFFFFCFC
      FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFA9A9A9FF6E6E6EFF9A9A9AFF777777FF8A8A
      8AFFD9D9D9FFE1E1E1FFE0E0E0FFE0E0E0FFE0E0E0FFE0E0E0FFE0E0E0FFE0E0
      E0FFE0E0E0FFE0E0E0FFE0E0E0FFE4E4E4FFFDFDFDFFE0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFF0F0
      F0FF7B7B7BFF4D4D4DFF575757FF818181FF979797FF5D5D5DFF4D4D4DFF4D4D
      4DFF4D4D4DFF4D4D4DFF525252FFAEAEAEFFE0E0E0FFA3A4A4FF6E6E6EFF9898
      98FFF5F5F5FFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFBABABBFF3D3C
      3FFF656465FFCACACBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFEFEFEFFAAAAABFF828283FFA4A3A5FF818182FFD3D3
      D4FF858485FFACABACFFADADAEFFDAD9DAFF6A6A6BFFBFBEBFFF939394FFB0B0
      B0FFFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFFFFFD8D8D8FF4747
      47FF545454FF9F9F9FFFFAFAFBFFFFFFFBFF61759CFF092E75FF285799FF1739
      77FF1F4788FF38456BFF3D475CFF455167FF254885FF24365AFF292B37FF2F36
      48FF2B2F43FF2E3E65FF293C5EFF252C47FF1F2F5AFFA1ABC0FFFFFFFFFFFCFC
      FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE3E3E3FFC7C7C7FF6E6E6EFF797979FF7A7A7AFFB4B4
      B4FFE1E1E1FF0000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFEFE
      FEFFCDCDCDFF5A5A5AFF4D4D4DFF4D4D4DFF4D4D4DFF4D4D4DFF4D4D4DFF4D4D
      4DFF4D4D4DFF4D4D4DFF989898FFF7F7F7FFFEFEFEFFFCFCFCFFF0F0F0FFF7F7
      F7FFFCFCFCFFFBFCFCFFFCFCFCFFFDFDFDFFFCFCFCFFFBFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFEDEDEDFF908F
      90FFA1A0A1FFFAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFF989899FF979697FFA1A0A2FF7776
      78FF5D5C5EFF676668FF959496FF777677FFB6B6B6FF9A9A9AFFA6A6A6FFFCFC
      FCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFA8A8
      A8FF7F7F7FFFF7F8F8FFFEFEFFFFFFFFFFFF5F7399FF072B71FF265495FF1537
      76FF2F5591FF37455FFF2C2F45FF2E2F48FF1D407BFF2E416CFF3F4253FF343D
      53FF2E394FFF314067FF2F4066FF313E5FFF222E56FFA3AFC4FFFFFFFFFFFBFB
      FCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE0E0E0FF000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFBFC
      FCFFF9F9F9FFC4C4C4FF929292FF787878FF636363FF555555FF535353FF5D5D
      5DFF6B6B6BFF999999FFEFEFEFFFFDFDFDFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFEFEFEFFFBFBFBFFEEEEEEFFE7E7E7FFEEEEEEFFFBFBFBFFFEFEFEFFFBFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFFEFEFEFFFDFC
      FDFFFDFDFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4F4F4FF858586FFB5B5B6FF8D8C
      8EFF69686AFFAAAAABFF494849FFA7A7A7FFA7A7A7FF999999FFF9F9F9FFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFEFEFEFFFCFCFDFFFFFFFFFF596F99FF0A2E74FF2A5699FF1A3C
      7CFF375380FF4A5C6EFF4D5D6CFF475464FF1F487BFF2D456EFF404A5FFF4048
      5AFF3C4356FF3A4368FF324369FF30466AFF213052FFA7ACB9FFFFFFFFFFFCFC
      FCFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE1E1E1FFE1E1E1FFA6A6A6FFA7A7A7FFB1B1B1FFF0F0
      F0FFE5E5E5FFE0E0E0FFE0E0E0FFE0E0E0FFE0E0E0FFE0E0E0FFE0E0E0FFE0E0
      E0FFE0E0E0FFE0E0E0FFE0E0E0FFE4E4E4FFFDFDFDFFE0E0E0FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFBFCFCFFFEFEFEFFFCFCFCFFF5F5F5FFE6E6E6FFD3D3D3FFD2D2D2FFD9D9
      D9FFDBDBDBFFF3F3F3FFFEFEFEFFFCFCFCFFFCFCFCFFFCFCFCFFFBFCFCFFFCFC
      FCFFD8D8D8FF939393FF6B6B6BFF616161FF6B6B6BFF939393FFD8D8D8FFFCFC
      FCFFFBFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2E2E2FF7D7C7DFFC2C1
      C2FF666567FF6C6B6DFF838384FFB8B8B8FF8A8A8AFFF3F3F3FFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFC
      FCFFFCFCFCFFFEFFFFFFFDFDFEFFFFFFFFFF5C729CFF0C2F76FF275297FF183B
      7DFF1C4E9DFF204D90FF2A4C77FF385170FF1F447BFF3C577DFF4C5668FF3556
      83FF324C7CFF31406EFF2E3E65FF2F3F68FF1E2E53FF9EA4AFFFF3F3F0FFE2E2
      E3FFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFA7A7A7FF6E6E6EFF7D7D7DFF4C4C4CFFCBCB
      CBFF3C3C3CFF1E1E1EFF202020FF202020FF202020FF202020FF202020FF2020
      20FF202020FF202020FF1E1E1EFF3B3B3BFFE6E6E6FFE1E1E1FF1F1F1FFF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFDFDFDFF00000000DDDDDDFF8383
      83FF656565FF828282FFDBDBDBFFFDFDFDFFFCFCFCFFFCFCFCFFFCFCFCFFC1C1
      C1FF5F5F5FFF5E5E5EFF8C8C8CFFA0A0A0FF8D8D8DFF5E5E5EFF5F5F5FFFC1C1
      C1FFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC2C1C2FF7979
      79FF484749FF575658FFB1B0B2FF838284FFE6E5E6FFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFDFDFEFFFFFFFFFF586F99FF0E3379FF285396FF1B3E
      81FF1F73D3FF207FDFFF237DCEFF297DC1FF205291FF2E5386FF6888A9FF3A85
      DEFF1B75D4FF2A77C8FF286EB4FF5A799EFFCBCCD6FFD4D7DAFF3E3F3EFF3F3E
      3EFFE2E2E2FFFFFFFFFFFEFEFEFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFA9A9A9FF898989FF979797FF7B7B7BFFB4B4
      B4FFAEAEAEFFA1A1A1FFA2A2A2FFA2A2A2FFA2A2A2FFA2A2A2FFA2A2A2FFA2A2
      A2FFA3A3A3FFA6A6A6FFA6A6A6FFB1B1B1FFF6F6F6FFE0E0E0FF202020FF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFF5F5F5FF828282FF4D4D
      4DFF4D4D4DFF4D4D4DFF828282FFF5F5F5FFFCFCFCFFFEFEFEFFD8D8D8FF6060
      60FF787878FFDBDBDBFFFDFDFDFF00000000FBFBFBFFDBDBDBFF787878FF6060
      60FFD8D8D8FFFEFEFEFFFCFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFF8E8D
      8EFF383739FF747375FF5B5A5BFFD1D1D1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFDFDFEFFFFFFFFFF566E99FF0D3578FF2B5799FF1D3C
      81FF2875D1FF2081DEFF1F87DEFF2EA4F3FF2167ACFF5682BAFF7899BEFF2F7D
      D4FF0F73DAFF1C86DDFF1E96E3FF8BB9D9FFFFFFFFFFA0A2A3FF5E5D5DFF6D6B
      6AFF9E9E9DFFFFFFFFFFFCFCFCFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFB2B2B2FF4D4D4DFF6C6C6CFF606060FF8787
      87FFE0E0E0FF0000000000000000000000000000000000000000000000000000
      0000F1F1F1FFC1C1C1FFAAAAAAFFA8A8A8FFA6A6A6FF909090FF141414FF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFDFDFDFFE9E9E9FF656565FF4D4D
      4DFF4D4D4DFF4D4D4DFF666666FFE9E9E9FFFDFDFDFFFBFBFBFF949494FF5F5F
      5FFFDCDCDCFFEEEEEEFFC5C5C5FFF5F5F5FFFDFDFDFF00000000DBDBDBFF5F5F
      5FFF939393FFFBFBFBFFFBFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE6E5
      E6FFB5B4B6FFAAAAABFFC1C1C2FFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE
      FEFFFBFBFBFFFDFEFEFFFDFDFEFFFFFFFFFF556D97FF0C3277FF1E4E96FF1D3C
      79FF3A69A5FF4580C0FF4087C9FF45A6DEFF2766A2FF648CC1FF839DBEFF6293
      C3FF61A8E8FF52A0DEFF3294DBFF82B3D1FFFFFFFFFFD7D8DAFF31302FFF3634
      32FFD9D8D7FFFFFFFFFFFDFDFDFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE0E0E0FFF7F7F7FFE0E0E0FFDEDEDEFFE4E4E4FFF3F3
      F3FFF6F6F6FF000000000000000000000000000000000000000000000000D0D0
      D0FF454545FF090909FF010101FF010101FF010101FF010101FF000000FF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFF5F5F5FF828282FF4D4D
      4DFF4D4D4DFF4D4D4DFF828282FFF5F5F5FFFDFDFDFFEEEEEEFF6B6B6BFF8C8C
      8CFFFCFCFCFFEEEEEEFF868686FF939393FFF0F0F0FFFCFCFCFFFBFBFBFF8D8D
      8DFF6B6B6BFFEEEEEEFFFCFCFCFFFCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE
      FEFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE
      FEFFFFFFFFFFFEFEFEFFFCFCFDFFFFFFFFFF475E8DFF0E3475FF618CBCFF89AF
      D3FF7197C0FF4876A6FF426EA0FF5682B1FF3C699CFF3A6DADFF5589C6FF5974
      98FF5F84B2FF90AAC2FFEEFDFFFFE3EDF2FFFFFFFFFFFFFFFFFFD7D7D7FFD6D5
      D5FFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE0E0E0FFF7F7F7FFDFDFDFFFDEDEDEFFE4E4E4FFFBFB
      FBFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFF00000000EDEDEDFF4545
      45FF000000FF000000FF010101FF010101FF020202FF030303FF000000FF0000
      00FF5B5B5BFFFEFEFEFF0000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFDFDFDFFDBDBDBFF8181
      81FF646464FF818181FFDBDBDBFFFDFDFDFFFDFDFDFFE7E7E7FF616161FFA0A0
      A0FFFEFEFEFFFEFEFEFFD6D6D6FF646464FFD5D5D5FFFEFEFEFFFEFEFEFFA0A0
      A0FF616161FFE7E7E7FFFDFDFDFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFEFEFEFFFFFFFFFFF2F2
      F2FF9F9F9FFFE0E0E0FFFFFFFFFFFFFFFFFF8B9AB9FF6F88B0FF8C9EAEFF8EAA
      BEFF89A8C4FF6C98BBFF6593BBFF6F9CC2FF608DB7FF6298CDFF558AC7FF4E73
      ADFF374F81FF94A4B8FFFFFFFFFFFDFDFEFFFFFFFFFFFEFEFEFFFFFFFFFFFFFF
      FFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFB2B2B2FF5C5C5CFF6B6B6BFF535353FFD1D1
      D1FF6C6C6CFF555555FF575757FF575757FF575757FF585858FF474747FF0707
      07FF000000FF444444FFA1A1A1FFA5A5A5FFA4A4A4FF565656FF020202FF0A0A
      0AFF949494FF000000000000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFDFDFDFFF5F5
      F5FFE9E9E9FFF5F5F5FFFDFDFDFFFCFCFCFFFCFCFCFFEEEEEEFF6B6B6BFF8C8C
      8CFFFBFBFBFFFDFDFDFFEBECECFF777777FFDDDDDDFFFEFEFEFFFBFBFBFF8D8D
      8DFF6B6B6BFFEEEEEEFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFCFCFCFFFFFFFFFF7E7E
      7EFF282828FF5F5F5FFFE3E3E3FFD2D2D2FFD8DAD6FFCFD0D5FFAEB2B6FFCCD8
      DDFFBDCED8FFA6BCCDFF99B4CCFF849EB4FF688AADFF7FAAD4FFA5C7E0FFDCEC
      F6FFDBDFDFFFFAFAF9FFFFFFFFFFFDFDFEFFFFFFFFFFFFFFFFFFFDFDFDFFFDFD
      FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFA8A8A8FF959595FF969696FF707070FFC6C6
      C6FF6D6D6DFF555555FF565656FF565656FF565656FF585858FF373737FF0000
      00FF010101FFA0A0A0FF00000000FAFAFAFF9A9A9AFF161616FF101010FF9393
      93FFF9F9F9FF000000000000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFDFDFDFFFCFCFCFFFCFCFCFFFCFCFCFFFBFCFCFFFBFBFBFF939393FF5F5F
      5FFFDBDBDBFF00000000F1F1F1FF898989FFE5E5E5FF00000000DBDBDBFF5F5F
      5FFF939393FFFBFBFBFFFBFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFDFDFDFFFFFFFFFF5656
      56FF6A6A6AFF464646FFE0E0E0FFF6F6F6FFFDFCFDFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFE2E7E9FFA4A7ABFFD5DDE5FFF3F8FCFFFDFDFCFFFFFF
      FFFFE1E1E1FF555755FF9B9C9BFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FDFDFDFF5A5A
      5AFF000000FF202020FFE4E4E4FFA9A9A9FF535353FF808080FF646464FF7D7D
      7DFFE7E7E7FF00000000FEFEFEFFFEFEFEFFFEFEFEFF00000000A3A3A3FF0101
      01FF020202FFA6A6A6FFF6F6F6FF7B7B7BFF090909FF171717FFA2A2A2FFFCFC
      FCFF00000000000000000000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFEFEFEFFD9D9D9FF6161
      61FF797979FFDBDBDBFFF7F7F7FFCFCFCFFFF3F3F3FFDCDCDCFF787878FF6060
      60FFD8D8D8FFFEFEFEFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFDFDFDFFFFFFFFFFB6B6
      B6FF242424FF8E8E8EFFFFFFFFFFFDFDFDFFFFFFFFFFFBFCFCFF878787FF9596
      96FFF8F8F8FFCFCFCFFFD6D6D3FFFCFCF9FFFFFFFEFFFCFFFEFFF8FAFAFFFFFF
      FFFF7B7C7BFF555654FF494A49FFDFDFDFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000FEFEFEFF5F5F
      5FFF000000FF171717FFD1D1D1FFE0E0E0FFA5A5A5FFA5A5A5FFAEAEAEFFD7D7
      D7FFE9E9E9FF00000000FEFEFEFFFEFEFEFFFEFEFEFF00000000A3A3A3FF0101
      01FF030303FF8D8D8DFF666666FF030303FF202020FFB2B2B2FFFEFEFEFF0000
      000000000000000000000000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFC1C1
      C1FF5F5F5FFF5E5E5EFF8C8C8CFFA2A2A2FF8D8D8DFF5E5E5EFF5F5F5FFFC1C1
      C1FFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFF4F4F4FFFDFDFDFFFEFEFEFFFCFCFCFFFFFFFFFFADADADFF3C3B3BFF4341
      41FFAEAEADFFF6F6F6FFFFFFFFFFFCFEFEFFFDFEFEFFFEFEFDFFFBFBFAFFFFFF
      FFFF818181FF494948FF494948FFE1E1E1FFFFFFFFFFFEFEFEFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000008A8A
      8AFF000000FF010101FF363636FF5D5D5DFF5F5F5FFF5F5F5FFF5F5F5FFF5D5D
      5DFF5C5C5CFF5B5B5BFF5B5B5BFF5B5B5BFF5B5B5BFF5C5C5CFF3A3A3AFF0000
      00FF020202FF181818FF020202FF2B2B2BFFC0C0C0FF00000000000000000000
      000000000000000000000000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFBFCFCFFFCFC
      FCFFD9D9D9FF939393FF6B6B6BFF606060FF6A6A6AFF939393FFD8D8D8FFFCFC
      FCFFFBFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFEFE
      FEFFFFFFFFFFFEFEFEFFFFFFFFFFFCFCFCFFFFFFFFFF9F9F9FFF575655FF5755
      54FFBABAB9FFFFFFFFFFFCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFF
      FFFFEFEFEFFF6D6D6DFFA9A9A9FFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000000000000000DFDF
      DFFF383838FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF383838FFCDCDCDFF0000000000000000000000000000
      000000000000000000000000000000000000FCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFBFC
      FCFFFEFEFEFFFBFBFBFFEEEEEEFFE7E7E7FFEEEEEEFFFBFBFBFFFEFEFEFFFBFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFEFEFEFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFF4F4F4FF5E5D5CFF6E6C
      6BFFFEFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000
      0000CECECEFF4B4B4BFF0A0A0AFF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF333333FFD2D2D2FF000000000000000000000000000000000000
      000000000000000000000000000000000000FDFDFDFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFEFEFEFFFEFEFEFFFEFEFEFFFCFCFCFFFCFCFCFFFCFC
      FCFFFCFCFCFFFCFCFCFFFCFCFCFFFDFDFDFF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000ADDEB50052AD520008841000A5DEA500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A00BDA59C000094000000940000009400000094000000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFDED600DED6CE00D6CEC600CEC6
      C600DECECE00EFDED60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00006BC66B00109410000894100010AD290018B5310031A53100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7EFDE000094000031CE5A0031CE5A0018B5310000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      000000000000EFDED600D6CECE00B5ADAD008C8C8C007B7B7B00737373007B7B
      7B007B7B7B0084848400BDB5B500EFDED6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008CD68C0029AD2900009C
      080010AD290021BD420021BD4A0021BD420021BD420008941000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7EF000094000052EF94004AEF8C0029C6520000940000B5A5
      9C00000000000000000000000000000000000000000000000000EFDED600D6CE
      C600ADADAD008C8C8C00737373006B6B6B006B6B6B006B6B63006B6B6B004A4A
      5200525252004A4A4A00393939008C8C8C00CEC6C600EFDED600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000068F1800057A1200057A1200057A1200057A1200057A
      1200057A12000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000073CE730039B5420021BD420029C6
      520021C6520021BD4A0021BD420021BD420021BD420018AD310042B542000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFFFF700FFFF
      F700FFFFF700FFFFF7000094000052EF8C004AE7840029C64A0000940000BDA5
      9C000000000000000000000000000000000000000000D6CEC600949494007373
      73006B6B6B0073736B008C8C8400A59C8C009C947B0084735A0063635A002121
      210052525200B5B5B500636363004A4A4A007373730094949400D6CEC6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000006A116002CBB660006A1160006A1160006A1160006A1
      1600057A12000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000004AC64A007BD68C0042CE6B0021C6
      4A0021BD4A0021BD4A0021BD4A0021BD4A0021BD4A0021C64A00009408000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEC6B500DEC6B500DEC6B500DEC6B500EFDED600009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      00000094000000940000009400000000000000000000EFDED600ADADA5009494
      8C00ADADA500CECEBD00CEC6AD00B5AD94008C847300635A5A00847B6B003939
      31006B6B6B00B5B5B5008C8C8C00393939006B6B6B006B6B6B00737373009C9C
      9C00DECECE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000006A116002CBB66002CBB66002CBB66002CBB66002CBB
      6600057A12000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000ADE7B50073D67B000000
      0000000000000000000000000000000000000000000029AD29006BCE73004ACE
      730021C64A0029C6520029C6520029C6520029BD4A0039CE6B0021AD39007BCE
      7B00000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEBDB500DEBDB500DEBDAD00DEBDAD00EFDED6000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B531000094000000000000E7D6C600DECEBD00E7DED600EFEF
      EF00DEDEDE009C9C94006B635A009C9C9C007BCEDE00526BC60094847B006363
      5A0063636300B5B5B50063636300424242006B6B73006B6B6B006B6B6B006B6B
      6B007B7B7B00ADA5A500DED6CE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000006A1160006A1160006A1160006A1160006A1160006A1
      1600068F18000000000000000000000000000000000000000000000000000000
      000000000000000000000000000084DE8C0021B5290010AD290021BD420021C6
      310000000000000000000000000000000000000000000000000018A5180094E7
      AD0021C6520029C65A0010AD29000094000021A5210021A5210021A52900ADE7
      AD00000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEC6B500DEBDB500DEBDB500DEBDAD00EFDED6000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A000094000000000000BDB59C00A5A58C0094948C006B63
      6300424242004A4A420052525200BDBDBD00D6E7E7009C949C0094847B009484
      7B00292929005A5A5A0029292900212121006B6B6300736B6B006B6B6B006B6B
      6B006B6B6B006B6B6B0084848400B5B5B500E7D6D60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009831000000000000000000000000
      00000000000000000000000000000000000000000000A5420800A54A0800A542
      0800A5420800B5390800298C100052CE6B0031CE5A0031CE6B0021BD4A005ACE
      6B0000000000BD633100A53900009C3100009C310000AD2900004263000073D6
      840029CE5A0010B5290042B54200000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500EFDED600009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A0000940000000000007BADB5004A4A4A00313129004242
      4200524A4A00525252005A5A5A00BDB5AD00E7DED6009C949400847B6B00BDB5
      AD00635A5200101010001010100010080800736B52007B6B5200736B5A007373
      6B006B6B6B006B6B6B006B6B6B007373730084848400BDBDB500EFDED6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C0500000F867000098310000000000000000
      00000000000000000000000000000000000000000000AD521000D66B0000D66B
      0000D66B0000DE630000847B000052D673005ADE840029CE630018BD39008CDE
      9C00E7B5AD00AD4A0000CE630000C65A0000BD520000CE420000317B000073D6
      8C0029CE6300009C000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500EFDED600009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      000000940000009400000094000000000000B5D6DE0063635A00423939004A4A
      4200525252005252520063636300BDB5AD00DEDED6009C9494007B736300ADA5
      9C00E7DEDE00ADA5A50039393900080808007B6B5200A59C84007B735A007363
      4A006B6B63006B6B6B00636363004A4A4A00525252004A4A4A006B6B6B00CEC6
      C600EFDED6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000C0500000F8670000C0500000C0500000983100000000
      00000000000000000000000000000000000000000000B55A2100D66B0000CE6B
      0800CE6B0800D66B0000BD42080008B529009CE7B50029CE630021C64A005AD6
      7300000000009C310800AD420000A5310000AD2100006B4A000018B529005ADE
      8C0031CE6B00089C080000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500EFDEDE00EFDED600EFDE
      D600EFDECE00EFDECE000094000063FF9C005AF78C0029CE4A0000940000BDA5
      9C0000000000000000000000000000000000D6CEC6008C8484006B6363005252
      52005A5A5A005A5A5A006B6B6B00BDBDB500DED6D6009C9C940084736B00847B
      7300ADA59C00C6BDB50063635A000008080029292100736B5A00A59C8400948C
      73008C7B6B00948C84004A4A4200181818005252520094949400393939006363
      630084848400D6C6C60000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000068F
      1800057A1200057A1200057A1200057A1200057A1200057A1200057A1200057A
      1200057A1200000000000000000000000000C050000000000000000000000000
      00000000000000000000000000000000000000000000B5632900D6730800D673
      1000D6731000CE6B1000C65A390063D67B008CDE9C0039D66B0039D66B0010AD
      2900A5EFB500B56363008408000063390000217B080010BD310052DE840031CE
      630039D6730008A5100000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DECEC600DECEC600DECEC600DECE
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE000094000063FF9C005AF7940031CE520000940000BDA5
      9C0000000000000000000000000000000000D6CEC6008C848400847B7B008484
      8400848484007B7B84009C9C9C00CEC6C600DED6CE00A59C9400847B6B008C84
      7B008C7B730094847B00524A4A00000810000008000000080000292921006B63
      5A0094847300B5A59400A5948C0042423900636B6B00D6D6D6004A4A4A004242
      4200525252004A4A4A00ADA5A500000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000006A1
      16002CBB660006A1160006A1160006A1160006A1160006A1160006A1160006A1
      1600057A1200000000000000000000000000C050000000000000000000000000
      00000000000000000000000000000000000000000000BD6B3100D67B1800D673
      1800D67B1800CE6B1000D67B5A000000000039C65A007BE7A50031D66B0039D6
      6B0018BD390000BD290000BD290010C6390029CE520039DE730039D66B0031D6
      6B0039D66B0018B5390084D684000000000000000000000000000000000094E7
      940031B531009CE79C0000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE00009400006BFFAD0063FFA50039D65A0000940000BDA5
      9C0000000000000000000000000000000000CEC6BD0084847B007B7B7B00948C
      8C00A59C9C00C6BDBD00E7DEDE00D6D6CE00D6D6CE00A59C9400847B6B008C84
      7B008C847B009C8C840052524A00000810000008000000080000000800000008
      0000212921006B635A00A5948C00635A52004A4A4A00A5A5A500313131005A5A
      5A00BDBDBD0042424200B5ADAD00000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000006A1
      16002CBB66002CBB66002CBB66002CBB66002CBB66002CBB66002CBB66002CBB
      6600057A1200C0500000C0500000C0500000C050000000000000000000000000
      00000000000000000000000000000000000000000000BD733900DE842100D67B
      2100D67B2100D67B2100B55A29000000000029C65200A5EFBD0031D66B0042DE
      730042DE7B0042DE7B0042DE7B0042DE7B0039DE730039D66B0039D66B0039D6
      6B0039D66B0039D66B0010A51000000000000000000000000000A5E7A50018A5
      180063D684000094000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500DEBD
      AD00DEBDAD00EFDECE000094000000940000009400000094000000940000BDA5
      9C0000000000000000000000000000000000D6CEC600CECEC600CEC6C600BDB5
      AD00B5ADA500C6BDB500CEC6BD00CECEC600DED6CE00AD9C9C00847B73009484
      7B0094847B009C8C84004A524A00000810000010000000100000000800000008
      0000000800000008000018292100292929001818180031292900212121006B6B
      6B00CECECE0042424200E7D6CE00000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000006A1
      160006A1160006A1160006A1160006A1160006A1160006A1160006A1160006A1
      1600068F18000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6733900DE8C3100DE84
      2900DE842900DE842900CE732100C663290073A54A006BDE8C005AE78C0039DE
      730042DE730042DE730042DE730042DE730042DE730039DE730039D6730039D6
      6B0039D66B0039D6730029C65A0008A510004AC64A0039BD390000A5000039CE
      630029CE5A0010A5210094CE9400000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDED600EFDECE00EFDED600FFFFF700FFFFF700FFF7EF00BDA5
      9C0000000000000000000000000000000000D6D6CE00DED6D600D6CECE00D6CE
      C600DED6CE00DEDED600E7DEDE00EFE7E700E7DEDE00ADA59C00736B63009484
      7B00948C7B009C8C84004A524A00000810000010000000080000001010000010
      1000000800000010080000294200001810000010080010181800292929003129
      29005A5A5A004A424200EFDED600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009831000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C67B3900E7944200DE8C
      3100DE8C3100DE843100DE8C3100DE842900CE6B180010C64A009CF7BD0039DE
      730042DE7B0042DE7B0042DE7B0042DE730042DE730042DE730042DE730039DE
      730039D6730039D66B0039D6730039D66B0029C6520029C6520031CE6B0031CE
      630031CE630021BD4A0039AD3900000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      BD00DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000DED6D600E7DEDE00EFEFE700F7EF
      EF00EFEFE700D6D6D600BDBDB50094948C0084847B00A59C9400736B63008C84
      7B009C948400A5948C0052524A00000810000010080000080000002129000863
      9400000800000010000000426B00002931000008000000080000001010000810
      10000810180010080800635A5A00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C0500000F867000098310000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C67B4200E79C5200DE8C
      3900DE8C3900DE8C3900DE8C3900DE8C3100F784310042AD31009CEFB50042E7
      7B0042E77B004AE77B004AE77B0042E77B0042DE7B0042DE7B0042DE730042DE
      730042DE730039D6730039D66B0039D66B0039D66B0039D6730031D6730029C6
      520010AD2100089C080073CE7300000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7EF00FFF7EF00FFFFEF00F7E7D600845A
      4A0000000000000000000000000000000000DEDED600D6D6D600B5ADAD007B7B
      7B005A5A5A004A424200524A4A006B635A00635A52009C949400A59C94007B73
      6B0052525200847B7B00525A520000081000001008000008000000212100089C
      FF00004A6B000018100008639C00086BB500085A9C0000314A00000800000010
      1000001021000010180029292900000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C050
      0000F8670000C0500000C0500000983100000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6844200EFA56300E794
      4200E7944200E7944200E7944200E7943900EF8C3900AD94310042D67B0084EF
      A50042E77B004AE77B004AE77B004AE77B004AE77B004AE77B0042DE7B0042DE
      730042DE730042DE730039D6730039D6730039D66B0021BD420008A5100031B5
      310094DE94000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00F7E7DE008463
      4A0000000000000000000000000000000000A59C9C0018181800080808000808
      080021181800313129004A423900635A52006B6B6300A59C9400C6BDB5007B73
      730031292900313131004A524A000008100000100800000800000018180008A5
      F7000894E700086BAD0008A5FF000894FF000894FF000894FF00084A8C000010
      100000101800081021001821290000000000000000000000000000000000068F
      1800057A1200057A1200057A1200057A1200057A1200057A1200000000000000
      000000000000C050000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CE844200EFB57300E79C
      4A00E79C4A00E79C4A00E7944A00E7944200E7944200F78C390010BD4200B5FF
      CE0042EF7B004AEF84004AE784004AE784004AE77B004AE77B004AE77B0042E7
      7B0042DE730042DE730042DE730039D66B0010A518006BCE7300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00E7CECE00E7D6CE00E7CECE00DECE
      CE00DECECE00DECECE00DECEC600DECEC600DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEBDAD00DEBDAD00E7C6B500FFF7EF00FFF7F700F7E7DE008463
      520000000000000000000000000000000000A59C9C0031313100312929002929
      290031313100424242005A5A52007B7B7300847B7B00ADA59C00847B73006B63
      630039393900313131004A4A4A00000810000010080000100000000800000073
      A50008B5FF00088CDE0000527B00002939000021290000426B000884F7000029
      4A000010100008181800182121000000000000000000000000000000000006A1
      16002CBB660006A1160006A1160006A1160006A11600057A1200000000000000
      000000000000C050000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CE844200F7BD7B00EF9C
      5200EFA55200E79C5200E79C5200E79C4A00E7944A00F794420073A5390084E7
      A50063F794004AEF840052EF84004AEF84004AEF84005AEF8C005AEF8C0042E7
      7B0042DE7B0042DE730042DE7B0029C64A006BCE730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECECE00DECECE00DECE
      C600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6B500DEBDB500DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7F700F7E7D6008463
      4A0000000000000000000000000000000000ADADAD0031313100312931002929
      2900313131004A42420063636300736B6B008C8C8C00BDB5B500736B63004242
      4200424242005A525A004A525200000810000010080000100800000800000018
      1800089CDE000894DE00002129000000000000293900004A730000315A000831
      52000810100008181800182121000000000000000000000000000000000006A1
      16002CBB66002CBB66002CBB66002CBB66002CBB6600057A1200C0500000C050
      0000C0500000C050000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CE8C4200F7BD8C00EFA5
      5A00EFA56300EFA55A00EFA55A00EFA55A00E79C5200EF9C4A00D694420021CE
      6300ADFFCE004AF7840063F794008CF7B50073E79C0052D6730094E7AD0094F7
      B50042E7730042DE7B0042DE7B0042DE730008AD180084DE8C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECECE00DECECE00DECE
      C600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6B500DEBDB500DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFFFF700FFFFF700F7E7DE008463
      520000000000000000000000000000000000ADADAD005A5A5A00636363008C8C
      84009C949400B5ADAD00C6BDBD00C6BDBD00CEC6C600CEC6BD00C6B5B500A59C
      9400736B63007B6B6B00525A5200000810000010080000100800001008000008
      000000394A0008ADFF00088CDE00086394000894F70008A5FF00004273000010
      10000818180008181800212921000000000000000000000000000000000006A1
      160006A1160006A1160006A1160006A1160006A11600068F1800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D68C4200F7C69400EFAD
      6300EFAD6300EFAD6300EFA56300EFA55A00EFA55A00E79C5200FF944A0031B5
      4200B5FFD60073EFA5004AD67B0010B539005A9C2100AD73080000AD2100BDFF
      D60042E7730042E77B0042DE730042DE730042DE7B0010AD2100A5EFAD000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      520000000000000000000000000000000000DECEC600CEBDB500C6B5AD00BDAD
      A500B5AD9C00B5AD9C00B5ADA500BDB5AD00C6BDB500CEC6C600DED6CE00E7DE
      DE00D6CECE00B5A59C0039393100000810000010080000100800001008000010
      080000080000006B94000894E700088CDE0008ADFF000894EF0008395A000810
      1000081818000818100021292100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D6944A00FFE7C600FFD6
      B500FFDEB500FFD6B500FFCEA500F7B57300EFA55A00EFA55A00F79C52009CA5
      4A0000CE52004AAD3900AD9C3900F79C5A00F78C4200BD8C290031CE630094F7
      BD0042E77B004AE77B0042DE7B0042DE730042DE7B0031CE63004ACE52000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      8400000000000000000000000000000000000000000000000000DECEC600CEBD
      AD00BDADA500B5A59C00BDADA500BDB5AD00ADA59C009C9494007B848400525A
      5200393939001021180000100800001018000010080000100800001008000010
      080000100800001810000073A500088CD600086BA50000213100081010000818
      1800081818001018100021292100000000000000000000000000000000000000
      000000000000000000000013AB00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000013AB00000000000000
      00000000000000000000000000000000000000000000EFA55200EF9C4200EF9C
      3900EF943900E7943900CE843100DEA57300F7AD6B00EFA55A00EF9C5200F794
      4A00EF944200E7732900DE8C5A00D6945A00D6845A008C9442005ADE840084F7
      AD0042E77B004AE77B0042DE7B0042DE730042DE730031CE63004ACE4A000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EFD6CE00CEBDB500292921001018080000100800000808000008
      0800000810000010180000102100001018000010080000100800001008000010
      0800001008000010100000314A00002139000008100008101800081821000818
      1800081810001018100021292100000000000000000000000000000000000000
      0000000000000013AB002743FF000013AB000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000013AB002743FF000013AB000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C67B2900F7B56B00EFA56300EFA55A00E79C
      5200DE8C3900C67B4200EFCEB5000000000000000000C6D6AD0031CE5A00B5FF
      CE0042E77B004AE77B004AE77B0042E77B0042DE7B0010B52900A5EFA5000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D6C6C600081008000810100008181800081821000818
      2100101821001818210021182100291818002118180010181000081010000010
      1000001010000010180000425A00002131000810180008182100081818000818
      1800101810001018100029292100000000000000000000000000000000000000
      00000013AB002743FF001335FB000115CF000013AB0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000013AB002743FF001335FB000115CF000013
      AB00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFAD5A00E7A56300F7B57300EFAD6300EFA55A00EF9C
      5200DE944200C67B4200000000000000000000000000000000005ADE73006BD6
      840084EFAD0052EF840042DE730029C6520010AD210084E78400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFD6CE00737373003131310021181800311818003918
      1800422118004221180042211800422118004221210042212100392118003118
      1800181818001010180000213100001829000010180008181800081810001018
      1000101810001818100029292100000000000000000000000000000000000013
      AB002743FF001335FB001335FB001335FB000115CF000013AB000013AB000013
      AB000013AB000013AB000013AB000013AB000013AB000013AB000013AB000013
      AB000013AB000013AB000013AB002743FF001335FB001335FB001335FB000115
      CF000013AB000000000000000000000000000000000000000000000000000000
      00000000000000000000DE9C5200FFC68C00EFAD6B00EFAD6300EFA55A00E79C
      5200E79C4A00CE732900EFCEAD000000000000000000000000000000000084E7
      940031CE4A0029C6390042CE52007BDE8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFD6CE00CEBDBD008C737300634A
      4A00422121003918180039181000421810004221180042211800422118004221
      1800422118004221210039181800291818001818180010181800081810001018
      1000101810001818100029292100000000000000000000000000000000000013
      AB002743FF001335FB001335FB001335FB001335FB001335FB001335FB001335
      FB001335FB001335FB001335FB001335FB001335FB001335FB001335FB001335
      FB001335FB001335FB001335FB001335FB001335FB001335FB001335FB000115
      CF000013AB000000000000000000000000000000000000000000000000000000
      00000000000000000000DEA56300FFD6A500EFAD6300EFAD6300EFA55A00E79C
      5200E79C4A00D6843900E7AD7300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DEC6BD00BDADAD00949494006B636B003921210031181800311818003918
      1800392118003921180042211800422118004221180042211800392118003121
      1800211810001818100018181800000000000000000000000000000000000013
      AB000013AB000013AB000013AB000013AB000013AB000013AB000013AB000013
      AB000013AB000013AB000013AB000013AB000013AB000013AB000013AB000013
      AB000013AB000013AB000013AB000013AB000013AB000013AB000013AB000013
      AB000013AB000000000000000000000000000000000000000000000000000000
      00000000000000000000DE943900FFE7CE00F7C69400EFA55A00EF9C5200E79C
      4A00E7944A00D6843100EFBD8C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEC6C600AD9CA500847B7B00524A
      4A00291821003118180039212100391818003918180042211800422118005231
      21006B524A0073635A008C7B7300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFD6AD00DE943900EFBD9400F7DEBD00F7CEA500EFBD
      8400DE9C5200CE7B310000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EFD6
      CE00CEBDBD009C9494006B5A5A009C9CA500BDADAD00BDA59C00CEB5AD00DEC6
      BD00EFD6CE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEAD7300D68C4A00CE843900CE84
      3900DEA573000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000008080800080808000808080000000000000000000000
      00000000000000000000000000000000000000000000F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00FFDECE00FFDECE00FFDECE00FFDECE00FFDECE00FFDE
      CE00FFE7CE00F7DECE00EFD6C600EFD6C600EFDECE00F7DECE00FFE7D600FFE7
      D600FFE7D600FFE7D600FFE7D600FFE7D600FFE7D600FFE7D600FFE7D600FFE7
      D600FFE7D600FFE7D600FFE7D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000520018005200180052001800520018005200
      1800520018005200180052001800520018005200180052001800520018005200
      180052001800000084000000FF00D6D6FF000000FF0008080800520018005200
      18005200180000000000000000000000000000000000FFDECE00181010001810
      1000FFE7D600FFE7D600FFE7D600FFE7D600FFE7D600FFE7D600FFE7D600FFE7
      D600FFE7D600EFD6C600DECEBD00DECEBD00DECEC600EFDECE00F7E7D600FFE7
      D600FFEFD600FFEFDE00FFEFDE00FFEFDE00FFEFDE00FFEFDE00FFEFDE00FFEF
      DE00FFEFDE00FFEFDE00FFEFDE00000000000000000000000000000000009CDE
      AD0031BD4A0029BD420021B5420021B5390021B539005AC66B00000000000000
      0000000000000000000000000000000000000000000063C66B0021AD310021AD
      290029AD310031B5390039B5390039B5420042B542004ABD4A0052BD52005ABD
      5A00A5DEA500000000000000000000000000000000000000000000000000EFC6
      A500D68C4200D6843900CE843100CE7B3100CE7B3100D69C6300000000000000
      00000000000000000000000000000000000000000000CE946300B5632900B563
      2900B5633100B5633900B56B3900B56B4200B56B4200BD734A00BD735200BD7B
      5A00DEB5A5000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FF8CAD00FF8CAD00FF8CAD00FF8C
      AD00FF8CAD00FF8CAD00FF8CAD00FF8CAD00FF8CAD00FF8CAD00FF8CAD00FF8C
      AD00000084000000FF00D6D6FF00D6D6FF000000FF0008080800FF8CAD00FF8C
      AD005200180000000000000000000000000000000000FFDECE00181010001810
      1000FFE7D600FFE7D600FFE7D600FFE7D600FFE7D600FFE7D600FFE7D600F7DE
      CE00E7D6C600D6CEC600DED6D600D6CEC600CEC6B500D6C6BD00E7D6C600F7DE
      CE00F7E7D600FFEFD600FFEFDE00FFEFDE00FFEFDE00FFEFDE00FFEFDE00FFEF
      DE00FFEFDE00FFEFDE00FFEFDE00000000000000000000000000000000007BD6
      940031CE630031CE6B0031CE6B0031CE6B0031D66B0018B53900000000000000
      0000000000000000000000000000000000008CE79C0018B5310021C6520021C6
      520021BD4A0021BD4A0021BD420018B5420018B5390018B5310018B5310010AD
      210052BD5200000000000000000000000000000000000000000000000000E7BD
      8C00DE8C3900DE842900DE842900DE843100E78C3100CE732900000000000000
      000000000000000000000000000000000000E7BD9400C66B1800DE7B1800DE7B
      1800D67B1800D67B1800D6731000D6731000CE6B1000CE6B0800CE6B0800BD5A
      0000BD7352000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FFD6E700FFD6E700FFD6E700FFD6
      E700FFD6E700FFD6E700FFD6E700FFD6E700FFD6E700FFD6E700FFD6E7000000
      84000000FF00D6D6FF00D6D6FF000000FF000000BD0008080800FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFDED600181010001810
      1000FFE7D600FFE7D600FFE7D600FFE7D600FFE7D600F7DECE00EFD6CE00DECE
      BD00D6CEC600DEDEDE00E7E7E700DED6D600D6CECE00CEC6BD00CEC6B500DECE
      BD00EFDECE00F7E7D600FFEFD600FFEFDE00FFEFDE00FFEFDE00FFEFDE00FFEF
      DE00FFEFDE00FFEFDE00FFEFDE00000000000000000000000000000000007BD6
      8C0042CE6B0031CE6B0031CE630031D66B0021C64A005ACE6B00000000000000
      0000000000000000000000000000000000009CE7A50031BD4A006BDE940021C6
      4A0021C64A0021BD4A0021BD4A0021BD4A0021BD420018B5420018BD390010B5
      31004AB54A00000000000000000000000000000000000000000000000000E7B5
      8400DE944200DE8C3100DE8C3100DE8C3100D6842900D69C6300000000000000
      000000000000000000000000000000000000EFC6A500C67B3900E7AD6300D67B
      1800D67B1800D67B1800D67B1800D6731000D6731000D6731000D6731000CE63
      0800BD734A000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FFD6E700F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00000084000000
      FF00D6D6FF00D6D6FF000000FF000000BD0008080800F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFDED600181010001810
      10001810100018101000FFE7D600FFE7D600F7DECE00E7D6C600DECEBD00D6D6
      CE00DEDEDE00DEDED600D6CECE00DEDEDE00DEDEDE00D6D6D600D6CECE00CEC6
      BD00D6C6BD00DED6C600EFDECE00F7EFD600FFEFDE00FFEFDE00FFEFDE00FFEF
      DE00FFF7DE00FFF7DE00FFF7DE000000000000000000000000000000000073D6
      8C004ACE730031D66B0031D66B0031CE6B0031BD4A0000000000000000000000
      0000000000000000000000000000000000000000000029B539008CDEA5006BD6
      8C0021C6520029C6520021BD4A0021BD4A0021BD420021BD420021BD420018B5
      310042B54200000000000000000000000000000000000000000000000000E7B5
      7B00DE944A00DE8C3100DE8C3900DE8C3900CE8C420000000000000000000000
      00000000000000000000000000000000000000000000C6733900E7B58C00E7A5
      6300D67B1800D67B2100D67B1800D6731800D6731800D6731000D6731000CE6B
      0800B56B42000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FFD6E700F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00000084000000FF00D6D6
      FF00D6D6FF000000FF000000BD0008080800F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600181010001810
      1000FFE7D600FFE7D600F7DECE00EFD6C600DECEBD00D6CEC600DED6D600E7DE
      DE00DED6D600C6BDBD00CECECE00DEDED600DEDEDE00E7DEDE00DED6D600D6D6
      D600CEC6C600CEC6BD00D6CEBD00E7DECE00F7EFD600FFEFDE00FFF7DE00FFF7
      DE00FFF7DE00FFF7DE00FFF7DE00000000000000000000000000000000006BD6
      840052D67B0039D66B0039D6730029C65A0084E7940000000000000000000000
      00000000000000000000000000000000000000000000A5E7AD0042C652008CE7
      AD0021C6520029C6520029C6520021BD4A0021BD4A0021BD420021BD420018B5
      390039B53900000000000000000000000000000000000000000000000000E7B5
      7B00E79C5A00DE8C3900E78C3900D6843100EFBD8C0000000000000000000000
      00000000000000000000000000000000000000000000EFC6A500CE844A00EFBD
      8C00D67B1800D67B2100D67B2100D67B1800D67B1800D6731800D6731000CE6B
      1000B56339000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FFD6E700F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00000084000000FF00D6D6FF00D6D6
      FF000000FF000000BD0008080800F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600181010001810
      10001810100010101000DECEC600DECEC600D6D6D600DEDEDE00D6D6CE00CECE
      C600CECEC600E7DED600FFEFDE00F7EFDE00E7E7DE00E7E7DE00DEDEDE00DEDE
      DE00DEDEDE00D6D6CE00CEC6C600D6CEBD00DED6C600EFE7D600F7EFDE00FFF7
      DE00FFF7DE00FFF7DE00FFF7DE00000000000000000000000000000000006BCE
      7B0063DE840039D6730042DE730029C65A008CE79C0000000000000000000000
      00000000000000000000000000000000000000000000ADEFB50039BD4A0073DE
      940029C65A0029C65A0029C6520021C6520021C64A0018BD420018BD420018BD
      420031AD3100000000000000000000000000000000000000000000000000DEAD
      7300E7A56300E7943900E7944200D6843100EFC69C0000000000000000000000
      00000000000000000000000000000000000000000000EFCEB500C67B4200EFAD
      6B00DE7B2100DE842100DE7B2100D67B1800D6731000D6731000D6731000D673
      1000B56331000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FFD6E700F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00000084000000FF00D6D6FF00D6D6FF000000
      FF000000BD0008080800F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600181010001010
      10001010100010101000D6D6D600DEDEDE00D6D6CE00C6BDBD00C6C6C600E7DE
      D600FFF7DE00FFF7CE00FFF7CE00FFEFCE00FFEFCE00FFEFDE00F7EFE700DEDE
      DE00E7DEDE00EFE7E700DEDEDE00D6D6CE00CEC6BD00D6C6BD00E7D6C600EFE7
      D600FFEFDE00FFF7DE00FFF7E7000000000000000000000000000000000063CE
      7B006BDE8C0039DE730042DE730039D66B004AC6630000000000000000000000
      000000000000000000000000000000000000000000005AD66B005ACE730031CE
      6B0031CE630031CE630039C6630052CE6B007BD68C009CE7B50052CE730018BD
      420021AD2900000000000000000000000000000000000000000000000000DEAD
      7300E7AD6B00E7944200E7944200DE944200D69C5A0000000000000000000000
      00000000000000000000000000000000000000000000DE946300D6945A00DE8C
      3100DE842900DE8C2900D6843900D68C5200DEAD7B00EFC69C00E7944A00D673
      1000B55A29000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FFD6E700F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00848484000000FF00D6D6FF00D6D6FF000000FF000000
      BD0008080800F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600F7DECE00DECE
      C600D6CECE00DEDEDE00DED6D600CEC6C600C6BDBD00D6D6D600F7EFDE00FFF7
      D600FFF7CE00FFF7CE00FFF7CE00FFEFCE00FFE7C600FFE7BD00FFE7C600F7EF
      DE00EFE7E700E7DEDE00E7E7E700E7E7DE00D6D6D600CECEC600CEC6BD00DED6
      C600EFE7D600FFF7DE00FFF7E700000000000000000000000000000000005ACE
      730073E7940039DE730042DE730042DE7B0029C652005ACE7300000000000000
      0000000000000000000000000000000000007BDE840018B5310042D6730031D6
      6B0029C65A0010AD21005ACE63007BDE840063CE630010AD21006BCE7B0029C6
      520029AD3100000000000000000000000000000000000000000000000000E7AD
      6B00EFB57B00E7944200E7944A00E79C4A00D6843100DEA56300000000000000
      000000000000000000000000000000000000E7AD7B00C66B2100E7944200DE8C
      3100D67B2900B55A1800D6946300DEA57B00D6946300B55A1800D69C6B00DE7B
      2100B56331000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FFD6E700F7FFFF00F7FFFF00F7FF
      FF00F7FFFF0084848400C6C6C600F7FFFF00D6D6FF000000FF000000BD000808
      0800F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600EFD6CE00DEDE
      D600DEDEDE00D6CECE00C6BDBD00CECEC600EFEFDE00FFF7DE00FFF7D600FFF7
      CE00FFF7CE00FFF7CE00FFEFCE00FFEFCE00FFE7C600FFE7C600F7DEBD00EFD6
      BD00F7DEC600F7EFDE00EFE7E700E7E7E700EFE7E700E7DEDE00DED6D600D6D6
      C600E7E7CE00FFF7DE00FFF7E700000000000000000000000000000000005ACE
      73007BE79C0042DE730042DE7B0042DE7B004AE77B0031CE630021BD420029C6
      42004AD65A004AD6630039CE4A0018B5310029C64A0039D6730039D66B0039D6
      6B0018AD2100000000000000000000000000000000000000000042C64A0018AD
      2100A5E7A500000000000000000000000000000000000000000000000000DEAD
      6300EFBD8400E7944A00E79C4A00E79C4A00EF9C5200DE8C4200CE7B3100C684
      3900DE9C5200DE9C5A00D6844200C66B2100CE7B2900E7943900E78C3900DE8C
      3100BD6321000000000000000000000000000000000000000000CE7B4A00BD5A
      1800E7C6A5000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000080808000808080008080800080808000808
      080084848400C6C6C600F7FFFF00C6C6C600848484000000BD0008080800F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600EFDED600DEDE
      DE00CECEC600CEC6C600E7DED600FFF7DE00FFFFD600FFF7CE00FFFFCE00FFF7
      CE00FFF7CE00FFEFCE00FFEFCE00FFEFCE00FFE7C600F7DEC600F7DEC600EFDE
      BD00EFD6BD00E7D6B500EFDECE00EFE7E700EFE7E700EFEFEF00EFE7E700E7DE
      DE00EFE7D600FFF7DE00FFFFE7000000000000000000000000000000000052CE
      6B0084EFA50042E77B0042E77B0042E77B0042DE7B004AE77B004AE77B004AE7
      7B0042DE730042DE730042DE7B0042DE7B0042DE730039D6730039D6730021BD
      4A0084DE8C000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DEA5
      6300EFBD8C00E79C4A00E79C5200E79C5200E79C5200EF9C5200EF9C5200EF9C
      5200E79C4A00E7944200E79C4A00E79C4A00E7944200E7943900E7944200CE73
      2900E7AD84000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000008080800080808007B7B7B001818180018181800181818001818
      18006363630008080800C6C6C600848484008484840008080800F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600F7E7D600DED6
      D600DEDED600F7F7DE00FFF7D600FFF7CE00FFF7CE00FFF7D600FFF7CE00FFF7
      CE00FFF7CE00FFEFCE00FFEFCE00FFE7CE00FFE7C600F7DEC600F7DEC600EFDE
      C600EFD6BD00E7D6BD00E7D6BD00E7D6BD00F7E7DE00EFEFE700EFEFEF00EFE7
      DE00F7EFDE00FFF7E700FFFFE700000000000000000000000000000000004ACE
      6B008CEFAD0042E77B004AE77B004AE77B004AE77B004AE77B0042E77B0042DE
      7B0042DE7B0042DE7B0042DE730042DE730039DE730039D6730042DE730018B5
      3100000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DEA5
      5A00EFC69400EF9C5200EFA55200EFA55200EF9C5200E79C5200E79C5200E79C
      5200E79C4A00E79C4A00E79C4A00E7944A00E7944200E7944200E7944200C66B
      2100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484007B7B7B007B7B7B00FFD68C00FFD68C00FFD68C00FFD68C00FFD6
      8C007B7B7B0018181800080808008484840008080800F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600FFE7D600F7E7
      DE00F7EFE700EFE7CE00F7EFCE00FFF7D600FFF7D600FFF7D600FFEFD600FFEF
      D600FFEFCE00FFEFCE00FFE7CE00FFE7CE00F7E7C600F7DEC600EFDEC600EFDE
      C600EFDEC600EFDEC600EFD6C600E7D6BD00DECEBD00EFE7DE00EFE7E700EFE7
      D600FFF7E700FFFFE700FFF7E700000000000000000000000000000000004AC6
      6B0094EFB50042E77B004AE784004AE77B004AE77B004AE77B004AE77B004AE7
      7B004AE77B0042DE7B0042DE7B0042DE730042DE730042DE730042DE7B0018B5
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DEA5
      5A00F7CE9C00EFA55200EFA55A00EFA55A00EFA55A00EFA55A00EFA55200E79C
      5200E79C5200E79C5200E79C4A00E79C4A00E7944A00E7944200E79C4200BD6B
      2100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      84007B7B7B00FFD68C00FFFF8C00FFFF8C00FF6B8C00FFD6E700FFF7D600CECE
      CE00FFD68C007B7B7B001818180008080800F7FFFF00F7FFFF00FF4A7300F7FF
      FF00FF4A7300F7FFFF00F7FFFF00FF4A7300FF4A7300F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600FFE7D600F7E7
      D600E7DECE00E7DECE00E7D6CE00EFDECE00F7E7CE00FFEFCE00FFEFCE00FFEF
      CE00FFE7CE00F7E7CE00F7E7CE00EFDECE00EFDEC600EFDEC600E7D6C600E7D6
      C600E7D6C600DED6C600DECEBD00DECEC600DED6C600DECEC600D6D6C600EFE7
      D600FFF7E700FFF7E700FFF7E7000000000000000000000000000000000042C6
      63009CF7BD004AEF7B0052EF84004AEF84004AEF84004AE784004AE784004AE7
      7B004AE77B004AE77B0042E77B0042DE7B0042DE730042DE730042DE7B0018B5
      3100000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DEA5
      5200F7CEA500EFA55A00EFA56300EFA55A00EFA55A00EFA55A00EFA55A00EFA5
      5A00EFA55200E79C5200E79C5200E79C4A00E79C4A00E7944A00E79C4A00C66B
      2100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      84007B7B7B00FFFF8C00FFFFD600FFFFD600FF6B8C00FFD6E700FFF7D600FFF7
      D600FFF7D600FFD68C007B7B7B0018181800F7FFFF00FF4A7300F7FFFF00F7FF
      FF00FF4A7300F7FFFF00FF4A7300F7FFFF00F7FFFF00FF4A7300FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600FFE7D600F7E7
      D600E7D6CE00DED6CE00DED6C600DED6CE00E7D6CE00E7DECE00E7DECE00EFDE
      CE00EFDECE00E7DEC600E7D6C600DED6C600DECEBD00DECEBD00D6CEBD00D6CE
      BD00D6CEBD00D6C6BD00D6C6BD00CEC6BD00CEC6BD00CEC6BD00CEC6BD00E7DE
      CE00F7EFDE00F7F7DE00FFF7E7000000000000000000000000000000000042C6
      6300A5F7C6004AEF840052EF840052EF840052EF840052EF84004AEF84004AE7
      84004AE77B004AE77B004AE77B0042E77B0042DE7B0042DE730042DE7B0021C6
      4A00A5E7AD000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DEA5
      5200F7D6AD00EFA56300EFAD6300EFAD6300EFAD6300EFA56300EFA55A00EFA5
      5A00EFA55A00EFA55A00EF9C5200E79C5200E79C4A00E79C4A00E79C4A00CE7B
      3100EFC6AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000848484007B7B
      7B00FFD68C00FFFFD600FFFFD600FFFFD600FF6B8C00FFD6E700FFFF2100FFF7
      D600FF6B8C00FFD68C00FFD68C001818180008080800F7FFFF00F7FFFF00F7FF
      FF00FF4A7300F7FFFF00FF4A7300F7FFFF00F7FFFF00FF4A7300FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600FFE7D600F7E7
      D600E7DECE00DED6C600DED6C600DED6CE00DED6CE00DED6CE00DED6C600DED6
      C600D6CEC600D6CEBD00D6C6BD00CEC6B500C6BDAD00C6BDAD00BDB5AD00BDB5
      AD00BDB5AD00BDB5AD00BDB5AD00BDB5A500BDB5A500BDB5AD00BDB5AD00D6CE
      BD00E7DED600EFEFDE00F7EFDE000000000000000000000000000000000039C6
      5A00ADFFCE004AEF840052EF8C0052EF8C0052EF840052EF840052EF840052EF
      84004AEF84004AE784004AE77B004AE77B0042E77B0042DE7B0042DE7B0039D6
      6B0031BD4200000000000000000000000000000000000000000073DE8400A5EF
      AD0000000000000000000000000000000000000000000000000000000000DE9C
      4A00FFD6BD00EFAD6300EFAD6B00EFAD6B00EFAD6300EFAD6300EFAD6300EFA5
      6300EFA55A00EFA55A00EFA55A00EF9C5200E79C5200E79C4A00E79C4A00DE94
      4200CE7B39000000000000000000000000000000000000000000E7AD7B00F7CE
      A500000000000000000000000000000000000000000000000000848484007B7B
      7B00FFFF2100FFFFD600FFFFD600FFFFD600FF6B8C00FFD6E700FFF7D600FFFF
      2100FFFF2100FFF7D600CECECE001818180008080800F7FFFF00F7FFFF00F7FF
      FF00FF4A7300F7FFFF00F7FFFF00FF4A7300FF4A7300F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600FFE7D600F7DE
      CE00E7D6CE00DED6C600DED6C600DED6CE00DED6CE00DED6C600DECEC600D6CE
      BD00CEC6B500BDB5AD00B5ADA500B5ADA500ADA59C00A59C9400A59C9400A59C
      9400A59C9400A59C9400A59C9400A59C9400A59C9400A59C9400A59C9400BDB5
      AD00D6CEC600E7DED600EFEFDE000000000000000000000000000000000031C6
      5A00B5FFCE0052F78C005AF78C005AF78C0052F78C0052EF8C0052EF840052EF
      840052EF84004AEF84004AE784004AE77B004AE77B0042E77B0042DE7B0042DE
      7B0031CE5A0021B539006BD67B0084DE940042CE520018BD390029C65A0018BD
      3900B5EFBD00000000000000000000000000000000000000000000000000DE9C
      4200FFDEBD00F7AD6B00F7AD6B00EFAD6B00EFAD6B00EFAD6B00EFAD6300EFAD
      6300EFA56300EFA55A00EFA55A00EFA55A00EF9C5200E79C5200E79C4A00E79C
      4A00DE8C3900C6733100E7AD7300EFBD8C00DE8C4A00CE732100D6842900CE73
      2100F7D6B5000000000000000000000000000000000000000000848484007B7B
      7B00FFFF2100FFFF2100FFFFD600FFFFD600FF6B8C00FFD6E700FF6B8C00FFF7
      D600FFFF2100FFFF2100FFD68C001818180008080800F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600FFE7D600F7DE
      CE00DED6C600DED6C600DED6C600DED6CE00DED6CE00DED6C600D6CEC600CEC6
      BD00BDB5AD00636363007B7B73007B7B73007B7B73007B7B73006B6B6B006B6B
      6B006B6B6B006B6B6B006B6B6B006B6B6B006363630063636300636363006363
      630052524A00D6D6C600E7E7D6000000000000000000000000000000000031C6
      5200B5FFCE0052F78C0052F78C0052F78C0052F78C0052F78C0052F78C0052EF
      8C0052EF840052EF84004AEF84004AE784004AE77B004AE77B0042DE7B0042DE
      730042DE7B0042DE7B0031CE630029CE5A0031CE630039D6730039D66B0021BD
      4A0094DE9C00000000000000000000000000000000000000000000000000DE9C
      4200FFDEC600F7AD6B00F7B56B00F7AD6B00F7AD6B00F7AD6B00EFAD6B00EFAD
      6B00EFAD6300EFA56300EFA55A00EFA55A00EFA55A00E79C5200E79C5200E79C
      4A00E79C4A00E79C4A00DE8C3900D6843100DE8C3900E78C3900E78C3100CE7B
      2900E7BD9C000000000000000000000000000000000000000000848484007B7B
      7B00FFFFD600FFFFD600FFFFD600FFFFD600FF6B8C00FFD6E700FF6B8C00FFF7
      D600FFF7D600FFFF2100FFD68C007B7B7B0008080800F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFE7D600FFE7D600EFDE
      CE00DED6C600DED6C600DED6C600DED6CE00DED6CE00DED6C600D6CEBD00C6BD
      B500B5ADA50063636300BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00ADAD
      AD00ADADAD00ADADAD00ADADAD00A5A5A500A5A5A500A5A5A500A5A5A5008C8C
      8C0042424200CEC6BD00E7DED6000000000000000000000000000000000029C6
      5200C6FFDE009CFFBD009CFFBD0094FFBD0094FFB50084FFAD0073F79C0052F7
      8C0052EF8C0052EF840052EF84004AEF84004AE77B004AE77B004AE77B0042DE
      7B0039DE730039DE6B0031D66B0031D66B0031D66B0031D6630031CE630021BD
      4200A5E7AD00000000000000000000000000000000000000000000000000DE9C
      4200FFE7CE00FFD6AD00FFCEAD00FFCEA500FFCEA500F7C69C00F7BD8400EFAD
      6B00EFAD6B00EFAD6300EFA56300EFA55A00EFA55A00EFA55200E79C5200E79C
      4A00E7944200E7943900E78C3900E78C3900DE8C3100DE8C3100DE8C3100CE7B
      2900E7C6AD000000000000000000000000000000000000000000848484007B7B
      7B00FFFFD600FFFFD600FFFFD600FFFF8C00FF6B8C00FFD6E700FFF7D600FFF7
      D600FFF7D600FFF7D600848484007B7B7B0008080800F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFEFD600FFE7D600EFDE
      CE00DED6C600DED6C600DED6CE00DED6CE00E7D6CE00DED6C600D6CEBD00C6BD
      AD00ADA59C0063636300F7EFEF00F7EFEF00E7E7E700DEDEDE00DEDEDE00E7E7
      E700DEDEDE00DEDEDE00C6C6C600BDBDB500BDBDB500ADADAD00A5A5A5008C8C
      8C0042424200C6BDB500DED6CE000000000000000000000000000000000031C6
      630042D66B0042D66B004AD6730052D673005AD67B005AD67B006BDE8C009CF7
      B50052F78C0052EF8C0052EF840052EF84004AE784004AE77B004AE77B004AE7
      7B0084EFAD00BDF7D600ADF7C60094EFB50084E7AD0073E79C006BDE940029BD
      4A0000000000000000000000000000000000000000000000000000000000E79C
      4A00E7AD5200E7AD5A00E7AD5A00E7AD6300E7AD6B00E7AD6B00E7B57B00F7CE
      A500EFAD6B00EFAD6B00EFAD6300EFA56300EFA55A00EFA55A00EFA55200EF9C
      5200F7BD8C00F7DEBD00F7D6AD00F7C69C00EFBD8400EFB57300EFAD6B00CE7B
      3100000000000000000000000000000000000000000000000000000000008484
      8400FFD68C00FFFFD600FFFFD600FFFFD600FF6B8C00FFD6E700FFF7D600FFF7
      D600FFF7D600FFD68C007B7B7B0008080800F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00FFD6E700FF8C
      AD005200180000000000000000000000000000000000FFEFD600FFE7D600EFDE
      CE00DED6C600E7D6C600E7D6CE00E7D6CE00E7DECE00DED6C600D6CEBD00C6BD
      AD00ADA59C0063636300F7EFEF00F7EFEF00C6DEC600C6DEC600DEDEDE004A4A
      4A0021212100212121004A4A4A0021211800212118004A4A4A00A5A5A5008C8C
      8C0042424200C6BDB500DED6CE00000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B5EFC60094DEA50031BD
      52006BFF9C0052EF8C0052EF840052EF84004AEF84004AE7840042DE730021BD
      420031BD4A0029BD4A0029BD420029BD420029BD4A0031BD4A0031BD4A0021BD
      3900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFDEBD00EFCE9C00DE94
      4200F7BD7B00EFAD6B00EFAD6300EFAD6300EFA55A00EFA55A00E79C5200CE84
      3100CE8C3900CE843900CE843100CE843100CE843900CE843900CE844200CE7B
      2900000000000000000000000000000000000000000000000000000000008484
      84007B7B7B00FFD68C00FFFF8C00FFFFD600FF6B8C00FFD6E700FFFF2100FFFF
      2100FF6B6B007B7B7B007B7B7B0008080800F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00FF4A7300520018005200180052001800520018005200
      18005200180000000000000000000000000000000000FFEFD600FFE7D600EFDE
      CE00E7D6C600E7D6C600E7D6CE00E7DECE00E7DECE00DED6C600D6CEBD00C6BD
      AD00ADA59C005A525200F7EFEF00F7EFEF00109C420063FF1000DEDEDE00E7E7
      E700DEDEDE00DEDEDE00C6C6C600BDBDBD00BDBDB500BDBDB500A5A5A5008C8C
      8C0042424200C6BDBD00DEDECE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B5EFC60021BD
      4A0063FF94005AF78C0052EF8C0052EF840052EF840052EF840021BD4A000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F7DEBD00D68C
      3100F7B57300EFAD6B00EFAD6B00EFAD6300EFA56300EFA56300D68431000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000848484007B7B7B007B7B7B00FFD68C00FFD68C00FFD68C00FFD68C00FFD6
      8C007B7B7B007B7B7B0008080800F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00FF4A7300F7FFFF00FFD6E700FFB5C600FF8CAD005200
      18000000000000000000000000000000000000000000FFEFD600FFE7D600EFDE
      CE00E7D6C600E7D6CE00E7DECE00E7DECE00E7DECE00DED6C600D6CEC600CEC6
      BD00BDB5AD005A5A5A00F7F7F700F7F7EF00F7F7EF00F7F7EF00F7EFEF00F7EF
      EF00E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700E7E7E700A5A5
      A50042424200CEC6C600E7DED600000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000031CE5A0063FF
      94005AFF94005AF78C0052EF8C0052EF840052EF840052EF840029C65200ADEF
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E79C4200F7B5
      7B00F7B57300F7AD6B00EFAD6B00EFAD6300EFA56300EFA56300D68C3900F7D6
      B500000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084848400848484007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B000808080008080800F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00FF4A7300FFD6E700FFB5C600FF8CAD00520018000000
      00000000000000000000000000000000000000000000FFEFD600FFE7D600EFDE
      CE00E7D6CE00E7D6C600E7D6C600E7DECE00EFDED600EFE7DE00EFE7E700E7E7
      DE00D6D6CE00BDBDAD005A5A5A00BDBDBD00D6D6CE00D6D6CE00D6CECE00D6CE
      CE00D6CECE00D6CECE00D6CECE00D6CECE00BDBDBD00BDBDB500BDBDB5004A4A
      4A00BDB5AD00D6D6CE00EFE7DE00000000000000000000000000000000000000
      000000000000000000000000000000000000000000007BEF9C0084EFA5005AFF
      94005AF794005AF78C0052F78C0052EF840052EF840052EF84004AE77B0031C6
      5200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFCE8C00F7C69400F7B5
      7B00F7B57300F7B57300EFAD6B00EFAD6300EFAD6300EFA56300EFA55A00DE94
      4200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000848484008484840084848400848484000808
      0800F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00FF4A7300FFB5C600FF8CAD0052001800000000000000
      00000000000000000000000000000000000000000000FFEFD600FFEFD600EFDE
      CE00E7DECE00EFE7DE00F7EFE700FFF7F700FFFFFF00FFFFFF00FFF7F700EFEF
      E700E7DED600CECEBD00B5B5A5005A5A5A00BDBDBD00C6C6C600C6C6C600C6C6
      C600C6C6C600BDBDBD00BDBDBD00BDBDBD00B5ADAD00B5ADAD004A4A4A00ADA5
      A500CEC6BD00E7DED600F7EFE700000000000000000000000000000000000000
      000000000000000000000000000000000000000000005AE77B00ADFFC6006BFF
      9C005AF78C005AF78C005AF78C0052EF8C0052EF84004AEF840052EF840031CE
      5A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFBD6B00FFDEBD00F7BD
      8400F7B57300F7B57300EFAD6B00EFAD6B00EFAD6300EFA55A00EFA55A00DE94
      4200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FFD6E700F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00FF4A7300FF6B8C005200180000000000000000000000
      00000000000000000000000000000000000000000000FFEFD600FFEFD600F7E7
      D600F7EFDE00FFF7EF00FFF7EF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7
      E700EFEFD600DEDEC600CEC6B500B5AD9C005A5A5200BDBDBD00C6C6C600BDBD
      BD00BDBDBD00B5ADAD00B5ADAD00B5ADAD00B5ADAD0042424200ADADA500C6C6
      BD00DEDED600EFE7DE00F7F7EF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000073E794008CF7AD00B5FF
      CE005AF78C0052F78C005AF78C0052EF8C0052EF84004AEF840052EF840031CE
      5A00B5F7C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFC68400F7CE9C00FFDE
      BD00F7B57300F7AD6B00EFAD6B00EFAD6B00EFAD6300EFA56300EFA55A00DE94
      4200FFDEBD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FFD6E700F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FFFF00F7FF
      FF00F7FFFF00F7FFFF00FF4A7300520018000000000000000000000000000000
      00000000000000000000000000000000000000000000FFEFD600FFEFD600FFEF
      DE00FFEFDE00FFEFDE00FFEFDE00FFEFDE00FFEFDE00FFF7DE00FFF7DE00F7F7
      DE00F7EFDE00EFE7D600DED6C600CEC6B500B5ADA5005A5A52005A5A52005A5A
      52004A4A4A00524A4A00524A4A004242420042424200BDBDB500CECEC600DEDE
      D600EFE7DE00F7EFEF00FFF7EF00000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000031CE5A00B5FF
      CE00BDFFD60084FFAD005AF78C004AEF84004AEF84004AEF840052EF840029C6
      5200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E7A54200FFDE
      C600FFE7C600F7C69400F7AD6B00EFA56300EFA56300EFA55A00EFA55A00DE94
      3900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FFD6E700FFD6E700FFD6E700FFD6
      E700FFD6E700FFD6E700FFD6E700FFD6E700FFD6E700FFD6E700FFD6E700FFD6
      E700FFD6E700FFD6E700FF4A7300000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFEFD600FFEFDE00FFEF
      DE00FFEFDE00FFEFDE00FFEFDE00FFF7DE00FFF7DE00FFF7DE00FFF7DE00FFF7
      DE00F7F7DE00F7EFDE00EFE7D600DED6CE00CECEBD00C6C6B500C6BDAD00BDBD
      AD00BDB5AD00BDB5AD00BDBDB500C6C6BD00CECEBD00D6D6CE00E7DED600EFE7
      DE00F7EFEF00FFF7EF00FFF7F700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000ADF7C60031CE
      5A006BE78C009CF7BD00BDFFD600ADFFCE0094F7BD006BE7940031CE5A009CF7
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFE7B500E79C
      4200EFB57B00F7D6AD00FFDEC600FFD6BD00F7CEA500EFB57B00E79C4A00FFDE
      A500000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF4A7300FF4A7300FF4A7300FF4A7300FF4A
      7300FF4A7300FF4A7300FF4A7300FF4A7300FF4A7300FF4A7300FF4A7300FF4A
      7300FF4A7300FF4A730000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFEFDE00FFEFDE00FFEF
      DE00FFF7DE00FFF7DE00FFF7DE00FFF7DE00FFF7E700FFF7E700FFFFE700FFFF
      E700FFFFE700FFFFE700F7F7DE00F7EFDE00EFE7D600E7E7D600DEDECE00DED6
      CE00D6D6CE00D6D6CE00DED6CE00DEDED600E7E7DE00EFE7DE00F7EFE700F7F7
      EF00FFFFF700FFFFF700FFFFF700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009CE7AD005AD67B0039C6630031C65A0039C663006BD68400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCEA500E7B56B00DEA54A00DE9C4200E7A54A00EFBD7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000EFD6C600EFDECE00EFDE
      CE00EFDECE00EFDECE00EFDECE00EFDECE00EFDECE00EFDECE00EFE7CE00EFE7
      CE00EFE7D600EFE7D600E7E7CE00E7DECE00E7DECE00DEDECE00DED6CE00DED6
      C600D6D6C600D6D6CE00DED6CE00DED6CE00DED6D600E7DED600E7DED600E7E7
      DE00E7E7DE00EFE7DE00EFE7DE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00E7E7E700B5B5B50073737300525252005A5A5A006B6B6B007B7B
      84008C8C8C008C8C8C00949494008C8C94008C8C8C007B7B7B00636363004A4A
      4A00393939004A4A4A0052525200525A63006B7373009C9C9C00CECECE00EFF7
      F700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000073737300737373007373730073737300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      FF00006B8C00006B9C00006BAD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00EFEF
      EF00B5B5B50063636300636363007B7B7B00949494008C8C8C007B7B7B006B6B
      6B0063636300525252005A5A63007B7B7B00BDBDBD00F7F7F700CECECE00A5A5
      AD007B7B7B005A5A5A00183952000839630008395A0018314A00314242006B6B
      6B00B5B5B500EFEFEF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007373
      7300737373007373730073737300737373007373730073737300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000428C000073
      9400009CCE000094CE00006BA500007BBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00F7F7F700D6D6D6009C9C
      9C005A5A5A007B7B7B009C9CA500A5A5AD009C9CA5008C8C8C0073737B006B6B
      6B0063636300525252005A5A5A007B7B7B00BDBDBD0000000000CECED6009494
      9C0073737300425A6B00084A7B00084A7300084A730000426B0000426B000839
      5A0029425200737B7B00CECECE00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000007373730073737300737373007373
      7300737373007373730000000000000000007373730073737300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000ADFF000073A50000A5
      DE0000BDEF0000B5EF000073A5000073AD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000EFEFEF00ADADAD00D6D6
      D600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F7F7F700DEDEDE00B5B5B5007B7B
      7B0094949400B5B5B500C6C6CE00BDBDBD00A5A5AD00949494007B7B7B007373
      730063636B00525252005A5A5A0073737B00B5B5BD00FFFFFF00C6C6CE008484
      840063636B0008426B0000395A0008426B0000396300004A7300084A7B000852
      8400084A7300084263004A637B00DEDEDE000000000000000000000000000000
      0000000000000000000073737300737373007373730073737300737373000000
      00000000000000000000FFFFFF00000000007373730073737300737373000000
      0000000000007373730073737300737373007373730073737300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000073AD00009C
      CE0000BDF70000C6F700009CCE000073A500007BB50000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CEC6B500636363007B7B7B00524A4A00946B6B00735A
      5200635A5A00EFF7EF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F7F7F700EFEFEF00CECECE008484
      8400A5A5AD00CECED600CECECE00BDBDC600ADADAD00949494007B7B7B007373
      73006B6B6B00525252005A5A5A0073737B00B5B5B500FFFFFF00B5B5B5007373
      7300314A630000315A00003963000042730000315A00084A7300084A7B000852
      840008426B000042730021527300D6D6DE000000000000000000000000007373
      730073737300737373007373730073737300000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00639C0000639C00000000000073737300737373007373
      7300737373007373730073737300737373007373730073737300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000094CE000084BD00007BB5000073A5000063
      9C0000C6F70000C6F70000C6F700007BAD000073A50000009400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BDBDBD006B525200C69C9400735A520084636300D6A59C00D6A5
      9C007B6B6B00E7E7E700EFEFEF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00F7F7F700ADAD
      AD00ADADB500C6C6C600BDB5BD00ADADAD009C9C9C008C8C8C007B7B7B007373
      7B006B6B6B00525252005A5A5A0073737B00B5B5B500EFEFEF009C9C9C00636B
      73000839630000315A00004273000039630000396B0000426B00084A7B000042
      6B000039630000427300315A7300F7F7F7000000000000000000737373007373
      730073737300737373000000000000000000FFFFFF00FFFFFF00FFFFFF00639C
      0000639C0000639C0000639C0000639C00000000000073737300737373007373
      7300737373000000000000000000000000000000000073737300737373000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000094D600008CC60000B5EF000073A500006BA50000AD
      E70000CEFF0000CEFF0000D6FF0000A5D6000073A5000073A5000073AD00007B
      BD00000000000000000000000000000000000000000000000000000000000000
      0000C6C6C60063525200D6A59C00EFB5B500EFBDB500EFBDB500EFBDB500E7B5
      B500947B7300636363004A3939005A5A5A00FFFFFF0000000000000000000000
      0000FFFFFF00F7F7F700FFFFFF00000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000D6D6
      D6008C848C0094949C009C9C9C0094949C008C8C8C00737373005A5A5A006363
      6B006B6B6B00525252005A5A5A0073737B00B5B5B500CECECE008C848400314A
      630000315A000039630000396300003963000039630000396B00004273000039
      630000396B00003963008C9CAD00000000000000000000000000737373000000
      00000000000000000000FFFFFF00FFFFFF00639C0000639C0000639C0000639C
      0000639C0000639C0000639C0000000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF000000000073737300737373000000
      0000000000000000000073737300737373000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000009CDE000084BD0000CEFF0000CEFF00009CD60000BDEF0000CE
      FF0000CEFF0000CEFF0008D6FF0010D6FF00007BAD000073AD000094C6000073
      A500007BBD000000000000000000000000000000000000000000000000000000
      0000B5C6CE006B525200CE9C9400EFBDB500FFCEC600FFCEC600F7C6C600F7C6
      BD00E7B5B500BD948C00D6A59C0094737300A5ADA50000000000FFFFFF00CECE
      C600B5B5AD009494940094949400DEDED6000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BDBD
      BD0094949400A5A5AD00ADADAD00B5B5B500ADADB500A5ADAD009C9C9C008C8C
      8C0063636B00393939004A4A52007B7B7B00ADADAD00ADADAD00737373005A6B
      6B0010426B0000396B0000396300004273000031520000426B00003963000031
      520000315A00315A7300F7FFFF0000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00639C0000639C0000639C000063FFFF0063FFFF00639C
      0000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00DEDEDE00DEDEDE00FFFFFF000000000073737300737373000000
      0000000000000000000000000000737373000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000008CC60000B5E70000CEFF0000CEFF0000CEFF0008CE
      FF0010D6FF0010D6FF0018D6FF0029E7FF0010ADD6000094CE0000A5D600007B
      AD00006BA500006BAD000000000000000000000000000000000000000000E7E7
      E7005A524A00A5848400E7BDB500FFD6D600FFDEDE00FFD6D600EFBDB500E7BD
      B500F7C6C600F7C6BD00E7B5B500D6A59C00635A5200E7E7E7009C9C9C009C9C
      9C009C9C9C00B5B5B500ADADAD009C9C9C00C6BDBD00F7F7EF00000000000000
      0000000000000000000000000000000000000000000000000000C6C6C6009494
      9400A5A5AD00BDBDBD00BDBDC600BDBDC600A5A5AD008C8C9400848484009C9C
      9C009C9CA500848484005A5A5A005A5A63008C8C94008C8C8C00636B6300848C
      8C00A5B5BD00295A7B0000396B0000315A0000396B000042730000294A000029
      520000315200BDCED6000000000000000000000000000000000000000000639C
      0000639C0000639C0000639C000063FFFF0063FFFF00639C0000639C0000639C
      000000000000FFFFFF00FFFFFF00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00FFFFFF000000000073737300000000000000
      0000319CFF00319CFF0000000000737373000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000009CDE00008CBD0000DEFF0008D6FF0010D6FF0018D6
      FF0021D6FF0029DEFF0031DEFF0042E7FF0018BDE70000A5DE0000BDF70000A5
      DE000073AD00006B9C0000000000000000000000000000000000000000008C8C
      8C00AD848400F7CEC600FFE7E700FFEFE700F7E7E700AD9494009C737300B584
      8400D6A59C00FFCEC600F7C6BD0084636300BDBDB500D6D6D6008C8C8C00C6C6
      C600D6D6D600D6D6D600CECECE009494940094949400A5A5A500000000000000
      00000000000000000000000000000000000000000000CECECE00C6C6C600B5B5
      B500ADADB500BDBDC600C6C6CE00C6C6CE00ADADAD008C8C94007B7B7B008484
      84006B6B7300636363008C8C94007B7B84005A5A5A0063636300526363009CA5
      A500F7F7EF0094A5A50042637300315A7300185284000029520000214A000031
      5A005A7B8C000000000000000000000000000000000000000000000000000000
      0000639C000063FFFF0063FFFF00639C000063FFFF00639C0000639C0000639C
      000000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFFFF0000000000319CFF00319C
      FF00000000000000000073737300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000008CC60010BDE70021DEFF0029DEFF0029DE
      FF0031DEFF0042E7FF0042DEFF0008ADDE0000ADE70000C6F70010D6FF0052F7
      FF0018A5CE00006BA50000000000000000000000000000000000000000008484
      8400EFCECE00F7D6CE00FFE7E700FFF7EF00EFE7DE006B6363009C9C9C005A4A
      4A00AD7B7B00E7BDB500FFCEC600AD848400736B6B006B6B6B00B5B5B500DEDE
      DE00E7E7E700D6D6D600D6D6D600D6D6D600C6C6C6007B7B7B00000000000000
      000000000000000000000000000000000000FFFFFF00B5B5B500FFFFFF00ADAD
      B500ADADB500B5B5BD00CECECE00CECED600ADADB5008C8C94007B7B7B008C8C
      8C00737373004A4A52005252520073737300525252004242420063737300D6DE
      DE00C6C6C6006B7B730073847B009CADA500CECED600ADB5BD004A738C00315A
      7300EFF7F7000000000000000000000000000000000000000000000000000000
      0000639C0000639C000063FFFF00639C0000639C000063FFFF0063FFFF0063FF
      FF0000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE000000000000000000319CFF00000000000000
      0000737373007373730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000009CE700008CBD0039E7FF0039E7FF0042E7
      FF0052EFFF0031CEEF0000A5DE0000BDF70000CEFF0031DEFF0084FFFF00B5FF
      FF0052BDD600006BA50000000000000000000000000000000000000000008C8C
      8C00AD949400EFC6C600EFC6BD00F7E7E700FFF7EF00736B6B00EFEFEF009494
      94008C635A00DEB5AD00FFD6CE00EFBDBD00BD94940042393900DEDEDE00F7F7
      F700D6D6D6007B7B7B00A5A5A500D6D6D600C6C6C6007B7B7B00DEDEDE000000
      000000000000000000000000000000000000E7E7E700D6D6D60000000000A5A5
      A500ADADB500B5B5B500CECED600DEDEDE00ADADB5008C8C94007B7B7B008C8C
      8C0073737300525252005A5A5A006B6B6B00525A6300425A6B009CA5A500EFEF
      EF0084949400637373008C949400BDC6C600DEE7E700D6DED600ADB5B500B5BD
      BD00000000000000000000000000000000000000000000000000000000000000
      000000000000639C0000639C000063FFFF0063FFFF00639C0000639C0000639C
      0000639C000000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE000000000000000000319CFF00319CFF0000000000737373007373
      7300000000000000000000000000000000000000000000000000000000000000
      000000948C0000B5EF0000C6F700000000000000000000000000000000000000
      000000000000000000000000000000000000008CC60029C6E7005AEFFF005AEF
      FF0010B5E70000B5EF0000C6FF0021DEFF006BF7FF00ADFFFF007BE7EF00007B
      B500007BB500007BA5000000000000000000000000000000000000000000F7F7
      F7009CA5A500424A4A00DEADAD00F7E7DE00FFEFEF00EFDED600636363007B7B
      7B0084636300EFD6CE00FFDED600FFCEC600EFBDB5006B524A00B5BDBD00DEE7
      E700E7E7E7009494940073737300C6C6C600DEDEDE00CECECE00949494000000
      000000000000000000000000000000000000DEDEDE00DEDEDE00000000009C9C
      A500ADADAD00ADADB500D6D6DE00DEDEDE00A5A5A500948C94007B7B7B009494
      940073737B00525252005A5A5A0073737B007B7B7B004A6B8C00B5CED600B5BD
      B5006B7B73007B8C8400ADB5B500DEDEDE00D6DEDE00ADB5B5009CA5A500F7F7
      F700000000000000000000000000000000000000000000000000000000000000
      00000000000000000000639C0000639C0000639C0000639C000063FFFF0063FF
      FF0063FFFF0000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE000000
      000000000000319CFF00319CFF00000000000000000000000000737373007373
      73000000000000000000000000000000000000000000000000000000000000C6
      FF0000ADE70000B5E70000B5E70000A5E70000ADEF0000D6CE00000000000000
      000000000000000000000000000000ADEF00008CBD000094C6004ADEF70000AD
      E70000BDF70008D6FF004AE7FF0094FFFF00A5FFFF0029A5CE00007BBD00008C
      CE00000000000000000000000000000000000000000000000000000000000000
      0000F7EFEF0063636300E7C6C600FFEFEF00FFE7DE00FFE7DE00E7D6D600B5AD
      AD00DED6CE00FFEFEF00FFDEDE00EFBDB500CE9C94004A3939007B848400DEE7
      E700EFEFEF00D6D6D600B5B5B500E7E7E700E7E7E700CECECE00949494000000
      000000000000000000000000000000000000E7E7E700DEDEDE00FFFFFF009C9C
      9C00A5A5AD00ADADB500C6C6C6006B8CB5004273C600737B8C007B7B7B009494
      9C0073737300525252005A5A5A0073737B007B7B7B00525A63005284AD00637B
      94006B7B7B009CADA500DEDEDE00E7E7E700BDC6C6009CA5A500E7E7E7000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000639C000063FFFF0063FFFF0063FFFF0063FFFF00639C
      0000639C000000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE0000000000FFFF
      FF00FFFFFF000000000000000000DEDEDE00FFFFFF0000000000737373007373
      730000000000000000000000000000000000000000000000000000B5EF0000AD
      DE0000ADE70000B5EF0000D6FF0008E7FF0008B5DE000094D60000B5F7000000
      0000000000000094EF0000A5DE000094C600009CD60000ADE70000BDEF0000CE
      FF0031DEFF007BFFFF00B5FFFF005AC6DE00007BB5000094D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DECEBD009C7B7B00EFC6C600F7E7DE00F7CECE00F7CECE00FFEFEF00FFF7
      F700FFF7F700FFEFEF00FFDEDE00BD9494005A4242007373730094949400DEDE
      DE00D6D6D600E7E7E700F7F7F700F7F7F700DEDEDE0084848400CECECE000000
      000000000000000000000000000000000000F7F7F700CECECE00F7F7F7009494
      9C00A5A5AD00B5B5B5008C94AD004A7BCE004A84D60039639400847B7B009C9C
      9C0073737300525252005A5A5A0073737300636363004A4A520052739400527B
      AD00295A84004A6B8400849CAD00B5C6C600A5ADAD00ADADB500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000639C000063FFFF00639C0000639C000063FF
      FF00639C000000000000DEDEDE00DEDEDE00DEDEDE0000000000FFFFFF00FFFF
      FF0000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFFFF00000000007373
      730073737300000000000000000000000000000000000000000000A5D60008B5
      E70000B5E70000ADDE00009CD60000BDEF0008DEFF0018C6EF00009CCE0000A5
      EF0000ADEF00009CCE000094CE0000ADDE0000B5EF0000C6FF0018D6FF0063EF
      FF00A5FFFF0084EFF7000894C6000084C60000ADF70000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFEFE7005A525200F7DED600CEB5AD00C6949400C6948C00F7E7E700FFF7
      F700FFEFE700F7DEDE00FFDEDE00E7BDB5004A424200A5A5A500525252007373
      73007B7B7B00D6D6D600EFEFEF00DEDEDE00D6D6D6007B7B7B00000000000000
      00000000000000000000000000000000000000000000B5B5B500E7E7E7009C9C
      A500A5A5A500B5B5B5008C9CB500105AC600105ABD004A6B9C0084847B00A5A5
      A50073737300525252005A5A5A0063636300424242003142520052739C007394
      BD002152840018426B0010396300214263004A5A6B00A5A5AD00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000639C0000639C000063FFFF00639C0000639C
      0000639C000000000000DEDEDE00DEDEDE000000000000000000000000000000
      0000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFFFF00000000007373
      730073737300000000000000000000000000000000000000000000ADDE0018D6
      FF0008D6FF0010D6FF0000C6F700009CD60000B5EF0008DEFF0010BDE7000094
      CE000094CE0000A5D60000B5E70000C6F70008D6FF004AE7FF0094FFFF00A5FF
      FF0031B5DE00008CCE0000A5E700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E7E7E7005A5A5A006B6B6B00524A4A00AD847B00F7E7DE00FFF7
      F700E7C6C600E7BDB500EFC6C600BD9C94005252520073737300ADADAD00ADAD
      AD005A5A5A00ADADAD00A5A5A5009C9C9C008C8C8C00DEDEDE00000000000000
      00000000000000000000000000000000000000000000CECECE00B5B5BD009C9C
      A5009C9C9C00B5B5B500ADB5BD00106BCE000863C6006373940084848400A5A5
      A500737373005252520052525200393939002929290021395A006B8CAD006B8C
      B500214A7B00294A73004A5A6B00394242004A424A009C949C00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000007373
      730073737300737373007373730000000000639C0000639C0000639C000063FF
      FF0063FFFF0063FFFF0000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFFFF00000000007373
      730073737300000000000000000000000000000000000000000000B5E70021DE
      FF0039E7FF0063EFFF005AEFFF0021D6FF00009CD60000BDF70000DEFF0000AD
      DE0000ADE70000BDF70000CEFF0031DEFF007BF7FF00B5FFFF0063D6EF000094
      C60000A5E7000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFF7EF00F7F7F7008C848400B58C8400EFD6CE00EFCE
      CE008C7B7B00CEBDBD00A58C84006B636300BDBDBD00C6C6C600C6C6C600C6C6
      C600636363005A5A5A0063636300B5CECE00E7EFF700FFFFFF00000000000000
      00000000000000000000000000000000000000000000FFFFFF009C9C9C00A5A5
      A50094949C00B5B5BD00D6D6D600297BC600186BCE007B848C0084848400ADAD
      AD0073737300525252004242420021181800213952003163940094ADCE00396B
      9C00315A84006B737B007B7B7B0042424200424242008C8C9400F7F7F7000000
      0000000000000000000000000000000000000000000073737300737373007373
      73007373730073737300737373007373730000000000639C000063FFFF00639C
      0000639C000063FFFF0000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFFFF00000000007373
      730073737300000000000000000000000000000000000000000008B5E70029DE
      FF0029DEFF0042E7FF0042E7FF0052FFFF0021D6FF00009CD60000C6F70000B5
      E70000C6FF0018D6FF0063EFFF00A5FFFF0094FFFF0010ADD600009CDE0000B5
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BDBDBD006B6363009C9494008C73
      730084848400525252004A4A4A00A5A5A500DEDEDE00DEDEDE00D6D6D600D6D6
      D600CECECE00C6C6C6009C9C9C00949494000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6CE009C9C
      A50094949400B5B5BD00EFEFE7005284BD00316BB5008C84840084848400ADAD
      AD00737373004A4A4A002121210018314200396BA5007B9CC600638CB5002152
      8C00738494007B737B006B6B6B004A4A4A004242420084848400F7F7F7000000
      0000000000000000000000000000000000000000000073737300000000000000
      00000000000073737300737373007373730000000000639C000063FFFF00639C
      0000639C000063FFFF0000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFFFF000000
      000073737300737373000000000000000000000000000000000000B5E70039E7
      FF0029DEFF0018C6EF0000529400000000004AFFFF0010B5E70000BDF70008D6
      FF004AE7FF0094FFFF00ADFFFF0039CEE70000A5CE0000B5EF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00F7F7F700E7E7E700E7E7
      E700F7F7F7007B7B7B00ADADAD00DEDEDE00EFEFEF00E7E7E700BDBDBD00B5B5
      B500D6D6D600CECECE0094949400949494000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CECECE009C9C
      A5008C8C8C00BDBDBD00F7F7EF005A84BD00426BAD008C8C84008C8C8C00B5B5
      B500737373003939390018181800295A8C00528CC6005284BD0029639C003963
      8C0094949C006B6B73005252520052525A00393942007B7B8400EFEFEF000000
      0000000000000000000000000000000000000000000000000000737373000000
      0000424242000000000073737300737373000000000000000000639C000063FF
      FF0063FFFF00639C000000000000DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFFFF000000
      000073737300737373000000000000000000000000000000000000ADE70039E7
      FF0031DEFF0021B5DE0010ADDE000000000042F7FF0031EFFF0031DEFF0084FF
      FF00B5FFFF006BE7F70000A5DE0000B5DE000000FF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7F7F7008C8C8C00D6D6D600E7E7E700F7F7F700B5B5B500636363007B7B
      7B00B5B5B500DEDEDE009C9C9C008C8C8C00DEDEDE0000000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6C6009494
      9C0084848400C6C6C600E7DEDE00396BB5003163AD00848484008C8C8C00B5B5
      B5006B6B6B002921210018314200316BAD004A84BD00427BB50031639C007384
      A500A5A5A5007B7B84005A5A5A004A4A4A003939420073737B00E7E7EF000000
      0000000000000000000000000000000000000000000000000000737373004242
      4200424242000000000073737300737373000000000000000000639C0000639C
      0000639C0000639C0000639C000000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFFFF000000
      000073737300737373000000000000000000000000000000000000B5E70031DE
      FF0039DEFF0021B5DE0029E7FF00000000000000000039FFFF0021CEF70039C6
      EF0029DEFF0000A5DE0000ADEF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7F7F70084848400B5B5B500C6C6C600F7F7F700DEDEDE00848484007373
      7300ADADAD00DEDEDE00CECECE00ADADAD009C8C8C0000000000000000000000
      0000000000000000000000000000000000000000000000000000BDBDBD008C8C
      94007B7B8400C6C6C6007B94B5001852AD001852A50052638C00948C8C00BDBD
      B500635A5A0018212100214A73004273B500528CC6004A7BB50042739C00A5A5
      AD00A59CA5007B7B84006B6B6B004A4A5200393939006B6B7300E7E7E7000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000737373007373730000000000000000000000000000000000639C
      0000639C0000639C0000639C000000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFFFF000000
      000073737300737373000000000000000000000000000000000000BDFF0018CE
      FF004AE7FF0029B5DE0039DEFF00000000000000000000F7FF0031EFFF0010AD
      DE0021DEFF0010C6F70000BDF700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F7F7F7007B7B7B00ADADAD00EFEFEF00EFEFEF00BDBDBD007B7B
      7B00D6D6D600EFEFEF00D6D6D600BDBDBD008C84840000000000000000000000
      0000000000000000000000000000000000000000000000000000B5B5B5008C8C
      8C007B7B7B005A6B8C00184A9C00295AA5003163B500295AB500526B8C008C9C
      AD003139520010213100295A84005A8CBD006394C6005284B50042638C006B73
      7B006B6B7300636363005A5A5A004A4A4A00393939006B6B6B00DEDEDE000000
      0000000000000000000000000000000000000000000000000000737373007373
      7300000000000000000000000000000000000000000000000000000000000000
      0000639C0000639C0000639C000000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFFFF000000
      00007373730073737300000000000000000000000000000000000000000000CE
      FF005AEFFF0031BDDE0031BDE70052FFFF00000000000000000031FFFF0029CE
      F70021CEF70021D6FF0000BDF700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000073737300C6C6C600EFEFEF00E7E7E700EFEFEF00F7F7
      F700F7F7F700EFEFEF00BDBDBD0073737300C6C6C60000000000000000000000
      0000000000000000000000000000000000000000000000000000ADA5AD00847B
      7B004A4A5200184A8C00638CCE008CB5E70094BDEF007BADE700428CDE00639C
      DE004A7BBD0021396300426B9400739CCE00739CCE005A84B5003173BD00295A
      AD002152940018427B0018315A001829390021212900635A5A00C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000639C0000639C00000000000000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00FFFF
      FF000000000073737300737373000000000000000000000000000000000000E7
      FF0029DEFF004AD6EF0031BDDE0042D6F7005AFFFF000000000039FFFF0039E7
      FF0029C6EF0031E7FF0000BDF700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084848400BDBDBD00A5A5A500A5A5A500E7E7E700F7F7
      F700E7E7E700E7E7E700BDBDBD007B7B7B000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF006B737B002142
      6B0039639C006394DE0073ADEF00529CE7004A94E7003173CE002163BD00185A
      BD001052AD0018427300638CAD008CB5D6007BA5CE002963BD00317BDE004A8C
      EF0063A5F7005A9CEF00528CDE004A7BC60018428C0018315A00949494000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE0000000000000000000000
      0000000000007373730000000000000000000000000000000000000000000000
      000000D6FF0063EFFF0039BDDE0039BDDE0042D6F70039D6FF0042DEFF0042E7
      FF0031CEEF0042E7FF0000B5E70000A5FF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFEFEF00848484008C8C8C008C8C8C00D6D6D600F7F7
      F700C6C6C600D6D6D6008C8C8C00A5A5A5000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00527BAD006B9C
      DE007BADEF003984DE00398CE7004284DE00316BC6002152A500104294001042
      940008399400214A8400739CBD0094B5DE00396BAD0000319C000039A5000042
      B500105ACE003184E7005AA5EF005A9CE7007BADF7004A84D60031528C00F7F7
      F700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00DEDEDE00DEDE
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000D6FF0018D6FF0063E7F70042BDDE0039BDDE0031BDDE0042D6F7004AE7
      FF0042DEFF0042E7FF0000BDFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F7F7F7008C8C8C00B5B5B5009C9C
      9C00737373007B7B7B00CECECE00FFFFFF000000000000000000000000000000
      000000000000000000000000000000000000000000009CB5D600639CEF0084AD
      EF002173CE00218CEF00397BCE00427BD6005A8CD600527BC6004A73B500426B
      AD003163AD00315A9C004A7BAD00396BAD001042940010429400104294000842
      A500004ABD00004ABD00398CDE00087BEF004284CE008CBDF700639CE700BDCE
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000E7FF0042E7FF006BEFFF004ACEE7004ACEEF005AEFFF0052EF
      FF0052EFFF0042DEFF0000C6FF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00E7E7E700ADADAD00ADAD
      AD00EFEFEF00EFEFEF0000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6CEE700085ACE00317B
      DE00186BBD00297BD6004A84C600084A94001863B500317BCE004284D6004A84
      D6005284CE005284CE004A73C600396BBD00316BBD002163BD00185AB500085A
      B5000052A500004A9400086BCE000063C600397BCE00317BE700639CDE00EFF7
      F700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000E7FF004AEFFF007BFFFF006BF7FF0063EFFF005AEF
      FF005AEFFF0029CEF70000CEFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CEDEEF006394
      D600216BCE000052B500186BC600186BB500004A940000428C00004A9400004A
      9C000852A5000852A5000852A5000852A5000052A500004A9C00004A94000042
      8C00004A9400005AB5000052B5000052B5001863C6005A84BD00E7EFF7000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000E7FF0031DEFF0084FFFF0084FFFF0084FF
      FF0063EFFF0000BDEF0000DEFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E7EFF700A5C6E7005A8CD6002973C6000863BD00005AB5000052AD000052
      AD000052AD00004AA500004AA500004AA5000052AD000052A5000052AD000052
      B500005ABD001863BD00427BC6008CADD600E7EFF70000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000D6FF0000BDF70021CEF70018CE
      F70000B5EF0000CEFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F7F7FF00DEE7F700CEDEEF00B5CEE700A5BD
      E7008CB5DE0084ADE70084ADE7007BADDE0084ADDE0094B5E700A5C6EF00BDCE
      EF00D6E7F700F7F7FF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003131FF003131FF000000BD00000000000000000000000000000000000000
      0000000000000000000000000000424242000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005252520000000000525252000000000000000000000000000000000000CE
      FF0000639C00009CCE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003131FF003131
      FF000000EF000000EF000000EF000000BD000000BD0000000000000000000000
      0000000000000000000000000000000000004242420000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000525252000000000052525200000000000000000000000000319CCE0000CE
      FF0000639C00009CCE00009CCE0000639C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131FF003131FF000000EF000000
      EF000000EF000000EF000000EF000000EF000000EF000000BD000000BD000000
      0000000000000000000073737300424242000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005252
      520000000000009CCE00009CCE00000000000000000000000000319CCE0000CE
      FF0000639C00009CCE000000000000639C00009CCE00009CCE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000003131FF003131FF000000EF000000EF000000EF000000
      EF000000EF000000EF000000EF000000EF000000EF000000EF000000EF000000
      BD00000000000000000073737300424242000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000CE
      FF0000CEFF0000639C0000639C00009CCE00009CCE00000000000000000000CE
      FF0000639C00009CCE00009CCE0000639C0000CEFF0000CEFF00009CCE00009C
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000003131FF003131FF000000EF000000EF000000EF000000
      EF000000EF000000EF000000EF000000EF000000EF000000EF000000EF000000
      00000000BD000000000042424200000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000CEFF000063
      9C0000639C0000639C00009CCE0000639C0000639C00009CCE00009CCE0000CE
      FF0000639C00009CCE00009CCE0000639C0000CEFF0000CEFF0000CEFF0000CE
      FF00009CCE00009CCE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131FF003131FF000000EF000000
      EF000000EF000000EF000000EF000000EF000000EF0000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000CEFF0000639C0000636300009CCE0000CEFF0000639C0000639C0000CE
      FF0000639C00009CCE00009CCE0000636300000000000000000000CEFF0000CE
      FF0000CEFF0000CEFF00009CCE00009CCE000000000000000000000000000000
      0000525252000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003131FF003131
      FF000000EF000000EF000000EF00000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000CEFF0000639C0000636300006363000063630000CEFF00319CCE0000CE
      FF0000639C00009CCE00009CCE00006363000000000000000000000000000000
      000000CEFF0000CEFF0000CEFF0000CEFF00009CCE00009CCE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003131FF000000EF0000000000424242000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000CEFF0000639C000063630000CEFF00319CCE0000CEFF00319CCE0000CE
      FF0000639C00009CCE00009CCE00006363000000000000000000000000000000
      0000000000000000000000CEFF0000CEFF0000CEFF0000CEFF00009CCE00009C
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000CEFF0000639C000063630000CEFF00319CCE00319CCE00319CCE0000CE
      FF0000639C00009CCE00009CCE00006363000000000000000000000000000000
      00000000000000000000000000000000000000CEFF0000CEFF0000CEFF0000CE
      FF00009CCE00009CCE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000CEFF0000639C000063630000CEFF00319CCE0052525200319CCE00009C
      CE0000639C0000CEFF00009CCE00006363000000000000000000000000000000
      000052525200000000000000000000000000000000000000000000CEFF000063
      63000063630000CEFF00009CCE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000FFFFFF00FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000CEFF00319CCE000063630000CEFF0000CEFF005252520000CEFF000063
      9C0000CEFF0000CEFF0000639C00009CCE00009CCE00009CCE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000CEFF0000CEFF0000CEFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      FF000000FF000000FF0000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004242
      4200000000003131FF0000000000000000000000000000000000000000000000
      EF000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000009CCE0000639C0000CEFF005252520000CEFF000063
      9C0000CEFF0000CEFF0000639C0000CEFF0000CEFF0000CEFF00009CCE00009C
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000525252000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000FF000000
      FF000000FF000000FF000000FF00000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF000000000000000000000000000000BD000000EF000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005252520000000000009CCE0000639C0000CEFF0052525200009CCE000063
      9C0000CEFF0000639C00000000000000000000CEFF0000CEFF0000CEFF0000CE
      FF00009CCE00009CCE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF00000000000000BD000000EF0000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005252520000000000009CCE0000639C00009CCE005252520000639C0000CE
      FF0000CEFF00000000000000000000000000000000000000000000CEFF000063
      63000063630000CEFF00009CCE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000FF000000FF000000
      FF000000FF000000FF000000FF000000FF000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF000000EF00000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000525252000000000000000000009CCE0000639C005252520000639C00009C
      CE0000CEFF000000000000000000000000000000000000000000000000000000
      000000CEFF0000CEFF0000CEFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000FF000000FF000000
      FF000000FF000000FF000000FF00000000008484840084848400000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000525252000000000000000000009CCE0000639C0000639C0000CEFF0000CE
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000FF000000
      FF000000FF000000FF0000000000848484008484840084848400848484000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF000000000000000000FFFFFF00FFFFFF00FFFF
      FF0000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005252520000000000000000000000000000CEFF0000CEFF0000CEFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      FF000000FF000000000084848400848484008484840084848400848484000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000525252000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      00000000000084848400848484008484840084848400848484000000000000FF
      FF0000FFFF000000000000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000525252000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      000000000000FFFFFF008484840084848400848484000000000000FFFF0000FF
      FF0000FFFF0000FFFF0000000000FF000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF00FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      EF000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000525252000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      00000000000000000000FFFFFF00848484000000000000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000000000FF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF000000000000000000000000000000BD000000EF000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000525252000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      00000000000000000000000000000000000000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF00000000000000BD000000EF0000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000525252000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF00000000000000000000000000
      000000000000000000000000000000000000FFFFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF00FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF000000EF00000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000525252000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF00000000000000FFFFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008C8C
      8C0000000000000000008C8C8C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF00000000000000FFFFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00005252520000000000FFFFFF008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      00000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008C8C
      8C005252520000000000FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      EF00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00525252000000000000000000FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF0000000000000000000000000000000000000000000000
      BD00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000008C8C8C00FFFF
      FF005252520000000000FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003131FF000000BD0000000000000000000000EF000000EF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF005252520000000000FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000003131FF003131FF003131FF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00424242000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000737373000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000A5421800B54A18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C6C6
      C600FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A5421800E75A1800B54A18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6C600C6C6
      C600848484008484840084848400848484000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D6000073D6000073D6000073D6000073D6000073D6000073
      D6000073D6000073D6000073D6000073D6000073D6000073D6000073D6000073
      D6000073D6000073D6000073D6000073D6000073D6000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000A542
      1800A5421800E75A1800B54A1800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6C600C6C6
      C6000000000000000000848484008484840000000000FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5EF00109CEF00109CE700109CE700109CE700109C
      E700109CE700109CE7001094E7001094E7001094DE001094DE001094DE00108C
      DE00108CDE00108CD600108CD600108CD600108CD6000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000A542
      1800A5421800E75A1800B54A1800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600C6C6C6000000
      0000C6C6C600C6C6C600FFFFFF008484840000000000FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5EF0010A5EF00109CEF00109CE700109CE700109C
      E700109CE700109CE700109CE7001094E7001094E7001094DE001094DE001094
      DE00108CDE00108CDE00108CD600108CD600108CD6000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A5421800F763
      3100F7633100E75A1800B54A1800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600C6C6C6000000
      0000C6C6C600C6C6C600C6C6C60000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5EF00A5A5A500ADADAD00ADADAD00ADADAD00ADAD
      AD00ADADAD00ADADAD00ADADAD00ADADAD00ADADAD00ADADAD00ADADAD00ADAD
      AD00ADADAD00ADADAD00ADADAD00ADADAD00108CD6000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A5421800F7633100E75A
      1800E75A1800B54A180000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600C6C6C600C6C6
      C600000000000000000000000000FFFFFF00FFFFFF00FFFFFF00C6C6C600FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5EF00CEC6C600F7F7F700EFEFEF00EFEFEF00EFEF
      EF00EFEFE700E7E7E700E7E7E700E7E7E700DEDEDE00DEDEDE00D6D6D600D6D6
      CE00CECECE00C6C6C600C6C6C600ADADAD00108CD6000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A5421800E75A1800E75A1800E75A
      1800E75A1800B54A180000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084848400C6C6C600C6C6
      C600C6C6C600C6C6C6000000000000000000FFFFFF00C6C6C60000000000C6C6
      C600C6C6C600FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000003939
      390000000000000000000000000000000000000000000000000000000000BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5EF00CEC6C600F7F7F700F7F7F700EFEFEF00EFEF
      E700E7E7E700E7E7DE00E7E7E700E7E7E700E7E7E700E7E7E700DEDEDE00DEDE
      D600D6D6D600CECECE00CECECE00ADADAD00108CDE000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B54A1800F7633100E75A1800E75A1800B54A
      1800B54A18000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000084848400C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C6000000000000000000FFFFFF000000
      000000000000C6C6C600C6C6C600FFFFFF00C6C6C600C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B0000BDBD007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5EF00CEC6C600F7F7F700F7F7F700EFEFEF00E7E7
      E700CECEC600C6C6C600D6D6D600E7E7E700E7E7E700E7E7E700E7E7E700DEDE
      DE00DEDED600D6D6D600CECECE00ADADAD00108CDE000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000A5421800F7633100E75A1800E75A1800B54A
      1800B54A18000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484840084848400848484000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      7B007B7B7B000000000000000000000000000000000000000000007B7B007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5EF00CEC6C600FFFFFF00F7F7F700EFEFEF009494
      C6004242AD008C8C9400ADADAD00D6D6D600E7E7E700E7E7E700E7E7E700E7E7
      E700DEDEDE00DEDED600D6D6D600ADADAD001094DE000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B54A1800F7633100E75A1800E75A1800B54A18000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000C6C6C600C6C6C600C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B000000000000000000007B
      7B007B7B7B00BDBDFF00BDBDFF00000000000000000000000000007B7B000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5EF00CEC6C600FFFFFF00FFFFF700E7E7E7003131
      B5000000AD001818A5008C8C8C00BDBDBD00E7E7DE00E7E7E700E7E7E700E7E7
      E700E7E7E700DEDEDE00DEDED600ADADAD001094DE000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000A5421800F7633100E75A2100E75A2100B54A18000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00C6C6C600C6C6C600C6C6C600000000000000000000000000C6C6
      C60000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00C6C6C600C6C6
      C600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B00393939007B7B7B00007B
      7B007B7B7B0000000000BDBDFF007B7B7B007B7B7B0000000000007B7B003939
      39007B7B7B007B7B7B007B7B7B00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5EF00CEC6C600FFFFFF00F7F7EF00ADADCE000000
      AD000000AD000000AD0052529C009C9C9C00CECECE00E7E7E700E7E7E700E7E7
      E700E7E7E700E7E7E700DEDEDE00ADADAD001094DE000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000A5421800F7633100E75A2100E75A2100B54A18000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6C6C600000000000000000000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF00C6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B007B7B7B0000000000007B
      7B007B7B7B0000000000000000007B7B7B000000000000000000007B7B003939
      7B007B7BFF00BDBDFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5F700CEC6C600FFFFFF00E7E7E7003131B5000000
      AD002929A5000000AD000000AD0084849400B5B5B500DEDEDE00E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700ADADAD001094E7000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B54A1800F7633100E75A2100E75A2100B54A1800000000000000
      0000000000000000000000000000000000008418000084180000841800008418
      000084180000841800008418000084180000841800008418000084180000A542
      1800A54218000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B007B7B7B0000000000007B
      7B007B7B7B0000000000000000007B7B7B000000000000000000007B7B000000
      7B003939FF007B7BFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010ADF700CEC6C600FFFFFF004A4AC6000000AD000000
      AD009494B5007373C6000000AD003131AD0094949400C6C6C600E7E7E700E7E7
      E700E7E7E700E7E7E700E7E7E700ADADAD00109CE7000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A5421800F7633100E75A2100E7632100B54A1800000000000000
      00000000000000000000000000000000000000000000A5421800E75A1800F763
      3100F7633100F7633100F7633100F7633100F7633100F7633100F7633100B54A
      1800B54A18000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF000000000000000000000000000000000000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B007B7B7B0000000000007B
      7B00393939007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B00007B7B000000
      7B00BDBDFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010ADF700CEC6C600FFFFFF009C9CE7000808B5005252
      C600E7E7DE00EFEFEF003939C6000000AD006363A500A5A5A500CECECE00E7E7
      E700E7E7E700E7E7E700E7E7E700ADADAD00109CE7000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A5421800F7633100E7632100B54A180000000000000000000000
      0000000000000000000000000000000000000000000000000000A5421800D68C
      3900D68C3900EF6B4200EF6B4200EF6B4200EF6B4200EF6B4200EF6B4200B54A
      1800B54A18000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF0000FF
      FF00C6C6C6008484840000000000000000000000000000000000000000000000
      000000000000000000000000000000FFFF0000FFFF000000000000FFFF0000FF
      FF0000FFFF0000FFFF00C6C6C600000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B007B7B7B0000000000397B
      7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B000000
      BD000000FF00BDBDFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010ADF700CEC6C600FFFFFF00FFFFFF00FFFFFF00F7F7
      F700FFFFFF00FFFFFF00EFEFF7002121BD000000B50084849C00ADADAD00D6D6
      D600E7E7E700EFEFEF00EFEFE700ADADAD00109CE7000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A5421800F7633100E7632100B54A180000000000000000000000
      000000000000000000000000000000000000000000000000000000000000A542
      1800A5421800D68C3900EF844A00EF845200EF8C5200EF8C5200EF6B4200B54A
      1800B54A18000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6C6C60000FFFF00C6C6C60000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00000000000000000000FF
      FF0000FFFF00C6C6C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B007B7B7B0000000000BDBD
      FF000000FF007B7BFF0000000000000000007B7B7B000000000000000000BDBD
      FF000000FF007B7BFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010ADF700CEC6C600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00DEDEEF001010B5001010B5009494A500B5B5
      B500DEDEDE00EFEFE700EFEFEF00ADADAD00109CE7000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A5421800F7633100E75A1800B54A180000000000000000000000
      0000000000000000000000000000000000000000000000000000A5421800EF84
      4A00EF844A00EF844A00EF845200EF8C5200EF8C5200EF8C5200EF6B4200B54A
      1800B54A18000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B007B7B7B00000000003939
      FF000000FF007B7BFF0000000000000000007B7B7B00000000007B7BFF003939
      FF000000FF007B7BFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010ADF700CEC6C600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEEF001010B5002121B500A5A5
      AD00C6C6BD00DEDEDE00EFEFE700ADADAD00109CE7000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A5421800F7633100E7631800B54A180000000000000000000000
      00000000000000000000000000000000000000000000A5421800EF844A00EF84
      4A00EF844A00EF845200EF8C5200EF8C5200EF8C5200EF8C5200EF6B4200B54A
      1800B54A18000000000000000000000000000000000000000000000000000000
      0000000000000000000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FFFF0000FFFF0000FFFF000000000000FFFF0000FF
      FF0000000000FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B007B7B7B00000000000000
      00007B7BFF00BDBDFF000000000000000000393939007B7B7B00000000007B7B
      FF007B7BFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60018ADF700CEC6C600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7F7002121BD003131
      B500B5B5B500C6C6C600DEDEDE00ADADAD00109CE7000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B54A1800F7633100E7632100E76B2900B54A1800000000000000
      000000000000000000000000000000000000A5421800EF844A00EF844A00EF84
      5200EF845200EF8C5200EF8C5200DE8C6B00D68C3900EF8C5200EF6B4200B54A
      1800B54A18000000000000000000000000000000000000000000000000000000
      000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000000000000000000000
      0000C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C600848484000000000000FFFF0000FFFF000000000000FFFF000000000000FF
      FF0000000000FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B007B7B7B007B7BBD007B7B
      BD007B7BBD007B7BBD007B7BBD00BDBDDE007B7B7B007B7BBD007B7BBD007B7B
      BD007B7BBD007B7BBD00BDBDDE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60018ADF700CEC6C600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7005252
      C6003131BD00BDBDC600D6D6D600A5A5A500109CEF000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B54A1800F7633100E7632100E76B2900B54A1800000000000000
      000000000000000000000000000000000000A5421800EF844A00EF844A00EF84
      5200EF845200EF8C5200EF8C5200DE8C6B00D68C3900EF8C5200EF6B4200B54A
      1800B54A180000000000000000000000000000000000000000000000000000FF
      FF0000FFFF0000FFFF0000FFFF000000000000000000C6C6C600C6C6C600C6C6
      C60000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF000000
      0000848484000000000000FFFF0000FFFF000000000000FFFF0000FFFF000000
      000000000000FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B007B7B7B00000000000000
      0000000000000000000000000000000000007B7B7B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60018ADF700CEC6C600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      F7009C9CDE004242C600E7E7E700ADA5A50010A5EF000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000A5421800E76B2900E76B2900E76B3100A5421800A542
      1800A5421800A5421800A5421800A5421800EF844A00EF844A00EF845200EF8C
      5200EF8C5200EF8C5200DE8C6B00B54A1800A5421800D68C3900EF6B4200B54A
      1800B54A180000000000000000000000000000000000000000000000000000FF
      FF0000FFFF000000000000000000C6C6C600C6C6C60000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF000000
      0000848484000000000000FFFF0000FFFF000000000000FFFF00848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60018ADFF00CEC6C600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00F7F7F700F7F7F700ADADAD0010A5EF000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B54A1800F7633100E76B3100E7733100E7733900E773
      3900E7733900E77B4200EF7B4200EF844A00EF844A00EF845200EF8C5200EF8C
      5200EF8C5200EF6B4200B54A18000000000000000000A5421800EF6B4200B54A
      1800B54A180000000000000000000000000000000000000000000000000000FF
      FF0000000000C6C6C600C6C6C60000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00000000008484
      84000000000000FFFF0000FFFF000000000000FFFF0000FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60018B5FF00CEC6C600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFF700ADADAD0010A5EF000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000A5421800F7633100E7733900E77B3900EF7B
      4200EF7B4200EF7B4200EF844A00EF845200EF845200EF8C5200EF8C5200EF6B
      4200EF6B4200B54A180000000000000000000000000000000000A5421800B54A
      1800B54A18000000000000000000000000000000000000000000000000000000
      0000C6C6C60000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00000000008484
      84000000000000FFFF0000FFFF000000000000FFFF0000FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60018B5FF00CEC6C600FFFFFF00FFFFFF00FFFFFF006363
      6300636363006363630063636300636363006363630063636300636363006363
      6300FFFFFF00FFFFFF00FFFFFF00ADADAD0010A5EF000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B54A1800A5421800EF6B4200EF7B
      4200EF7B4200EF844A00EF845200EF845200EF8C5200EF6B4200B54A1800F752
      1800F7521800000000000000000000000000000000000000000000000000B54A
      1800B54A18000000000000000000000000000000000000000000000000000000
      00000000000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000000000848484000000
      000000FFFF0000FFFF000000000000FFFF0000FFFF0084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60018B5FF00CEC6C600FFFFFF00FFFFFF00A5A5A5009C9C
      A5009C9CA5009C9CA5009C9CA5009C9CA5009C9CA5009C9CA5009C9CA500848C
      8C0063636300FFFFFF00FFFFFF00ADADAD0010A5EF000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F7521800A542
      1800A5421800A5421800A5421800B54A1800B54A1800F7521800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6C6C60000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000000000848484000000
      000000FFFF0000FFFF000000000000FFFF0000FFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000073D60010A5EF00CEC6C600CEC6C600C6C6C600A5A5A500DEDE
      E700C6C6C600B5B5B500B5B5B500B5B5B500B5B5B500B5B5B500B5B5B5009C9C
      A50063636300ADADAD00ADADAD00ADADAD001094DE000073D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000C6C6C60000FFFF0000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000FFFF0000000000848484000000000000FF
      FF0000FFFF000000000000FFFF0000FFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000073D60010A5EF0018B5FF0018ADF700A5A5A500FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B5B5
      B5006363630010A5E70010A5E7001094DE000073D60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000FFFF0000FFFF0000FFFF0000FF
      FF0000FFFF0000FFFF0000FFFF0000000000848484000000000000FFFF0000FF
      FF000000000000FFFF0000FFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000073D6000073D6000073D600006BCE00A5A5
      A500DEDEE700C6C6C600C6C6C600B5B5B500B5B5B500B5B5B500B5B5B5007B7B
      7B00006BCE00006BCE00006BCE000073D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C60000000000848484000000000000FFFF0000FFFF000000
      000000FFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000A5A5A5009C9CA500848C8C00848C8C00848C8C00848C8C00848C8C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FFFF0000FFFF0000FFFF0000FFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000FFFF0000FFFF0000FFFF0000FFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000031639C0031316300003163000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000031639C0031316300003163000031
      6300000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D60000000000000000000000000042A5
      EF00086BBD00086BBD0010425A00082131000821310073180000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300003163000031
      6300000042000000000021212100212121000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000001042
      5A0042A5EF0042A5EF000884E7009463630094636300C6630000731800007318
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300003163000031
      6300003163000000000010101000212121002121210000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000001042
      5A0042A5EF0042A5EF000884E7009463630094636300C6630000731800007318
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300003163000031
      6300000042000000000010101000101010000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      000010425A0010425A0042A5EF00D68C3100D68C3100CE842900C6630000C663
      0000731800000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300003163000031
      6300000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000094636300E7A55A00E7A55A00D68C3100CE842900CE84
      2900C66300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000042A5EF00086BBD0010425A00082131007318
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300003163000031
      6300000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000094636300E7A55A00E7A55A00D68C3100CE842900CE84
      2900C66300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000010425A0042A5EF000884E70094636300C663
      0000731800000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300003163000000
      4200000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600393939007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B003939
      390000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000F7D69C00F7D69C00F7CE7300E7A55A00E7A5
      5A00D68C3100C6630000C6630000731800000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000010425A0042A5EF00D68C3100CE84
      2900C66300007318000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300003163000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B0000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000C6630000C6630000F7D69C00F7CE7300F7CE
      7300E7A55A00CE842900CE842900C66300007318000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000094636300E7A55A00D68C
      3100CE842900C663000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300003163000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6007B7B7B0039393900000000000000
      0000BDBDBD00393939007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B0039393900CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000C6630000C6630000F7D69C00F7CE7300F7CE
      7300E7A55A00CE842900CE842900C66300007318000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F7D69C00F7CE
      7300E7A55A00D68C3100C6630000731800000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300003163000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6007B7B7B007B7B7B00000000000000
      0000393939000000000000000000000000000000000000000000000000000000
      00000000000000000000BDBDBD0000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      00000000000000000000000000000000000000000000C6630000F7D69C00F7D6
      9C00F7CE7300D68C3100D68C3100CE842900C663000008213100082131000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6630000F7D6
      9C00F7CE7300E7A55A00CE842900C66300007318000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300000042000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6007B7B7B007B7B7B0000000000BDBD
      BD007B7B7B0000000000000000007B7BFF007B7BFF0000000000BDBDFF007B7B
      FF007B7BFF00000000003939390000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6630000F7CE7300F7CE73000884E7000884E700CE842900CE8429007318
      00000000000000000000086BBD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C663
      0000F7D69C00F7CE7300D68C3100CE842900C663000008213100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6007B7B7B007B7B7B00000000003939
      390000000000BDBDFF000000FF003939FF000000FF007B7BFF00BDBDFF000000
      FF00BDBDFF00393939000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6630000F7CE7300F7CE73000884E7000884E700CE842900CE8429007318
      00000000000000000000086BBD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6630000F7CE73000884E7000884E700CE842900731800000000
      0000086BBD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D60000000000BDBDBD007B7B7B00BDBD
      BD0000000000BDBDFF00BDBDFF00BDBDFF000000FF00000000003939FF007B7B
      FF00BDBDBD00000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000884E7000884E70042A5EF00E7A55A00D68C3100D68C3100C663
      000073180000731800000000000010425A0010425A0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000884E70042A5EF00E7A55A00D68C3100C66300007318
      00000000000010425A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000ADADAD009C9C9C009C9C9C000000000000000000000000000000
      00000000000000000000000000006363CE0031639C0031316300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000393939000000
      0000000000007B7BFF003939FF000000FF00BDBDFF00BDBDFF000000FF000000
      000039393900000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000086BBD00086BBD00F7D69C00F7CE7300E7A55A00E7A55A00CE84
      2900C6630000C663000073180000086BBD00086BBD0010425A00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000086BBD00F7D69C00F7CE7300E7A55A00CE842900C663
      000073180000086BBD0010425A00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000BDBDBD00BDBDBD00BDBDBD00ADADAD005252520000000000000000000000
      00000000000000000000000000006363CE0031639C0000316300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600000000007B7B7B00BDBDBD00BDBD
      FF007B7BFF00BDBDFF000000FF0000000000000000003939FF007B7BFF000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C6630000F7D69C00F7CE7300F7CE7300D68C
      3100CE842900CE842900C66300000000000000000000086BBD0010425A001042
      5A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C6630000F7D69C00F7CE7300D68C3100CE84
      2900C663000000000000086BBD0010425A000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CECECE00DEDEDE00CECECE00BDBDBD005252520052525200000000000000
      000000000000000000000000000031639C0031639C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000039393900000000007B7B
      FF003939FF003939FF003939FF00BDBDFF003939FF000000FF00000000007B7B
      7B0000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C6630000F7D69C00F7CE7300F7CE7300D68C
      3100CE842900CE842900C66300000000000000000000086BBD0010425A001042
      5A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6630000F7CE7300F7CE
      7300D68C3100C66300007318000000000000086BBD0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DEDEDE00EFEFEF00DEDEDE00BDBDBD005252520063636300525252000000
      0000000000000000000000000000313163003131630000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600000000007B7B7B0000000000BDBD
      FF007B7BFF00BDBDFF0000000000000000007B7BFF00BDBDFF00000000003939
      390000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C6630000C6630000F7CE
      7300F7CE7300F7CE7300D68C3100C6630000C663000073180000000000000000
      0000086BBD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F7D69C00F7CE
      7300E7A55A00CE842900C6630000731800000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CECECE00DEDEDE00CECECE00BDBDBD005252520063636300636363006363
      6300525252005252520052525200000000003131630000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D60000000000BDBDBD00000000000000
      0000000000000000000000000000000000000000000000000000BDBDBD000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F7D6
      9C00F7CE7300F7CE7300E7A55A00CE842900CE842900C6630000731800007318
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6630000F7D6
      9C00F7CE7300D68C3100CE842900C66300007318000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BDBDBD00ADADAD00ADADAD00ADADAD00CECECE00BDBDBD006363
      6300737373006363630063636300525252000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000084848400848484008484
      8400848484008484840084848400424242002121210084848400424242000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F7D6
      9C00F7CE7300F7CE7300E7A55A00CE842900CE842900C6630000731800007318
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C663
      0000F7D69C00E7A55A00D68C310010425A0010425A0010425A00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000EFEFEF00DEDEDE00BDBDBD00ADADAD007373
      730073737300ADADAD0063636300636363005252520000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000084848400424242006363
      6300424242002121210021212100424242002121210084848400212121000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C663
      0000F7D69C00F7D69C00F7CE7300D68C3100D68C3100CE842900C6630000C663
      0000731800000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000086BBD0042A5EF000884E7000884E70010425A00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEDEDE00DEDEDE00ADADAD00BDBD
      BD009C9C9C008C8C8C00ADADAD00636363006363630052525200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6004242420084848400000000002121
      2100424242002121210063636300424242004242420084848400000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6630000C6630000F7D69C00E7A55A00E7A55A00D68C310010425A001042
      5A0010425A0010425A0010425A00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000086BBD00B5DEFF0042A5EF000884E70000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00ADADAD009C9C
      9C00BDBDBD00ADADAD008C8C8C009C9C9C006363630063636300525252000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6002121210042424200212121004242
      4200212121004242420042424200424242004242420042424200000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6630000C6630000F7D69C00E7A55A00E7A55A00D68C310010425A001042
      5A0010425A0010425A0010425A00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000086BBD00086BBD00086BBD0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000ADADAD00DEDEDE00DEDE
      DE00CECECE00DEDEDE00BDBDBD00ADADAD009C9C9C0063636300636363000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000086BBD00086BBD0042A5EF000884E7000884
      E7000884E70010425A0010425A00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000ADADAD00EFEFEF00DEDE
      DE0000000000003163006363CE0063636300ADADAD009C9C9C00636363000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000086BBD00086BBD00B5DEFF0042A5EF0042A5
      EF000884E7000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00EFEF
      EF000000000000316300310063006363CE00BDBDBD009C9C9C009C9C9C009C9C
      9C00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000086BBD00086BBD00B5DEFF0042A5EF0042A5
      EF000884E7000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00EFEFEF000000000000000000003163000031630063636300BDBDBD009C9C
      9C009C9C9C009C9C9C0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000086BBD00086BBD00086B
      BD00086BBD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00CECECE00ADADAD000000000000000000BDBDBD009C9C9C009C9C
      9C00BDBDBD00636363009C9C9C00636363003131310000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFEFEF00DEDEDE00BDBDBD00BDBDBD00636363005252
      5200000000006363630000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFEFEF00DEDEDE00BDBDBD006363
      6300525252000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6D600CED6
      D600CED6D600CED6D600CED6D600CED6D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000101010001010
      1000101010000042000000420000004200000042000000420000004200000042
      0000004200000042000000420000004200000042000000420000004200000042
      0000004200000042000000420000004200000042000000420000004200000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7BCE001010AD001010AD005A5AC6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009494DE009494D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      5200525252001010100000840000008400000084000000840000008400000084
      0000008400000084000000840000008400000084000000840000008400000084
      0000008400000084000000840000008400000084000000840000008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      BD000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484DE000008AD000010AD001010A5008C8CD60000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      1000101010006BCE84006BCE840063CE7B005ACE7B0052C6730052C66B004AC6
      6B004AC66B0042C6630042C6630039C65A0031BD5A0029BD520029BD520021BD
      4A0021BD4A0021BD4A0018BD420018BD420018BD420018BD4200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      BD000000BD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003131310031313100313131003131310031313100A5A5A500A5A5A500A5A5
      A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5A500A5A5
      A500A5A5A500A5A5A50031313100313131003131310031313100000000000000
      0000000000000000000000000000000000000000000000000000000000000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B5000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B5000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      1000101010006BCE84006BCE840063CE7B005ACE7B0052C6730052C66B004AC6
      6B004AC66B0042C6630042C6630039C65A0031BD5A0029BD520029BD520021BD
      4A0021BD4A0021BD4A0018BD420018BD420018BD420018BD4200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000BD000000BD000000
      BD000000BD000000000000000000000000000000000000000000000000000000
      000000000000000000000000BD000000BD000000000000000000000000003131
      31004242420039393900393939003939390039393900B5B5B500C6C6C6003939
      390052525200525252005A5A5A0039393900D6D6D600D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D60031313100313131003131310021212100212121000000
      00000000000000000000000000000000000000000000000000009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E70000000000000000000000000000000000000000007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500000000000000000000000000000000000000000010101000FFFFFF005252
      520052525200101010006BCE84006BCE840063CE7B005ACE7B0052C6730052C6
      6B0052C66B004AC66B0042C6630042C6630039C65A0031BD5A0029BD520029BD
      520029BD520021BD4A0021BD4A0018BD420018BD420018BD4200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000BD000000BD000000
      BD000000BD000000000000000000000000000000000000000000000000000000
      000000000000000000000000BD000000BD000000000000000000000000003131
      31004242420042424200424242003939390039393900B5B5B500C6C6C6003939
      39004A4A4A00525252005252520039393900D6D6D600D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D60029292900313131003131310021212100292929002121
      21000000000000000000000000000000000000000000000000003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD6000000000000000000000000007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE00000000000000000000000000000000007B7B7B00101010001010
      1000101010007BD6940073CE8C006BCE84006BCE840063CE7B005ACE7B0052C6
      730052C6730052C66B004AC66B0042C6630042C6630039C65A00101010001010
      1000101010001010100010101000101010001010100018BD4200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000BD000000BD000000
      BD000000BD000000BD000000BD00000000000000000000000000000000000000
      00000000BD000000BD0000000000000000000000000000000000000000003131
      31004242420042424200424242004242420039393900B5B5B500C6C6C6003939
      3900424242004A4A4A005252520039393900D6D6D600D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D60029292900292929003131310021212100292929002929
      29000000000000000000000000000000000000000000000000009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600000000006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C000000000000000000000000000000000010101000FFFFFF005252
      520052525200101010007BD6940073CE8C006BCE84006BCE840063CE7B005ACE
      7B005ACE7B0052C6730052C66B004AC66B0042C6630042C6630039C65A0031BD
      5A0031BD5A0029BD520029BD520021BD4A0021BD4A0018BD4200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000BD000000BD000000
      BD000000BD000000BD000000BD00000000000000000000000000000000000000
      00000000BD000000BD0000000000000000000000000000000000000000003131
      31004242420042424200424242004242420039393900B5B5B500BDBDBD003939
      390039393900424242004A4A4A0039393900CECECE00D6D6D600D6D6D600D6D6
      D600D6D6D600D6D6D60029292900292929002929290021212100292929002929
      2900000000000000000000000000000000000000000000000000000000009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE000000000000000000000000007B7B7B00101010001010
      1000101010008CD69C0084D69C0084D694007BCE8C006BCE84006BCE840063CE
      7B0063CE7B005ACE7B0052C6730052C66B004AC66B0042C6630042C6630039C6
      5A0039C65A0031BD5A0029BD520029BD520021BD4A0021BD4A00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      BD000000BD000000BD000000BD000000000000000000000000000000BD000000
      BD000000BD000000BD0000000000000000000000000000000000000000003131
      31004242420042424200424242004242420039393900B5B5B500BDBDBD003939
      390039393900393939004242420039393900CECECE00CECECE00D6D6D600D6D6
      D600D6D6D600D6D6D60021212100292929002929290021212100292929002929
      2900000000000000000000000000000000000000000000000000000000006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC60000000000000000000000000010101000FFFFFF005252
      520052525200101010008CD69C0084D69C0084D694007BCE8C0073CE8C006BCE
      84006BCE840063CE84005ACE7B005ACE730052C673004AC66B004AC66B0042C6
      630042C6630039C6630031C65A0029BD520029BD520021BD4A00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000BD000000BD000000BD00BD00BD00BD00
      BD00000000000000000000000000000000000000000000000000000000003131
      31004242420042424200424242004242420039393900B5B5B500BDBDBD003939
      390031313100393939003939390039393900C6C6C600CECECE00CECECE00D6D6
      D600D6D6D600D6D6D60021212100212121002929290021212100292929002929
      2900000000000000000000000000000000000000000000000000000000004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC600000000000000000000000000000000007B7B7B00101010001010
      1000101010009CD6A50094D6A5008CD69C0084D69C0084D694007BCE8C0073CE
      8C0073CE8C006BCE840063CE84005ACE7B005ACE730052C673004AC66B004AC6
      6B004AC66B0042C6630039C6630031C65A0031BD520029BD5200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000BD000000BD000000BD00BD00BD00BD00
      BD00000000000000000000000000000000000000000000000000000000003131
      31004A4A4A004A4A4A00424242004242420039393900B5B5B500B5B5B5003939
      390031313100313131003131310039393900C6C6C600C6C6C600CECECE00CECE
      CE00CECECE00D6D6D60021212100212121002121210021212100292929002929
      2900000000000000000000000000000000000000000000000000000000007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00000000000000000000000000000000000000000010101000FFFFFF005252
      520052525200101010009CD6A50094D6A5008CD69C0084D69C0084D694007BCE
      8C007BCE8C0073CE8C006BCE840063CE84005ACE7B005ACE730052C673004AC6
      6B004AC66B004AC66B0042C6630039C6630031C65A0031BD5200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BD00BD00BD00BD000000BD000000BD000000BD00000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004A4A4A004A4A4A004A4A4A004242420039393900B5B5B500B5B5B500B5B5
      B500BDBDBD00BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600C6C6C600CECE
      CE00CECECE00CECECE0021212100212121002121210021212100292929002929
      2900000000000000000000000000000000000000000000000000000000000000
      0000000000001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00000000000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      520052525200101010009CD6A50094D6A5008CD69C0084D69C0084D694007BCE
      8C007BCE8C0073CE8C006BCE840063CE84005ACE7B005ACE730052C673004AC6
      6B004AC66B004AC66B0042C6630039C6630031C65A0031BD5200008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BD00BD00BD00BD000000BD000000BD000000BD00000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31004A4A4A004A4A4A004A4A4A004A4A4A003939390039393900393939003939
      3900393939003939390039393900393939003939390039393900393939003939
      3900393939003939390039393900393939003939390031313100313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B50000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500A5DEAD009CD6A50094D6A5008CD69C0084D69C0084D6
      940084D694007BCE8C0073CE8C006BCE840063CE84005ACE7B005ACE730052C6
      730052C673004AC66B004AC66B0042C6630039C6630031C65A00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000BD000000BD00BD00BD000000BD000000BD000000BD000000
      BD00000000000000000000000000000000000000000000000000000000003131
      31004A4A4A004A4A4A004A4A4A004A4A4A004A4A4A0042424200424242004242
      4200424242004242420042424200393939003939390039393900393939003939
      3900393939003131310031313100313131003131310031313100313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B5000000000000000000000000000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500A5DEAD009CD6A50094D6A5008CD69C0084D6
      9C0084D69C0084D694007BCE8C0073CE8C006BCE840063CE84005ACE7B005ACE
      73005ACE730052C673004AC66B004AC66B0042C6630039C66300008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000BD000000BD00BD00BD000000BD000000BD000000BD000000
      BD00000000000000000000000000000000000000000000000000000000003131
      31004A4A4A004A4A4A004A4A4A004A4A4A004A4A4A004A4A4A00424242004242
      4200424242004242420042424200424242003939390039393900393939003939
      3900393939003939390031313100313131003131310031313100313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500000000000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB500A5DEAD009CD6A50094D6A5008CD6
      9C008CD69C0084D69C0084D694007BCE8C0073CE8C006BCE840063CE84005ACE
      7B005ACE7B005ACE730052C673004AC66B004AC66B0042C66300008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      BD000000BD000000BD000000BD000000000000000000000000000000BD000000
      BD000000BD000000BD00BD00BD00BD00BD000000000000000000000000003131
      3100525252004A4A4A00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0031313100313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB500ADDEB500A5DEAD009CDEAD009CD6
      A5009CD6A50094D69C008CD69C0084D694007BD6940073CE8C006BCE840063CE
      840063CE84005ACE7B005ACE730052C673004AC66B004AC66B00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      BD000000BD000000BD000000BD000000000000000000000000000000BD000000
      BD000000BD000000BD00BD00BD00BD00BD000000000000000000000000003131
      31005252520052525200F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0031313100313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B5000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500A5DEAD009CDE
      AD009CDEAD009CD6A50094D69C008CD69C0084D694007BD6940073CE8C006BCE
      84006BCE84006BCE840063CE7B005ACE7B0052C6730052C66B00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD00BD00BD00BD000000BD000000BD00BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000BD00BD00BD00BD000000BD000000BD000000000000000000000000003131
      31005252520052525200F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0031313100313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE0000000000000000000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500A5DE
      AD00A5DEAD009CDEAD009CD6A50094D69C008CD69C0084D694007BD6940073CE
      8C0073CE8C006BCE84006BCE840063CE7B005ACE7B0052C67300008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD00BD00BD00BD000000BD000000BD00BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000BD00BD00BD00BD000000BD000000BD000000000000000000000000003131
      31005252520052525200F7F7FF00B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400F7F7FF0039393900313131002929
      2900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB5000084000000420000004200000042
      0000004200000042000000420000004200000042000000420000004200000042
      00000042000000420000004200006BCE840063CE7B005ACE7B00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000BD000000BD00BD00BD00BD00BD00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005252520052525200F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0039393900393939002929
      2900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500000000000000
      000000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB5000084000000420000004200000042
      0000004200000042000000420000004200000042000000420000004200000042
      00000042000000420000004200006BCE840063CE7B005ACE7B00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000BD000000BD00BD00BD00BD00BD00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005A5A5A0052525200F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0039393900393939002929
      2900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C6000000
      0000000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB5000084000021BD4A0031BD520042C6
      630042C6630052C6730063CE7B006BCE84007BCE94008CD69C0094D6A500A5DE
      AD00A5DEAD00ADDEB500004200006BCE84006BCE840063CE7B00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000FFFFFF00FFFFFF00000000000000000000000000FFFF
      FF00FFFFFF0000000000000000000000000000000000FFFFFF00FFFFFF000000
      0000000000000000000000000000FFFFFF00BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005A5A5A005A5A5A00F7F7FF00B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400F7F7FF0039393900393939002929
      2900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00000000008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE0000000000000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB5000084000018BD420021BD4A0031BD
      520031BD520042C6630052C6730063CE7B006BCE84007BCE94008CD69C0094D6
      A50094D6A500A5DEAD000042000073CE8C006BCE84006BCE8400008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000FFFFFF00FFFFFF00000000000000000000000000FFFF
      FF00FFFFFF0000000000000000000000000000000000FFFFFF00FFFFFF000000
      0000000000000000000000000000FFFFFF00BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005A5A5A005A5A5A00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0039393900393939002929
      2900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE0000000000000000008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B500000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB5000084000018BD420018BD420021BD
      4A0021BD4A0031BD520042C6630052C6730063CE7B006BCE84007BCE94008CD6
      9C008CD69C0094D6A500004200007BD6940073CE8C006BCE8400008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005A5A5A005A5A5A00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0042424200393939002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600000000000000000000000000000000007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C600000000000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB5000084000018BD420018BD420018BD
      420018BD420021BD4A0031BD520042C6630052C6730063CE7B006BCE84007BCE
      94007BCE94008CD69C000042000084D69C0084D694007BCE8C00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31005A5A5A005A5A5A00F7F7FF00B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C8400B59C
      8400B59C8400B59C8400B59C8400B59C8400F7F7FF0042424200424242002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C60000000000000000000000000000000000000000000000
      00005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE0000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB5000084000018BD420018BD420018BD
      420018BD420018BD420021BD4A0031BD520042C6630052C6730063CE7B006BCE
      84006BCE84007BCE9400004200008CD69C0084D69C0084D69400008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      3100636363005A5A5A00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0042424200424242002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE0000000000000000000000000000000000000000000000
      0000000000003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B5000000000000000000000000007B7B7B00101010001010
      100010101000ADDEB500ADDEB500ADDEB5000084000000840000008400000084
      0000008400000084000000840000008400000084000000840000008C0000088C
      0800088C0800088C08000084000094D6A5008CD69C0084D69C00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD0000000000000000000000BD000000BD000000BD0000000000
      000000000000BD000000BD000000BD000000BD0000000000000000000000BD00
      0000BD000000BD000000BD00000000000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31006363630063636300F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7
      FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF00F7F7FF0029292900848484002929
      2900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000004242D6002129D6005A7BF700739CFF005284
      FF000808C6000000000000000000000000000000000000000000000000000000
      000000000000000000002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE0000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500A5DEAD009CD6A50094D6A5008CD69C00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD0000000000000000000000BD000000BD000000BD0000000000
      000000000000BD000000BD000000BD000000BD0000000000000000000000BD00
      0000BD000000BD000000BD00000000000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000003131
      31006363630063636300C65A0800C65A0800C65A0800C65A0800C65A0800C65A
      0800C65A0800C65A0800C65A0800C65A0800C65A0800C65A0800C65A0800C65A
      0800C65A0800C65A0800C65A0800C65A0800C65A080000000000000000002929
      2900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A5A5EF004A4ADE000810CE001821
      D6008484E7000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001818C6001839E7000810CE002121BD008484
      DE00000000000000000000000000000000000000000010101000FFFFFF005252
      52005252520010101000ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500A5DEAD009CD6A50094D6A5008CD69C00008400000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00003131310031313100E77B1800E77B1800E77B1800E77B1800E77B1800E77B
      1800E77B1800E77B1800E77B1800E77B1800E77B1800E77B1800E77B1800E77B
      1800E77B1800E77B1800E77B1800E77B1800E77B180029292900292929000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131C600ADADE700000000000000
      000000000000000000000000000000000000000000007B7B7B00101010000084
      000000840000ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDEB500ADDE
      B500ADDEB500ADDEB500ADDEB500A5DEAD009CD6A50094D6A5008CD69C000042
      0000004200000000000000000000000000000000000000000000000000000000
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000BD000000BD00
      0000BD000000BD000000BD000000BD000000BD000000BD000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      0000008400000084000000840000008400000084000000840000008400000084
      0000008400000084000000840000008400000084000000840000008400000084
      0000008400000084000000840000008400000084000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008C8C
      8C008C8C8C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      0000FF000000FF0000008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFE7
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      00007373730073737300FF000000FF000000FF0000008C8C8C008C8C8C008C8C
      8C008C8C8C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      0000007B00000073000000730000007300000073000000730000007300000073
      0000007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF9C0000FF9C
      0000FFE7AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000007373
      73008C8C8C008C8C8C00737373007373730073737300FF000000FF0000008C8C
      8C008C8C8C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      5200007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF9C0800FFCE8C00F7BD
      8C00FF9C0000FFE7AD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000007373
      73009C9C9C009C9C9C008C8C8C008C8C8C008C8C8C007373730073737300FF00
      0000FF000000FF0000008C8C8C008C8C8C008C8C8C008C8C8C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF9C0800FFC68400FFCE9C00FFCE
      9C00E7AD7300FF9C080000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000737373008C8C
      8C00ADADAD00ADADAD009C9C9C009C9C9C009C9C9C008C8C8C008C8C8C007373
      73007373730073737300FF000000FF0000008C8C8C008C8C8C008C8C8C000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF9C0800FFC67B00FFCE9C00FFC68C00FFC6
      8C00FFC68C00D69C6300FF9C0800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000737373009C9C
      9C00BDBDBD00BDBDBD00ADADAD00ADADAD00ADADAD009C9C9C009C9C9C008C8C
      8C008C8C8C008C8C8C007373730073737300FF000000FF0000008C8C8C008C8C
      8C008C8C8C008C8C8C0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF9C0800FFBD7B00FFCE9C00FFC68C00FFBD8400F7BD
      8400FFBD8400F7BD8400CE945200FF9408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000737373008C8C8C00ADAD
      AD00CECECE00737373007373730073737300BDBDBD00BDBDBD00ADADAD009C9C
      9C009C9C9C009C9C9C008C8C8C008C8C8C007373730073737300FF000000FF00
      0000FF0000008C8C8C008C8C8C00FFFFFF000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF9C0800FFBD7300FFC69400FFC68C00F7BD8400F7BD8400F7BD
      7B00F7B57B00F7B57B00E7AD7300C68C4A00F78C080000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000212121006363
      6300636363006363630063636300636363006363630063636300636363006363
      6300313131000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000737373009C9C9C00BDBD
      BD00DEDEDE0073737300FFFFFF00FFFFFF007373730073737300BDBDBD00ADAD
      AD00ADADAD00ADADAD009C9C9C009C9C9C008C8C8C008C8C8C00737373007373
      730073737300FF0000008C8C8C008C8C8C000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF941000FFBD6B00FFC68C00F7BD8400F7BD8400F7BD7B00F7B57B00F7B5
      7300F7B57300F7B57300F7B57300D69C6300CE8C4200F78C0800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000737373008C8C8C00ADADAD00CECE
      CE0073737300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00737373007373
      730073737300BDBDBD00ADADAD00ADADAD009C9C9C009C9C9C008C8C8C008C8C
      8C008C8C8C0073737300737373008C8C8C000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF9C
      1000FFBD7B00FFD6B500FFD6B500FFDEBD00FFCEA500F7B57300F7B57300F7B5
      7300F7AD6B00EFAD6B00CE945A00CE945A00BD845A00C68C4200EF8408000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B00FF7B7B00FF7B7B00BDBDBD0000000000000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FF000000737373009C9C9C00BDBDBD007373
      7300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF007373730073737300BDBDBD00ADADAD00ADADAD009C9C9C009C9C
      9C009C9C9C008C8C8C008C8C8C008C8C8C000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF9C1000F78C
      0800F7941800F7941000EF8C0000F7BD8400F7CE9C00F7B56B00F7AD6B00EFAD
      6B00EFAD6B00EFAD6300BD844A00E7840000DE7B0800DE7B1000DE7B0000E784
      0800000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B00FF7B7B00BD7B7B0039393900FF7B7B00FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000737373008C8C8C00ADADAD0073737300FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      FF000000FF00FFFFFF00FFFFFF007373730073737300BDBDBD00ADADAD00ADAD
      AD00ADADAD009C9C9C009C9C9C008C8C8C000000000000000000008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B000000000000000000000000000000000000000000000000
      00000000000000000000F78C1800F7BD8400F7C69C00EFAD6B00EFAD6B00EFAD
      6300EFA56300EFA56300BD844A00EF8410000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B00FF7B7B00BDBDBD00C6C6C6007B393900FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF000000737373009C9C9C0073737300EFEFEF00EFEF
      EF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000FF00FFFFFF00FFFFFF00FFFFFF0073737300737373007373
      7300BDBDBD00ADADAD00ADADAD008C8C8C000000000000000000008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B000000000000000000000000000000000000000000000000
      00000000000000000000FF942100F7BD8400F7C69400EFAD6300EFAD6300EFA5
      5A00EFA55A00EFA55A00B57B4200FF8C10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B006BEFEF0063BDBD0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000737373008C8C8C0073737300CECECE00CECECE00DEDE
      DE00DEDEDE00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000FF000000FF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007373730073737300BDBDBD008C8C8C000000000000000000008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B000000000000000000000000000000000000000000000000
      00000000000000000000FF9C2100F7BD7B00F7C69400EFA55A00EFA55A00EFA5
      5A00EF9C5200E79C5200B57B3900FF8C18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF000000737373008C8C8C0073737300BDBDBD00BDBDBD00BDBDBD00CECE
      CE00CECECE00DEDEDE00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00737373008C8C8C000000000000000000008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000FF942100EFB57B00F7BD8C00EFA55200EFA55200E79C
      5200E79C5200E79C4A00B57B3900F78C18000000000000000000000000000000
      0000000000000000000000940000009400000094000000940000009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF0000008C8C8C0073737300DEDEDE00CECECE00CECECE00CECECE00BDBD
      BD00BDBDBD00CECECE00DEDEDE00EFEFEF00EFEFEF00EFEFEF000000FF000000
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00737373008C8C8C000000000000000000008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000FF8C2100EFB57300EFBD8400E79C4A00E79C5200E79C
      4A00E7944A00E7944A00B5733100F78C18000000000000000000000000000000
      000000000000000000000094000031CE5A0031CE5A0018B53100009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      00007373730073737300EFEFEF00EFEFEF00DEDEDE00DEDEDE00DEDEDE00CECE
      CE00CECECE00BDBDBD00CECECE00DEDEDE00DEDEDE000000FF000000FF00EFEF
      EF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00737373008C8C8C00000000000000000000000000008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000F78C2100EFAD7300EFBD8400E7944A00E79C4A00E794
      4A00E7944200E7944200B5733100EF8418000000000000000000000000000000
      000000000000000000000094000052EF94004AEF8C0029C65200009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      0000FF7B7B00FF7B7B007B7B7B007BFFFF0063DEDE0000424200FF7B7B000000
      0000636363000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF00
      000073737300FFFFFF00FFFFFF00FFFFFF00EFEFEF00EFEFEF00EFEFEF00DEDE
      DE00DEDEDE00CECECE000000FF00BDBDBD000000FF000000FF00CECECE00DEDE
      DE00DEDEDE00EFEFEF00EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00737373008C8C8C0000000000000000000000000000000000008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      00000000000000000000F7841800EFAD6B00EFB57B00E7944200E7944200E794
      4200E7943900DE8C3900B5732900EF7B18000000000000000000000000000000
      000000000000000000000094000052EF8C004AE7840029C64A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      000000000000000000007BBDBD007BFFFF0063DEDE0000424200000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF0000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEF
      EF00EFEFEF00DEDEDE000000FF000000FF000000FF00BDBDBD00BDBDBD00CECE
      CE00CECECE00DEDEDE00DEDEDE00EFEFEF00EFEFEF00EFEFEF00EFEFEF007373
      73008C8C8C000000000000000000000000000000000000000000008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      00000000000000000000EF841800EFAD6B00EFB57300E7943900E7943900DE8C
      3900DE8C3900DE8C3100B56B2100E77B18000000000000000000009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000424242000000
      000000000000000000007BBDBD007BFFFF0063DEDE0000424200000000000000
      0000636363000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FF000000FFFF
      0000FFFF0000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00EFEFEF000000FF000000FF00DEDEDE00CECECE00CECECE00BDBD
      BD00BDBDBD00CECECE00CECECE00DEDEDE00DEDEDE00DEDEDE00737373008C8C
      8C00000000000000000000000000000000000000000000000000008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B000073000000000000000000000000000000000000000000000000
      00000000000000000000EF7B1800E7A56300EFAD7300DE8C3900DE8C3900DE8C
      3100DE8C3100DE843100B56B2100E77B210000000000000000000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B5310000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000212121004242
      42004242420042424200426363009CDEDE0084BDBD0021424200424242004242
      4200424242000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000FFFF0000FFFF
      0000FF000000FF000000FF000000FF0000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000FF00EFEFEF00EFEFEF00DEDEDE00DEDEDE00CECE
      CE00CECECE00BDBDBD00BDBDBD00CECECE00CECECE00737373008C8C8C000000
      0000000000000000000000000000000000000000000000000000008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      0000007300000073000000000000000000000000000000000000000000000000
      00000000000000000000E7731000E7A56300E7AD6B00DE8C3100DE8C3100DE84
      3100DE842900DE842900AD631800DE73210000000000000000000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A0000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000042424200CECECE00A5A5A50042424200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF000000FFFF0000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00EFEFEF00DEDE
      DE00DEDEDE00CECECE00CECECE00BDBDBD00737373008C8C8C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE731000E7A55A00E7A56B00DE842900DE842900DE84
      2900DE842100DE7B2100AD631800DE7321000000000000000000009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A0000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000042007B00DE0000009C0000004200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF0000FF00
      0000FF000000FF000000009C9C0000636300FF000000FF000000FF000000FF00
      0000FF0000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEF
      EF00EFEFEF00DEDEDE00DEDEDE00737373008C8C8C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE6B1000E79C5200E7A56300DE842100DE842900D67B
      2100D67B2100D67B2100AD631000DE7321000000000000000000009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000021003900BD0000009C0000002100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF0000FF00
      0000FF000000FF00000000FFFF00009C9C00FF000000FF000000FF000000FF00
      0000FF000000FF000000FF0000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00EFEFEF00737373008C8C8C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D6631000E79C5200E79C5A00DE7B2100D67B2100D67B
      1800D67B1800D6731800AD5A1000D66B21000000000000000000000000000000
      000000000000000000000094000063FF9C005AF78C0029CE4A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FF000000FFFF
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF00000000000000000000000000
      0000FFFFFF00737373008C8C8C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CE5A0800DE944A00E79C5200D67B1800D67B1800D673
      1800D6731000D6731000AD5A0800CE6B21000000000000000000000000000000
      000000000000000000000094000063FF9C005AF7940031CE5200009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FF000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF00
      0000737373000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD5A0800DE944200DE944A00D6731000D6731000D673
      1000D6731000D6730800AD5A0000CE6321000000000000000000000000000000
      00000000000000000000009400006BFFAD0063FFA50039D65A00009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFF0000FFFF0000FFFF0000FF000000FF000000FF00
      0000FF000000FF000000FF000000009C9C0000636300FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      7300008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD520800DE944200E7A56300DE843100D67B2100D66B
      0800CE6B0000CE6B0000AD520000C65A21000000000000000000000000000000
      0000000000000000000000940000009400000094000000940000009400000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFF0000FFFF
      0000FF000000FF000000FF00000000FFFF00009C9C00FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5520800D67B2100DE8C3900DE8C3900DE8C3900DE8C
      3100D67B2100D6731000B55A0000C65A18000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF0000FF000000FF000000FF000000FF000000FF0000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B56B2900B5521800AD4A1000AD4A1000AD4A1000A54A
      1000AD4A1800AD4A1800AD4A1800C66B31000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFF0000FFFF0000FFFF0000FF000000FF0000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFF0000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A007B5A4A007B5A4A007B5A4A00AD948C00BDADA5008C8C84008C84
      7B00C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200A5847B008C8484006363630063636300636363006363
      63006363630063636300636363006363630063636300636363008C848400A58C
      84007B5A4A007B5A4A007B5A4A00000000000000000000000000000000000000
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A4A007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7DEC600F7DEC600F7DEC600F7E7D6005A7BEF008C94A500CEC6
      C6008C8C8400BDBDBD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFF7EF005A5A5A00DEDEDE00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D6D6DE00F7FFFF00FFFFFF00FFFFFF00FFFFFF0073737300F7EF
      DE00F7D6BD00F7DEBD007B5A4A00000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7DEC600F7DEC600F7DEC600F7D6BD00F7D6BD00F7DEBD007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5521000AD4A0800A5420800A5420800A5420800A542
      0800A5420800A5421000A5421000BD5218000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7E700FFF7E700F7EFDE005A84F7002973FF004AADFF00E7E7
      E700CECEC600B5B5B50000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFFFFF005A5A5A00E7E7E700FFFFFF00FFFFFF00FFFF
      FF00B55A2100AD948400C6C6CE00FFFFFF00FFFFFF00FFFFFF0073737300FFF7
      EF00FFEFDE00F7DEC6007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7E700FFF7E700FFEFDE00FFEFDE00FFEFDE00F7DEC6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AD420000DE8C2900D67B1800D6730800CE6B0800CE6B
      0000C6630000BD630000AD520000BD4A10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      E700FFF7E700FFF7E700F7EFE7005A84F700297BFF0052B5FF006BD6FF005ABD
      FF00ADADAD009C9C9C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000084635200FFFFFF005A5A5A00E7E7E700FFFFFF00FFFFFF00E7CE
      BD0094210000A5390000ADB5BD00E7E7E700FFFFFF00FFFFFF0073737300FFFF
      F700FFF7E700F7DECE007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00AD84840094635A00B58C8C00FFF7EF00FFF7EF00FFF7
      E700FFF7E700FFF7E700FFF7E700FFF7E700FFEFE700FFF7DE00F7DEC6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AD4A0000DE8C3900DE9C5200D6731000D6731000D673
      0800D66B0800D66B0000AD520000C65210000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00F7EFE700527BF700297BFF005AB5FF006BD6FF005AC6FF00398C
      FF004273FF00D6D6CE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEDEDE00FFFFFF00FFFFFF00A539
      0000A5390000A5310000AD6B4A00ADB5BD00FFFFFF00FFFFFF0073737300FFFF
      F700FFF7E700F7E7CE007B5A4A00000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00F7EFE700A56B6B00AD7B7B00844A4A00EFDED600FFF7EF00EFDE
      CE009C736B00DEC6BD00FFF7E700FFF7E700FFF7E700FFF7E700F7DECE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B54A0000DE944200E79C5200D6731000D6731000D673
      1000D6731000D6730800AD5A0000CE5A10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00EFE7DE004A6BEF00317BFF005ABDFF006BD6FF005ABDFF00398CFF00295A
      EF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEDEDE00FFFFFF00BD734A00A531
      0000A5390000A5390000AD310000A59C9400B5BDBD00FFFFFF0073737300FFFF
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00FFF7EF00EFE7DE0094636300A573
      7300E7CEC600CEB5AD00B5848400F7D6D600A5737300946B6B00BD9C9C009463
      6300E7ADAD007B4A4A00E7D6CE00FFF7E700FFF7E700FFF7E700F7E7CE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD5A0000E7944200E79C5A00D67B1800D67B1800D673
      1800D6731000D6731000AD5A0800CE6310000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700F7F7
      EF0094948C005A7394004AADF7006BDEFF005ABDFF00398CFF00396BF700BDB5
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008C635200FFFFFF005A5A5A00DEE7E700DEBDA5009C290000A531
      0000AD735200AD390000AD390000AD4A0000A5ADB500D6D6D6007B7B7B00FFFF
      F700FFF7EF00F7E7D6007B5A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00FFF7EF00AD7B7B00E7C6C6009C63
      63008C5A5A00B57B7B00EFBDBD00E7C6C600CEA5A500A56B6B00B5848400FFCE
      CE00E7BDBD009C737300DECEBD00FFF7E700FFF7E700FFF7E700F7E7CE007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5630000E7944A00E7A55A00DE7B2100D67B2100D67B
      1800D67B1800D67B1800AD5A1000D66310000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFF
      F700F7F7EF00B5B5B5008C8C8C0084848C0084848C0084848400ADADAD00E7E7
      DE008C8C8C00E7DED6007BA5B5004AB5FF00398CFF004273FF00EFE7E700AD94
      8C00000000000000000000000000000000000000000084635200846352008463
      4A0084634A0084634A0084634A0084634A00845A4A00845A4A00845A4A00845A
      4A007B5A4A008C635200FFFFFF0063636300CEC6C600A5310000AD390000A542
      0800DEEFFF00D6A58400AD390000AD420000AD6B3900A5ADB50073737300FFFF
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700F7EFE700B58C8C00F7DEDE00E7CE
      CE00CE9C9C00EFC6C600E7C6C600DEBDBD00E7C6C600CEA5A500D6ADAD00DEB5
      B500E7C6C6008C5A5A00F7EFE700FFF7EF00FFF7E700FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BD630000E79C5200E7A56300DE842100DE842900DE7B
      2100D67B2100D67B1800AD631000D66B100000000000000000000021E7000021
      E7000021DE000018D6000018D6000018CE000010C6000010BD000010BD000008
      B5000008AD000000A5000000A500000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700DED6
      D6007B7B8400B5AD9400EFCE9C00F7CE8C00F7CE8C00F7D6A500C6B5A5004A52
      5A0094949400EFEFEF00EFE7DE004A73AD003963EF00EFEFEF00FFEFE7007B5A
      4A00000000000000000000000000000000000000000084635200FFE7D600F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DEC600F7DE
      C600F7DEC600946B5200FFFFFF0063636300AD420000AD390000AD390000BDBD
      B500F7F7FF00F7FFFF00BD632100AD420000B5420000A58C7B005A5A5A00FFF7
      F700FFF7EF00F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700B58C8C00E7CECE00E7CE
      CE00E7CECE00E7CECE00E7CECE00E7CECE00E7CECE00E7CECE00E7C6C600DEBD
      BD00DEBDBD007B4A4A00CEB5AD00D6C6BD00F7E7DE00FFF7EF00F7E7D6007B5A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000DE6B0800E79C5A00E7AD6B00DE842900DE842900DE84
      2900DE842900DE842100AD631800DE6B100000000000000000000029EF00186B
      F700185AF700185AF7001052F700104AF7000842F7000842F7000039F7000031
      F7000029F7000029F7000000A500000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700DEDEDE008484
      8400E7C69400FFCE8C00F7CE9400EFCE9400F7CE9C00F7D6A500F7CE8C00F7D6
      9C0063636B009C9C9C00949494009C9C8C00EFE7E700FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000084635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700946B5200FFFFFF0094421000AD420000B542000094735A00C6CE
      CE00BDBDBD00BDC6C600BDBDBD00B5420000B54A0000BD4A000052525200CEC6
      C600FFFFF700F7E7D600845A4A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700F7EFEF00DEC6C600BD949400A57B7B00EFDE
      DE00E7C6C600E7CECE00E7CECE00E7CECE00E7C6C600DEC6C600E7C6C600E7CE
      CE00DEB5B5009C636300C68C8C00CE949400AD8C8400FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E76B0800E7A55A00EFAD7300DE8C3100DE8C3100DE84
      3100DE842900DE842900AD632100DE73100000000000000000000029EF00298C
      FF00217BFF00186BFF00186BFF001063FF00105AFF000852FF00084AFF000039
      FF000031FF000029F7000008AD00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700F7F7F700848C8C00E7CE
      9C00F7D69400EFCE9C00EFCE9400EFCE9400EFCE8C00EFC68C00F7D6A500F7D6
      9C00F7CE9C004A525A00DEDED600E7E7D600FFF7EF00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000084635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7E700946B5A00FFFFFF00CE845200B54A00008C4A18005A5A63005A5A
      5A005A5A5A005A5A5A005A6363008C634200BD4A0000BD520000C6631800ADAD
      A500D6D6CE00F7EFDE0084634A00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700C69C9C00CE949400AD737300D6B5B500E7CE
      CE00E7D6D600E7D6D600E7D6D600D6ADAD00DEB5B500E7C6C600DEC6C600E7C6
      C600E7C6C600D6ADAD00E7BDBD00DEADAD009C636300FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7730800E7A56300EFB57B00E78C3900DE8C3900DE8C
      3100DE8C3100DE843100AD6B2100E773100000000000000000000029F700298C
      FF00298CFF002184FF00217BFF00217BFF002173FF00186BFF00186BFF001863
      FF00105AFF000839F7000008AD00000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700FFFFF700CEC6C600B5A58C00FFDE
      A500F7D6A500F7DEA500F7D6A500F7D6A500EFD69C00EFCE9400EFCE8C00F7D6
      A500F7CE9400B5AD9C00C6BDBD00FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000000000008C635200FFFFF700FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00946B5A00FFFFFF00DEAD8C00CE7B4200F7F7F700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DE945A00BD520000C6520000CE7B
      3100B5ADAD00DED6C60094736300000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700BD8C8C00FFEFEF00EFE7E700EFE7E700E7C6
      C600EFDEDE00EFDEDE00B5848400F7E7E700FFEFEF00EFC6C600E7C6C600DEC6
      C600E7C6C600DEBDBD00E7C6C600EFC6C600A5737300FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EF7B1000EFAD6300EFB57B00E7943900E7944200DE8C
      3900DE8C3900E78C3100B56B2900E773100000000000000000000031FF000029
      F7000029EF000021EF000021E7000021DE000018D6000018D6000018CE000010
      C6000010C6000010BD000008B500000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5AD00DECE9C00F7DE
      AD00F7DEAD00F7DEAD00F7DEAD00F7DEAD00F7DEAD00EFD69C00EFCE9C00EFCE
      8C00F7DEB500EFD6A5008C8C9400FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF009C6B5A00FFFFFF00FFEFDE00FFFFF700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFF7EF00CE732900BD520000C65A
      0000CE844200B5ADA50094736B00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00BD949400FFFFFF00F7E7E700EFDEDE00E7C6
      C600F7E7E700C6ADAD00DEC6C600FFFFF700FFFFF700FFF7F700D6ADAD00E7C6
      C600E7C6C600E7C6C600AD8484009C736B00E7D6CE00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F77B1000EFAD6B00EFBD8400E7944200E7944200E794
      4200E7943900E78C3900B5732900EF7B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF0094949400F7DEAD00F7E7
      BD00F7E7BD00F7EFC600F7E7BD00F7E7B500F7DEAD00F7DEAD00EFD69C00EFCE
      9400F7D6A500F7D69C008C8C9400FFFFF700FFF7EF00FFF7EF00F7E7D6008463
      4A0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00FFF7
      EF00FFF7EF009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFE7D600C6631000C65A
      0000CE630000CE844A008C7B7300000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00E7C6C600CE949400CEA5A500FFEFEF00E7C6
      C600F7E7E700CEADAD00946B6B00F7EFEF00FFF7F700D6B5B500D6B5B500E7CE
      CE00E7C6C600EFCECE00844A4A00CEADAD00FFF7EF00FFF7EF00F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F7841000EFAD7300EFBD8C00E7944A00E79C4A00E794
      4A00E7944200E7944200B5733100EF7B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF0094949C00FFE7B500FFEF
      CE00FFF7D600FFEFCE00FFEFCE00F7EFC600F7E7BD00F7DEAD00F7DEA500EFD6
      9C00F7D6A500F7D69C008C949400FFFFF700FFF7EF00FFF7EF00F7E7D600845A
      4A0000000000000000000000000000000000000000008C635200FFFFFF00FFFF
      F700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFF7F700FFF7
      EF00FFF7EF009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00E7DED600DECEC600E7D6CE00E7D6D600EFC69C00C663
      0000C65A0000CE6B18009C948C00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00CE9C9C00E7D6D600E7C6
      C600F7E7E700F7EFEF00AD7B7B00945A5A00AD7B7B00DEBDBD00EFD6D600E7CE
      CE00E7C6C600E7CECE00B58C8C00945A5A00EFDED600FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF8C1000EFB57300EFC68C00E79C4A00E79C5200E79C
      4A00E79C4A00E79C4A00AD733100F77B10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00B5B5B500DECEAD00FFF7
      DE00FFF7DE00FFFFEF00FFF7E700FFEFCE00F7EFC600F7E7B500F7DEAD00EFD6
      9C00F7D6A500E7CE9C0094949C00FFF7EF00FFF7EF00FFFFEF00F7E7D600845A
      4A000000000000000000000000000000000000000000946B5200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFFF700FFFFF700FFFF
      F700FFF7F7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00BDA59400A5847300A58C7B00A5846B00BDA59400E7A5
      6300CE630000D6731000BDBDBD00000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00F7DEDE00CEA5A500FFEFEF00EFE7
      E700E7C6C600F7EFEF00FFEFEF00F7E7E700F7E7E700EFDEDE00E7D6D600E7C6
      C600E7CECE00E7CECE00F7D6D600B5848400EFD6CE00FFFFEF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF8C1000EFB57B00F7C69400EF9C5200EFA55200E79C
      5200E79C5200E79C4A00B5733900F78410000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDE00B5AD9C00FFFF
      E700FFFFF700FFFFFF00FFFFF700FFF7D600FFEFCE00F7E7BD00F7DEAD00F7D6
      A500FFDEA500ADA59400C6C6C600FFF7F700FFF7EF00FFF7EF00F7E7DE008463
      4A000000000000000000000000000000000000000000946B5200FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEB5AD00C6AD9C00FFF7E700FFE7BD00FFD69C00DEC6
      A500E79C5A00EF84210000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00DEB5B500FFFFFF00FFF7F700FFFF
      FF00F7E7E700DEBDBD00EFDEDE00EFE7E700EFDEDE00EFD6D600E7C6C600EFCE
      CE00CEADAD00BD9C9C00D6B5B500B5848400FFF7EF00FFF7EF00F7E7DE008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF941000F7BD7B00F7C69C00EFA55A00EFA55A00EFA5
      5A00EF9C5200EF9C5200B57B4200FF8C10000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A5A5AD00E7E7
      C600FFFFEF00FFFFF700FFFFEF00FFF7DE00FFEFCE00F7E7BD00F7DEAD00F7DE
      A500E7CE9C007B848C00FFF7EF00FFFFF700FFF7EF00FFF7F700F7E7DE008463
      52000000000000000000000000000000000000000000946B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEBDB500BDA58C00F7DEBD00F7CE9400C69C6B009C84
      7300FFFFF700FFC6940000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFEFEF00D6ADAD00DEC6C600CE9C
      9C00D6BDBD00F7F7F700E7CECE00E7C6C600E7CECE00E7C6C600EFD6D600D6B5
      B500BD9C9C00E7D6CE00D6B5B500F7E7DE00FFF7EF00FFF7F700F7E7DE008463
      5200000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF941000F7BD8400F7CEA500EFA56300EFAD6300EFA5
      5A00EFA55A00EFA55A00B57B4200FF8408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7009C9C
      9C00EFE7CE00FFFFEF00FFFFEF00FFF7DE00FFEFCE00FFE7BD00FFE7AD00E7CE
      A50084848400E7DEDE00FFFFF700FFFFF700FFF7EF00FFF7F700F7E7D6008463
      4A000000000000000000000000000000000000000000946B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D6CEC600B58C7300F7D69C00CE9C6B00A58473000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFEFEF00FFEFEF00FFFF
      FF00DEBDBD00E7CECE00FFF7F700E7CECE00CEADAD00DEC6C600F7E7E700DEC6
      C600D6B5B500FFFFF700FFFFF700FFFFF700FFF7EF00FFF7F700F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F78C1000F7BD8C00F7CEAD00EFAD6B00EFAD6B00EFAD
      6300EFA56300EFA56300B5844A00EF8408000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7
      F700A5A5A500B5AD9C00E7DEBD00FFF7C600FFEFBD00E7D6AD00B5A59400848C
      8C00DEDEDE00FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F7E7DE008463
      520000000000000000000000000000000000000000009C6B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00D6C6BD00B5946B00CEA56B00A5847300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F7DEDE00EFDEDE00FFF7F700C69C9C00F7E7E700C69C9C00E7CECE00C69C
      9C00E7C6C600FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F7E7DE008463
      5200000000000000000000000000000000000000000000000000FF940800F78C
      0800F7940800F78C0000EF840000F7BD7B00F7BD8400F7B57300F7AD6B00EFAD
      6B00EFAD6B00EFAD6300B57B4A00E77B0000DE7B0000DE7B0800DE7B0000E77B
      0000FFD6AD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D6D6D600A5A5AD008C8C9400848C8C009C9CA500BDBDBD00F7F7
      F700FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      520000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFF7009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00CEBDB500A57B5A00A584730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFEFEF00DEB5B500D6A5A500FFF7F700FFFFFF00FFFFF700CEADAD00F7DE
      DE00FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      520000000000000000000000000000000000000000000000000000000000FF94
      0000FFC68C00FFD6BD00FFCEA500F7BD7B00F7BD7B00F7B57B00F7B57300F7B5
      7300F7AD6B00EFAD6B00CE945A00D69C6300E7A56B00EFA55A00EF840000FFDE
      AD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      840000000000000000000000000000000000000000009C6B5A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DED600DECE
      C600E7D6CE009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5948C00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      8400000000000000000000000000000000000000000000000000000000000000
      0000FF940000FFCE9C00FFDEC600FFBD8400F7BD8400F7BD7B00F7B57B00F7B5
      7300F7B57300F7B57300F7B57300F7B57300EFAD6300EF840000FFDEA5000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA59400A584
      7300A58C7B009C735A009C735A009C735A009C735A009C735A009C6B5A00946B
      5A00946B5A00946B5A00AD948400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFE7AD00FF940000FFCE9C00FFDEC600FFC68C00F7BD8400F7BD8400F7BD
      7B00F7B57B00F7B57300F7B57B00F7B56B00F78C0000FFDE9C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5AD00C6AD
      9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFE7AD00FF9C0000FFCE9C00FFDEC600FFC68C00FFBD8400F7BD
      8400F7BD7B00F7BD8400F7B57300FF940000FFDE9C0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBDB500BDA5
      8C00F7DEBD00F7CE9400C69C6B009C7B73000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFE7A500FF9C0000FFD6A500FFDEC600FFC68C00FFC6
      8400FFC68C00F7BD8400FF940000FFDE9C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CEC600B58C
      7300F7D69C00CE9C6B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFE7A500FF9C0000FFD6AD00FFDEC600FFCE
      A500FFC68C00FF9C0000FFDE9C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6BD00B594
      6B00CEA56B00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFE79C00FF9C0000FFD6B500FFD6
      AD00FF9C0000FFDE940000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBDB500A57B
      5A00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFE79C00FF9C0800FFA5
      0800FFDE8C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B5948C00A584
      7300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFDE9400FFDE
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009C735A009C735A009C73
      5A009C735A009C735A009C6B5A00946B5A00946B5A00946B5A00AD9484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003139CE004A4A
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B5B5B5007B7B7B0063636300636363000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E7BD
      9400CE8C4A00BD632100B5521800AD522100BD6B4A00D6AD9C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003942CE001029D600184A
      FF000000A5008C8CD6000000000000000000000000000008B5000008AD000000
      9C00A5ADEF00EFEFEF007B7B7B009C9C9C00ADADAD009C9C9C006B6B6B009494
      9400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EFDEDE00DEBD
      BD00CEADAD00E7D6D600EF8C1000EFB57B00DEC6C600DEA56B00CE6B0800CE63
      0000CE731800D67B2900D67B2900CE732100BD5210009C390000AD5A31000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808A5002152F7002163
      FF00215AFF000818BD004242AD00000000000000AD001042EF00104AFF00084A
      FF000000A500BDBDBD00E7E7E700DEDEDE00B5B5B500949494006B6B6B008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFEFEF00EFBDBD00D6A5A500DEADAD00DEAD
      AD00DEA5A500EFDEDE00F7941000EF840000E78C2100DE730000E7943900EFAD
      6300EFA56300EFA55A00DE8C3900C6631000AD4A0000AD420000BD633100D6A5
      8C000000000000000000000000000000000000000000FFD68C00FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FFD68C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D6D6D600949494009494940094949400CECECE0094949400949494007B7B
      7B009C9C9C00D6D6D60000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008484D6000821CE002963
      FF00215AFF00215AFF000821C60000009C001042EF00104AFF00104AFF001042
      EF000010B500DEDEDE00FFFFFF00CECECE00B5B5B50094949400636363008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7CECE00E7BDBD00F7CECE00F7CECE00EFBDBD00E7B5
      B500DEADAD00EFDEDE00FF9C1000F79C2900EF840000F7B56B00F7B57B00F7B5
      7300EFAD6B00D67B1800C65A0000CE7B3100CE947B00CEB5AD00EFEFEF000000
      00000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009C9C
      9C00A5A5A500E7E7E700CECECE00ADADAD0094949400D6D6D600D6D6D600A5A5
      A50094949400848484008C8C8C00CECECE000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000808B500184A
      EF002963FF00215AFF00215AFF001842EF001852FF00184AFF001042EF000018
      C6005252AD00EFEFEF00FFFFFF00CECECE00B5B5B500949494006B6B6B008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EFBDBD00F7CECE00FFDEDE00F7CECE00F7C6C600EFBDBD00E7B5
      B500DEADAD00EFDEDE00FF9C1000FFBD6300FFCE9400FFC68C00F7BD8400F7B5
      7300DE7B0800D6731000DEB59400CEB5B500A57B7B00845252006B3939000000
      00000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C0000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000ADADAD00A5A5A500DEDE
      DE00F7F7F700F7F7F700C6C6C600A5A5A500ADADAD00EFEFEF00D6D6D6009C9C
      9C00A5A5A500ADADAD009C9C9C008484840084848400C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000808
      9C001839DE002963FF002152FF002152FF001852FF001852FF000008AD005A5A
      BD00C6C6C600EFEFEF00FFFFFF00CECECE00B5B5B500949494006B6B6B008484
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7DEDE00F7C6C600FFE7E700FFD6D600F7CECE00EFC6C600EFBDBD00E7AD
      AD00DEA5A500EFD6D600FF9C1000FFBD5A00FFCE9C00FFCE9400FFC68C00EF8C
      0800E78C2100E7C6B500BD949400A57B7B00A57373009C7373009C7B7B00B59C
      9C000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C0000000000000000000000000000000000000000
      0000000000000000000000000000B5B5B5009C9C9C00DEDEDE00F7F7F700F7F7
      F700F7F7F700F7F7F700ADADAD009C9C9C009C9C9C00EFEFEF00B5B5B5008C8C
      8C00A5A5A500A5A5A500A5A5A500ADADAD00A5A5A500848484007B7B7B00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000212194001842E700295AFF002152FF00215AFF001031DE0029299C000000
      000094949400F7F7F700F7F7F700CECECE00B5B5B500949494006B6B6B007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFE7E700FFD6D600F7D6D600FFDEDE00FFE7E700FFDE
      DE00FFD6D600F7DEDE00FF9C1000FFBD5A00FFD6A500FFCEA500FFC68C00F78C
      0000EF9C3900E7CECE00C6948C00D6AD8C00DEB58400E7AD6B00E7A55A00EFA5
      4A00FFB54A00FFAD3100FFAD31000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C0000000000000000000000000000000000000000
      000000000000BDBDBD009C9C9C00D6D6D600F7F7F700F7F7F700F7F7F700F7F7
      F700D6D6D600DEDEDE00BDBDBD009C9C9C0094949400D6D6D600E7E7E7009494
      94008C8C8C008C8C8C009C9C9C00A5A5A500ADADAD00ADADAD00A5A5A5008C8C
      8C0073737300ADADAD0000000000000000000000000000000000000000000000
      000008089400316BFF002963FF002963FF00215AFF00215AFF000000A500A5A5
      DE008C8C8C00FFFFFF00FFFFFF00D6D6D600B5B5B50094949400636363007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFE7E700FFF7F700EFD6D600D6ADAD00CE9C9C00BD8C
      8C00BD848400E7CECE00FF9C1000FFA52900FFAD3900FFA52100FFA51800FF94
      0000F78C0000E7943900D6BDB500E7943900F78C0000FF940000FFA51800FFA5
      2100FFAD3900FFA52900FFA518000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000000000000000000000000000C6C6
      C600A5A5A500D6D6D600F7F7F700F7F7F700F7F7F700F7F7F700DEDEDE00DEDE
      DE00F7F7F700FFFFFF00BDBDBD00A5A5A5009C9C9C00F7F7F700E7E7E7009494
      94009C9C9C009C9C9C008C8C8C008C8C8C009C9C9C00A5A5A500ADADAD00ADAD
      AD00ADADAD008C8C8C007B7B7B00000000000000000000000000000000000000
      00000818AD003973FF00316BFF001029CE002152FF002963FF002152FF000808
      9C00A5A5BD00FFFFFF00E7E7E700BDBDBD009494940073737300636363006B6B
      6B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFE7E700F7EFEF00E7BDBD00EFC6C600F7C6C600EFC6C600E7B5
      B500DEADAD00EFD6D600FFA52900FFA52900FFAD4200F7B55200F7B56B00F7BD
      7B00EFBD9400DEB59400BD8C8400D6BDBD00E7943100F78C0000FFC68C00FFCE
      A500FFD6A500FFBD5A00FFA518000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C00000000000000000000D6D6D600A5A5A500CECE
      CE00F7F7F700F7F7F700F7F7F700F7F7F700DEDEDE00DEDEDE00F7F7F700F7F7
      F700F7F7F700FFFFFF00BDBDBD009C9C9C0094949400FFFFFF00E7E7E7009494
      94009C9C9C009C9C9C009C9C9C00A5A5A500949494008C8C8C0094949400ADAD
      AD00ADADAD00B5B5B50073737300000000000000000000000000000000002121
      AD00294AEF003973FF001831D60029299C00000094001842EF002963FF001031
      DE004242A500EFEFEF00D6D6D600CECECE00B5B5B50094949400737373006363
      6300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFDEDE00F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500EFD6D600EFD6D600E7C6C600DEBDBD00D6B5B500CEA5
      A500C69C9C00BD8C8C00BD949400D6BDAD00DE841800EF8C0800FFC68C00FFCE
      9400FFCE9C00FFBD5A00FFA518000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C000000000000000000009C9C9C00F7F7F700F7F7
      F700F7F7F700F7F7F700DEDEDE00DEDEDE00F7F7F700F7F7F700F7F7F700F7F7
      F700F7F7F700FFFFFF00BDBDBD009C9C9C0094949400FFFFFF00E7E7E7009494
      9400949494009C9C9C009C9C9C009C9C9C00A5A5A500A5A5A5009C9C9C008C8C
      8C008C8C8C00A5A5A50073737300000000000000000000000000000000000008
      A5003163EF002952EF0010109C00000000000000000000009C00184AEF00216B
      FF000008A500F7F7F700D6D6D600CECECE00B5B5B5009C9C9C00848484006B6B
      6B006B6B6B000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFD6D600FFE7E700FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEA5A500DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00C69C9C00D6BDBD00DEAD9400D6731000DE7B0800F7B57300F7BD8400FFC6
      8C00FFCE9400FFBD6300FF9C10000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C000000000000000000009C9C9C00F7F7F700F7F7
      F700DEDEDE00DEDEDE00EFEFEF00F7F7F700F7F7F700F7F7F700F7F7F700F7F7
      F700F7F7F700FFFFFF00B5B5B5009494940094949400FFFFFF00E7E7E7008C8C
      8C0094949400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5A500A5A5
      A500A5A5A5009494940073737300000000000000000000000000000000005A5A
      BD001831D6001018BD009494DE000000000000000000FFFFFF000008B500184A
      FF000010BD00EFEFEF00CECECE00CECECE00B5B5B500A5A5A5008C8C8C007373
      7300636363007B7B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFCECE00FFDEDE00FFDEDE00FFD6D600F7CECE00F7C6C600F7C6C600F7CE
      CE00EFCECE00EFC6C600EFBDBD00E7B5B500DEADAD00E7BDBD00EFCECE00E7CE
      CE00DEAD8C00D67B3900C65A0000D67B1800EFAD6B00F7B57300F7B57B00F7B5
      6B00EF840000F79C2900FF9C10000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C000000000000000000009C9C9C00DEDEDE00DEDE
      DE00EFEFEF00F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C0094949400FFFFFF00EFEFEF008C8C
      8C009494940094949400949494009C9C9C009C9C9C009C9C9C009C9C9C00A5A5
      A500A5A5A500A5A5A50073737300000000000000000000000000000000000000
      00008C8CDE003131BD00000000000000000000000000ADADAD00DEDEDE004242
      C6007B7BC600DEDEDE00CECECE00CECECE00BDBDBD00A5A5A500949494007B7B
      7B0073737300636363009C9C9C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFDEDE00FFDEDE00FFEFEF00FFF7F700E7CECE00DEB5B500CE9C
      9C00C68C8C00BD8C8C00BD848400B5848400C6A5A500C6846B00B5522100AD42
      0000AD4A0000C6631000DE8C3900EFA55A00EFA56300EFAD6300E7943900DE73
      0000EF942900EF840000F79410000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C000000000000000000009C9C9C00F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C0094949400FFFFFF00EFEFEF008C8C
      8C00949494009494940094949400949494009C9C9C009C9C9C009C9C9C009C9C
      9C00A5A5A500A5A5A50073737300000000000000000000000000000000000000
      000000000000000000000000000000000000D6D6D600ADADAD00F7F7F700EFEF
      EF00E7E7E700D6D6D600CECECE00CECECE00BDBDBD00ADADAD00949494008484
      84007B7B7B006B6B6B005A5A5A00BDBDBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFC6C600FFE7E700F7F7F700E7CECE00DEADAD00EFBDBD00EFBDBD00E7B5
      B500DEADAD00DEADAD00DEADAD00DEA5A500D6A5A500DEBDBD00A55229009C39
      0000BD521000CE732100D67B2900D67B2900CE731800CE630000CE6B0800D694
      5A0000000000FFCE9400EF8C10000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C00000000000000000000A5A5A500F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00B5B5B5008C8C8C008C8C8C00FFFFFF00E7E7E7007B7B
      7B008C8C8C00949494009494940094949400949494009C9C9C009C9C9C009C9C
      9C009C9C9C00A5A5A5007B7B7B00000000000000000000000000000000000000
      0000000000000000000000000000E7E7E7009C9C9C00F7F7F700EFEFEF00E7E7
      E700DEDEDE00D6D6D600CECECE00CECECE00BDBDBD00ADADAD009C9C9C008C8C
      8C007B7B7B0073737300636363005A5A5A000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7CECE00FFEFEF00FFDEDE00FFDEDE00F7D6D600F7C6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE9C9C00E7C6C600C694
      7B00B5633900AD4A1800AD4A1000B55A1800C6733900CE946B00CEB5AD009C7B
      7B000000000000000000000000000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C00000000000000000000A5A5A500FFFFFF00F7F7
      F700F7F7F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F7F7F700EFEFEF009C9C9C007373730084848400EFEFEF00E7E7E7007B7B
      7B007B7B7B007B7B7B008C8C8C00949494009494940094949400949494009C9C
      9C009C9C9C009C9C9C0073737300000000000000000000000000000000000000
      0000000000000000000000000000A5A5A500EFEFEF00EFEFEF00E7E7E700DEDE
      DE00D6D6D600D6D6D600CECECE00CECECE00BDBDBD00ADADAD00A5A5A5009494
      9400848484007B7B7B006B6B6B00636363006B6B6B0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7D6D600FFD6D600FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C6949400CEA5
      A500D6BDBD00DEC6C600D6C6C600CEB5B500BD9C9C009C7B7B007B4242007B4A
      4A000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C00000000000000000000A5A5A500FFFFFF00F7F7
      F700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7
      F700EFEFEF00FFFFFF00ADADAD00848484008C8C8C00FFFFFF00EFEFEF007B7B
      7B008C8C8C008C8C8C00848484007B7B7B008484840094949400949494009C9C
      9C009C9C9C009C9C9C007B7B7B00000000000000000000000000000000000000
      00000000000000000000B5B5B500DEDEDE00F7F7F700E7E7E700E7E7E700DEDE
      DE00D6D6D600CECECE00CECECE00CECECE00C6C6C600B5B5B500A5A5A5009494
      94008C8C8C007B7B7B00737373006B6B6B00636363007B7B7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7AD
      AD00DEA5A500D6A5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A00733939007342
      42000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C00000000000000000000A5A5A500FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7
      E700FFFFFF00FFFFFF00B5B5B500848484008C8C8C00FFFFFF00F7F7F700CECE
      CE00ADADAD00848484008C8C8C008C8C8C008C8C8C0084848400848484008C8C
      8C009C9C9C009C9C9C007B7B7B00000000000000000000000000000000000000
      000000000000C6C6C600CECECE00FFFFFF00EFEFEF00E7E7E700E7E7E700DEDE
      DE00D6D6D600CECECE00CECECE00CECECE00BDBDBD00ADADAD00A5A5A5009494
      94008C8C8C008484840073737300737373006B6B6B005A5A5A009C9C9C000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFDEDE00FFDEDE00FFD6D600F7CECE00F7D6D600F7D6D600F7D6
      D600F7CECE00F7C6C600EFBDBD00E7B5B500E7ADAD00DEA5A500D69C9C00CE9C
      9C00C68C8C00B5848400AD7373009C6363008C5A5A007B4A4A00733939007342
      42000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00FFFF
      FF00FFFFFF00FFFFFF00ADADAD00A5A5A500A5A5A500EFEFEF00ADADAD009494
      9400B5B5B500D6D6D600C6C6C600A5A5A5008C8C8C008C8C8C00949494009494
      940084848400848484007B7B7B00000000000000000000000000000000000000
      0000E7E7E700BDBDBD00FFFFFF00F7F7F700E7E7E700DEDEDE00CECECE00C6C6
      C600BDBDBD00BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600C6C6C600BDBD
      BD00B5B5B5009C9C9C007B7B7B006B6B6B0063636300636363005A5A5A00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFDEDE00FFEFEF00FFFFFF00EFDEDE00DEBDBD00D6ADAD00CE9C
      9C00C68C8C00BD8C8C00BD8C8C00BD848400B57B7B00AD7B7B00AD737300A573
      7300A5737300A56B6B00A56B6B009C6B6B00A56B6B0084525200733939006B39
      39000000000000000000000000000000000000000000FF9C00002152FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF001042FF002152FF002152FF00184AFF001042FF002152
      FF002152FF00184AFF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00FFFF
      FF00FFFFFF00F7F7F700ADADAD00ADADAD00BDBDBD009C9C9C00BDBDBD00FFFF
      FF00D6D6D600A5A5A5009C9C9C00BDBDBD00CECECE00B5B5B5009C9C9C008C8C
      8C0094949400949494007B7B7B00000000000000000000000000000000000000
      0000BDBDBD00DEDEDE00BDBDBD00ADADAD009C9C9C0094949400949494009C9C
      9C00ADADAD00B5B5B500BDBDBD00CECECE00D6D6D600DEDEDE00EFEFEF00F7F7
      F700F7F7F700FFFFFF00F7F7F700DEDEDE00B5B5B500848484005A5A5A005252
      5200000000000000000000000000000000000000000000000000000000000000
      0000F7C6C600FFFFFF00F7DEDE00E7BDBD00EFC6C600F7C6C600EFBDBD00E7B5
      B500DEADAD00DEADAD00DEADAD00DEA5A500D69C9C00CE9C9C00C6949400BD8C
      8C00B5848400B57B7B00A573730094636300844A4A0084525200946363006B39
      39000000000000000000000000000000000000000000FF9C0000295AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00184AFF007BB5FF007BB5FF006BA5FF00184AFF007BB5
      FF007BB5FF006BA5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E700FFFFFF00FFFF
      FF00FFFFFF00C6CEC6008CF79C00ADD6B5009C9CA500EFEFEF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700C6C6C600A5A5A500ADADAD00C6C6C600C6C6
      C600B5B5B5009C9C9C007B7B7B0000000000000000000000000000000000C6C6
      C600B5B5B5009C9C9C00848484007B7B7B008C8C8C00949494009C9C9C00A5A5
      A500ADADAD00B5B5B500C6C6C600CECECE00D6D6D600DEDEDE00E7E7E700EFEF
      EF00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F700D6D6D6008C8C
      8C00636363000000000000000000000000000000000000000000000000000000
      0000F7D6D600FFD6D600FFDEDE00FFDEDE00F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A00734242007B52
      52000000000000000000000000000000000000000000FF9C00003963FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF002152FF008CC6FF0084BDFF007BB5FF002152FF008CC6
      FF0084BDFF007BB5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7E700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0084AD8C0073DE9400ADB5AD00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00EFEFEF00BDBDBD00A5A5
      A500D6D6D600A5A5A500ADADAD00000000000000000000000000CECECE00A5A5
      A50073737300737373007B7B7B00848484008C8C8C00949494009C9C9C00A5A5
      A500ADADAD00BDBDBD00C6C6C600CECECE00CECECE00DEDEDE00E7E7E700EFEF
      EF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7F700F7F7
      F700B5B5B5008484840000000000000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A0073393900734A
      4A000000000000000000000000000000000000000000FF9C0000396BFF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF002152FF009CDEFF008CC6FF007BB5FF002152FF009CDE
      FF008CC6FF007BB5FF00FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700E7E7E700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00CECECE00C6BDBD00BDB5BD00E7D6C600FFF7DE00FFF7E700FFF7EF00FFFF
      F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0094949400B5B5B500000000000000000000000000DEDEDE00A5A5A5006B6B
      6B00737373007B7B7B00848484008C8C8C00949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00DEDEDE00E7E7E700E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F700EFEFEF00EFEF
      EF00F7F7F700A5A5A500A5A5A500000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00E7B5
      B500DEADAD00DEA5A500DEA5A500D6A5A500CE9C9C00CE949400C68C8C00BD8C
      8C00B5848400AD7B7B00A57373009C6363008C5A5A007B4A4A0073424200734A
      4A000000000000000000000000000000000000000000FF9C00003963FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF002152FF00396BFF003963FF00295AFF002152FF00396B
      FF003963FF00295AFF00FF9C00000000000000000000ADADAD00FFFFFF00EFEF
      EF00E7E7E700E7E7E700F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDE
      DE00C6C6C600C6C6C600C6BDB500FFEFBD00FFEFC600FFEFCE00FFEFD600FFF7
      DE00FFF7E700FFF7EF00FFFFF700FFFFFF00FFFFFF00FFFFFF00CECECE009494
      9400D6D6D60000000000000000000000000000000000CECECE00737373007373
      73007B7B7B0084848400848484008C8C8C00949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700EFEFEF00EFEF
      EF00EFEFEF00EFEFEF006B6B6B00000000000000000000000000000000000000
      0000F7CECE00FFE7E700FFDEDE00FFD6D600F7CECE00EFC6C600EFBDBD00DEAD
      AD00DEA5A500D6A5A500DEA5A500D6A5A500CE9C9C00C6949400BD8C8C00BD84
      8400B57B7B00AD7B7B00A5737300946363008C5A5A007B4A4A0073424200734A
      4A000000000000000000000000000000000000000000FF9C0000FF9C0800FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C00000000000000000000ADADAD00EFEFEF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DEDEDE00CECE
      CE00CECECE00C6C6CE00BDAD8C00D6BD9400E7CEA500F7DEAD00FFE7B500FFEF
      BD00FFEFCE00FFF7D600FFEFD600DED6C600B5B5AD008C8C8C00BDBDBD000000
      00000000000000000000000000000000000000000000CECECE007B7B7B007373
      73007B7B7B00848484008C8C8C0094949400949494009C9C9C00A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00F7F7F700F7F7F700EFEF
      EF00EFEFEF00EFEFEF0073737300000000000000000000000000000000000000
      0000FFCECE00FFDEDE00FFEFEF00FFEFEF00FFEFEF00FFEFEF00FFE7E700FFE7
      E700FFDEDE00FFDEDE00FFD6D600F7D6D600F7CECE00EFC6C600E7BDBD00E7AD
      AD00D6A5A500C6949400B5848400A573730094636300845252006B3939007B4A
      4A000000000000000000000000000000000000000000FF9C0000FFB55200F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C0000F78C
      0000F78C0000FF940000FF9C00000000000000000000ADADAD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7F7F700EFEFEF00DEDEDE00DEDEDE00D6D6D600D6D6
      D600C6C6C6007B7B7B0073736B00848473009C8C7B00A59C8400AD9C8C00ADA5
      8C00A5A5940094948C00848C8C00ADADAD00D6D6D60000000000000000000000
      00000000000000000000000000000000000000000000F7F7F700BDBDBD007B7B
      7B007B7B7B00848484008C8C8C00949494009C9C9C00A5A5A500A5A5A500ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700F7F7F700FFFFFF00FFFFFF00F7F7F700F7F7F700F7F7
      F700FFFFFF008C8C8C00BDBDBD00000000000000000000000000000000000000
      0000FFCECE00FFFFFF00FFEFEF00FFD6D600F7C6C600F7BDBD00F7BDBD00F7BD
      BD00EFBDBD00EFB5B500EFB5B500E7B5B500E7B5B500E7B5B500E7ADAD00DEAD
      AD00DEADAD00DEADAD00DEADAD00DEA5A500CE9C9C00B58484009C6363007B4A
      4A000000000000000000000000000000000000000000FF9C0000FFC67300EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000EF840000EF840000EF840000EF840000EF840000EF840000EF84
      0000EF840000F7940000FF9C00000000000000000000B5B5B500DEDEDE00E7E7
      E700EFEFEF00EFEFEF00EFEFEF00EFEFEF00E7E7E700E7E7E700DEDEDE00CECE
      CE00BDBDBD00A5A5A5008C8C8C007B7B7B0063636B006B6B6B00ADADAD009494
      9400ADADAD00D6D6DE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F7F7F700C6C6
      C60094949400848484008C8C8C00949494009C9C9C00A5A5A500ADADAD00ADAD
      AD00B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7E7
      E7007B7B7B00B5B5B50000000000000000000000000000000000000000000000
      0000FFEFEF00FFD6D600FFC6C600FFC6C600FFC6C600F7C6C600F7C6C600F7BD
      BD00EFBDBD00EFBDBD00EFBDBD00EFB5B500E7B5B500E7B5B500E7B5B500E7AD
      AD00E7ADAD00DEADAD00DEADAD00DEADAD00DEADAD00DEADAD008C525200A584
      84000000000000000000000000000000000000000000FFB53900FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE9C00FFCE
      9C00FFC67300FFAD3900FFB53900000000000000000000000000DEDEDE00D6D6
      D600C6C6C600B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDE
      DE00E7E7E700E7E7E700DEDEDE00DEDEDE00D6D6D600D6D6D600CECECE009C9C
      9C00DEDEDE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EFEFEF00CECECE00ADADAD009C9C9C009C9C9C00A5A5A500ADADAD00B5B5
      B500B5B5B500BDBDBD00C6C6C600CECECE00CECECE00D6D6D600DEDEDE00E7E7
      E700EFEFEF00F7F7F700FFFFFF00FFFFFF00FFFFFF00D6D6D600949494008C8C
      8C00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFDEDE00F7C6C600F7BDBD00F7BDBD00F7BDBD00F7BD
      BD00F7BDBD00F7BDBD00EFBDBD00EFBDBD00EFBDBD00EFB5B500E7B5B500E7AD
      AD00DEADAD00D69C9C00C6949400BD848400A5737300A5737300CEB5B5000000
      0000000000000000000000000000000000000000000000000000FFB53900FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C0000FF9C
      0000FF9C0000FFB5390000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E7E7E700D6D6D600CECECE00BDBD
      BD00ADADAD00ADADAD00B5B5B500BDBDBD00B5B5B500A5A5A5009C9C9C00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EFEFEF00CECECE00BDBDBD00B5B5B500B5B5B500B5B5
      B500BDBDBD00C6C6C600CECECE00D6D6D600D6D6D600DEDEDE00DEDEDE00DEDE
      DE00D6D6D600CECECE00B5B5B5009494940084848400B5B5B500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F7DEDE00EFD6D600EFC6
      C600E7BDBD00DEB5B500DEADAD00D6ADAD00CEA5A500CE9C9C00CE9C9C00C69C
      9C00C6A5A500CEADAD00D6BDBD00DECECE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E7E7E700D6D6D600DEDEDE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E7E7E700D6D6D600CECE
      CE00BDBDBD00B5B5B500ADADAD00A5A5A5009C9C9C009C9C9C009C9C9C00A5A5
      A500ADADAD00BDBDBD00CECECE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000800100000100010000000000001800000000000000000000
      000000000000000000000000FFFFFF0080000000FFFFFFFF0000000000000000
      00000000FFFFFFFF000000000000000000000000FFFFFFFF0000000000000000
      00000000FFFFFFFF000000000000000000000000FFFFFFFF0000000000000000
      00000000FFFC1FFF000000000000000000000000FFFC1FFF0000000000000000
      00000000FFFC1FFF000000000000000000000000FC1C1C1F0000000000000000
      00000000FC1C1C1F000000000000000000000000FC1C1C1F0000000000000000
      00000000FC10041F000000000000000000000000FC10041F0000000000000000
      00000000FC10041F000000000000000000000000F00000070000000000000000
      00000000F0000007000000000000000000000000F00000070000000000000000
      00000000F0000007000000000000000000000000F007F0070000000000000000
      00000000F0063007000000000000000000000000F80C180F0000000000000000
      00000000FFFC1FFF000000000000000000000000FE3C1E3F0000000000000000
      00000000FC1E3C1F000000000000000000000000FC1FFC1F0000000000000000
      00000000FC1FFC1F000000000000000000000000FE3FFE3F0000000000000000
      00000000FFFFFFFF000000000000000000004000FFFFFFFF0000000000000000
      00000000FFFFFFFF000000000000000000000000FFFFFFFF0000000000000000
      80000000FFFFFFFF0000000000000000FFFFFFFF00000000F000000F00000000
      FFFFFFFF00000000E000000700000000FFFFFFFF00000000E000000700000000
      FFFFFFFF00000000C000000700000000FFFFFFFF00000000C000000300000000
      FFFFFFFF00000000C040000300000000FFFFFFFF00000000C00FFF8300204000
      0000000000000000C00FFF83000840000000000000000000C000008300000000
      0000000000000000C0000003000000000000000000000000C040000300000000
      0000000000000000C0080083000200000000000000000000C00FFF8300044000
      0000000000000000C1FFFF83000000000000000000000000C000000301000000
      0000000000000000C0000003000000000000000000000000C000000300000000
      0000000000000000C007FF83000000000000000000000000C1FFFF8300000000
      0000000000000000C0000003000000000000000000000000C000000300400000
      0000000000000000C0000003000001000000000000000000C007F00300000040
      0000000000000000C007E003000000000000000000000000C000400300000000
      FFFFFFFF00000000C000000700000000FFFFFFFF00000000C000020700000440
      FFFFFFFF00000000C004400F00000000FFFFFFFF00000000C004401F00000000
      FFFFFFFF00000000E000007F00000000FFFFFFFF00000000E00000FF00000000
      FFFFFFFF00000000F00001FF00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFC3FF000000FFF03FFFFFFFFFFFFFFFFF03FF000000FF800FFFFFFFFFFFF
      FFFF803FF000000FC0003FFFFFFFFC07FFFF001FF000000F80001FFFFFFFFC07
      FFFF001FF0000001800007FFFFFFFC07FF9F800FF0000001000001FFFFFFFC07
      FE0FC00FF00000010000007FFFFFFF7F800801FFF00000010000001FFFFFFE3F
      800003FFF000000100000007FFFFFC1F800803FFF000000F00000003FFE0077F
      800003FFF000000F00000001FFE0077F810001E3F000000F00000001FFE0007F
      810001C3F000000F00000001FFE007FF80000001F000000F00000001FFFBFFFF
      80000001F000000F00000001FFF1FFFF80000001F000000F00000001FFE0FFFF
      80000007F000000F00000001E03BFFFF8000003FF000000F00000001E03BFFFF
      8000007FF000000F00000001E003FFFF8000003FF000000F00000001E03FFFFF
      8000001FF000000F00000001FFFFFFFF8000001FF000000FC0000001FDFFFFBF
      8000001FF000001FF8000001F8FFFF1FFE01801FF000003FFC000001F07FFE0F
      FC03C03FF000007FFC000001E0000007FC01E0FFF00000FFFF000001E0000007
      FC01FFFFF00001FFFFF00001E0000007FC01FFFFF00003FFFFFF0001FFFFFFFF
      FC03FFFFF00007FFFFFFE007FFFFFFFFFF07FFFFF0000FFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000FFFFFFFFFFFFFFFF
      FFFFFC7F00000000FFFFFFFFFFFFFFFFFE00000700000000E03F8007E03F8007
      FE00000700000000E03F0007E03F0007FE00000700000000E03F0007E03F0007
      FE00000700000000E07F8007E07F8007FE00000700000000E07F8007E07F8007
      FE00000700000000E07F8007E07F8007FE00000700000000E07F8007E07F8007
      FE00000700000000E03F0007E03F0007FE00000700000000E00007C7E00007C7
      FE00000700000000E00007FFE00007FFF800000700000000E0000FFFE0000FFF
      F000000700000000E0000FFFE0000FFFE000000700000000E0000FFFE0000FFF
      E000000700000000E00007FFE00007FFC000000700000000E00007CFE00007CF
      C000000700000000E0000007E0000007C000000700000000E0000007E0000007
      C000000700000000E0000007E0000007C000000700000000E000000FE000000F
      E000000700000000FF80000FFF80000FE000000700000000FFC01FFFFFC01FFF
      F000000F00000000FFC00FFFFFC00FFFF800001F00000000FF800FFFFF800FFF
      FE00003F00000000FF800FFFFF800FFFFE00007F00000000FF8007FFFF8007FF
      FE0000FF00000000FFC00FFFFFC00FFFFE0001FF00000000FFC00FFFFFC00FFF
      FE0003FF00000000FFF03FFFFFF03FFFFFFFFFFF00000000FFFFFFFFFFFFFFFF
      FFFFFFFF00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F
      FFFC3FFFFFFFE1FFFFFFFFFFC0000003FFE03FFFFFFFC0FFFFFFFFFF00004000
      FF003FFFFFFF80FFFF8FFFFF00000000FC00183FFFFFC07FFC03FFFF00000000
      E000003FFFFE003FF800FFFF00000000C000001FFFFC000FF00071FFE0000001
      C000001CFFF80007F00040FFE0000001C0000010FFFC0003E000003FC0000003
      C0000000FFFC0003E000003F80000007E0000001FFFE0003E000003F00000007
      E0000003FFFE0003E000001F2000000FF000000FF1FF0003E000001F2000000F
      F800000FE03E000FF000001F0000001FF800000FC018003FF000001F0000003F
      FC000007C000007FF000003F8000001FFC000007C00001FFF800003F8000001F
      E0000007C00007FFFC00003F8000001F80000007C0000FFFFF0000FFC000001F
      80000003C1003FFFFF0000FFC000001F80800003C1007FFFFFF0007FC000001F
      80800003C181FFFFFFF0007FC000001FC1C00003C181FFFFFFF8007FC000001F
      83E00003E0C1FFFFFFFC007FC000001FC7E00001E041FFFFFFFC00FF8000001F
      FFF20003F000FFFFFFFC00FF8000000FFFFF007FF001FFFFFFFF00FF8000000F
      FFFF0FFFF801FFFFFFFF03FF8000000FFFFFFFFFFC01FFFFFFFFFFFFC000001F
      FFFFFFFFFE01FFFFFFFFFFFFF000007FFFFFFFFFFF03FFFFFFFFFFFFFE0003FF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1FFFFF9C3FFFFFFFFFFFF
      FFFFFFFFFFC078FFE0C0FFFFFFFFFFFFFFFFFFFFFF00107FC0803FFFFFFFFFFF
      E000000FFC00007FC0000FFFFFFFFFFFE000000FF800007F800003FFFFFFFFFF
      EFBEF3CFF800007F800000FFFFFFFFFFEDB6924FFC00007F80000027FFFFFFFF
      EDB6924FFF0060FFE000C007FFFF007FE000000FFFC0E3FFE000F003FFFF007F
      F0000FFFFFC0E3FFE000FC01FFFFFE7FF0000FFFFFC0E3FFE0002700FFE3FE7F
      F0001FFFFFE0E3FFE00007C0FFC1FE7FF0701FFFFFE183FFF00003F0FF80FE7F
      F0701FFFFFF003FFF00001FFFF007E7FF0408FFFFFF003FFF00300FFFF003E7F
      F00183FFFFF063FFF003C0FFFF001E7FF00183FFFFF1E3FFF007F0FFFF800E7F
      F00781FFFFF1E3FFF207FFFFFE40067FF00F81FFFFF1E3FFF31FFFFFFE60027F
      F00F81FFFFF1E3FFF3FFFFFFFE70007FF03FE07FFFF183FFF3FFFFFFFE78007F
      F07FE07FFFF003FFF3FFFFFFFE7C007FF07FE07FFFF003FFF3FFFFFFFE7E003F
      F1FFF03FFFF063FFF1FFFFFFFE00003FF3FFF03FFFF1E3FFE0FFFFFFFE00003F
      F3FFF03FFFF1E3FFE07FFFFFFFFFC03FFFFFFC0FFFF1E3FFC07FFFFFFFFFFFFF
      FFFFFC3FFFF1C7FFC07FFFFFFFFFFFFFFFFFFC3FFFF187FF807FFFFFFFFFFFFF
      FFFFFFFFFFF00FFF80FFFFFFFFFFFFFFFFFFFFFFFFF81FFF81FFFFFFFFFFFFFF
      FFFFFFFFFFFC7FFFC7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE07FFFFF
      FFFFFFFFFFFFFFFFFFFCFFFFC01FFFFFFFFFFFFFFFFFFFFFFFF8FFFF8007FFFF
      FFFFFFFFF800003FFFE1FFFF8003FFFFFFFFFFFFF800003FFFE1FFFF0000FFFF
      FFFFFFFFF800003FFFC1FFFF00007FFFFFFFFFFFF800003FFF83FFFF00001FFF
      FFFFFFFFF800003FFF03FFFF000007FFFFE00FFFF800003FFE07FFFF800003FF
      FFE00FFFF800003FFE07FFFFC0000007FFE7CFFFF800003FFC1FFFFFF0000001
      FF01C0FFF800003FFC1FFFFFFC000000FF0440FFF800003FFC1FFFFFFFC00000
      FF26C2FFF800003FF83F0007FFE00000FF26C2FFF800003FF83F8007FFC00000
      FF2006FFF800003FF87FC007FF800000FF2002FFF800003FF87FE007FE000001
      FF2362FFF800003FF87FC007F8000000FF2342FFF800003FF87F8007F0000000
      FF3226FFF800003FF83F0007E0000000FF0000FFF800003FF83F0007C0000000
      FF3F7EFFF800003FFC000007C0000009FF0000FFF800003FFC000187C000000F
      FFFFFFFFF800003FFE0003C7C000000FFFFFFFFFF800003FFF0007E7F000001F
      FFFFFFFFF800003FFFC03FFFF000003FFFFFFFFFF800003FFFFFFFFFF800007F
      FFFFFFFFFC00007FFFFFFFFFFC0000FFFFFFFFFFFE0000FFFFFFFFFFFF0001FF
      FFFFFFFFFFF01FFFFFFFFFFFFF8007FFFFFFFFFFFFFFFFFFFFFFFFFFFFC03FFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFF0FFFFFFFFFFFFFFFFFFFFFFFF0FFF00000000
      FFFFFFFFFFFFFFFFFFFE07FF00000000FFFFFFFFFFFFFFFFFFFE03FF00000000
      E03FFFFFFFFFFFFFFFFC00FF00000000E00FFFFFFFFFFFFFFFFC007F00000000
      E00FFFFFFFFFFFFFFFFC007F00000000F007FFFFFFFFFFFFFFFC00FF00000000
      FC07FFFFFE0FFFFFFFFC07FF00000000FC07FFFFFE07FFFFFFFC07FF00000F00
      FE00FFFFFF03FFFFFFFC0FFF00000700FE007FFFFF83FFFFFFFC0FFF00300000
      FE007FFFFFC0FFFFFFFC0FFF0037FC00FF801FFFFFC07FFFFFFC0FFF00264500
      FFF00DFFFFE03FFFFFFC1FFF00280100FFF00DFFFFF817FFF8FC1FFF00084300
      FFF8027FFFFC0BFFF07C1FFF00581700FFF8003FFFFC01FFE03C1FFF00019700
      FFFE018FFFFE04FFE01C3FFF00202700FFFE018FFFFF817FE0003FFF00232F00
      FFFF8037FFFFC0FFE0003FFF003FCF00FFFFE00FFFFFC07FF0003FFF00001F00
      FFFFE00FFFFFE03FF8003FFF00001F00FFFFE007FFFFF83FFE001FFF00001F00
      FFFFF001FFFFF87FFF000FFF00001F00FFFFF001FFFFFC7FFF000FFF00000000
      FFFFFE01FFFFFFFFFF000FFF00000000FFFFFE07FFFFFFFFFF8003FF00000000
      FFFFFE07FFFFFFFFFFC0001F00000000FFFFFF87FFFFFFFFFFE0003F00000000
      FFFFFFFFFFFFFFFFFFF000FF00000000FFFFFFFFFFFFFFFFFFFC03FF00000000
      FFFFFFFFFFFFFFFFFFFF07FF00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFC0000007FFFFFFFFFFFFFFFFF0FFF9FF80000007FFFFE7FFFFFFFFFF
      E03FF07F80000007FFFFE7FFF000003FE01FE01F80000007FFFF87FCE000001F
      C007C00F80000007FFFF87FCE000000FC003800780000007FFFF81F3E000000F
      C001000780000007FFFF81F3E000000FE000000380000007FFFFE1C3E000000F
      E000000380000007C000000FE000000FE000000780000007C000000FE000000F
      E000000F80000007CFFFF83FE000000FF800003F80000007CFFFF83FE000000F
      FC00007F80000007CC61980FE000000FFF0000FF80000007CC61980FE000000F
      FF8001FF80000007CFFFE1C0E000000FFFC001FF80000007CFFFE1C0E000000F
      FF8000FF80000007C0000030E000000FFF80007F80000007C0000030E000000F
      FF00003F80000007F000003FE000000FFF00003F80000007F000003FE000000F
      FE00001F80000007F000003FE000000FFE00800F80000007F000003FE000000F
      FE00C00F80000007F000003FE000000FFC01E00780000007F000003FE000000F
      FC03F00380000007F000003FE000000FFC03F80380000007F318613FE000000F
      FE07FC0380000007F318613FE000000FFF07FE0F80000007F000003FF000001F
      FFEFFF3F80000007F000003FFFFFFFFFFFFFFFFFE0000007FFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE0FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFE01FFFFFFFFFFFFFEFFFFFFFFFFFFFFFE007FFFFE007FF
      FFC7FFFFFFFFFFFFFFC000FFFFE007FFFF83FFFFFFFFFFFFFFC0003FFFE007FF
      FF03FFFFFFFFFFFFFF80001FFFE007FFFE01FFFFFFFFFFFFFF800003FFE007FF
      FC00FFFFFFFFFFFFFF000000FFE007FFF8007FFFFFC007FFFF000000FFE007FF
      F0003FFFFFDFF7FFFE000000FFE007FFE0001FFFFFD077FFFE000000FFE007FF
      C0000FFFFFD017FFFC000000C0000003FC00FFFFFFD017FFFC000000C0000003
      FC00FFFFFFD017FFF8000000C0000003FC00FFFFFFD017FFF0000000C0000003
      FC00FC1FFFD017FFF0000000C0000003FC00FC1FFFD017FFE0000001C0000003
      FC00FC1FFFD017FFE0000003C0000003FC00FC1FFFDC37FFC0000007C0000003
      FC00C001FFDC37FFC000000FC0000003FC00C001FFC007FF8000001FC0000003
      FC00C001FFFC3FFF8000003FFFE007FFFC00C001FFFC3FFF0000007FFFE007FF
      FC00C001FFFC3FFF000000FFFFE007FFFC00FC1FFFFFFFFF000001FFFFE007FF
      FC00FC1FFFFFFFFF800003FFFFE007FFFC00FC1FFFFFFFFFF00007FFFFE007FF
      FC00FC1FFFFFFFFFFC0007FFFFE007FFFC00FFFFFFFFFFFFFF800FFFFFE007FF
      FC00FFFFFFFFFFFFFFF00FFFFFE007FFFFFFFFFFFFFFFFFFFFFC1FFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      F0000007FFF80001F000000FFFFFFFFFF0000003FFF80001F000000FFC00FFFF
      F0000003FFF80001F000000FFC00FFFFF0000003FFF80001F000000FFC00FFFF
      F0000003FFF80001F000000FFC00FFFFF000000FFFF80001F000000FFC00FFFF
      F000000FFFF80001F000000FFC00FFFFF000000F80000001F000000FFC00C001
      F000000F80000001F000000FFC00C001F000000F80000001F000000FFC00C001
      F000000F80000001F000000FFC00C001F000000F80000001F000000FFC00C001
      F000000F80000001F000000FFC00FFFFF000000F80000001F000000FFC00FFFF
      F000000F80000001F000000FFC00FFFFF000000F80000001F000000FFC00FFFF
      F000000F80000003F000000FFC00FFFFF000000F80000003F000000FFC00FFFF
      F000000F8000001FF000000FFC00FFFFF000000F8000003FF000000FC00007FF
      F000000F8000007FF000000FE0000FFFF000000F800000FFF000000FF0001FFF
      F000001F800001FFF000001FF0003FFFF000003F80007FFFF000003FF8007FFF
      F000007F8000FFFFF000007FFC00FFFFF00000FF8001FFFFF00000FFFE01FFFF
      F00001FF8003FFFFF00001FFFF03FFFFF00003FF8007FFFFF00003FFFF87FFFF
      F00007FF800FFFFFF00007FFFFCFFFFFF0000FFF801FFFFFF0000FFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      CFFE1FFFFFFFE03FFFFFFFFFFFFFFFFF83800FFFFFC0001FFFFFFFFFFFFFDFFF
      81000FFFFE00000F80000001FFF003FF80000FFFFC00001F80000001FFE000FF
      C0000FFFF800001F80000001FF80003FE0000FFFF000000F80000001FE00000F
      F0100FFFF000000180000001F8000003F0000FFFF000000180000001E0000001
      F0000FFFF00000018000000180000001E0000FFFF00000018000000180000001
      E18007FFF00000018000000180000001E18003FFF00000018000000180000001
      F38001FFF00000018000000180000001FF0000FFF00000098000000180000001
      FE0000FFF000000F8000000180000001FE00007FF000000F8000000180000001
      FC00003FF000000F8000000180000001F800001FF000000F8000000180000001
      F000000FF000000F8000000180000001F000000FF000000F8000000180000001
      E0000007F000000F8000000180000001C0000003F000000F8000000180000003
      80000001F000000F800000018000000780000001F000000F800000018000001F
      80000001F000000F800000018000007F80000001F000000F80000001800003FF
      C0000003F000000F80000001C00007FFF000000FFC00001FC0000003FF000FFF
      FC00003FFF8000FFFFFFFFFFFFFC7FFFFF8001FFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object alDB: TActionList
    Images = imgList
    OnUpdate = alDBUpdate
    Left = 392
    Top = 16
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datWorkOrder: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    BeforePost = datWorkOrderBeforePost
    CommandText = 'SELECT *'#13#10'FROM WorkOrder'#13#10'WHERE WONum = :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 296
    Top = 254
  end
  object dsWorkOrder: TDataSource
    DataSet = datWorkOrder
    Left = 296
    Top = 304
  end
  object datParts: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    BeforePost = datPartsBeforePost
    OnNewRecord = datPartsNewRecord
    CommandText = 
      'SELECT '#13#10#9' WI.* '#13#10#9',WC.CompletedBy, WC.CompletedDate, WC.Complet' +
      'edQty'#13#10#9',WS.ShippedBy, WS.ShippedDate, WS.ShippedQty'#13#10#9',WC.Locat' +
      'ionCode'#13#10#9',SC.WOScannedComment'#13#10'FROM workorder_instructions WI'#13#10 +
      #9'LEFT OUTER JOIN Workorder_Completed WC ON WC.WOID = WI.ID'#13#10#9'LEF' +
      'T OUTER JOIN Workorder_Ship WS ON WS.WOID = WI.ID'#13#10#9'LEFT OUTER J' +
      'OIN Workorder_Scanned_Comment SC ON SC.WOID = WI.ID'#13#10'WHERE WI.WO' +
      'Num = :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '76957'
      end>
    Left = 176
    Top = 563
  end
  object dsParts: TDataSource
    DataSet = datParts
    Left = 176
    Top = 619
  end
  object qryJobInfo: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Sales_Initial'#13#10#9',Contractor'#13#10#9',' +
      'Job_Name'#13#10#9',Job_Location'#13#10#9',Committed_CabInstall'#13#10#9',LF_Size_Fina' +
      'l'#13#10#9',Construction_Type'#13#10#9',Highlight_PL'#13#10#9',Punch_Del_CompleteDate' +
      #13#10#9',Punch_Inst_CompleteDate'#13#10#9',Committed_Delivery_Date'#13#10'FROM PCJ' +
      'obData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 344
    Top = 64
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 344
    Top = 112
  end
  object cmdUpdateWorkOrder: TADOCommand
    CommandText = 
      'DECLARE @WONUM VARCHAR(50) = :WONum'#13#10'DECLARE @PARTS VARCHAR(MAX)' +
      #13#10#13#10'SELECT @PARTS = '#39#39#13#10'SELECT @PARTS = '#13#10#9'CASE @PARTS'#13#10#9#9'WHEN '#39 +
      #39' THEN ISNULL(Parts, '#39#39')'#13#10#9'ELSE @PARTS + '#39', '#39' + ISNULL(Parts, '#39#39 +
      ')'#13#10#9'END'#13#10'FROM workorder_instructions'#13#10'WHERE wonum = @WONUM'#13#10'ORDE' +
      'R BY ID'#13#10'   '#13#10'UPDATE Workorder'#13#10#9'SET wodescription = @PARTS'#13#10'WHE' +
      'RE wonum = @WONUM'
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'WONum'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 344
    Top = 634
  end
  object qryClass: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT woClass '#13#10'FROM Workorder'#13#10'ORDER BY woclass'
    Parameters = <>
    Left = 880
    Top = 417
  end
  object dsClass: TDataSource
    DataSet = qryClass
    Left = 944
    Top = 417
  end
  object updwobinnum: TADOCommand
    CommandText = 
      'DECLARE @WOID INT = :WONum'#13#10'DECLARE @STATUS VARCHAR(20)'#13#10#13#10'SELEC' +
      'T @STATUS = '#13#10#9'CASE '#13#10#9#9'WHEN COUNT(WI.ID) = SUM(CASE WHEN WC.Com' +
      'pletedDate IS NOT NULL THEN 1 ELSE 0 END) THEN '#39'Completed'#39' '#13#10#9#9'W' +
      'HEN SUM(CASE WHEN WC.CompletedDate IS NOT NULL THEN 1 ELSE 0 END' +
      ') > 0 THEN '#39'Partial'#39' '#13#10#9'END'#13#10'FROM workorder W'#13#10#9'LEFT OUTER JOIN ' +
      'workorder_instructions WI ON WI.wonum = W.wonum and ISNULL(wi.Qu' +
      'antity,0) > 0'#13#10#9'LEFT OUTER JOIN Workorder_Completed WC ON WC.WOI' +
      'D = WI.ID'#13#10'WHERE WI.wonum = @WOID AND LEN(ISNULL(W.wobinnum,'#39#39'))' +
      ' = 0'#13#10'GROUP BY W.wonum'#13#10'HAVING COUNT(WI.ID) > 0'#13#10#13#10'IF LEN(@STATU' +
      'S) > 0'#13#10'BEGIN'#13#10#9'UPDATE WorkOrder SET wobinnum = @STATUS WHERE wo' +
      'num = @WOID'#13#10'END'#13#10
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'WONum'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 528
    Top = 668
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 688
    Top = 16
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCompositionReportLink
      Active = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.IsCaptionAssigned = True
      ShrinkToPageWidth = True
      Items = <
        item
          ReportLink = dxComponentPrinter1Link2
          BuiltInCompositionItem = True
        end
        item
          ReportLink = dxComponentPrinter1Link3
          BuiltInCompositionItem = True
        end
        item
          ReportLink = dxComponentPrinter1Link4
          BuiltInCompositionItem = True
        end
        item
          ReportLink = dxComponentPrinter1Link5
          BuiltInCompositionItem = True
        end>
      StartEachItemFromNewPage = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
    object dxComponentPrinter1Link2: TdxCustomContainerReportLink
      Active = True
      Component = pnlTop
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        546F6F6C426172310D0A546F6F6C427574746F6E320D0A62746E506F73740D0A
        62746E43616E63656C0D0A546F6F6C427574746F6E310D0A62746E41646D696E
        0D0A546F6F6C427574746F6E340D0A62746E5072696E740D0A546F6F6C427574
        746F6E330D0A62746E576F53636F72650D0A}
      AggregatedReportLinks = {}
    end
    object dxComponentPrinter1Link3: TdxCustomContainerReportLink
      Active = True
      Component = pnlJobInformation
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
    object dxComponentPrinter1Link4: TdxCustomContainerReportLink
      Active = True
      Component = pnlWorkorderInformation
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
    object dxComponentPrinter1Link5: TdxGridReportLink
      Active = True
      Component = grdParts
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object frxWOLabels: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43486.629033159700000000
    ReportOptions.LastChange = 46266.574941099530000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 440
    Top = 184
    Datasets = <
      item
        DataSet = frxDBWOBarCode
        DataSetName = 'frxDBWOBarCode'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 114.300000000000000000
      PaperHeight = 20.300000000000000000
      PaperSize = 256
      RightMargin = 2.540000000000000000
      TopMargin = 2.540000000000000000
      BottomMargin = 2.540000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 110.400000000000000000
        Top = 18.897650000000000000
        Width = 422.400272800000000000
        DataSet = frxDBWOBarCode
        DataSetName = 'frxDBWOBarCode'
        RowCount = 0
        object bcID: TfrxBarCodeView
          AllowVectorExport = True
          Left = 269.400000000000000000
          Top = -1.000000000000000000
          Width = 99.600000000000000000
          Height = 38.400000000000000000
          AutoSize = False
          BarType = bcCode39
          Expression = '<frxDBWOBarCode."ID">'
          Frame.Typ = []
          Rotation = 0
          TestLine = False
          Text = '12345'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.082608695652174000
          ColorBar = clBlack
          BarcodeText.TextSettings.BarTextPos = btpBottom
          BarcodeText.SupSettings.BarTextPos = btpTop
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = -1.400000000000000000
          Top = -4.000000000000000000
          Width = 38.400000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Job#:')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = -1.400000000000000000
          Top = 14.400000000000000000
          Width = 38.400000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'WO#:')
          ParentFont = False
        end
        object frxJobNumPart: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 38.600000000000000000
          Top = -4.000000000000000000
          Width = 67.200000000000000000
          Height = 19.200000000000000000
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."JobNumPart"]')
          ParentFont = False
        end
        object frxWoNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 38.600000000000000000
          Top = 14.400000000000000000
          Width = 57.600000000000000000
          Height = 19.200000000000000000
          DataField = 'wonum'
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."wonum"]')
          ParentFont = False
        end
        object frxJob_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 96.400000000000000000
          Top = -4.000000000000000000
          Width = 201.600000000000000000
          Height = 19.200000000000000000
          DataField = 'Job_Name'
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."Job_Name"]')
          ParentFont = False
        end
        object frxParts: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = -1.400000000000000000
          Top = 31.600000000000000000
          Width = 266.532220000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."Parts"]')
          ParentFont = False
          WordWrap = False
        end
        object frxDBWOBarCodeQuantity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 153.600000000000000000
          Top = 14.400000000000000000
          Width = 48.000000000000000000
          Height = 19.200000000000000000
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."Quantity"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 123.600000000000000000
          Top = 14.400000000000000000
          Width = 28.800000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qty:')
          ParentFont = False
        end
        object MemofrxDBWOBarCodeFinish_Color: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 269.126160000000000000
          Top = 32.015770000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Finish_Color'
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBWOBarCode."Finish_Color"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBWOBarCode: TfrxDBDataset
    UserName = 'frxDBWOBarCode'
    CloseDataSource = False
    DataSet = qryWOBarCode
    BCDToCurrency = False
    DataSetOptions = []
    Left = 440
    Top = 240
    FieldDefs = <
      item
        FieldName = 'wonum'
        FieldAlias = 'wonum'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'ID'
        FieldAlias = 'ID'
      end
      item
        FieldName = 'Quantity'
        FieldAlias = 'Quantity'
      end
      item
        FieldName = 'Parts'
        FieldAlias = 'Parts'
        FieldType = fftString
        Size = 500
      end
      item
        FieldName = 'JobNum'
        FieldAlias = 'JobNum'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'Part'
        FieldAlias = 'Part'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'JobNumPart'
        FieldAlias = 'JobNumPart'
        FieldType = fftString
        Size = 21
      end
      item
        FieldName = 'Job_Name'
        FieldAlias = 'Job_Name'
        FieldType = fftString
        Size = 125
      end
      item
        FieldName = 'Finish_Color'
        FieldType = fftString
        Size = 50
      end>
  end
  object qryWOBarCode: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' WI.wonum'#13#10#9',WI.ID'#13#10#9',WI.Quantity'#13#10#9',WI.Parts'#13#10#9',WI.Jo' +
      'bNum'#13#10#9',WI.Part'#13#10#9',WI.Finish_Color'#13#10#9',CASE WHEN LEN(WI.Part) = 0' +
      ' THEN CAST(WI.JobNum AS VARCHAR(10)) ELSE CAST(WI.JobNum AS VARC' +
      'HAR(10)) + '#39'-'#39' + CAST(WI.Part AS VARCHAR(10)) END AS JobNumPart'#13 +
      #10#9',JD.Job_Name'#13#10'FROM workorder_instructions WI'#13#10#9'LEFT OUTER JOIN' +
      ' (SELECT JobNum, MIN(Job_Name) AS Job_Name FROM PCJobData GROUP ' +
      'BY JobNum) JD ON JD.JobNum = WI.JobNum '#13#10'WHERE WI.wonum = :wonum' +
      #13#10#9'AND ISNULL(WI.Quantity,0) <> 0 '#13#10#9'AND LEN(WI.Parts) > 0'
    Parameters = <
      item
        Name = 'wonum'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '105375'
      end>
    Left = 411
    Top = 303
  end
  object dsWOBarCode: TDataSource
    DataSet = qryWOBarCode
    Left = 446
    Top = 303
  end
  object updWODates: TADOCommand
    CommandText = 
      'DECLARE @WONUM INT = :woNum;'#13#10#13#10'UPDATE wo'#13#10'SET wo.woManufactured' +
      ' = ('#13#10'    SELECT MAX(wi.mfgDate)'#13#10'    FROM workorder_instruction' +
      's wi'#13#10'    WHERE wi.woNum = @WONUM'#13#10')'#13#10'FROM workorder wo'#13#10'WHERE w' +
      'o.woNum = @WONUM'#13#10'  AND EXISTS ('#13#10'      SELECT 1'#13#10'      FROM wor' +
      'korder_instructions wi'#13#10'      WHERE wi.woNum = @WONUM'#13#10'  )'#13#10'  AN' +
      'D NOT EXISTS ('#13#10'      SELECT 1'#13#10'      FROM workorder_instruction' +
      's wi'#13#10'      WHERE wi.woNum = @WONUM'#13#10'        AND wi.mfgDate IS N' +
      'ULL'#13#10'  );'#13#10#13#10'UPDATE wo'#13#10'SET wo.woFinished = ('#13#10'    SELECT MAX(wi' +
      '.FinishDate)'#13#10'    FROM workorder_instructions wi'#13#10'    WHERE wi.w' +
      'oNum = @WONUM'#13#10')'#13#10'FROM workorder wo'#13#10'WHERE wo.woNum = @WONUM'#13#10'  ' +
      'AND EXISTS ('#13#10'      SELECT 1'#13#10'      FROM workorder_instructions ' +
      'wi'#13#10'      WHERE wi.woNum = @WONUM'#13#10'  )'#13#10'  AND NOT EXISTS ('#13#10'    ' +
      '  SELECT 1'#13#10'      FROM workorder_instructions wi'#13#10'      WHERE wi' +
      '.woNum = @WONUM'#13#10'        AND wi.FinishDate IS NULL'#13#10'  );'#13#10#13#10'UPDA' +
      'TE WO'#13#10'SET WO.mfg_CompleteDate = ('#13#10'    SELECT MAX(WC.CompletedD' +
      'ate)'#13#10'    FROM workorder_instructions WI'#13#10'    INNER JOIN Workord' +
      'er_Completed WC ON WC.WOID = WI.ID'#13#10'    WHERE WI.woNum = @WONUM'#13 +
      #10')'#13#10'FROM workorder WO'#13#10'WHERE WO.woNum = @WONUM'#13#10'  AND EXISTS ('#13#10 +
      '      SELECT 1'#13#10'      FROM workorder_instructions WI'#13#10'      INNE' +
      'R JOIN Workorder_Completed WC ON WC.WOID = WI.ID'#13#10'      WHERE WI' +
      '.woNum = @WONUM'#13#10'  )'#13#10'  AND NOT EXISTS ('#13#10'      SELECT 1'#13#10'      ' +
      'FROM workorder_instructions WI'#13#10'        LEFT OUTER JOIN Workorde' +
      'r_Completed WC ON WC.WOID = WI.ID'#13#10'      WHERE WI.woNum = @WONUM' +
      #13#10'        AND (WC.WOID IS NULL OR WC.CompletedDate IS NULL)'#13#10'  )' +
      ';'
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'woNum'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 432
    Top = 485
  end
end
