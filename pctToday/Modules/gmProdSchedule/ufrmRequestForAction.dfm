object frmRequestForAction: TfrmRequestForAction
  Left = 2325
  Top = 8
  Caption = 'Request for Action Form'
  ClientHeight = 935
  ClientWidth = 795
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 795
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmProdSchedule.imgList
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Action = acCancel
    end
    object ToolButton2: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 11
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 795
    Height = 114
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblJobnum: TcxLabel
      Left = 85
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 1
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 271
      Top = 23
      Caption = 'Part'
      TabOrder = 2
    end
    object lblSalesRep: TcxLabel
      Left = 424
      Top = 23
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 56
      Top = 52
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 4
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 420
      Top = 53
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 5
      Transparent = True
    end
    object edtJobNum: TcxTextEdit
      Left = 123
      Top = 22
      TabOrder = 0
      OnExit = edtJobNumExit
      Width = 67
    end
    object edtContractor: TcxDBTextEdit
      Left = 123
      Top = 51
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 235
    end
    object edtJob_Name: TcxDBTextEdit
      Left = 483
      Top = 52
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 235
    end
    object edtSales_Initial: TcxDBTextEdit
      Left = 483
      Top = 22
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 41
    end
    object cbPart: TcxComboBox
      Left = 300
      Top = 22
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.ReadOnly = False
      TabOrder = 9
      OnEnter = cbPartEnter
      OnExit = cbPartExit
      OnKeyDown = cbPartKeyDown
      Width = 57
    end
    object edtROJobNum: TcxDBTextEdit
      Left = 159
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 41
    end
    object edtROPart: TcxDBTextEdit
      Left = 316
      Top = 22
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 41
    end
    object cxLabel5: TcxLabel
      Left = 27
      Top = 81
      Caption = 'Door Order Date'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 12
      Transparent = True
    end
    object edtDoorOrderDate: TcxDBDateEdit
      Left = 123
      Top = 80
      DataBinding.DataField = 'Doors_Needed'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 108
    end
    object cxLabel6: TcxLabel
      Left = 283
      Top = 80
      Caption = 'Mfg Start'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 14
      Transparent = True
    end
    object edtMfgStart: TcxDBDateEdit
      Left = 342
      Top = 80
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 108
    end
    object cxLabel7: TcxLabel
      Left = 510
      Top = 82
      Caption = 'Committed Delv.'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 16
      Transparent = True
    end
    object edtCommittedDelv: TcxDBDateEdit
      Left = 610
      Top = 81
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 108
    end
  end
  object pnlRequestforAction: TJvCaptionPanel
    Left = 0
    Top = 153
    Width = 795
    Height = 463
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Request Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object lblJobDelay: TLabel
      Left = 317
      Top = 26
      Width = 113
      Height = 15
      Caption = 'Will Cause Job Delay?'
    end
    object Label4: TLabel
      Left = 79
      Top = 26
      Width = 38
      Height = 15
      Caption = 'Billable'
    end
    object lblRequestCause: TLabel
      Left = 40
      Top = 130
      Width = 77
      Height = 15
      Caption = 'Request Cause'
    end
    object lblDiscussed: TLabel
      Left = 331
      Top = 52
      Width = 99
      Height = 15
      Caption = 'Solution Discussed'
    end
    object lblCustApproved: TLabel
      Left = 323
      Top = 78
      Width = 107
      Height = 15
      Caption = 'Customer Approved'
    end
    object Label6: TLabel
      Left = 326
      Top = 105
      Width = 104
      Height = 15
      Caption = 'Requested Logistics'
    end
    object Label1: TLabel
      Left = 9
      Top = 216
      Width = 108
      Height = 15
      Caption = 'Documents/Pictures'
      WordWrap = True
    end
    object grdRequests: TcxGrid
      Left = 1
      Top = 290
      Width = 787
      Height = 166
      Align = alBottom
      Enabled = False
      TabOrder = 22
      object tvRequests: TcxGridDBTableView
        OnKeyDown = tvRequestsKeyDown
        OnCanFocusRecord = tvRequestsCanFocusRecord
        OnEditing = tvRequestsEditing
        OnEditKeyDown = tvRequestsEditKeyDown
        DataController.DataSource = dsRequests
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvRequestsType
          end>
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.ShowEditButtons = gsebForFocusedRecord
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        OnColumnHeaderClick = tvRequestsColumnHeaderClick
        object tvRequestsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvRequestswoID: TcxGridDBColumn
          DataBinding.FieldName = 'woID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvRequestsType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Items.Strings = (
            'Detail Package'
            'Extra Material'
            'Measure'
            'P/U Material'
            'Remake'
            'Repair'
            'Sales Request'
            'Pricing')
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 105
        end
        object tvRequestsComments: TcxGridDBColumn
          Caption = 'Detailed Description'
          DataBinding.FieldName = 'Comments'
          HeaderAlignmentHorz = taCenter
          Width = 485
        end
        object tvRequestsRoom_Num: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'Room_Num'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRequestsCab_Num: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Cab_Num'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRequestsSave: TcxGridDBColumn
          Caption = 'Save'
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Save'
              Default = True
              Glyph.SourceDPI = 96
              Glyph.SourceHeight = 16
              Glyph.SourceWidth = 16
              Glyph.Data = {
                424D361000000000000036000000280000002000000020000000010020000000
                000000000000C40E0000C40E00000000000000000000FF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF007B00FF007B00FF007300FF007300FF007300FF007300FF007300FF0073
                00FF007300FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF007B00FF4AD67BFF31C65AFF31C65AFF31C65AFF31C65AFF31BD5AFF31BD
                5AFF29B552FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF007B00FF6BE78CFF39D66BFF39CE6BFF39CE6BFF39CE63FF39CE63FF31CE
                63FF31C65AFF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF007B00FF6BEF94FF42D673FF39D66BFF39D66BFF39D66BFF39D66BFF39CE
                63FF31C65AFF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF007B00FF73EF94FF42DE73FF39D66BFF39D66BFF39D66BFF39D66BFF39CE
                6BFF31C663FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF007B00FF73EF9CFF4ADE73FF39D66BFF39D66BFF39D66BFF39D66BFF39D6
                6BFF31C663FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF007B00FF7BEF9CFF4ADE7BFF42D673FF42D673FF39D66BFF39D66BFF39D6
                6BFF31C663FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF007B00FF84F7A5FF52E77BFF42DE73FF42DE73FF42D673FF42D673FF39D6
                6BFF31C663FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF007B00FF6BEF94FF52E784FF42DE73FF42DE73FF42DE73FF42D673FF39D6
                6BFF39CE63FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF008C
                00FF008400FF008400FF008400FF008400FF008400FF008400FF008400FF0084
                00FF007B00FF4AE77BFF4ADE7BFF42DE73FF42DE73FF42DE73FF42DE73FF39D6
                6BFF39CE63FF007300FF007300FF007300FF007300FF007300FF007300FF0073
                00FF007300FF006B00FF006B00FFFF00FFFFFF00FFFFFF00FFFFFF00FFFF008C
                00FF94FFB5FF5AE784FF42DE73FF4ADE73FF42DE73FF42DE73FF42DE73FF42DE
                73FF42DE73FF42DE7BFF42DE7BFF42DE73FF42DE73FF42DE73FF42DE73FF42D6
                73FF39D66BFF39CE6BFF39CE63FF39CE63FF39CE63FF39CE63FF31C663FF31C6
                63FF31C663FF29B552FF006B00FFFF00FFFFFF00FFFFFF00FFFFFF00FFFF008C
                00FF94FFB5FF7BEF9CFF5AE784FF52E784FF52E784FF52E784FF52E784FF52E7
                7BFF4AE77BFF52E77BFF4AE77BFF4ADE7BFF42DE73FF42DE73FF42DE73FF42DE
                73FF42DE73FF42D66BFF39D66BFF39D66BFF39D66BFF39D66BFF39D66BFF39CE
                6BFF31CE63FF29BD52FF006B00FFFF00FFFFFF00FFFFFF00FFFFFF00FFFF008C
                00FF94FFB5FF7BF79CFF63EF8CFF5AEF8CFF5AEF8CFF5AEF84FF52E784FF52E7
                84FF52E784FF52E784FF52E77BFF4AE77BFF4ADE7BFF42DE7BFF42DE73FF42DE
                73FF42DE73FF42DE73FF42D673FF42D673FF42D673FF39D66BFF39D66BFF39D6
                6BFF31CE63FF29BD52FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFF008C
                00FF9CFFB5FF84F7A5FF63EF8CFF63EF8CFF63EF8CFF5AEF8CFF5AEF8CFF5AEF
                84FF52E784FF52E784FF52E784FF52E77BFF52E77BFF4ADE7BFF42DE7BFF42DE
                73FF42DE73FF42DE73FF42DE73FF42D673FF39D66BFF39D66BFF39D66BFF39D6
                6BFF39CE63FF31BD52FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFF008C
                00FF9CFFB5FF84F7A5FF6BEF94FF63EF8CFF63EF8CFF63EF8CFF63EF8CFF5AEF
                8CFF5AEF8CFF52E784FF52E784FF52E784FF52E77BFF52E77BFF4ADE7BFF42DE
                73FF42DE73FF42DE73FF42DE73FF42DE73FF42D673FF39D66BFF39D66BFF39D6
                6BFF39CE6BFF31BD52FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFF008C
                00FF9CFFB5FF8CF7A5FF73F794FF6BF794FF6BEF94FF6BEF94FF63EF94FF63EF
                8CFF63EF8CFF5AEF8CFF5AEF84FF52E784FF52E784FF52E77BFF4AE77BFF4ADE
                7BFF42DE73FF42DE73FF42DE73FF42DE73FF42D673FF42D673FF39D66BFF39D6
                6BFF39CE6BFF31BD5AFF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFF008C
                00FF9CFFB5FF8CF7ADFF8CF7A5FF8CF7A5FF84F7A5FF84F7A5FF84F7A5FF84F7
                A5FF84F7A5FF7BF79CFF63EF8CFF5AEF84FF52E784FF52E784FF52E77BFF4AE7
                7BFF4ADE7BFF52E77BFF5AE784FF5AE784FF52DE7BFF4ADE7BFF4ADE7BFF42DE
                73FF39D66BFF31BD5AFF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFF008C
                00FFADFFC6FF9CFFB5FF9CFFB5FF9CFFB5FF9CFFB5FF9CFFB5FF9CFFB5FF9CFF
                B5FF9CFFB5FF94F7ADFF7BF79CFF5AEF8CFF52E784FF52E784FF52E784FF4AE7
                7BFF42DE7BFF4AE784FF7BF79CFF84F7A5FF84EFA5FF7BEF9CFF73EF9CFF73EF
                94FF6BEF94FF4ADE7BFF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFF008C
                00FF008C00FF008C00FF008C00FF008C00FF008C00FF008C00FF008C00FF0084
                00FF008400FF9CFFB5FF7BF79CFF63EF8CFF5AEF8CFF52E784FF52E784FF4ADE
                7BFF42DE73FF007B00FF007B00FF007B00FF007B00FF007B00FF007B00FF0073
                00FF007300FF007300FF007300FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF008400FF9CFFB5FF84F7A5FF63EF8CFF5AEF8CFF5AEF84FF52E784FF4AE7
                7BFF42D66BFF007B00FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF008400FF9CFFB5FF84F7A5FF63EF8CFF63EF8CFF5AEF8CFF52E784FF4AE7
                7BFF42D66BFF007B00FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF008C00FF9CFFB5FF84F7A5FF63EF94FF63EF8CFF5AEF8CFF5AEF84FF52E7
                7BFF42D673FF007B00FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF008C00FF9CFFB5FF84F7A5FF6BEF94FF63EF8CFF63EF8CFF5AEF8CFF4AE7
                7BFF42D66BFF008400FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF008C00FF9CFFB5FF84F7A5FF6BF794FF63EF8CFF63EF8CFF5AEF8CFF4AE7
                7BFF42D66BFF008400FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF008C00FF9CFFB5FF8CF7A5FF73F794FF6BEF94FF63EF94FF63EF8CFF52E7
                84FF42D673FF008400FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF008C00FF9CFFB5FF8CF7ADFF8CF7A5FF8CF7A5FF84F7A5FF84F7A5FF7BEF
                9CFF52DE7BFF008400FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF008C00FFADFFC6FF9CFFB5FF9CFFB5FF9CFFB5FF9CFFB5FF94FFB5FF94FF
                B5FF94FFADFF008400FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFF008C00FF008C00FF008C00FF008C00FF008C00FF008C00FF008400FF0084
                00FF008400FF008400FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00
                FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF}
              Kind = bkGlyph
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvRequestsSavePropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
      end
      object lvRequests: TcxGridLevel
        GridView = tvRequests
      end
    end
    object lblWhoRequested: TcxLabel
      Left = 36
      Top = 50
      Caption = 'Contact Name'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 12
      Width = 81
      AnchorX = 117
    end
    object lblProblemArises: TcxLabel
      Left = 12
      Top = 103
      Caption = 'Initial Request Date'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 13
      Width = 105
      AnchorX = 117
    end
    object edProblemArises: TcxDBDateEdit
      Left = 123
      Top = 101
      DataBinding.DataField = 'Problem_Arrises'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 145
    end
    object lblRequestTurnedIn: TcxLabel
      Left = 297
      Top = 128
      Caption = 'Request Turned Into WO'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 14
      Width = 133
      AnchorX = 430
    end
    object cbCauseJobDelay: TcxDBComboBox
      Left = 435
      Top = 23
      DataBinding.DataField = 'Cause_Job_Delay'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Yes'
        'No')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 50
    end
    object cbBillable: TcxDBComboBox
      Left = 123
      Top = 23
      DataBinding.DataField = 'Cust_Request_Billable'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnChange = cbBillablePropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 50
    end
    object dbSolutionDiscussed: TcxDBDateEdit
      Left = 435
      Top = 49
      DataBinding.DataField = 'Solution_Discussed'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 145
    end
    object dbCustomerApproved: TcxDBDateEdit
      Left = 435
      Top = 75
      DataBinding.DataField = 'Customer_Approved'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 145
    end
    object cbLogistics: TcxDBComboBox
      Left = 435
      Top = 102
      DataBinding.DataField = 'Cust_Request_Logistics'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Delivery Only'
        'Install Only'
        'Delivery/Install'
        'To Salesperson'
        'To Supervisor'
        'Customer Service'
        'Ship via Mail'
        'Will Call')
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 145
    end
    object edtRequestTurnedIn: TcxTextEdit
      Left = 435
      Top = 127
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      OnExit = edtJobNumExit
      Width = 145
    end
    object edWhoRequested: TcxDBComboBox
      Left = 123
      Top = 49
      DataBinding.DataField = 'Who_Requested'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Company Error'
        'Customer Error'
        'Customer Change'
        'Disagreement'
        'Sales Giveaway'
        'Add-on')
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnEnter = edWhoRequestedEnter
      OnExit = edWhoRequestedExit
      Width = 145
    end
    object btnRFAadd: TBitBtn
      Left = 586
      Top = 239
      Width = 50
      Height = 21
      Hint = 'Add files to the above list.'
      Caption = 'Add'
      Enabled = False
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333FF33333333FF333993333333300033377F3333333777333993333333
        300033F77FFF3333377739999993333333333777777F3333333F399999933333
        33003777777333333377333993333333330033377F3333333377333993333333
        3333333773333333333F333333333333330033333333F33333773333333C3333
        330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
        333333333337733333FF3333333C333330003333333733333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      TabOrder = 17
      OnClick = btnRFAaddClick
    end
    object btnRFAremove: TBitBtn
      Left = 586
      Top = 265
      Width = 50
      Height = 21
      Hint = 'Remove files from the above list'
      Caption = 'Del'
      Enabled = False
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF33333333333330003333333333333777333333333333
        300033FFFFFF3333377739999993333333333777777F3333333F399999933333
        3300377777733333337733333333333333003333333333333377333333333333
        3333333333333333333F333333333333330033333F33333333773333C3333333
        330033337F3333333377333CC3333333333333F77FFFFFFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC399333777777777737733333CC3333333
        333333377F33333333FF3333C333333330003333733333333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      TabOrder = 18
      OnClick = btnRFAremoveClick
    end
    object lbFileList: TListBox
      Left = 124
      Top = 236
      Width = 455
      Height = 51
      Enabled = False
      ItemHeight = 15
      TabOrder = 16
    end
    object hlRFAlink: TcxDBHyperLinkEdit
      Left = 123
      Top = 213
      TabStop = False
      DataBinding.DataField = 'woLinktoRFA'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.SingleClick = True
      Properties.UsePrefix = upNever
      Properties.Prefix = ''
      Style.BorderStyle = ebsOffice11
      Style.Color = clBtnFace
      TabOrder = 15
      Width = 457
    end
    object lblComments: TcxLabel
      Left = 54
      Top = 154
      Caption = 'Comments'
      TabOrder = 19
    end
    object memComments: TcxDBMemo
      Left = 123
      Top = 153
      DataBinding.DataField = 'wocomments'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Height = 57
      Width = 457
    end
    object cbRequestCause: TcxDBLookupComboBox
      Left = 123
      Top = 127
      DataBinding.DataField = 'Request_Cause'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRequestCauses
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      OnExit = cbRequestCauseExit
      Width = 145
    end
    object edWhoRequestedPhone: TcxDBTextEdit
      Left = 123
      Top = 75
      DataBinding.DataField = 'Who_Requested_Phone'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 145
    end
    object cxLabel1: TcxLabel
      Left = 34
      Top = 76
      Caption = 'Contact Phone'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 117
    end
    object edtwoclass: TcxDBTextEdit
      Left = 631
      Top = 23
      DataBinding.DataField = 'woclass'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 133
    end
    object cxLabel4: TcxLabel
      Left = 594
      Top = 24
      Caption = 'Class'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 21
      AnchorX = 625
    end
  end
  object pnlRequest: TJvCaptionPanel
    Left = 0
    Top = 616
    Width = 795
    Height = 112
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Process Improvement'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object Label5: TLabel
      Left = 285
      Top = 26
      Width = 87
      Height = 15
      Caption = 'Error Comments'
      FocusControl = memErrorComments
    end
    object Label3: TLabel
      Left = 13
      Top = 26
      Width = 93
      Height = 15
      Caption = 'Main Department'
      FocusControl = cbMainDept
    end
    object cxLabel2: TcxLabel
      Left = 28
      Top = 51
      Caption = 'Discovered By'
      FocusControl = edDiscoveredBy
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 4
      Width = 78
      AnchorX = 106
    end
    object edDiscoveredBy: TcxDBTextEdit
      Left = 112
      Top = 50
      DataBinding.DataField = 'Error_DiscoveredBy'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 145
    end
    object cxLabel3: TcxLabel
      Left = 38
      Top = 78
      Caption = 'Reported By'
      FocusControl = edReportedBy
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 106
    end
    object edReportedBy: TcxDBTextEdit
      Left = 112
      Top = 77
      DataBinding.DataField = 'Error_ReportedBy'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 145
    end
    object cbMainDept: TcxDBComboBox
      Left = 112
      Top = 23
      DataBinding.DataField = 'Error_MainDept'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Sales'
        'Manufacturing'
        'Outside Services'
        'Office'
        'Unknown')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 145
    end
    object memErrorComments: TcxDBMemo
      Left = 378
      Top = 23
      DataBinding.DataField = 'Error_Comments'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.ScrollBars = ssVertical
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Height = 77
      Width = 359
    end
  end
  object JvCaptionPanel9: TJvCaptionPanel
    Left = 0
    Top = 728
    Width = 795
    Height = 207
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Follow-up Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdNotes: TcxGrid
      Left = 1
      Top = 24
      Width = 787
      Height = 176
      Align = alClient
      Enabled = False
      TabOrder = 0
      object tvNotes: TcxGridDBTableView
        OnKeyDown = tvNotesKeyDown
        OnCanFocusRecord = tvNotesCanFocusRecord
        OnEditing = tvNotesEditing
        OnEditKeyDown = tvNotesEditKeyDown
        DataController.DataSource = dsNotes
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvNotesLogin_Date
          end>
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnColumnHeaderClick = tvNotesColumnHeaderClick
        object tvNotesLogin_Date: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object tvNotesUser_Name: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object tvNotesContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvNotesComments: TcxGridDBColumn
          Caption = 'Comments'
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 422
        end
        object tvNotesFollowUp_Date: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'NewWorkOrderDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvNotes: TcxGridLevel
        GridView = tvNotes
      end
    end
  end
  object JvOpenDialog1: TJvOpenDialog
    Filter = 'All Files|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Height = 447
    Width = 563
    Left = 660
    Top = 71
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmProdSchedule.dbMPCS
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
    Left = 382
    Top = 5
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 480
    Top = 6
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datWorkOrder: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterOpen = datWorkOrderAfterOpen
    BeforePost = datWorkOrderBeforePost
    AfterPost = datWorkOrderAfterPost
    OnNewRecord = datWorkOrderNewRecord
    CommandText = 'SELECT * '#13#10'FROM WorkOrder'#13#10'WHERE ID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 48
    Top = 403
  end
  object dsWorkOrder: TDataSource
    DataSet = datWorkOrder
    Left = 48
    Top = 459
  end
  object qryJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryJobInfoAfterOpen
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Part) =' +
      ' 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VA' +
      'RCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Sa' +
      'les_Initial'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Doo' +
      'rs_Needed'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Committed_Delivery_Date'#13#10'FROM PC' +
      'JobData JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.Contracto' +
      'rID'#13#10'WHERE JD.JobNum = :JobNum AND JD.Part = :Part'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end
      item
        Name = 'Part'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 360
    Top = 491
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 360
    Top = 539
  end
  object datRequests: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    BeforePost = datRequestsBeforePost
    AfterPost = datRequestsAfterPost
    CommandText = 'SELECT * '#13#10'FROM Workorder_Requests'#13#10'WHERE woID = :WOID'#13#10
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 128
    Top = 403
  end
  object dsRequests: TDataSource
    DataSet = datRequests
    Left = 128
    Top = 459
  end
  object qryParts: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT ID, JobNum, Part'#13#10'FROM PCJoBData'#13#10'WHERE JobNum = :JobNum'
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
    Left = 424
    Top = 403
  end
  object datNotes: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    BeforePost = datNotesBeforePost
    AfterPost = datNotesAfterPost
    CommandText = 'SELECT * '#13#10'FROM Changelog_Workorder '#13#10'WHERE wonum  = :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 200
    Top = 406
  end
  object dsNotes: TDataSource
    DataSet = datNotes
    Left = 200
    Top = 462
  end
  object qryGetSalesRepRegion: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT Region'#13#10'FROM SalesReps'#13#10'WHERE SalesRep = :SalesRep'
    Parameters = <
      item
        Name = 'SalesRep'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 632
    Top = 259
  end
  object insChangeLog: TADOCommand
    CommandText = 
      'DECLARE @JOBNUMPART VARCHAR(20) = :JobNumPart'#13#10'DECLARE @USERID V' +
      'ARCHAR(50) = :UserID'#13#10'DECLARE @WONUM VARCHAR(20) = :WONum'#13#10'DECLA' +
      'RE @WOID INT = :WOID'#13#10#13#10'INSERT INTO ChangeLog_WorkOrder'#13#10'  (jobI' +
      'D'#13#10'  ,LogInDate'#13#10'  ,LoggedInBy'#13#10'  ,Contact'#13#10'  ,Comment'#13#10'  ,NewWo' +
      'rkOrderDate'#13#10'  ,wonum'#13#10'  ,woID)'#13#10'VALUES'#13#10'  (@JOBNUMPART'#13#10'  ,GETD' +
      'ATE()'#13#10'  ,@USERID'#13#10'  ,'#39'SYSTEM'#39#13#10'  ,'#39'New Request for Action. Foll' +
      'owup as needed.'#39#13#10'  ,GETDATE()'#13#10'  ,@WONUM'#13#10'  ,@WOID)'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'JobNumPart'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'WONum'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'WOID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 264
    Top = 646
  end
  object qryRecipients: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @BILLABLE VARCHAR(3) = :Billable'#13#10#13#10'SELECT '#13#10#9'U.eMail'#13#10#9 +
      ',R.IsCustomerService'#13#10'FROM RFAEmailRecipients R'#13#10#9'INNER JOIN gas' +
      'Binder.dbo.Users U ON U.UserID = R.UserID'#13#10'WHERE R.SalesRep = :S' +
      'alesRep '#13#10#9'AND LEN(U.eMail) <> 0'#13#10#9'AND ((ISNULL(R.IsCustomerServ' +
      'ice,0) = 0 AND @BILLABLE = '#39'Yes'#39') OR @BILLABLE <> '#39'Yes'#39')'
    Parameters = <
      item
        Name = 'Billable'
        DataType = ftString
        Size = 3
        Value = Null
      end
      item
        Name = 'SalesRep'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 632
    Top = 307
  end
  object qryContacts: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    Parameters = <>
    Left = 264
    Top = 251
  end
  object qryJobData: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryJobInfoAfterOpen
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Part) =' +
      ' 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VA' +
      'RCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Sa' +
      'les_Initial'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Doo' +
      'rs_Needed'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Committed_Delivery_Date'#13#10'FROM PC' +
      'JobData JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.Contracto' +
      'rID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 432
    Top = 499
  end
  object dsJobData: TDataSource
    DataSet = qryJobData
    Left = 432
    Top = 539
  end
  object qryRequestCauses: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM RequestCauses'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 664
    Top = 363
  end
  object dsRequestCauses: TDataSource
    DataSet = qryRequestCauses
    Left = 696
    Top = 360
  end
end
