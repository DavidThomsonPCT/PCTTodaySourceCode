object frmWOBillingDEF: TfrmWOBillingDEF
  Left = 0
  Top = 0
  Caption = 'Work Order Billable Information'
  ClientHeight = 850
  ClientWidth = 898
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 898
    Height = 41
    Align = alTop
    TabOrder = 1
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
      Images = dmProdSchedule.imgList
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
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 41
    Width = 898
    Height = 809
    Align = alClient
    TabOrder = 0
    object pnlMain: TPanel
      Left = 0
      Top = 0
      Width = 873
      Height = 1010
      TabOrder = 0
      object Splitter1: TSplitter
        Left = 1
        Top = 212
        Width = 871
        Height = 3
        Cursor = crVSplit
        Align = alTop
        ExplicitWidth = 797
      end
      object Splitter2: TSplitter
        Left = 1
        Top = 692
        Width = 871
        Height = 3
        Cursor = crVSplit
        Align = alTop
        ExplicitWidth = 317
      end
      object Splitter3: TSplitter
        Left = 1
        Top = 866
        Width = 871
        Height = 3
        Cursor = crVSplit
        Align = alTop
        ExplicitWidth = 143
      end
      object pnlJobInfo: TJvCaptionPanel
        Left = 1
        Top = 1
        Width = 871
        Height = 211
        Align = alTop
        Buttons = []
        Caption = 'WO Info'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -12
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object Label6: TLabel
          Left = 1
          Top = 128
          Width = 104
          Height = 15
          Caption = 'Requested Logistics'
        end
        object lblWoNumber: TcxLabel
          Left = 71
          Top = 24
          Caption = 'WO #'
          TabOrder = 0
        end
        object lblContractor: TcxLabel
          Left = 510
          Top = 49
          Caption = 'Contractor'
          TabOrder = 1
        end
        object edtWONum: TcxDBTextEdit
          Left = 111
          Top = 23
          DataBinding.DataField = 'WONum'
          DataBinding.DataSource = dsBillInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 50
        end
        object edtContractor: TcxDBTextEdit
          Left = 577
          Top = 48
          DataBinding.DataField = 'Contractor'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 12
          Width = 265
        end
        object lblJobNumber: TcxLabel
          Left = 166
          Top = 24
          Caption = 'Job #'
          TabOrder = 20
        end
        object edtJobNum: TcxDBTextEdit
          Left = 201
          Top = 23
          DataBinding.DataField = 'JobNum'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 50
        end
        object lblPart: TcxLabel
          Left = 258
          Top = 24
          Caption = 'Part'
          TabOrder = 21
        end
        object lblBuyer: TcxLabel
          Left = 537
          Top = 152
          Caption = 'Buyer'
          TabOrder = 22
        end
        object edtBuyer: TcxDBTextEdit
          Left = 577
          Top = 151
          DataBinding.DataField = 'Buyer'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 16
          Width = 265
        end
        object lblOwner: TcxLabel
          Left = 532
          Top = 126
          Caption = 'Owner'
          TabOrder = 23
        end
        object edtOwner: TcxDBTextEdit
          Left = 577
          Top = 125
          DataBinding.DataField = 'Owner'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 15
          Width = 265
        end
        object lblJobName: TcxLabel
          Left = 48
          Top = 49
          Caption = 'Job Name'
          TabOrder = 24
        end
        object edtJobName: TcxDBTextEdit
          Left = 111
          Top = 48
          DataBinding.DataField = 'Job_Name'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 265
        end
        object lblJobLocation: TcxLabel
          Left = 34
          Top = 74
          Caption = 'Job Location'
          TabOrder = 25
        end
        object lblStreetAddress: TcxLabel
          Left = 59
          Top = 100
          Caption = 'Address'
          TabOrder = 26
        end
        object edtAddress: TcxDBTextEdit
          Left = 111
          Top = 99
          DataBinding.DataField = 'Address'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          Width = 265
        end
        object cxLabel4: TcxLabel
          Left = 382
          Top = 49
          Caption = 'PL Complete'
          TabOrder = 27
          Visible = False
        end
        object edPLComp: TcxDBDateEdit
          Left = 413
          Top = 48
          DataBinding.DataField = 'Punch_Mfg_CompleteDate'
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 28
          Visible = False
          Width = 75
        end
        object edtJobLocation: TcxDBTextEdit
          Left = 111
          Top = 73
          DataBinding.DataField = 'Job_Location'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 265
        end
        object edtPart: TcxDBTextEdit
          Left = 286
          Top = 23
          DataBinding.DataField = 'Part'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 51
        end
        object cxLabel1: TcxLabel
          Left = 351
          Top = 24
          AutoSize = False
          Caption = 'Cab. Sales Rep'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 29
          Height = 19
          Width = 80
          AnchorX = 431
        end
        object edtSalesInitial: TcxDBTextEdit
          Left = 437
          Top = 23
          DataBinding.DataField = 'Sales_Initial'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 51
        end
        object cxLabel27: TcxLabel
          Left = 515
          Top = 24
          Caption = 'WO Stage'
          TabOrder = 30
        end
        object edtWOStage: TcxDBTextEdit
          Left = 577
          Top = 23
          DataBinding.DataField = 'Stage'
          DataBinding.DataSource = dsWOInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 11
          Width = 265
        end
        object lblWhoRequested: TcxLabel
          Left = 490
          Top = 74
          Caption = 'Contact Name'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 31
          Width = 81
          AnchorX = 571
        end
        object cxLabel31: TcxLabel
          Left = 488
          Top = 100
          Caption = 'Contact Phone'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 32
          AnchorX = 571
        end
        object edWhoRequestedPhone: TcxDBTextEdit
          Left = 577
          Top = 99
          DataBinding.DataField = 'Who_Requested_Phone'
          DataBinding.DataSource = dsBillInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.Color = 11777023
          StyleDisabled.TextColor = clWindowText
          TabOrder = 14
          Width = 100
        end
        object edtWhoRequested: TcxDBTextEdit
          Left = 577
          Top = 73
          DataBinding.DataField = 'Who_Requested'
          DataBinding.DataSource = dsBillInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.Color = 11777023
          StyleDisabled.TextColor = clWindowText
          TabOrder = 13
          Width = 265
        end
        object lblComments: TcxLabel
          Left = 42
          Top = 152
          Caption = 'Comments'
          TabOrder = 33
        end
        object memComments: TcxDBMemo
          Left = 111
          Top = 149
          DataBinding.DataField = 'wocomments'
          DataBinding.DataSource = dsBillInfo
          Properties.ReadOnly = False
          Properties.ScrollBars = ssVertical
          Style.Color = 11777023
          StyleDisabled.TextColor = clWindowText
          TabOrder = 10
          Height = 49
          Width = 364
        end
        object cxLabel32: TcxLabel
          Left = 530
          Top = 180
          Caption = 'Region'
          TabOrder = 34
        end
        object edtwoRegion: TcxDBTextEdit
          Left = 577
          Top = 179
          DataBinding.DataField = 'woRegion'
          DataBinding.DataSource = dsWOInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 17
          Width = 43
        end
        object edtwoClass: TcxDBTextEdit
          Left = 733
          Top = 96
          DataBinding.DataField = 'woClass'
          DataBinding.DataSource = dsWOInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 18
          Width = 48
        end
        object cxLabel33: TcxLabel
          Left = 633
          Top = 180
          Caption = 'Class'
          TabOrder = 35
        end
        object cxLabel34: TcxLabel
          Left = 746
          Top = 180
          Caption = 'Billable'
          TabOrder = 36
        end
        object edtCust_Request_Billable: TcxDBTextEdit
          Left = 794
          Top = 179
          DataBinding.DataField = 'Cust_Request_Billable'
          DataBinding.DataSource = dsWOInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 19
          Width = 48
        end
        object cbLogistics: TcxDBComboBox
          Left = 111
          Top = 125
          DataBinding.DataField = 'Cust_Request_Logistics'
          DataBinding.DataSource = dsBillInfo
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
          Width = 265
        end
        object cbWOClass: TcxDBLookupComboBox
          Left = 670
          Top = 179
          DataBinding.DataField = 'woClass'
          DataBinding.DataSource = dsWOInfo
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'Description'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWOClasses
          Properties.OnChange = cbWOClassPropertiesChange
          Properties.OnValidate = cbWOClassPropertiesValidate
          TabOrder = 37
          Width = 68
        end
      end
      object pnlMiscChargeBillInfo: TJvCaptionPanel
        Left = 1
        Top = 215
        Width = 871
        Height = 477
        Align = alTop
        Buttons = []
        Caption = 'Misc. Charge Billing Info'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object Splitter4: TSplitter
          Left = 1
          Top = 297
          Width = 863
          Height = 3
          Cursor = crVSplit
          Align = alTop
          ExplicitWidth = 55
        end
        object pnlGrid: TPanel
          Left = 1
          Top = 300
          Width = 863
          Height = 170
          Align = alClient
          TabOrder = 0
          object grdRequests: TcxGrid
            Left = 1
            Top = 1
            Width = 861
            Height = 168
            Align = alClient
            TabOrder = 0
            object tvRequests: TcxGridDBTableView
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
              OptionsView.CellAutoHeight = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.HeaderAutoHeight = True
              OptionsView.Indicator = True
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
                Width = 90
              end
              object tvRequestsComments: TcxGridDBColumn
                Caption = 'Detailed Description'
                DataBinding.FieldName = 'Comments'
                PropertiesClassName = 'TcxMemoProperties'
                HeaderAlignmentHorz = taCenter
                Width = 609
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
            end
            object lvRequests: TcxGridLevel
              GridView = tvRequests
            end
          end
        end
        object pnlBillInfo: TPanel
          Left = 1
          Top = 24
          Width = 863
          Height = 273
          Align = alTop
          BevelOuter = bvNone
          Caption = 'pnlBillInfo'
          TabOrder = 1
          object cxLabel2: TcxLabel
            Left = 28
            Top = 1
            Caption = 'Billing Contact'
            TabOrder = 0
          end
          object edtContactName: TcxDBTextEdit
            Left = 116
            Top = 0
            DataBinding.DataField = 'Name'
            DataBinding.DataSource = dsContact
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 265
          end
          object cxLabel5: TcxLabel
            Left = 428
            Top = 1
            Caption = 'Phone'
            TabOrder = 2
          end
          object edtContactPhone: TcxDBTextEdit
            Left = 472
            Top = 0
            DataBinding.DataField = 'Phone'
            DataBinding.DataSource = dsContact
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            Width = 265
          end
          object cxLabel3: TcxLabel
            Left = 77
            Top = 29
            Caption = 'Email'
            TabOrder = 4
          end
          object edtContactEmail: TcxDBTextEdit
            Left = 116
            Top = 28
            Hint = 'Double Click to Start Email'
            DataBinding.DataField = 'Email'
            DataBinding.DataSource = dsContact
            ParentShowHint = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = False
            ShowHint = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 5
            OnDblClick = edtContactEmailDblClick
            Width = 265
          end
          object cxLabel6: TcxLabel
            Left = 442
            Top = 29
            Caption = 'Cell'
            TabOrder = 6
          end
          object edtContactCell: TcxDBTextEdit
            Left = 472
            Top = 28
            DataBinding.DataField = 'Cell'
            DataBinding.DataSource = dsContact
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 7
            Width = 265
          end
          object btnContacts: TButton
            Left = 758
            Top = 13
            Width = 89
            Height = 25
            Caption = 'View Contacts'
            TabOrder = 8
            OnClick = btnContactsClick
          end
          object cxLabel7: TcxLabel
            Left = 21
            Top = 61
            Caption = 'Billing Amount'
            TabOrder = 9
          end
          object edtwoFinalizedAmount: TcxDBCurrencyEdit
            Left = 111
            Top = 60
            DataBinding.DataField = 'woFinalizedAmount'
            DataBinding.DataSource = dsBillInfo
            TabOrder = 10
            Width = 128
          end
          object cxLabel24: TcxLabel
            Left = 274
            Top = 62
            Caption = 'Finalized Date'
            TabOrder = 11
          end
          object edtwoFinalizedDate: TcxDBDateEdit
            Left = 357
            Top = 60
            DataBinding.DataField = 'woFinalizedDate'
            DataBinding.DataSource = dsWOInfo
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 12
            Width = 104
          end
          object cxLabel8: TcxLabel
            Left = 521
            Top = 63
            Caption = 'Billing Method'
            TabOrder = 13
          end
          object edtMiscChargeBillMethod: TcxDBComboBox
            Left = 611
            Top = 60
            DataBinding.DataField = 'MiscChargeBillMethod'
            DataBinding.DataSource = dsBillInfo
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              'Pre-Paid'
              'Terms')
            TabOrder = 14
            Width = 121
          end
          object cxLabel25: TcxLabel
            Left = 4
            Top = 90
            Caption = 'Request Complete'
            TabOrder = 15
          end
          object edtStage1CompleteDate: TcxDBDateEdit
            Left = 111
            Top = 89
            DataBinding.DataField = 'Stage_1_Complete_DT'
            DataBinding.DataSource = dsWOInfo
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 16
            Width = 104
          end
          object btnEmail: TButton
            Left = 221
            Top = 88
            Width = 155
            Height = 23
            Caption = 'Notify Customer Service'
            TabOrder = 17
            OnClick = btnEmailClick
          end
          object cxLabel26: TcxLabel
            Left = 635
            Top = 90
            Caption = 'Cancelled Date'
            TabOrder = 18
          end
          object edtwoCancel: TcxDBDateEdit
            Left = 724
            Top = 89
            DataBinding.DataField = 'woCancel'
            DataBinding.DataSource = dsWOInfo
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 19
            Width = 104
          end
          object pnlRFA: TPanel
            Left = 2
            Top = 117
            Width = 840
            Height = 35
            TabOrder = 20
            object cxLabel28: TcxLabel
              Left = 52
              Top = 7
              Caption = 'RFA Doc.'
              TabOrder = 0
            end
            object edtwoLinktoRFA: TcxDBHyperLinkEdit
              Left = 109
              Top = 6
              DataBinding.DataField = 'woLinktoRFA'
              DataBinding.DataSource = dsBillInfo
              Properties.ReadOnly = True
              Properties.SingleClick = True
              Properties.UsePrefix = upNever
              TabOrder = 1
              Width = 424
            end
            object cxLabel29: TcxLabel
              Left = 548
              Top = 7
              Caption = 'Date'
              TabOrder = 2
            end
            object edtwoLinktoRFADate: TcxDBDateEdit
              Left = 582
              Top = 6
              DataBinding.DataField = 'woLinktoRFADate'
              DataBinding.DataSource = dsBillInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object cxLabel30: TcxLabel
              Left = 679
              Top = 7
              Caption = 'By'
              TabOrder = 4
            end
            object edtwoLinktoRFABy: TcxDBTextEdit
              Left = 702
              Top = 6
              DataBinding.DataField = 'woLinktoRFABy'
              DataBinding.DataSource = dsBillInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 81
            end
            object btnClearRFA: TButton
              Left = 796
              Top = 6
              Width = 37
              Height = 23
              Hint = 'Clear Doc'
              ImageIndex = 36
              Images = dmProdSchedule.imgList
              TabOrder = 6
              OnClick = btnClearRFAClick
            end
          end
          object pnlMiscCharge: TPanel
            Left = 2
            Top = 154
            Width = 840
            Height = 35
            TabOrder = 21
            object cxLabel12: TcxLabel
              Left = 3
              Top = 6
              Caption = 'Misc. Charge Doc.'
              TabOrder = 0
            end
            object edtwoLinktoMiscCharges: TcxDBHyperLinkEdit
              Left = 109
              Top = 6
              DataBinding.DataField = 'woLinktoMiscCharges'
              DataBinding.DataSource = dsBillInfo
              Properties.ReadOnly = True
              Properties.SingleClick = True
              Properties.UsePrefix = upNever
              TabOrder = 1
              Width = 424
            end
            object cxLabel13: TcxLabel
              Left = 548
              Top = 6
              Caption = 'Date'
              TabOrder = 2
            end
            object woLinktoMiscChargesDate: TcxDBDateEdit
              Left = 582
              Top = 5
              DataBinding.DataField = 'woLinktoMiscChargesDate'
              DataBinding.DataSource = dsBillInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object cxLabel14: TcxLabel
              Left = 679
              Top = 6
              Caption = 'By'
              TabOrder = 4
            end
            object edtwoLinktoMiscChargesBy: TcxDBTextEdit
              Left = 702
              Top = 5
              DataBinding.DataField = 'woLinktoMiscChargesBy'
              DataBinding.DataSource = dsBillInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 81
            end
            object btnClearMiscCharge: TButton
              Left = 796
              Top = 5
              Width = 37
              Height = 23
              Hint = 'Clear Doc'
              ImageIndex = 36
              Images = dmProdSchedule.imgList
              TabOrder = 6
              OnClick = btnClearMiscChargeClick
            end
          end
          object pnlApproval: TPanel
            Left = 2
            Top = 191
            Width = 840
            Height = 35
            TabOrder = 22
            object cxLabel9: TcxLabel
              Left = 24
              Top = 6
              Caption = 'Approval Doc.'
              TabOrder = 0
            end
            object edtwoLinkToApproval: TcxDBHyperLinkEdit
              Left = 109
              Top = 5
              DataBinding.DataField = 'woLinkToApproval'
              DataBinding.DataSource = dsBillInfo
              Properties.ReadOnly = True
              Properties.SingleClick = True
              Properties.UsePrefix = upNever
              TabOrder = 1
              Width = 424
            end
            object cxLabel10: TcxLabel
              Left = 548
              Top = 6
              Caption = 'Date'
              TabOrder = 2
            end
            object edtwoLinkToApprovalDate: TcxDBDateEdit
              Left = 582
              Top = 5
              DataBinding.DataField = 'woLinkToApprovalDate'
              DataBinding.DataSource = dsBillInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object cxLabel11: TcxLabel
              Left = 679
              Top = 6
              Caption = 'By'
              TabOrder = 4
            end
            object edtwoLinkToApprovalBy: TcxDBTextEdit
              Left = 702
              Top = 5
              DataBinding.DataField = 'woLinkToApprovalBy'
              DataBinding.DataSource = dsBillInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 81
            end
            object btnClearApproval: TButton
              Left = 796
              Top = 5
              Width = 37
              Height = 23
              Hint = 'Clear Doc'
              ImageIndex = 36
              Images = dmProdSchedule.imgList
              TabOrder = 6
              OnClick = btnClearApprovalClick
            end
          end
          object pnlBuilderPO: TPanel
            Left = 2
            Top = 228
            Width = 840
            Height = 35
            TabOrder = 23
            object cxLabel15: TcxLabel
              Left = 15
              Top = 6
              Caption = 'Builder PO Doc.'
              TabOrder = 0
            end
            object edtpd_LinkToBuilderPO: TcxDBHyperLinkEdit
              Left = 109
              Top = 5
              DataBinding.DataField = 'pd_LinkToBuilderPO'
              DataBinding.DataSource = dsBillInfo
              Properties.ReadOnly = True
              Properties.SingleClick = True
              Properties.UsePrefix = upNever
              TabOrder = 1
              Width = 424
            end
            object cxLabel16: TcxLabel
              Left = 548
              Top = 6
              Caption = 'Date'
              TabOrder = 2
            end
            object edtpd_LinkToBuilderPODate: TcxDBDateEdit
              Left = 582
              Top = 5
              DataBinding.DataField = 'pd_LinkToBuilderPODate'
              DataBinding.DataSource = dsBillInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object cxLabel17: TcxLabel
              Left = 679
              Top = 6
              Caption = 'By'
              TabOrder = 4
            end
            object edtpd_LinkToBuilderPOBy: TcxDBTextEdit
              Left = 702
              Top = 5
              DataBinding.DataField = 'pd_LinkToBuilderPOBy'
              DataBinding.DataSource = dsBillInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 81
            end
            object btnClearBuilderPODoc: TButton
              Left = 796
              Top = 6
              Width = 37
              Height = 23
              Hint = 'Clear Doc'
              ImageIndex = 36
              Images = dmProdSchedule.imgList
              TabOrder = 6
              OnClick = btnClearBuilderPODocClick
            end
          end
        end
      end
      object pnlPaymentInfo: TJvCaptionPanel
        Left = 1
        Top = 869
        Width = 871
        Height = 140
        Align = alClient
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
        TabOrder = 3
        object cxLabel18: TcxLabel
          Left = 109
          Top = 24
          Caption = 'Invoice Date'
          TabOrder = 0
        end
        object edtwoInvoiceDate: TcxDBDateEdit
          Left = 184
          Top = 23
          DataBinding.DataField = 'woInvoiceDate'
          DataBinding.DataSource = dsBillInfo
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnCloseUp = edtwoInvoiceDatePropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtwoInvoiceDatePropertiesCloseUp
          Width = 85
        end
        object cxLabel19: TcxLabel
          Left = 77
          Top = 49
          Caption = 'Payment Received'
          TabOrder = 2
        end
        object edtwoPaymentReceived: TcxDBDateEdit
          Left = 184
          Top = 48
          DataBinding.DataField = 'woPaymentReceived'
          DataBinding.DataSource = dsBillInfo
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.OnChange = edtwoPaymentReceivedPropertiesChange
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          OnExit = edtwoInvoiceDatePropertiesCloseUp
          Width = 85
        end
        object cxLabel20: TcxLabel
          Left = 287
          Top = 25
          Caption = 'By'
          TabOrder = 4
        end
        object edtwoInvoiceBy: TcxDBTextEdit
          Left = 310
          Top = 23
          DataBinding.DataField = 'woInvoiceBy'
          DataBinding.DataSource = dsBillInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 81
        end
        object cxLabel21: TcxLabel
          Left = 287
          Top = 49
          Caption = 'By'
          TabOrder = 6
        end
        object edtwoPaymentReceivedBy: TcxDBTextEdit
          Left = 310
          Top = 48
          DataBinding.DataField = 'woPaymentReceivedBy'
          DataBinding.DataSource = dsBillInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 81
        end
        object cxLabel22: TcxLabel
          Left = 459
          Top = 24
          Caption = 'PCT Invoice #'
          TabOrder = 8
        end
        object edtInvNumber: TcxDBTextEdit
          Left = 541
          Top = 24
          DataBinding.DataField = 'InvNumber'
          DataBinding.DataSource = dsBillInfo
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 9
          Width = 121
        end
        object mpd_MISC_Comments: TcxDBMemo
          Left = 184
          Top = 73
          DataBinding.DataField = 'pd_MISC_Comments'
          DataBinding.DataSource = dsBillInfo
          Properties.ScrollBars = ssVertical
          StyleDisabled.TextColor = clWindowText
          TabOrder = 10
          Height = 60
          Width = 478
        end
        object cxLabel23: TcxLabel
          Left = 84
          Top = 78
          Caption = 'Misc. Comments'
          TabOrder = 11
        end
      end
      object pnlFollowUps: TJvCaptionPanel
        Left = 1
        Top = 695
        Width = 871
        Height = 171
        Align = alTop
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
        TabOrder = 2
        object grdFollowUps: TcxGrid
          Left = 1
          Top = 24
          Width = 863
          Height = 140
          Align = alClient
          TabOrder = 0
          LookAndFeel.ScrollbarMode = sbmClassic
          object tvFollowUps: TcxGridDBTableView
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
            OnCanFocusRecord = tvFollowUpsCanFocusRecord
            OnEditing = tvFollowUpsEditing
            OnEditKeyDown = tvFollowUpsEditKeyDown
            DataController.DataSource = dsWOFollowUps
            DataController.DetailKeyFieldNames = 'ID'
            DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvFollowUpsLogInDate
              end>
            Filtering.ColumnFilteredItemsList = True
            NewItemRow.Visible = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.IncSearch = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            OptionsView.Indicator = True
            OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
            OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
            object tvFollowUpsID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxTextEditProperties'
              Visible = False
            end
            object tvFollowUpsLogInDate: TcxGridDBColumn
              Caption = 'Logged In Date'
              DataBinding.FieldName = 'LogInDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = True
              Properties.ShowTime = False
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              SortIndex = 0
              SortOrder = soDescending
              Width = 82
            end
            object tvFollowUpsLoggedInBy: TcxGridDBColumn
              Caption = 'Logged In By'
              DataBinding.FieldName = 'LoggedInBy'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Width = 81
            end
            object tvFollowUpscontact: TcxGridDBColumn
              DataBinding.FieldName = 'Contact'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 104
            end
            object tvFollowUpsComment: TcxGridDBColumn
              DataBinding.FieldName = 'Comment'
              PropertiesClassName = 'TcxMemoProperties'
              HeaderAlignmentHorz = taCenter
              Width = 337
            end
            object tvFollowUpsactiontaken: TcxGridDBColumn
              Caption = 'Action Taken'
              DataBinding.FieldName = 'ActionTaken'
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DropDownAutoSize = True
              Properties.KeyFieldNames = 'ActionTaken'
              Properties.ListColumns = <
                item
                  SortOrder = soAscending
                  FieldName = 'ActionTaken'
                end>
              Properties.ListOptions.GridLines = glNone
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsActionTaken
              HeaderAlignmentHorz = taCenter
              Width = 137
            end
            object tvFollowUpsNewWorkOrderDate: TcxGridDBColumn
              Caption = 'Follow-Up Date'
              DataBinding.FieldName = 'NewWorkOrderDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ImmediatePost = True
              HeaderAlignmentHorz = taCenter
              Width = 70
            end
            object tvFollowUpsProductType: TcxGridDBColumn
              Caption = 'Product Type'
              DataBinding.FieldName = 'ProductType'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 85
            end
          end
          object lvFollowUps: TcxGridLevel
            GridView = tvFollowUps
          end
        end
      end
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Part) =' +
      ' 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VA' +
      'RCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',JD.Sales_Initial'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS C' +
      'ontractor'#13#10#9',JD.Owner'#13#10#9',JD.Buyer'#13#10#9',ISNULL(CTL.Street_Num,'#39#39') +' +
      #39', '#39'+'#13#10#9'  ISNULL(CTL.Street_Name,'#39#39') +'#39', '#39'+'#13#10#9'   ISNULL(CTL.Stat' +
      'e,'#39'CA'#39')+'#39', '#39'+ '#13#10#9'    ISNULL(CTL.Zip,'#39#39') AS Address'#13#10'FROM PCJobDa' +
      'ta JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEF' +
      'T OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'WHERE JD.ID' +
      ' = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3984790000c
      end>
    Left = 200
    Top = 504
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 232
    Top = 504
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 120
    Top = 8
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
  object datBillInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT ID'#13#10#9',WONum'#13#10#9',woJobID'#13#10#9',MiscChargeBillContactID'#13#10#9',woFi' +
      'nalizedAmount'#13#10#9',MiscChargeBillMethod'#13#10#9',woLinkToApproval'#13#10#9',woL' +
      'inkToApprovalDate'#13#10#9',woLinkToApprovalBy'#13#10#9',woLinktoMiscCharges'#13#10 +
      #9',woLinktoMiscChargesDate'#13#10#9',woLinktoMiscChargesBy'#13#10#9',pd_LinkToB' +
      'uilderPO'#13#10#9',pd_LinkToBuilderPODate'#13#10#9',pd_LinkToBuilderPOBy'#13#10#9',wo' +
      'LinktoRFA'#13#10#9',woLinkToRFADate'#13#10#9',woLinkToRFABy'#13#10#9',woInvoiceDate'#13#10 +
      #9',woInvoiceBy'#13#10#9',woLoggedIn'#13#10#9',InvNumber'#13#10#9',woPaymentReceived'#13#10#9 +
      ',woPaymentReceivedBy'#13#10#9',pd_MISC_Comments'#13#10#9',Who_Requested'#13#10#9',Who' +
      '_Requested_Phone'#13#10#9',wocomments'#13#10#9',Cust_Request_Logistics'#13#10'FROM w' +
      'orkorder'#13#10'WHERE WONum = :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '86880'
      end>
    Left = 168
    Top = 616
  end
  object dsBillInfo: TDataSource
    DataSet = datBillInfo
    Left = 200
    Top = 616
  end
  object qryContact: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Name, Email, Phone, Cell'#13#10'FROM Leads_Contacts'#13#10'WHERE ' +
      'ID = :ContactID'
    Parameters = <
      item
        Name = 'ContactID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 3
      end>
    Left = 408
    Top = 537
  end
  object dsContact: TDataSource
    DataSet = qryContact
    Left = 440
    Top = 537
  end
  object datWOFollowUps: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datWOFollowUpsBeforePost
    OnNewRecord = datWOFollowUpsNewRecord
    CommandText = 
      'SELECT'#13#10#9'ID'#13#10#9',JobID'#13#10#9',LogInDate'#13#10#9',LoggedInBy'#13#10#9',Contact'#13#10#9',Co' +
      'mment'#13#10#9',OldWorkOrderDate'#13#10#9',NewWorkOrderDate'#13#10#9',wonum'#13#10#9',woID'#13#10 +
      #9',ActionTaken'#13#10'FROM ChangeLog_WorkOrder'#13#10'WHERE WONum = :WONum'#13#10'O' +
      'RDER BY ID DESC'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '74932'
      end>
    Left = 80
    Top = 608
  end
  object dsWOFollowUps: TDataSource
    DataSet = datWOFollowUps
    Left = 112
    Top = 608
  end
  object updWONext: TADOCommand
    CommandText = 
      'UPDATE WorkOrder '#13#10#9'SET woNextFollowUpDate = :NextFollowUpDate,'#13 +
      #10#9#9'woLastFollowDate = :LastFollowDate,'#13#10#9#9'woLastFollowBy = :Last' +
      'FollowBy'#13#10'WHERE ID = :ID'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'NextFollowUpDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'LastFollowDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'LastFollowBy'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 221
    Top = 611
  end
  object datWOInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterPost = datWOInfoAfterPost
    CommandText = 
      'SELECT WO.ID'#13#10#9',WO.wonum'#13#10#9',WO.woFinalizedDate'#13#10#9',WO.Stage_1_Com' +
      'plete_DT'#13#10#9',WO.woCancel'#13#10#9',WO.Stage'#13#10#9',WO.woRegion'#13#10#9',WO.Cust_Re' +
      'quest_Billable'#13#10#9',WO.woClass'#13#10'FROM WorkOrder WO'#13#10'WHERE WO.wonum=' +
      ' :WONum'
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
    Left = 320
    Top = 520
  end
  object dsWOInfo: TDataSource
    DataSet = datWOInfo
    Left = 352
    Top = 520
  end
  object qryActionTaken: TADOQuery
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select *'
      'From FollowupActions')
    Left = 432
    Top = 618
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 464
    Top = 618
  end
  object datRequests: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    BeforePost = datRequestsBeforePost
    OnNewRecord = datRequestsNewRecord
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
    Left = 728
    Top = 563
  end
  object dsRequests: TDataSource
    DataSet = datRequests
    Left = 760
    Top = 563
  end
  object qryRecipients: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'U.eMail'#13#10'FROM RFAEmailRecipients R'#13#10#9'INNER JOIN gasBin' +
      'der.dbo.Users U ON U.UserID = R.UserID'#13#10'WHERE R.SalesRep = :Sale' +
      'sRep '#13#10#9'AND LEN(U.eMail) <> 0'#13#10#9'AND ISNULL(R.IsCustomerService,0' +
      ') = 1'
    Parameters = <
      item
        Name = 'SalesRep'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 424
    Top = 755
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
    Top = 3
  end
  object qryWOClasses: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM WorkOrderClasses'#13#10'WHERE Active = 1'#13#10'ORDER BY Des' +
      'cription'
    Parameters = <>
    Left = 657
    Top = 578
  end
  object dsWOClasses: TDataSource
    DataSet = qryWOClasses
    Left = 689
    Top = 578
  end
end
