inherited frmSalesDEF: TfrmSalesDEF
  Left = 1934
  Top = 50
  Caption = 'Sales Data Entry Form'
  ClientHeight = 971
  ClientWidth = 1010
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 952
    Width = 1010
  end
  object JvScrollBox1: TJvScrollBox [1]
    Left = 0
    Top = 41
    Width = 1010
    Height = 911
    Align = alClient
    Color = clBtnFace
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 658
    ExplicitHeight = 298
    object pblJobInfo: TJvCaptionPanel
      Left = 0
      Top = 0
      Width = 1006
      Height = 241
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
      TabOrder = 0
      ExplicitWidth = 637
      object gbJobInfo: TGroupBox
        Left = 8
        Top = 24
        Width = 569
        Height = 102
        Caption = 'Job Information'
        TabOrder = 0
        object lbljobnum: TLabel
          Left = 29
          Top = 22
          Width = 28
          Height = 13
          Caption = 'Job #'
        end
        object lblpart: TLabel
          Left = 120
          Top = 22
          Width = 20
          Height = 13
          Caption = 'Part'
        end
        object lblJobOwner: TLabel
          Left = 304
          Top = 75
          Width = 32
          Height = 13
          Caption = 'Owner'
        end
        object lblBuyer: TLabel
          Left = 308
          Top = 49
          Width = 28
          Height = 13
          Caption = 'Buyer'
        end
        object lblSalesRep: TLabel
          Left = 192
          Top = 22
          Width = 47
          Height = 13
          Caption = 'Sales Rep'
        end
        object lblUnits: TLabel
          Left = 458
          Top = 22
          Width = 48
          Height = 13
          Caption = '# of Units'
        end
        object lblMarket: TLabel
          Left = 303
          Top = 22
          Width = 33
          Height = 13
          Alignment = taRightJustify
          Caption = 'Market'
        end
        object lblcontractor: TLabel
          Left = 5
          Top = 49
          Width = 52
          Height = 13
          Caption = 'Contractor'
        end
        object lbljobname: TLabel
          Left = 10
          Top = 76
          Width = 47
          Height = 13
          Caption = 'Job Name'
        end
        object edOwner: TcxDBTextEdit
          Left = 342
          Top = 73
          DataBinding.DataField = 'owner'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Width = 220
        end
        object edBuyer: TcxDBTextEdit
          Left = 342
          Top = 46
          DataBinding.DataField = 'buyer'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 220
        end
        object edSalesRep: TcxDBTextEdit
          Left = 242
          Top = 19
          DataBinding.DataField = 'Sales_Initial'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Width = 40
        end
        object edUnits: TcxDBTextEdit
          Left = 512
          Top = 19
          DataBinding.DataField = 'Number_Of_Units'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 50
        end
        object cbMarkets: TcxDBComboBox
          Left = 342
          Top = 19
          DataBinding.DataField = 'bidtype'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          TabOrder = 4
          Width = 60
        end
        object edcontractor: TcxDBTextEdit
          Left = 63
          Top = 46
          DataBinding.DataField = 'Contractor'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 220
        end
        object edJobNum: TcxDBTextEdit
          Left = 64
          Top = 19
          DataBinding.DataField = 'JobNum'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 6
          Width = 50
        end
        object cbPart: TcxDBTextEdit
          Left = 142
          Top = 19
          DataBinding.DataField = 'Part'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 7
          Width = 40
        end
        object edjobname: TcxDBTextEdit
          Left = 63
          Top = 73
          DataBinding.DataField = 'job_name'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 8
          Width = 220
        end
      end
      object gbjobsiteinfo: TGroupBox
        Left = 8
        Top = 132
        Width = 569
        Height = 102
        Caption = 'Job Site Information'
        TabOrder = 1
        object lblcity: TLabel
          Left = 246
          Top = 49
          Width = 19
          Height = 13
          Caption = 'City'
        end
        object lblstate: TLabel
          Left = 369
          Top = 49
          Width = 26
          Height = 13
          Caption = 'State'
        end
        object lblzip: TLabel
          Left = 447
          Top = 49
          Width = 14
          Height = 13
          Caption = 'Zip'
        end
        object lblsuitepobox: TLabel
          Left = 40
          Top = 49
          Width = 69
          Height = 13
          Caption = 'Suite / PO Box'
        end
        object lblstreetname: TLabel
          Left = 205
          Top = 22
          Width = 60
          Height = 13
          Caption = 'Street Name'
        end
        object lblstreetnum: TLabel
          Left = 68
          Top = 22
          Width = 41
          Height = 13
          Caption = 'Street #'
        end
        object lblSiteComments: TLabel
          Left = 38
          Top = 76
          Width = 71
          Height = 13
          Caption = 'Site Comments'
        end
        object edStreetNum: TcxDBTextEdit
          Left = 115
          Top = 19
          DataBinding.DataField = 'Street_Num'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 0
          Width = 62
        end
        object edCity: TcxDBTextEdit
          Left = 271
          Top = 46
          DataBinding.DataField = 'job_location'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Width = 88
        end
        object edState: TcxDBTextEdit
          Left = 401
          Top = 46
          DataBinding.DataField = 'state'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Width = 35
        end
        object edZip: TcxDBTextEdit
          Left = 467
          Top = 46
          DataBinding.DataField = 'zip'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 50
        end
        object edSuitePOBox: TcxDBTextEdit
          Left = 115
          Top = 46
          DataBinding.DataField = 'suitepobox'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 4
          Width = 62
        end
        object edStreetName: TcxDBTextEdit
          Left = 272
          Top = 19
          DataBinding.DataField = 'Street_Name'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 246
        end
        object memSiteComments: TcxDBMemo
          Left = 116
          Top = 73
          DataBinding.DataField = 'JobSiteComments'
          DataBinding.DataSource = dmSalesDEF.dsGrid
          Enabled = False
          TabOrder = 6
          Height = 21
          Width = 402
        end
      end
      object gbProductLines: TGroupBox
        Left = 584
        Top = 24
        Width = 415
        Height = 210
        Align = alRight
        Caption = 'Product Lines Summary'
        TabOrder = 2
        ExplicitLeft = 215
        object grdPLSummary: TcxGrid
          Left = 10
          Top = 23
          Width = 396
          Height = 178
          TabOrder = 0
          object tvPLSummary: TcxGridDBTableView
            DataController.DataSource = dsProductLineSummary
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            object tvPLSummaryJobID: TcxGridDBColumn
              Caption = 'Job ID'
              DataBinding.FieldName = 'JobID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvPLSummaryProductLine: TcxGridDBColumn
              Caption = 'Product Line'
              DataBinding.FieldName = 'ProductLine'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvPLSummaryProductLineStylesGetContentStyle
              Width = 100
            end
            object tvPLSummarySortOrder: TcxGridDBColumn
              Caption = 'Sort Order'
              DataBinding.FieldName = 'SortOrder'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvPLSummaryStageDate: TcxGridDBColumn
              Caption = 'Stage Date'
              DataBinding.FieldName = 'StageDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvPLSummaryStage: TcxGridDBColumn
              Caption = 'Current Stage'
              DataBinding.FieldName = 'Stage'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 140
            end
            object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
              Caption = 'Committed Delivery'
              DataBinding.FieldName = 'CommittedDeliveryDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
          end
          object lvPLSummary: TcxGridLevel
            GridView = tvPLSummary
          end
        end
      end
    end
    object pnlContacts: TJvCaptionPanel
      Left = 0
      Top = 449
      Width = 1006
      Height = 204
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Contacts'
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
      ExplicitWidth = 637
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 998
        Height = 173
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 629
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
          Styles.ContentOdd = dmSalesDEF.styOddRow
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
            Width = 130
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 189
          end
          object tvJobContactsDelEmail: TcxGridDBColumn
            Caption = 'Del. Email'
            DataBinding.FieldName = 'DelEmail'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taCenter
            Properties.NullStyle = nssUnchecked
            HeaderAlignmentHorz = taCenter
            Width = 56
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
            Width = 140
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
    object pnlMain: TPanel
      Left = 0
      Top = 241
      Width = 1006
      Height = 208
      Align = alTop
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      ExplicitWidth = 637
      object JvCaptionPanel1: TJvCaptionPanel
        Left = 495
        Top = 109
        Width = 510
        Height = 98
        Align = alRight
        AutoDrag = False
        Buttons = []
        Caption = 'Delivery Status Notes'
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
        ExplicitLeft = 126
        object edtDeliveryComments: TcxDBMemo
          Left = 1
          Top = 24
          Align = alClient
          DataBinding.DataField = 'Delivery_Comments'
          DataBinding.DataSource = dsPCJobData
          Properties.ScrollBars = ssVertical
          TabOrder = 0
          OnEditing = edtDeliveryCommentsEditing
          Height = 67
          Width = 502
        end
      end
      object pnlSoldandCabinet: TPanel
        Left = 1
        Top = 1
        Width = 1004
        Height = 108
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        ExplicitWidth = 635
        object pnlSales: TJvCaptionPanel
          Left = 0
          Top = 0
          Width = 418
          Height = 108
          Align = alLeft
          AutoDrag = False
          Buttons = []
          Caption = 'Sold Stage'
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
          object cbSalesMeasure: TcxDBDateEdit
            Left = 313
            Top = 21
            DataBinding.DataField = 'Sales_Field_Measure'
            DataBinding.DataSource = dmSalesDEF.dsGrid
            Enabled = False
            TabOrder = 0
            Width = 80
          end
          object cbDepositReceived: TcxDBDateEdit
            Left = 106
            Top = 48
            DataBinding.DataField = 'Deposit_Received'
            DataBinding.DataSource = dmSalesDEF.dsGrid
            Enabled = False
            Properties.DateButtons = [btnClear, btnToday]
            TabOrder = 1
            Width = 80
          end
          object cbFinalMeasure: TcxDBDateEdit
            Left = 313
            Top = 48
            DataBinding.DataField = 'Final_Field_Measure'
            DataBinding.DataSource = dmSalesDEF.dsGrid
            Enabled = False
            TabOrder = 2
            Width = 80
          end
          object cxLabel15: TcxLabel
            Left = 13
            Top = 49
            Caption = 'Deposit Received'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 3
            Transparent = True
          end
          object cxLabel16: TcxLabel
            Left = 234
            Top = 22
            Caption = 'Sales Measure'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 4
            Transparent = True
          end
          object cxLabel19: TcxLabel
            Left = 237
            Top = 49
            Caption = 'Final Measure'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 5
            Transparent = True
          end
          object cbGreenFolderComplete: TcxDBDateEdit
            Left = 313
            Top = 75
            DataBinding.DataField = 'Green_Folder_Completed'
            DataBinding.DataSource = dmSalesDEF.dsGrid
            Enabled = False
            Properties.DateButtons = [btnClear, btnToday]
            TabOrder = 6
            Width = 80
          end
          object cxLabel22: TcxLabel
            Left = 193
            Top = 76
            Caption = 'Green Folder Complete'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 7
            Transparent = True
          end
          object cxLabel1: TcxLabel
            Left = 16
            Top = 22
            Caption = 'Deposit Invoiced'
            ParentColor = False
            Style.Color = clBtnFace
            TabOrder = 8
            Transparent = True
          end
          object cxDBDateEdit9: TcxDBDateEdit
            Left = 106
            Top = 21
            DataBinding.DataField = 'Deposit_Invoiced'
            DataBinding.DataSource = dmSalesDEF.dsGrid
            Enabled = False
            Properties.DateButtons = [btnClear, btnToday]
            TabOrder = 9
            Width = 80
          end
        end
        object pnlSalesEng: TJvCaptionPanel
          Left = 418
          Top = 0
          Width = 586
          Height = 108
          Align = alClient
          AutoDrag = False
          Buttons = []
          Caption = 'Cabinet Delivery Stage'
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
          ExplicitWidth = 217
          object Label11: TLabel
            Left = 28
            Top = 24
            Width = 67
            Height = 13
            Caption = 'Finalized Date'
          end
          object Label25: TLabel
            Left = 14
            Top = 51
            Width = 81
            Height = 13
            Caption = 'Finalized Amount'
          end
          object Label26: TLabel
            Left = 37
            Top = 78
            Width = 58
            Height = 13
            Caption = 'Finalized  LF'
          end
          object edFinalizedAmount: TcxDBCurrencyEdit
            Left = 101
            Top = 48
            DataBinding.DataField = 'Finalized_Sales_Amount'
            DataBinding.DataSource = dmSalesDEF.dsGrid
            Enabled = False
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '$,0;($,0)'
            TabOrder = 0
            Width = 80
          end
          object cbFinalizedDate: TcxDBDateEdit
            Left = 101
            Top = 21
            DataBinding.DataField = 'Finalized_Sales'
            DataBinding.DataSource = dmSalesDEF.dsGrid
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            TabOrder = 1
            Width = 80
          end
          object edFinalizedLF: TcxDBTextEdit
            Left = 101
            Top = 75
            DataBinding.DataField = 'LF_Size_Final'
            DataBinding.DataSource = dmSalesDEF.dsGrid
            Enabled = False
            TabOrder = 2
            Width = 80
          end
          object cbFinalTouchUp: TcxDBCheckBox
            Left = 218
            Top = 18
            TabStop = False
            Caption = 'Final Touch-Up and Adjustment'
            DataBinding.DataField = 'FinalTouchUp'
            DataBinding.DataSource = dmSalesDEF.dsServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ReadOnly = True
            TabOrder = 3
          end
          object cbKnobsPulls: TcxDBCheckBox
            Left = 210
            Top = 38
            TabStop = False
            Caption = 'Knobs && Pulls (Drill && Install Only)'
            DataBinding.DataField = 'KnobsPulls'
            DataBinding.DataSource = dmSalesDEF.dsServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ReadOnly = True
            TabOrder = 4
          end
          object cbReturnTrip: TcxDBCheckBox
            Left = 282
            Top = 58
            TabStop = False
            Caption = 'Return Install Trip'
            DataBinding.DataField = 'ReturnTrip'
            DataBinding.DataSource = dmSalesDEF.dsServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ReadOnly = True
            TabOrder = 5
          end
          object cbAppliancePanelMeasure: TcxDBCheckBox
            Left = 221
            Top = 79
            TabStop = False
            Caption = 'Integrated App Panel Measure'
            DataBinding.DataField = 'AppliancePanelMeasure'
            DataBinding.DataSource = dmSalesDEF.dsServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ReadOnly = True
            TabOrder = 6
          end
          object cbAppliancePanelInstall: TcxDBCheckBox
            Left = 404
            Top = 16
            TabStop = False
            Caption = 'App Panels Installed (On-Site)'
            DataBinding.DataField = 'AppliancePanelInstall'
            DataBinding.DataSource = dmSalesDEF.dsServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ReadOnly = True
            TabOrder = 7
          end
          object cbInstallFinishedFloor: TcxDBCheckBox
            Left = 421
            Top = 37
            TabStop = False
            Caption = 'Install on Finished Flooring'
            DataBinding.DataField = 'InstallFinishedFloor'
            DataBinding.DataSource = dmSalesDEF.dsServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ReadOnly = True
            TabOrder = 8
          end
          object cbTrashPickUp: TcxDBCheckBox
            Left = 428
            Top = 58
            TabStop = False
            Caption = 'Trash Pick-Up Requested'
            DataBinding.DataField = 'TrashPickUpRequest'
            DataBinding.DataSource = dmSalesDEF.dsServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ReadOnly = True
            TabOrder = 9
          end
          object cxDBCheckBox1: TcxDBCheckBox
            Left = 473
            Top = 79
            TabStop = False
            Caption = 'Farmhouse Sink'
            DataBinding.DataField = 'FarmSink'
            DataBinding.DataSource = dmSalesDEF.dsServices
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ReadOnly = True
            TabOrder = 10
          end
        end
      end
      object JvCaptionPanel2: TJvCaptionPanel
        Left = 1
        Top = 109
        Width = 494
        Height = 98
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Comments'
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
        ExplicitWidth = 125
        object mComments: TcxDBMemo
          Left = 1
          Top = 24
          Align = alClient
          DataBinding.DataField = 'Comments'
          DataBinding.DataSource = dsPCJobData
          Properties.ScrollBars = ssVertical
          TabOrder = 0
          OnEditing = edtDeliveryCommentsEditing
          ExplicitWidth = 117
          Height = 67
          Width = 486
        end
      end
    end
    object pnlMasterChangelog: TJvCaptionPanel
      Left = 0
      Top = 653
      Width = 1006
      Height = 254
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Master Changelog'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      ExplicitWidth = 637
      ExplicitHeight = 0
      object grdChangelog: TcxGrid
        Left = 1
        Top = 24
        Width = 998
        Height = 223
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 629
        ExplicitHeight = 216
        object tvChangelog: TcxGridDBTableView
          OnKeyDown = tvChangelogKeyDown
          OnMouseDown = tvChangelogMouseDown
          FilterBox.CustomizeDialog = False
          OnCanFocusRecord = tvChangelogCanFocusRecord
          OnEditing = tvChangelogEditing
          OnEditKeyDown = tvChangelogEditKeyDown
          DataController.DataSource = dmSalesDEF.dsMasterHistory
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
          DateTimeHandling.IgnoreTimeForFiltering = True
          DateTimeHandling.Grouping = dtgByDate
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsData.Appending = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmSalesDEF.styOddRow
          OnColumnHeaderClick = tvChangelogColumnHeaderClick
          object tvChangelogID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvChangelogJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvChangelogLogInDate: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'LogInDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soDescending
            Width = 70
          end
          object tvChangelogLoggedInBy: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'LoggedInBy'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvChangelogContact: TcxGridDBColumn
            DataBinding.FieldName = 'Contact'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.Header = dmSalesDEF.cxStyle1
            Width = 70
          end
          object tvChangelogServices: TcxGridDBColumn
            DataBinding.FieldName = 'Services'
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.ImmediatePost = True
            Properties.Items.Strings = (
              'Delivery/Install'
              'Delivery Only'
              'Will Call')
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvChangelogDeliveryStatus: TcxGridDBColumn
            Caption = 'Delivery Status'
            DataBinding.FieldName = 'DeliveryStatus'
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ImmediatePost = True
            Properties.Items.Strings = (
              'Best Guess'
              'Confirmed'
              'Reschedule'
              'Reschedule Confirmed')
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvChangelogSiteReady: TcxGridDBColumn
            Caption = 'Site Ready'
            DataBinding.FieldName = 'SiteReady'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.ImmediatePost = True
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvChangelogMfgStart: TcxGridDBColumn
            Caption = 'Mfg Start'
            DataBinding.FieldName = 'MfgStart'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvChangelogCommittedDelivery: TcxGridDBColumn
            Caption = 'Committed Delivery'
            DataBinding.FieldName = 'CommittedDelivery'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.ShowTime = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvChangelogPlannedInstall: TcxGridDBColumn
            Caption = 'Planned Install'
            DataBinding.FieldName = 'PlannedInstall'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.ShowTime = False
            OnGetDataText = tvChangelogPlannedInstallGetDataText
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvChangelogComment: TcxGridDBColumn
            Caption = 'Date Change Comments'
            DataBinding.FieldName = 'Comment'
            PropertiesClassName = 'TcxMemoProperties'
            HeaderAlignmentHorz = taCenter
            Width = 255
          end
          object tvChangelogNextFollowUp: TcxGridDBColumn
            Caption = 'Follow-Up Date'
            DataBinding.FieldName = 'NextFollowUp'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.ShowTime = False
            Properties.OnValidate = tvChangelogNextFollowUpPropertiesValidate
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvChangelogCommit7: TcxGridDBColumn
            DataBinding.FieldName = 'Commit7New'
            Visible = False
            VisibleForCustomization = False
            Width = 75
          end
          object tvChangelogSite7: TcxGridDBColumn
            DataBinding.FieldName = 'Site7New'
            Visible = False
            VisibleForCustomization = False
            Width = 75
          end
        end
        object lvChangelog: TcxGridLevel
          GridView = tvChangelog
        end
      end
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1010
    Height = 41
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 2
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 141
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 41
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmSalesDEF.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Hint = 'Save Changes'
        Caption = 'btnPost'
        Enabled = False
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPostClick
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Hint = 'Cancel Changes'
        Caption = 'btnCancel'
        Enabled = False
        ImageIndex = 12
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCancelClick
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnContractor: TToolButton
        Left = 94
        Top = 0
        Hint = 'View Contractor Info...'
        Caption = 'View Contractor Info...'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnContractorClick
      end
      object ToolButton5: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 8
        Style = tbsSeparator
      end
    end
    object btnDelEmail: TcxButton
      Left = 148
      Top = 3
      Width = 96
      Height = 34
      Caption = 'Delivery'#13#10'Notification'
      TabOrder = 1
      OnClick = btnDelEmailClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 464
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 536
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 500
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 572
    Top = 8
  end
  object spProductionDaysBetween: TADOStoredProc
    Connection = dmSalesDEF.dbMPCS
    ProcedureName = 'spProductionDaysBetween;1'
    Parameters = <>
    Left = 500
    Top = 648
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmSalesDEF.dbMPCS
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
    Left = 504
    Top = 160
  end
  object qryJobContacts: TADODataSet
    Connection = dmSalesDEF.dbMPCS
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
    Left = 72
    Top = 548
  end
  object dsJobContacts: TDataSource
    DataSet = cdsJobContacts
    Left = 96
    Top = 628
  end
  object pmClearContacts: TPopupMenu
    Left = 192
    Top = 641
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmSalesDEF.dbMPCS
    Parameters = <>
    Left = 304
    Top = 631
  end
  object datPCJobData: TADODataSet
    Connection = dmSalesDEF.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT ID, Delivery_Comments, Comments'#13#10'FROM PCJobData'#13#10'WHERE ID' +
      ' = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 464
    Top = 575
  end
  object dsPCJobData: TDataSource
    DataSet = datPCJobData
    Left = 544
    Top = 575
  end
  object dsProductLineSummary: TDataSource
    DataSet = spViewProductLines
    Left = 665
    Top = 201
  end
  object srProductLines: TcxStyleRepository
    Left = 753
    Top = 120
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styFloor: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
  end
  object spViewProductLines: TADOStoredProc
    Connection = dmSalesDEF.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    ProcedureName = 'spViewProductLines_FL;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@JOBID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@HIDEBLANK'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = Null
      end>
    Prepared = True
    Left = 665
    Top = 145
  end
  object qryOldNewSendMail: TADODataSet
    Connection = dmSalesDEF.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @OLDSITEREADY DATETIME'#13#10'DEC' +
      'LARE @NEWSITEREADY DATETIME'#13#10#13#10'DECLARE @OLDCOMMITTED DATETIME'#13#10'D' +
      'ECLARE @NEWCOMMITTED DATETIME'#13#10#13#10'DECLARE @OLDPLANNED DATETIME'#13#10'D' +
      'ECLARE @NEWPLANNED DATETIME'#13#10#13#10'IF CURSOR_STATUS('#39'global'#39','#39'cursor' +
      'Table'#39')>=-1'#13#10'BEGIN'#13#10#9'DEALLOCATE cursorTable'#13#10'END'#13#10#13#10' '#13#10'DECLARE c' +
      'ursorTable CURSOR FOR'#13#10'SELECT TOP 2'#13#10#9' SiteReady'#13#10#9',CommittedDel' +
      'ivery'#13#10#9',PlannedInstall'#13#10'FROM ChangeLog_Master '#13#10'WHERE JobID = @' +
      'JOBID'#13#10'ORDER BY ID DESC'#13#10' '#13#10'OPEN cursorTable'#13#10' '#13#10'-- Perform the ' +
      'first fetch.'#13#10'FETCH NEXT FROM cursorTable INTO @NEWSITEREADY, @N' +
      'EWCOMMITTED, @NEWPLANNED'#13#10' '#13#10'-- Check @@FETCH_STATUS to see if t' +
      'here are any more rows to fetch.'#13#10'WHILE @@FETCH_STATUS = 0'#13#10'BEGI' +
      'N'#13#10'   -- This is executed as long as the previous fetch succeeds' +
      '.'#13#10'   -- Do stuff'#13#10' '#13#10#9'FETCH NEXT FROM cursorTable INTO @OLDSITE' +
      'READY, @OLDCOMMITTED, @OLDPLANNED'#13#10'END'#13#10' '#13#10'CLOSE cursorTable;'#13#10'D' +
      'EALLOCATE cursorTable;'#13#10#13#10'SELECT @OLDSITEREADY AS OldSiteReady'#13#10 +
      #9',@NEWSITEREADY AS NewSiteReady'#13#10#9',@OLDCOMMITTED AS OldCommitted' +
      #13#10#9',@NEWCOMMITTED AS NewCommitted'#13#10#9',@OLDPLANNED AS OldPlanned'#13#10 +
      #9',@NEWPLANNED AS NewPlanned'#13#10#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 408219
      end>
    Left = 712
    Top = 531
  end
  object qryGFCSendMail: TADODataSet
    Connection = dmSalesDEF.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Location'#13#10#9',CONVE' +
      'RT(VARCHAR(10),JD.Planned_Install_Date,101) AS Planned_Install_D' +
      'ate'#13#10#9',CONVERT(VARCHAR(10),JD.Committed_Delivery_Date,101) AS Co' +
      'mmitted_Delivery_Date'#13#10#9',CONVERT(VARCHAR(10),JD.Site_Ready_Date,' +
      '101) AS Site_Ready_Date'#13#10#9',CONVERT(VARCHAR(10),JD.Customer_Expec' +
      'ted_Delivery,101) AS Customer_Expected_Delivery'#13#10#9',CONVERT(VARCH' +
      'AR(10),JD.Green_Folder_Completed,101) AS Green_Folder_Completed'#13 +
      #10#9',JD.Sales_Initial'#13#10#9',JD.Install'#13#10#9',JD.tr_CKatDel AS COD'#13#10#9',CS.' +
      'UserName'#13#10#9',CS.eMail'#13#10#9',CONVERT(VARCHAR(10),(SELECT TOP 1 C.Cale' +
      'ndarDays '#13#10#9'  FROM '#13#10#9#9'(SELECT TOP (5) CalendarDays '#13#10#9#9' FROM Ca' +
      'lendar '#13#10#9#9' WHERE (CalendarDays < JD.Committed_Delivery_Date) AN' +
      'D (OfficeWorkdays LIKE '#39'Workday'#39') '#13#10#9'  ORDER BY CalendarDays DES' +
      'C) C'#13#10'ORDER BY C.CalendarDays),101) AS PaymentDue'#13#10'FROM PCJobDat' +
      'a JD'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SELECT SR.SalesRep, U.UserName, U.eMa' +
      'il'#13#10#9#9' FROM SalesReps SR'#13#10#9#9#9'LEFT OUTER JOIN '#13#10#9#9#9#9'(SELECT UserI' +
      'D, UserName, eMail FROM GasBinder.dbo.Users) U ON  U.UserID = SR' +
      '.CustomerRep'#13#10#9#9') CS ON CS.SalesRep = JD.Sales_Initial'#13#10'WHERE JD' +
      '.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4067430000c
      end>
    Left = 712
    Top = 579
  end
  object cdsJobContacts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspJobContacts'
    Left = 136
    Top = 546
    object cdsJobContactsJobID: TBCDField
      FieldName = 'JobID'
      ReadOnly = True
      Precision = 19
      Size = 0
    end
    object cdsJobContactsID: TIntegerField
      FieldName = 'ID'
      ReadOnly = True
    end
    object cdsJobContactsFirst_Name: TWideStringField
      FieldName = 'First_Name'
      ReadOnly = True
      Size = 50
    end
    object cdsJobContactsLast_Name: TWideStringField
      FieldName = 'Last_Name'
      ReadOnly = True
      Size = 50
    end
    object cdsJobContactsPhone: TWideStringField
      FieldName = 'Phone'
      ReadOnly = True
      Size = 25
    end
    object cdsJobContactsCell: TWideStringField
      FieldName = 'Cell'
      ReadOnly = True
      Size = 25
    end
    object cdsJobContactsEmail: TWideStringField
      FieldName = 'Email'
      ReadOnly = True
      Size = 150
    end
    object cdsJobContactsName: TWideStringField
      FieldName = 'Name'
      ReadOnly = True
      Size = 101
    end
    object cdsJobContactsTitle: TWideStringField
      FieldName = 'Title'
      ReadOnly = True
      Size = 50
    end
    object cdsJobContactsRoleType: TStringField
      FieldName = 'RoleType'
      ReadOnly = True
      Size = 15
    end
    object cdsJobContactsSort: TIntegerField
      FieldName = 'Sort'
      ReadOnly = True
    end
    object cdsJobContactsDelEmail: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'DelEmail'
      ProviderFlags = []
    end
  end
  object dspJobContacts: TDataSetProvider
    DataSet = qryJobContacts
    Left = 104
    Top = 546
  end
  object spEmailDeliveryNotification: TADOStoredProc
    Connection = dmSalesDEF.dbMPCS
    ProcedureName = 'spEmailDeliveryNotification;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@JOBID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Left = 272
    Top = 9
  end
  object insChangelog: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'INSERT INTO ChangeLog_Master '#13#10#9'([J' +
      'obID]'#13#10#9',[LogInDate]'#13#10#9',[LoggedInBy]'#13#10#9',[Contact]'#13#10#9',[Comment]'#13#10 +
      #9',[SelectionsNeeded]'#13#10#9',[SelectionsComplete]'#13#10#9',[POComplete]'#13#10#9',' +
      '[SignedDrawingsComplete]'#13#10#9',[SentForFM]'#13#10#9',[FinalFieldMeasure]'#13#10 +
      #9',[SiteReady]'#13#10#9',[MfgStart]'#13#10#9',[CommittedDelivery]'#13#10#9',[PlannedIn' +
      'stall]'#13#10#9',[NextFollowUp]'#13#10#9',[Commit7]'#13#10#9',[Site7]'#13#10#9',[FollowUpDat' +
      'e]'#13#10#9',[DeliveryStatus]'#13#10#9',[Services]'#13#10#9',[SQL_LogInDate]'#13#10#9',[Cons' +
      'tructionStatusID])'#13#10'SELECT TOP 1 '#13#10'       [JobID]'#13#10'      ,GETDAT' +
      'E()'#13#10'      ,'#39'System'#39#13#10'      ,'#39'System'#39#13#10'      ,'#39'Delivery Notifica' +
      'tion Email Generated'#39#13#10'      ,[SelectionsNeeded]'#13#10'      ,[Select' +
      'ionsComplete]'#13#10'      ,[POComplete]'#13#10'      ,[SignedDrawingsComple' +
      'te]'#13#10'      ,[SentForFM]'#13#10'      ,[FinalFieldMeasure]'#13#10'      ,[Sit' +
      'eReady]'#13#10'      ,[MfgStart]'#13#10'      ,[CommittedDelivery]'#13#10'      ,[' +
      'PlannedInstall]'#13#10'      ,[NextFollowUp]'#13#10'      ,[Commit7]'#13#10'      ' +
      ',[Site7]'#13#10'      ,[FollowUpDate]'#13#10'      ,[DeliveryStatus]'#13#10'      ' +
      ',[Services]'#13#10'      ,[SQL_LogInDate]'#13#10'      ,[ConstructionStatusI' +
      'D]'#13#10'FROM ChangeLog_Master '#13#10'WHERE JobID = @JOBID'#13#10'ORDER BY ID DE' +
      'SC'
    Connection = dmSalesDEF.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 312
    Top = 8
  end
end
